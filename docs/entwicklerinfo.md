---
titel: "Entwicklerinfo · Build-Kette ändern und prüfen"
untertitel: "Werkzeugversionen, Ablauf des Builds, Prüfungen und Abgleich"
tags: [pandoc, lualatex, make, pdf-ua, pdf-a]
---

# Entwicklerinfo · Build-Kette ändern und prüfen

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

## Die erste Prüfung

Baue vor der ersten Änderung alles einmal neu und prüfe es:

```sh
make -B -j6
make pruefen
```

Der Neubau dauert auf dem Rechner unten rund 35 Sekunden. `make pruefen` endet mit „… PDFs erfüllen PDF/UA-2 und PDF/A-4f“, jeder Verstoß bricht ab. Damit ist der Ausgangszustand in Ordnung. Verweise wie „§7“ meinen die Abschnitte der [Build-Hinweise](../latex/BUILD-HINWEISE.md).

## Entwicklungsrechner

Abgelesen am 01.01.2027:

| Werkzeug | Version | Aufgabe |
|:-----------------------|:-----------------------------|:---------------------------------|
| Mac | Apple M5 Pro, `arm64` | |
| macOS | 27.3.1, Build `26C91` | |
| MacTeX, TeX Live | 2026.0324, TeX Live 2026 | Satz |
| LuaLaTeX | LuaHBTeX 1.24.0, LaTeX 2025-11-01 | Notizen setzen |
| `tagpdf` | 0.99z | Struktur für PDF/UA-2 |
| XeLaTeX | XeTeX 0.999998 | Farbdesign-Blatt, `vorlage.tex` |
| pandoc | 3.15, Lua 5.4 | Markdown nach LaTeX, Filter |
| `rsvg-convert` | 2.63.5 mit Cairo 1.18.6 und Pango 1.59.0 | SVG nach PDF |
| qpdf | 12.4.4 | Schrift-Eintrag ergänzen, PDF auslesen |
| Python | 3.14.11, nur Standardbibliothek | Helfer in `latex/` |
| GNU Make | 3.81 | Ablauf |
| veraPDF | 1.30.4 mit OpenJDK 27.0.1.1 | Normprüfung |
| Poppler | 26.12.0 | `pdfinfo`, `pdftotext`, `pdffonts` |
| oxipng, pngquant | 10.2.1, 3.0.3 | Bilder verkleinern |
| Git | 2.98.0 | Versionsverwaltung |
| zsh, Homebrew | 5.9, 7.0.23 | Terminal, Pakete |
| VS Code, Claude Code | 1.151.1, 2.1.358 | Bearbeiten |

Erforderlich sind LuaLaTeX aus TeX Live 2026 und pandoc 3.15, ältere Fassungen sind nicht geprüft. Nach einem Update die Versionen neu ablesen und alle Notizen neu bauen und prüfen:

```sh
sw_vers; uname -m
lualatex --version | head -1
pandoc --version | head -3
rsvg-convert --version; qpdf --version | head -1
brew list --versions verapdf openjdk poppler oxipng pngquant
python3 --version; make --version | head -1; git --version
```

## Weg einer Notiz durch den Build

Das `Makefile` ruft die Dateien aus `latex/` in dieser Reihenfolge auf:

| Datei | Aufgabe |
|:--------------------------|:--------------------------------------------------|
| `svgrefs.py` | eingebundene SVGs finden, damit Make sie neu baut |
| `cidmap.py` | Schrift-Eintrag in den Grafik-PDFs ergänzen, den beide Normen verlangen (§10) |
| `gdate.py`, `tags.py` | Datum ausschreiben, Tags unter den Titel setzen |
| `prewiki.py` | Wikilinks `[[Ziel]]` als farbigen Text setzen, Code bleibt unverändert (§22) |
| `callouts.lua` | Callouts als Kasten, lädt `kisymbol.lua` für die KI-Zeile (§7, §18) |
| `tabellenkopf.lua` | Kopfzeile der Tabellen fett |
| `linkfussnoten.lua` | Web-Adressen als Fußnoten (§17) |
| `codeblock.lua` | Codeblöcke beim Text davor halten (§14) |
| `tabellenumbruch.lua` | Tabellen beim Text davor halten (§16) |
| `mdcode.lua` | Markdown-Beispiele hervorheben (§8) |
| `loesungen.lua` | Lösungen in den Anhang (§12) |
| `querformat.lua` | Grafiken im Text oder als Querformatseite (§10) |
| `feinsatz.lua` | Satz-Feinheiten, immer als letzter Filter (§19) |
| `amr-notes-style.tex` | Gestaltung, Logo und QR-Code |
| `amr-code.theme` | Farben der Code-Hervorhebung (§8) |

## Ablauf einer Änderung

1. Den passenden Abschnitt der Build-Hinweise lesen.
2. Ändern. Einen neuen Filter oder Helfer im `Makefile` in `PANDOC_OPTS` und `DEPS` eintragen, sonst läuft er nicht oder löst keinen Neubau aus.
3. `make docs/testnotiz.pdf` ausführen und das PDF ansehen. Nach dem Austausch einer Schrift braucht es `make -B`. Das Seitenbild prüft kein Werkzeug.
4. `make -j6` und `make pruefen` für alle Notizen ausführen, dazu die Prüfliste am Anfang der Build-Hinweise.
5. Die Änderung in `logo` übernehmen.

### Abgleich mit logo

Die Werkzeuge in `latex/` (Lua-Filter, Python-Helfer, Style, Code-Theme, Schriften, Logo und QR-Code) und die `BUILD-HINWEISE.md` sind gleich mit dem Repository [logo](https://github.com/unger-robotics/logo), abgeglichen am 01.01.2027.

Jede Änderung an Werkzeugen, Build oder Schreibregeln muss auch dort erfolgen. Danach in beiden Repositorys das Datum des Abgleichs nachtragen. `SCHREIB-HINWEISE.md`, `literatur.bib`, `latex/Makefile` und das Root-`Makefile` dürfen je Projekt abweichen, dort die Änderung sinngemäß übernehmen.

Was in `latex/` noch abweicht, zeigt dieser Vergleich, wenn beide Repositorys nebeneinander liegen:

```sh
diff -rq -x .DS_Store latex ../logo/latex
```

## Werkzeuge außerhalb des Builds

| Datei | Zweck |
|:-------------------------------|:-------------------------------------------------|
| `latex/pruefen.py` | PDF/UA-2, PDF/A-4f, Alternativtexte, Metadaten, Überschriften, Inhaltsverzeichnis und eingebettete Schriften prüfen, Aufruf über `make pruefen` (§20, §21) |
| `latex/linkziele.py` | interne Links eines PDF prüfen (§12) |
| `latex/wortzaehlung.py` | Begriffe zählen. Liest nur `*.md` im Root, die Begriffsliste gilt der Kfz-Klimaanlage und ist anzupassen. |
| `scripts/optimize_project_images.sh` | Schritt 1: PNG, JPG und HEIC über 1920 px Breite mit `sips` verkleinern (`--max-width`), PNGs danach mit `oxipng` packen |
| `scripts/optimize_pngs.sh` | Schritt 2: PNGs mit `pngquant` auf weniger Farben bringen und mit `oxipng` packen, `--lossless` lässt `pngquant` weg |

Beide Bildskripte arbeiten auf `images/` und zeigen ohne `--run` nur eine Vorschau. Originale sichern sie in `images/originals_backup/`, ein vorhandenes Backup bleibt unangetastet. `--help` nennt alle Optionen.
