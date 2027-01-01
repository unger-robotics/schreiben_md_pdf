# Notizen als PDF im AMR-Stil

Obsidian-Markdown aus `docs/` und seinen Themenordnern (`docs/<ordner>/`) wird mit `pandoc` und `lualatex` zu PDFs gesetzt; jedes PDF entsteht neben seiner Notiz. Die PDFs sind nach PDF/UA-2 barrierefrei ausgezeichnet und nach PDF/A-4f archivfest.

Verweise wie „§7“ meinen die Abschnitte in [BUILD-HINWEISE.md](latex/BUILD-HINWEISE.md) mit Fehlerbildern und Lösungen. Die Regeln aus dem wissenschaftlichen Arbeiten stehen in [SCHREIB-HINWEISE.md](latex/SCHREIB-HINWEISE.md).

## Bauen

Voraussetzungen: pandoc und LuaLaTeX (geprüft mit pandoc 3.15 und TeX Live 2026, darin `siunitx` und `pdflscape`), `rsvg-convert`, `qpdf`, GNU Make (3.81 genügt), python3. `make pruefen` braucht dazu veraPDF und `pdfinfo` (macOS: `brew install verapdf poppler`). Die Schriften liegen in `latex/fonts/`.

`make` läuft immer im Root:

```bash
make                                # alle SVGs in images/ und alle Notizen bauen
make liste                          # gefundene Notizen anzeigen
make docs/<ordner>/<notiz>.pdf      # eine Notiz bauen
make -B docs/<ordner>/<notiz>.pdf   # neu bauen, z. B. nach Änderung an einer Schrift
make pruefen                        # alles bauen und die PDFs prüfen (§20)
make pruefen PDF=docs/<ordner>/<notiz>.pdf   # nur eine Notiz bauen und prüfen
make clean                          # erzeugte PDFs löschen
make -C latex                       # Farbdesign-Blatt AMR-Dashboard-Farbdesign.pdf bauen
```

`make pruefen` bricht ab, wenn ein PDF eine der beiden Normen verletzt, ein Alternativtext fehlt, eine Überschrift in der Struktur fehlt, das Inhaltsverzeichnis leer ist oder Acrobat eine eingebettete Schrift nicht lesen könnte (§21). Eine Notiz ohne Zwischenüberschriften bekommt kein Inhaltsverzeichnis.

Die erzeugten PDFs stehen in `.gitignore`, versioniert werden nur die Quellen.

## Ordner

| Ordner | Inhalt |
|:--|:--|
| `docs/` | Notizen; `testnotiz.md` deckt alle Bausteine des Builds ab, `nutzungsrechte.md` nennt die Regeln zur Weitergabe |
| `docs/konventionen/` | Namen, Kommentare, Standards und lokales Testen in Fahrzeugtechnik und Robotik |
| `docs/leitfaeden/` | Leitfäden zu Quellen, Normen, Vorlesungen und modernen PDFs sowie zu Codex und Claude Code |
| `images/`, `images/<ordner>/` | SVG-Grafiken der Notizen, Pfade relativ zur Notiz, z. B. `../../images/leitfaeden/datei.svg` in `docs/leitfaeden/` |
| `latex/` | Style, Lua-Filter, Python-Helfer, Schriften, Logo und QR-Code |
| `scripts/` | Bildskripte außerhalb des Builds |

Ein neuer Themenordner in `docs/` braucht keine Änderung am Makefile.

## Schreibregeln für Notizen, die der Build verlangt

