#!/bin/bash
# =============================================================================
# optimize_project_images.sh - zu breite Rasterbilder herunterskalieren
# =============================================================================
# Schritt 1 vor optimize_pngs.sh (Kompression). Skaliert PNG, JPG und HEIC, die
# breiter als --max-width sind und mindestens --min-kb groß, mit sips auf
# --max-width (Seitenverhältnis bleibt). Skalierte PNGs komprimiert oxipng danach
# verlustfrei, weil sips sie schlecht packt. Keine Formatumwandlung.
# Ohne --run nur Vorschau. Vor dem Ändern landet das Original in
# <ordner>/originals_backup/ (gleicher relativer Pfad). Ein vorhandenes Backup
# wird nie überschrieben, es bleibt also immer die Datei vor dem ersten Lauf.
# Läuft mit macOS-bash 3.2 und von jedem Arbeitsverzeichnis aus.
#
# Richtwert: Satzspiegel 15 cm (A4, Rand 3 cm) bei 300 dpi = 1772 px; daher
# Standard 1920 px. Für Querformatseiten (23,7 cm) reichen 2800 px.
# Hinweis: xelatex bettet PNG, JPG und PDF ein, HEIC nicht.
# =============================================================================

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root_dir="$(cd "$script_dir/.." && pwd)"

target_dir="$root_dir/images"
max_width=1920
min_kb=500
jpeg_quality=85
dry_run=true
backup=true

usage() {
    cat <<EOF
Verwendung: $(basename "$0") [Optionen] [ORDNER]

  ORDNER          Bildordner, rekursiv (Standard: images/ im Projekt-Root)
  --run           Wirklich ausführen (sonst nur Vorschau)
  --max-width N   Maximale Breite in Pixel (Standard: $max_width)
  --min-kb N      Nur Dateien ab N KB (Standard: $min_kb, 0 = alle)
  --no-backup     Originale nicht sichern
  -h, --help      Diese Hilfe
EOF
}

need_number() {
    case "${2:-}" in
        ''|*[!0-9]*) echo "Fehler: $1 braucht eine ganze Zahl." >&2; exit 2 ;;
    esac
}

while [ $# -gt 0 ]; do
    case "$1" in
        --run) dry_run=false; shift ;;
        --max-width) need_number "$1" "${2:-}"; max_width="$2"; shift 2 ;;
        --min-kb) need_number "$1" "${2:-}"; min_kb="$2"; shift 2 ;;
        --no-backup) backup=false; shift ;;
        -h|--help) usage; exit 0 ;;
        -*) echo "Fehler: unbekannte Option '$1'." >&2; usage >&2; exit 2 ;;
        *) target_dir="$1"; shift ;;
    esac
done

if [ "$max_width" -lt 1 ]; then
    echo "Fehler: --max-width muss größer als 0 sein." >&2
    exit 2
fi

if [ ! -d "$target_dir" ]; then
    echo "Fehler: Ordner '$target_dir' nicht gefunden." >&2
    exit 1
fi
target_dir="$(cd "$target_dir" && pwd)"
backup_dir="$target_dir/originals_backup"

if ! command -v sips >/dev/null 2>&1; then
    echo "Fehler: 'sips' nicht gefunden (gehört zu macOS)." >&2
    exit 1
fi
have_oxipng=false
command -v oxipng >/dev/null 2>&1 && have_oxipng=true

size_of() { wc -c < "$1" | tr -d ' '; }

human() {
    awk -v b="$1" 'BEGIN {
        split("B KB MB GB", u); i = 1
        while (b >= 1024 && i < 4) { b /= 1024; i++ }
        printf "%.1f %s", b, u[i]
    }'
}

width_of() {
    local w
    w=$(sips -g pixelWidth "$1" 2>/dev/null | awk '/pixelWidth:/ {print $2}')
    case "$w" in ''|*[!0-9]*) w=0 ;; esac
    printf '%s' "$w"
}

