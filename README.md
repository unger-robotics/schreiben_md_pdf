# Notizen als PDF im AMR-Stil

Obsidian-Markdown aus `docs/` und seinen Themenordnern (`docs/<ordner>/`) wird mit `pandoc` und `xelatex` zu PDFs gesetzt; jedes PDF entsteht neben seiner Notiz. Fehlerbilder in `latex/BUILD-HINWEISE.md`, die Schreibregeln aus dem wissenschaftlichen Arbeiten in `latex/SCHREIB-HINWEISE.md`.

## Ordner

| Ordner | Inhalt |
|:--|:--|
| `docs/` | Notizen; `testnotiz.md` deckt alle Bausteine des Builds ab |
| `docs/leitfaeden/` | Leitfäden zu Quellen, Normen, Vorlesungen und KI-Prompts |
| `images/`, `images/<ordner>/` | SVG-Grafiken der Notizen, Pfade in den Notizen Root-relativ (`images/leitfaeden/datei.svg`) |
| `latex/` | Style, Lua-Filter, Python-Helfer, Schriften, Logo und QR-Code |
| `scripts/` | Bildskripte außerhalb des Builds |

`latex/` und `Makefile` stammen aus den Projekten `rc-servo-roboterarm` und `logo3`; Änderungen an Style oder Filter dort abgleichen.

## Kopfzeile jeder Notiz

Direkt unter der H1, einmal:

```markdown
**KI:** Claude Opus 5.5, von Jan Unger gepromptet und korrigiert · **Version:** 2026-12-07
```

Im PDF steht die Zeile mit KI-Symbol im Titelblock (`latex/kisymbol.lua`). Die Version ist das Datum der Notiz, `datum:` oder `erstellt:` im YAML-Kopf entfällt. Was die KI ohne Quelle ergänzt, trägt im Text die Marke `[KI-Ergänzung]`.

## Neues Projekt aus diesem Ordner

1. Den Ordner ohne `.git/` und ohne erzeugte PDFs kopieren, z. B. nach `kfz-klima`.
2. Im neuen Ordner `git init` ausführen.
3. Logo und QR-Code austauschen (siehe unten).
4. `make docs/testnotiz.pdf` bauen und das PDF ansehen.

Voraussetzungen: pandoc ≥ 3.10, XeLaTeX mit `siunitx` und `pdflscape`, `rsvg-convert`, GNU Make, python3. Die Schriften liegen in `latex/fonts/`.

## Logo und QR-Code

Seite 1 trägt oben links das Logo und unten links den QR-Code. Beide gehören zu Jan Unger; bei einem anderen Projekt austauschen:

| Datei oder Makro | Inhalt |
|:--|:--|
| `latex/logo-jan-rund-klein.pdf` | Logo-Kleinform als Vektor-PDF, erzeugt in `design/logo3` |
| `latex/qr-github-unger-robotics.pdf` | QR-Code mit Ruhezone, Quelle `qr-github-unger-robotics.svg` |
| `\AmrBrandURL` in `latex/amr-notes-style.tex` | Linkziel des QR-Codes |

Am einfachsten die Dateien unter gleichem Namen ersetzen. Neue Dateinamen stehen in den `\includegraphics`-Zeilen des Styles. Den Abstand von 18 pt zum Papierrand nicht verkleinern (BUILD-HINWEISE §15).

## Bauen

```bash
make                                # alle SVGs in images/ und alle Notizen bauen
make liste                          # gefundene Notizen anzeigen
make docs/<ordner>/<notiz>.pdf      # eine Notiz bauen
make -B docs/<ordner>/<notiz>.pdf   # neu bauen, z. B. nach Änderung an Style oder Filter
make clean                          # erzeugte PDFs löschen
make -C latex                       # Farbdesign-Blatt AMR-Dashboard-Farbdesign.pdf bauen
```

`make` läuft immer im Root. Die erzeugten PDFs stehen in `.gitignore`, versioniert werden nur die Quellen.

## Skripte

`scripts/` hält zwei Bildskripte außerhalb des Builds. Beide arbeiten standardmäßig auf `images/`, zeigen ohne `--run` nur eine Vorschau und sichern Originale in `images/originals_backup/`; ein vorhandenes Backup bleibt unangetastet. `--help` nennt alle Optionen.

| Skript | Zweck |
|:--|:--|
| `scripts/optimize_project_images.sh` | Schritt 1: PNG, JPG und HEIC, die breiter als 1920 px sind, mit `sips` auf diese Breite skalieren (`--max-width`). Skalierte PNGs packt `oxipng` danach verlustfrei. |
| `scripts/optimize_pngs.sh` | Schritt 2: PNGs verkleinern, erst `pngquant` mit Farbreduktion, dann `oxipng` verlustfrei; `--lossless` lässt `pngquant` weg. |

Helfer in `latex/`, die der Build selbst aufruft:

| Datei | Zweck |
|:--|:--|
| `prewiki.py` | Wikilinks `[[Ziel\|Alias]]` als farbigen Text setzen |
| `gdate.py` | ISO-Datum als „27. November 2026“ setzen |
| `tags.py` | Tags aus dem YAML-Kopf als Chips unter den Titel |
| `svgrefs.py` | eingebundene SVGs finden, damit Make sie neu baut |
| `*.lua` | pandoc-Filter für Callouts, Tabellen, Links, Code, Lösungen, SVG-Grafiken, KI-Zeile (`kisymbol.lua`) und Satz-Feinheiten (`feinsatz.lua`) |
| `amr-code.theme` | Farben der Code-Hervorhebung |

Werkzeuge zum Prüfen, nicht im Build:

| Datei | Zweck |
|:--|:--|
| `latex/linkziele.py` | interne Links eines PDF prüfen: `qpdf --json=2 --json-key=qpdf docs/<ordner>/<notiz>.pdf \| python3 latex/linkziele.py` |
| `latex/wortzaehlung.py` | Begriffe zählen; liest nur `*.md` im Root, die Begriffsliste gilt der Kfz-Klimaanlage und ist anzupassen |

## Lizenz

Code (Makefile, Lua-Filter, Python-Helfer, Style, Skripte) unter MIT, Notizen und Grafiken unter CC BY 4.0. Logo und QR-Code sind ausgenommen, die Schriften in `latex/fonts/` haben eigene Lizenzen (`latex/fonts/LICENSES/`). Einzelheiten in `LICENSE`.