- Nur Wesentliches: Jeder Satz trägt zu Grundlagen, Erkenntnis, Erklärung oder Thema bei. Keine Sätze über die Notiz selbst, keine Ankündigungen, keine Wiederholungen, keine Einleitungsfloskeln vor Listen.
- Frontmatter mit `title`/`titel`, sonst bricht der Build mit „No \title“ ab. `tags` kommen als Schlagwörter in die Metadaten des PDF, `autor` als Autor; ohne `autor` gilt `AUTOR` aus dem Makefile (§20).
- Callouts: Nach `> [!typ] Titel` folgt eine Zeile `>`. Im Titel weder Mathe noch `\qty` noch Wikilinks. Im Kasten echte Listen (`> 1.`, `> -`), sonst laufen Zeilen zu einem Absatz zusammen (§7).
- Messwerte als `\qty{12}{\volt}`, Bereiche als `\qtyrange{0,5}{1}{\volt}`, Einheiten allein als `\unit{\ohm}`. Eigene Einheiten (`\oszidiv`, `\amperehour`, `\baud` …) sind im Style deklariert; nicht `\div` für Oszi-„Div“ verwenden.
- Inline-Mathe darf `$…$` oder `\(…\)` sein.
- Tiefgestellte Ziffern als `$\mathrm{C_3H_2F_4}$`, nicht als Unicode `₃`. Griechisch außerhalb von `\mathrm`: `\mathrm{k}\Omega` (§11).
- SVG-Grafiken als eigener Absatz mit Alt-Text: `![Bildunterschrift](../images/<ordner>/datei.svg){width=100%}` (oder `{.quer}`) gibt eine Querformatseite, `{width=70%}` (unter 100 %, oder cm/mm/in/pt) setzt die Grafik skaliert in den Text, `{.hoch}` in voller Breite. Die SVG selbst nur mit `viewBox`, ohne feste `width`/`height`. Nie `![[images/datei.svg]]` (§10).
- Breite Tabellen kommen in einen Block `::: quer … :::`, Tabellen mit sehr vielen Spalten in `::: {.quer .eng} … :::` (engerer Spaltenabstand, §10).
- Alternativtext für Screenreader: In der SVG steht direkt hinter `<svg …>` ein `<desc>…</desc>`, das den Inhalt der Grafik beschreibt, nicht nur ihren Titel. `alt="…"` in den geschweiften Klammern am Bild hat Vorrang, ohne beides gilt die Bildunterschrift (§20).
- Ein Einleitungssatz direkt vor Codeblock, Tabelle, Grafik, Zitat oder Callout endet auf „:“. Nur dann hält der Build ihn samt Überschrift mit dem Block zusammen (§14, §16, §19).
- Lösungen in `<details><summary>Lösung</summary> … </details>`; das Kurzlabel des Sprungknopfs kommt aus der letzten Überschrift `Aufgabe <Kennung>` (§12).
- Relative Links nur auf Dateien mit Endung. An `../LICENSE-MIT` hängt LaTeX im PDF `.pdf` an, der Link geht dann ins Leere; dafür die Adresse auf GitHub nehmen.
- Fehlt ein Zeichen in der Schrift, eine `\newunicodechar`-Zeile im Glyphen-Fallback-Block des Styles ergänzen (§2).

## Kopfzeile jeder Notiz

Direkt unter der H1 steht eine kurze Zeile, nur dort und nur einmal. So beginnt eine Notiz:

```markdown
---
titel: "Titel der Notiz"
tags: [schlagwort-1, schlagwort-2]
---

# Titel der Notiz

**KI:** Claude Opus 5.5, von Jan Unger gepromptet und korrigiert · **Version:** 2026-12-07
```

- KI: nur das zuletzt beteiligte Modell, kein „überarbeitet von“. Der Zusatz „von Jan Unger gepromptet und korrigiert“ steht nur, wenn er zutrifft. Version: Datum der letzten KI-Arbeit als JJJJ-MM-TT.
- Kein `datum:`/`erstellt:` im YAML-Kopf, die Version ist das Datum; sonst steht im Titelblock ein zweites Datum. Im PDF setzt `kisymbol.lua` die Zeile mit KI-Symbol in den Titelblock (BUILD-HINWEISE §18). Ältere Notizen mit `**KI-Nutzung:**` setzt der Build genauso.
- Was die KI ohne Quelle ergänzt, trägt im Text die Marke `[KI-Ergänzung]` direkt an der Aussage, in Tabellen am Spaltenkopf oder in der Zelle. So bleibt sichtbar, was aus einer Quelle stammt und was von der KI. Gesichertes Grundwissen braucht weder Quelle noch Marke. Eine Legende in der Kopfzeile entfällt, die Marke erklärt sich selbst.

## Quellenregel

