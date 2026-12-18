#!/bin/bash
# =============================================================================
# optimize_pngs.sh - PNGs verkleinern, ohne die Pixelmaße zu ändern
# =============================================================================
# Schritt 2 nach optimize_project_images.sh (Skalierung). Je PNG:
#   1. pngquant (verlustbehaftet, Palette, --quality 70-90), abschaltbar mit --lossless
#   2. oxipng -o max (verlustfrei)
# Eine Datei wird nur ersetzt, wenn das Ergebnis kleiner ist. Ohne --run nur Vorschau.
# Vor dem Ersetzen landet das Original in <ordner>/originals_backup/ (gleicher
# relativer Pfad). Ein vorhandenes Backup wird nie überschrieben, es bleibt also
# immer die Datei vor dem ersten Lauf.
# Läuft mit macOS-bash 3.2 und von jedem Arbeitsverzeichnis aus.
# =============================================================================

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root_dir="$(cd "$script_dir/.." && pwd)"

target_dir="$root_dir/images"
dry_run=true
lossless=false
backup=true
quality="70-90"

usage() {
    cat <<EOF
Verwendung: $(basename "$0") [Optionen] [ORDNER]

  ORDNER          Bildordner, rekursiv (Standard: images/ im Projekt-Root)
  --run           Wirklich ausführen (sonst nur Vorschau)
  --lossless      Nur oxipng, kein pngquant (keine Farbreduktion)
  --quality A-B   pngquant-Qualität (Standard: $quality)
  --no-backup     Originale nicht sichern
  -h, --help      Diese Hilfe
EOF
}

while [ $# -gt 0 ]; do
    case "$1" in
        --run) dry_run=false; shift ;;
        --lossless) lossless=true; shift ;;
        --quality)
            [ $# -ge 2 ] || { echo "Fehler: --quality braucht einen Wert, z. B. 70-90." >&2; exit 2; }
            quality="$2"; shift 2 ;;
        --no-backup) backup=false; shift ;;
        -h|--help) usage; exit 0 ;;
        -*) echo "Fehler: unbekannte Option '$1'." >&2; usage >&2; exit 2 ;;
        *) target_dir="$1"; shift ;;
    esac
done

case "$quality" in
    [0-9]*-[0-9]*) ;;
    *) echo "Fehler: --quality erwartet MIN-MAX, z. B. 70-90." >&2; exit 2 ;;
esac

if [ ! -d "$target_dir" ]; then
    echo "Fehler: Ordner '$target_dir' nicht gefunden." >&2
    exit 1
fi
target_dir="$(cd "$target_dir" && pwd)"
backup_dir="$target_dir/originals_backup"

tools="oxipng"
$lossless || tools="pngquant oxipng"
for tool in $tools; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "Fehler: '$tool' nicht gefunden. Installation: brew install $tool" >&2
        exit 1
    fi
done

size_of() { wc -c < "$1" | tr -d ' '; }

human() {
    awk -v b="$1" 'BEGIN {
        split("B KB MB GB", u); i = 1
        while (b >= 1024 && i < 4) { b /= 1024; i++ }
        printf "%.1f %s", b, u[i]
    }'
}

percent() {
    awk -v a="$1" -v b="$2" 'BEGIN { if (a > 0) printf "%.0f", (1 - b/a) * 100; else printf "0" }'
}

short() {
    local p="$1"
    if [ ${#p} -gt 45 ]; then p="...${p: -42}"; fi
    printf '%s' "$p"
}

work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT

# Alle PNGs einsammeln, Backup-Ordner ausgenommen (null-getrennt wegen Leerzeichen).
files=()
while IFS= read -r -d '' f; do
    files+=("$f")
done < <(find "$target_dir" -path "$backup_dir" -prune -o -type f -iname '*.png' -print0 | sort -z)

if [ ${#files[@]} -eq 0 ]; then
    echo "Keine PNG-Dateien in '$target_dir'."
    exit 0
fi

if $dry_run; then mode="VORSCHAU (--run zum Ausführen)"; else mode="AUSFÜHREN"; fi
if $lossless; then method="oxipng (verlustfrei)"; else method="pngquant $quality + oxipng"; fi
echo "PNG-Optimierung: $target_dir"
echo "Verfahren: $method · Modus: $mode"
echo ""

line="---------------------------------------------"
printf "%-45s  %10s  %10s  %6s  %s\n" "Datei" "Vorher" "Nachher" "Diff" "Aktion"
printf "%-45s  %10s  %10s  %6s  %s\n" "$line" "----------" "----------" "------" "------"

total_before=0
total_after=0
changed=0
i=0

for file in "${files[@]}"; do
    i=$((i + 1))
    rel="${file#"$target_dir"/}"
    before=$(size_of "$file")
    total_before=$((total_before + before))

    # Auf einer Kopie arbeiten; das Original bleibt bis zum Ersetzen unberührt.
    # Auch die Vorschau rechnet, damit sie die echte Ersparnis zeigt.
    tmp="$work_dir/$i.png"
    cp "$file" "$tmp"
    if ! $lossless; then
        # Exit 98/99: Ergebnis größer bzw. Qualität nicht erreichbar -> Kopie bleibt.
        pngquant --quality="$quality" --speed 1 --strip --skip-if-larger --force \
                 --output "$tmp" -- "$tmp" 2>/dev/null || true
    fi
    oxipng -o max --strip safe --quiet "$tmp" 2>/dev/null || true
    after=$(size_of "$tmp")

    if [ "$after" -lt "$before" ]; then
        if $dry_run; then
            action="würde ersetzen"
        else
            if $backup && [ ! -e "$backup_dir/$rel" ]; then
                mkdir -p "$(dirname "$backup_dir/$rel")"
                cp -p "$file" "$backup_dir/$rel"
            fi
            # cat statt mv: Rechte und Hardlinks der Zieldatei bleiben erhalten.
            cat "$tmp" > "$file"
            action="ersetzt"
        fi
        changed=$((changed + 1))
    else
        after=$before
        action="schon optimal"
    fi
    total_after=$((total_after + after))

    printf "%-45s  %10s  %10s  %5s%%  %s\n" \
        "$(short "$rel")" "$(human "$before")" "$(human "$after")" "-$(percent "$before" "$after")" "$action"
done

printf "%-45s  %10s  %10s  %6s\n" "$line" "----------" "----------" "------"
printf "%-45s  %10s  %10s  %5s%%\n" \
    "GESAMT (${#files[@]} Dateien, $changed kleiner)" \
    "$(human "$total_before")" "$(human "$total_after")" "-$(percent "$total_before" "$total_after")"

if $dry_run; then
    echo ""
    echo "Vorschau, nichts geändert. Ausführen: $(basename "$0") --run"
elif $backup && [ "$changed" -gt 0 ]; then
    echo ""
    echo "Originale: $backup_dir/ (Wiederherstellen: Datei von dort zurückkopieren)"
fi