short() {
    local p="$1"
    if [ ${#p} -gt 45 ]; then p="...${p: -42}"; fi
    printf '%s' "$p"
}

work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT

files=()
while IFS= read -r -d '' f; do
    files+=("$f")
done < <(find "$target_dir" -path "$backup_dir" -prune -o -type f \
            \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.heic' \) \
            -print0 | sort -z)

if [ ${#files[@]} -eq 0 ]; then
    echo "Keine PNG-, JPG- oder HEIC-Dateien in '$target_dir'."
    exit 0
fi

if $dry_run; then mode="VORSCHAU (--run zum Ausführen)"; else mode="AUSFÜHREN"; fi
if $have_oxipng; then oxi="oxipng danach"; else oxi="oxipng fehlt, nur Skalierung"; fi
echo "Bild-Skalierung: $target_dir"
echo "Max. Breite ${max_width} px · ab ${min_kb} KB · $oxi · Modus: $mode"
echo ""

line="---------------------------------------------"
printf "%-45s  %10s  %7s  %10s  %s\n" "Datei" "Vorher" "Breite" "Nachher" "Aktion"
printf "%-45s  %10s  %7s  %10s  %s\n" "$line" "----------" "-------" "----------" "------"

total_before=0
total_after=0
changed=0
heic=0
i=0

for file in "${files[@]}"; do
    i=$((i + 1))
    rel="${file#"$target_dir"/}"
    before=$(size_of "$file")
    total_before=$((total_before + before))
    width=$(width_of "$file")
    ext=$(printf '%s' "${file##*.}" | tr '[:upper:]' '[:lower:]')
    [ "$ext" = "heic" ] && heic=$((heic + 1))

    after=$before
    if [ "$width" -eq 0 ]; then
        action="Breite unlesbar, übersprungen"
    elif [ "$width" -le "$max_width" ]; then
        action="schmal genug"
    elif [ $((before / 1024)) -lt "$min_kb" ]; then
        action="unter ${min_kb} KB, übersprungen"
    elif $dry_run; then
        action="würde skalieren ${width} → ${max_width} px"
        after=""
        changed=$((changed + 1))
    else
        # Auf einer Kopie arbeiten; das Original bleibt bis zum Ersetzen unberührt.
        tmp="$work_dir/$i.$ext"
        cp "$file" "$tmp"
        case "$ext" in
            jpg|jpeg) sips -s formatOptions "$jpeg_quality" --resampleWidth "$max_width" "$tmp" >/dev/null ;;
            *)        sips --resampleWidth "$max_width" "$tmp" >/dev/null ;;
        esac
        if [ "$ext" = "png" ] && $have_oxipng; then
            oxipng -o 4 --strip safe --quiet "$tmp" 2>/dev/null || true
        fi
        if $backup && [ ! -e "$backup_dir/$rel" ]; then
            mkdir -p "$(dirname "$backup_dir/$rel")"
            cp -p "$file" "$backup_dir/$rel"
        fi
        # cat statt mv: Rechte und Hardlinks der Zieldatei bleiben erhalten.
        cat "$tmp" > "$file"
        after=$(size_of "$file")
        action="skaliert ${width} → ${max_width} px"
        changed=$((changed + 1))
    fi

    if [ -n "$after" ]; then
        total_after=$((total_after + after))
        after_display=$(human "$after")
    else
        after_display="?"
    fi
    printf "%-45s  %10s  %5spx  %10s  %s\n" \
        "$(short "$rel")" "$(human "$before")" "$width" "$after_display" "$action"
done

printf "%-45s  %10s  %7s  %10s\n" "$line" "----------" "-------" "----------"
if $dry_run; then
    printf "%-45s  %10s\n" "GESAMT (${#files[@]} Dateien, $changed zu skalieren)" "$(human "$total_before")"
    echo ""
    echo "Vorschau, nichts geändert. Ausführen: $(basename "$0") --run"
else
    printf "%-45s  %10s  %7s  %10s\n" "GESAMT (${#files[@]} Dateien, $changed skaliert)" \
        "$(human "$total_before")" "" "$(human "$total_after")"
    if $backup && [ "$changed" -gt 0 ]; then
        echo ""
        echo "Originale: $backup_dir/ (Wiederherstellen: Datei von dort zurückkopieren)"
    fi
fi

if [ "$heic" -gt 0 ]; then
    echo ""
    echo "Hinweis: $heic HEIC-Datei(en). xelatex bettet HEIC nicht ein; für Notizen als PNG oder JPG exportieren."
fi
if [ "$changed" -gt 0 ]; then
    echo "Nächster Schritt für PNGs: scripts/optimize_pngs.sh"
fi