Die sechs Grundsätze stehen in `latex/SCHREIB-HINWEISE.md`. Für die Notiz heißt das:

Zitiert wird im Autor-Jahr-System (Harvard), wie in den Naturwissenschaften üblich:

- Im Text stehen Verfasser, Jahr und Stelle in Klammern, z. B. „(Kaiser & Guddat 2014, S. 24)“, oder im Satz „Kaiser und Guddat (2014) …“. Ab drei Verfassern „(Erster et al. 2020, S. 3)“. Gleicher Verfasser im gleichen Jahr: 2026a, 2026b. Ohne Datum: „o. J.“.
- Die volle Angabe steht einmal am Ende unter „Literaturverzeichnis“ oder „Quellen“ (H1, damit `loesungen.lua` den Anhang davor setzt). Ein Absatz je Eintrag, alphabetisch nach Verfasser, keine Tabelle und keine Aufzählungszeichen; Muster in `docs/testnotiz.md`.
- Bücher: Angaben aus dem Eintrag in `latex/literatur.bib`. Eine Fundstelle der Fachbuch-Bibliothek („mitschke, Kap. 03, S. 45“) wird zu Verfasser, Jahr und Buchseite. Die Kurznamen bleiben nur Schlüssel zum Nachschlagen und erscheinen nicht in der Notiz.
- Angegeben wird nur, was gelesen wurde, und in der gelesenen Fassung. Liegt von einer Norm nur der Katalogeintrag vor, steht das in der Angabe.
- Web-Adressen als beschriftete Links, jede nur einmal: `linkfussnoten.lua` macht aus jedem Link eine eigene Fußnote. Im Verzeichnis daher „Online unter [docs.python.org](https://…)“. Anhängsel wie `?utm_source=…` entfernen; gibt es einen DOI, steht der DOI in der Angabe.

| Quellenart | Im Text | Eintrag im Verzeichnis |
|:--|:--|:--|
| Fachbuch | (Kaiser & Guddat 2014, S. 24) | Name, V.; Name, V. (Jahr): *Titel.* Auflage. Ort: Verlag. ISBN oder DOI. |
| Handbuch mit Kapitelautoren | (Kapitelautor Jahr, S. 45) | Kapitelautor, V. (Jahr): Kapiteltitel. In: Name, V. (Hrsg.): *Titel.* Auflage. Ort: Verlag, S. von–bis. ISBN oder DOI. |
| Norm | (DIN 72552-2:2014-07, Abschn. 3) | Nummer mit Ausgabe: *Titel.* Liegt nur der Katalogeintrag vor, steht das dabei. Im Verzeichnis nach der Nummer einsortiert. |
| Datenblatt | (Texas Instruments 2024, Abschn. 3) | Hersteller (Jahr): *Titel.* Dokumentnummer mit Revision, Datum. |
| Herstellerunterlage, Stromlaufplan | (Hersteller Jahr, Blatt 3, Strompfad 12) | Hersteller (Jahr): Art der Unterlage, Fahrzeug, Nummer. Ausgabe. |
| Webseite | (Python Software Foundation 2026, Abschn. print) | Verfasser oder Organisation (Jahr): *Titel.* Fassung. Online unter [Host](https://…). Abgerufen am Datum. |
| Eigene Messung | (Unger o. J., Messreihe 1) | Name, V. (Jahr): *Thema.* Eigene Messung. Messgröße, Messgerät, Datum. |
| Messung oder Probe der KI | (Claude 2026, Messreihe 1) | Claude (Jahr): *Thema.* Messung der KI Claude <Modell> (Anthropic). Messgröße, Messgerät, Datum. |

Ein Beispielverzeichnis mit allen Quellenarten steht in `docs/leitfaeden/Quellen-angeben-Kfz-Robotik.md`.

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
| `cidmap.py` | Schrift-Eintrag in den Grafik-PDFs ergänzen, den PDF/A und PDF/UA verlangen (braucht `qpdf`) |
| `*.lua` | pandoc-Filter für Callouts, Tabellen, Links, Code, Lösungen, SVG-Grafiken, KI-Zeile (`kisymbol.lua`) und Satz-Feinheiten (`feinsatz.lua`) |
| `amr-code.theme` | Farben der Code-Hervorhebung |

Werkzeuge zum Prüfen, nicht im Build:

| Datei | Zweck |
|:--|:--|
| `latex/pruefen.py` | PDF/UA-2, PDF/A-4f, Alternativtexte, Metadaten, Überschriften, Inhaltsverzeichnis und eingebettete Schriften prüfen; Aufruf über `make pruefen` |
| `latex/linkziele.py` | interne Links eines PDF prüfen: `qpdf --json=2 --json-key=qpdf docs/<ordner>/<notiz>.pdf \| python3 latex/linkziele.py` |
| `latex/wortzaehlung.py` | Begriffe zählen; liest nur `*.md` im Root, die Begriffsliste gilt der Kfz-Klimaanlage und ist anzupassen |

## Neues Projekt aus diesem Ordner

1. Den Ordner ohne `.git/` und ohne erzeugte PDFs kopieren, z. B. nach `kfz-klima`.
2. Im neuen Ordner `git init` ausführen.
3. Logo, QR-Code und Autor austauschen (siehe unten).
4. Rechte anpassen: In `LICENSE-MIT` bleibt die Copyright-Zeile von Jan Unger für den übernommenen Code stehen, die eigene kommt dazu. `LIZENZ.md`, `DRITTLIZENZEN.md` und `docs/nutzungsrechte.md` auf das neue Projekt umschreiben.
5. `make docs/testnotiz.pdf` bauen und das PDF ansehen.

## Logo und QR-Code

Seite 1 trägt links vor dem Titel das Logo und unten rechts den QR-Code. Beide gehören zu Jan Unger; bei einem anderen Projekt austauschen:

| Datei oder Makro | Inhalt |
|:--|:--|
| `latex/logo-jan-rund-klein.pdf` | Logo-Kleinform als Vektor-PDF, erzeugt in `design/logo_github` |
| `latex/qr-github-unger-robotics.pdf` | QR-Code mit Ruhezone, Quelle `qr-github-unger-robotics.svg` |
| `\AmrBrandURL` in `latex/amr-notes-style.tex` | Linkziel des QR-Codes, steht auch in seinem Alternativtext |
| `AUTOR` im `Makefile` | Autor in den PDF-Metadaten, wenn die Notiz kein `autor` hat |

Am einfachsten die Dateien unter gleichem Namen ersetzen. Neue Dateinamen stehen in den `\includegraphics`-Zeilen des Styles. Die Module des QR-Codes beginnen 7,7 mm vom Papierrand; näher am Rand schneiden Drucker sie ab (§15).

## Abgleich mit anderen Projekten

Die Werkzeuge in `latex/` (Lua-Filter, Python-Helfer, Style, Code-Theme, Schriften, Logo und QR-Code) sind gleich mit dem Repository [logo](https://github.com/unger-robotics/logo), abgeglichen am 01.01.2027.

Jede Änderung an Werkzeugen, Build oder Schreibregeln muss auch in `logo` erfolgen: zuerst hier an `docs/testnotiz.md` prüfen (`make -B docs/testnotiz.pdf`, PDF ansehen), dann dort übernehmen und das Datum des Abgleichs in beiden Repositorys nachtragen. `BUILD-HINWEISE.md`, `SCHREIB-HINWEISE.md`, `literatur.bib`, `latex/Makefile` und das Root-`Makefile` dürfen je Projekt abweichen; dort die Änderung sinngemäß übernehmen.

## Lizenz

Code (Makefile, Lua-Filter, Python-Helfer, Style, Skripte) steht unter [MIT](LICENSE-MIT), Notizen und Grafiken stehen unter [CC BY 4.0](LICENSE-CC-BY-4.0). Logo und QR-Code sind ausgenommen, die Schriften in `latex/fonts/` haben eigene Lizenzen, die Texte liegen daneben.

[Geltungsbereiche und Ausnahmen](LIZENZ.md) · [Nutzungsrechte](docs/nutzungsrechte.md) · [Drittlizenzen und KI-Mitwirkung](DRITTLIZENZEN.md)
