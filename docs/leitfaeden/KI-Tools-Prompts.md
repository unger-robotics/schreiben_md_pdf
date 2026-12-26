---
title: "KI-Tools-Prompts"
datum: 2026-12-25
---

# KI-Tools-Prompts

## Werkzeuge

### ChatGPT

- Multimediale-Fachbibliothek-Vektordatenbank – lokal & VPS (erfasse die Abbildungen und Tabellen)
- Erklären
- Infografik in 16:9-SVG, skalierbar (viewBox mit preserveAspectRatio)
- Markdown-Datei mit YAML-Metadaten
- strukturierte Liste

- Sicherheitscheck VPS, Github

**Entwicklung:** Ideen schneller in funktionierende Software umsetzen

- von Roadmap zur iterativen Projektdurchführung
- **Idee präzise formulieren**: Anforderungsauftrag – Entwurf V0.1 - Noch keine Ausführungsfreigabe
- **Idee präzise formulieren**: was soll gebaut werden: das Problem, den Systemaufbau, die Prüfung der Annahmen.
- Problem: fehlerfreier Code

### Laborheft

- Robotik systematisch erarbeiten
- Laborheft.pdf und erstelle eine bearbeitbare LaTeX-Fassung mit TikZ-Grafiken.
- Erstelle eine aufbauende Versuchsreihe für den Roboterarm (GitHub-Repository), von der Drehmomentmessung bis zur kameragestützten Bewegungsplanung
- Rechenbeispiele und Auswertungstabellen in JupyterLab
- Infografiken im 16:9-Format als skalierbare, bearbeitbare SVG-Dateien (viewBox mit preserveAspectRatio)

### KiCad - Gerber - JLCPCB

Lochrasterplatine, Leiterplatte, GitHub-Repository

**KiCad-10-Projekt** einschließlich Bibliotheken

- Schaltpläne in KiCad, DIN A3, PDF und SVG
- gerouteten Leiterplattenlayouts 
- Leiterplattenlayouts mit Ober- und Unterseite
- Bemaßte Leiterplattenzeichnungen DIN A4 im Maßstab 1:1
- Stücklisten und Anschlussverzeichnisse
- Normenübersicht und verlinkte Datenblätter
- Prüfberichte und Hinweise zur Inbetriebnahme

| Norm                     | Umsetzung                                      |
|--------------------------|------------------------------------------------|
| DIN EN 61082-1           | Stromlauf- und Verbindungspläne                |
| IEC 60617                | Schaltzeichen                                  |
| DIN EN IEC 81346         | Betriebsmittelkennzeichnung                    |
| DIN EN 61666             | Anschlusskennzeichnung                         |
| DIN EN ISO 7200 und 5457 | Schriftfelder, Zeichnungsrahmen und Suchraster |
| DIN EN ISO 129-1         | Leiterplattenbemaßung                          |
| IPC-2221C und IPC-2222B  | Leiterplattenentwurf                           |
| ISO 11898-1 und -2       | CAN-Kommunikation und physikalischer Bus       |
| DIN 72552-2              | Kfz-Klemmenbezeichnungen                       |

technischen Prüfung, Elektrische Regelprüfung (ERC), Layoutregelprüfung (DRC), Unverbundene Pads, Abweichungen zum Schaltplan



Prüfe das Leiterplattenlayout auf Fertigbarkeit bei JLCPCB, insbesondere die Randabstände und Bohrungen, und erstelle mir die Gerber-ZIP einschließlich Bohrdateien.

JLCPCB: DFM-Prüfung (Design for Manufacturing) - technische Prüfung der Fertigbarkeit

Lade zip bitte direkt bei JLCDFM hoch, starte die Fertigbarkeitsprüfung und werte alle Fehler und Warnungen aus. Lade auch den PDF-Prüfbericht herunter. Nicht bestellen oder bezahlen.

### Konstruktion - FreeCAD, technische Zeichnung, FEM und 3D-Druck

Lernmethode

1. Physikalische Grundlagen verstehen.
2. Mathematischen Zusammenhang herleiten.
3. Beispielaufgabe von Hand berechnen.
4. Bauteil mit FreeCAD und KI konstruieren.
5. Verhalten mit Python oder MATLAB simulieren.
6. Bauteil fertigen.
7. Messversuch durchführen.
8. Theorie und Messung vergleichen.
9. Konstruktion verbessern.
10. Ergebnisse dokumentieren.


**Roboterarm** – FreeCAD, technische Zeichnungen und FEM

ZIP-Datei

- FreeCAD (.FCStd) – bearbeitbare parametrische 3D-Modelle
- TechDraw – technische Zeichnungen mit Bemaßung und Schriftfeld
- FEM – Volumennetze, Werkstoff, Einspannung, Belastung und Ergebnisse
- PDF – Zeichnungen im Maßstab 1:1 und Berechnungsbericht
- STEP – CAD-Austauschformat
- 3MF – Modelle für den 3D-Druck
- Python – vollständiger FEM-Berechnungscode
- README – Anleitung zur Bedienung und Neuberechnung


| Norm                  | Anwendungsbereich                               |
|-----------------------|-------------------------------------------------|
| DIN EN ISO/ASTM 52910 | Konstruktion für additive Fertigung             |
| DIN EN ISO 129-1      | Angabe von Maßen und Toleranzen                 |
| ISO 10303 – STEP      | Austausch technischer Produktdaten              |
| ISO/IEC 25422:2025    | 3MF-Dateiformat                                 |
| ISO/ASTM 52900        | Grundlagen und Begriffe der additiven Fertigung |

### Claude Code

**Fachbuch bearbeiten**:

- Erklären
- Kapitelweise, abschnittweise
- skalierbare 16:9-SVG-Grafik
- interaktive Seite
- Concept Map – zeigt, wie die Begriffe zusammenhängen. Auf den Pfeilen steht jeweils ein Verb
- Wirkkette – zeigt Schritt für Schritt, was nacheinander passiert, mit einer Zeile je Wirkweg.
- Mindmap nach Buzan – Überblick über den ganzen Abschnitt.
- HTML-Mockup (interaktiver Prototyp einer Webseite oder App),  Ziel: Dashboard 


## Lernweg – Buch

![Lernweg Buch](images/leitfaeden/lernweg-buch.svg){width=100%}

```text
/fachbuch-stichworte winner-handbuch 4.1 4.3
/fachbuch-exzerpt winner-handbuch 4.1 4.3
/fachbuch-stichworte winner-handbuch 02
/fachbuch-lernnotiz winner-handbuch 02
/fachbuch-exzerpt winner-handbuch 02
```

| Aufruf                                                 | Was es macht                                         |
|--------------------------------------------------------|------------------------------------------------------|
| `/fachbuch-orientierung <buch>`                        | Überblick, Lernblöcke und Lernplan fürs ganze Buch   |
| `/fachbuch-stichworte <buch> <kap>`                    | Begriffe und Begriffsnetz des Lernblocks             |
| `/fachbuch-erklaeren grundlage <buch> G<n>`            | erklärt eine Grundlage, die das Buch voraussetzt     |
| `/fachbuch-erklaeren <buch> <kap> <abschnitt>`         | erklärt ein Schlüsselthema mit Grafiken              |
| `/fachbuch-lernnotiz <buch> <kap>`                     | Arbeitsblatt zum Erarbeiten des Lernblocks           |
| `/fachbuch-exzerpt <buch> <kap>`                       | Merkzettel mit Selbsttest                            |
| `/fachbuch-lernkarten <buch>`                          | Karten zum Abrufen fürs ganze Buch                   |
| `/fachbuch-lernwerkstatt <buch>`                       | fünf Stationen: rechnen, zeichnen, erklären          |
| `/fachbuch-laborbericht <projekt> <versuch>`           | Messprotokoll, nach der Messung der Bericht          |
| `/fachbuch-vortrag <projekt> [<minuten>]`              | Folienplan und Sprechnotizen zum Projekt             |
| `/fachbuch-referat <buch> <kap> [<minuten>]`           | Text für 15 Minuten, für Zuhörende ohne Buch         |
| `/fachbuch-referat „Thema" <buch> <kap>, <buch> <kap>` | ein Thema über mehrere Kapitel oder Bücher           |
| `/fachbuch-lernpartner <modus> …`                      | prüft Vorwissen, klärt Hänger, fragt ab, rechnet mit |
| `/fachbuch frage <frage>`                              | Antwort im Chat mit Buchquelle                       |
| `/fachbuch formel <buch> <gleichung>`                  | Formel-Notiz mit Idee und Beispielrechnung           |

## Prompts

### Briefing-Anforderung

```text
Moin!, wie gehe ich das Projekt RC-Servo-Roboterarm am besten an, um den Prompt (3–6 Sätze) und die Anforderungen zu formulieren, damit ich beides an eine KI geben kann. Führ mich kurz durch.


Anforderungen für das gesamte projekt einmal festlegen.
Aufgabenstellung verlangt, dass massiv KI eingesetzt wird, aber wichtig für mich ist das ich verstehe was die KI macht!


Entwicklungsumgebung: VS Code mit PlatformIO und Arduino-Framework, XIAO ESP32S3 Plus, Netzteil: PeakTech 6225 A statt P 6222A 0–30 V und 0–5 A, Fluke 175, 
Oszilloskop Siglent SDS1104X-E


Übersichtsplan, Schaltpläne und Funktionspläne als SVG, baue die Pläne auf Normregeln


Best Practice nach Fachgebieten: Theoretische Informatik, Funktionale Programmierung, Datenbanken, Algorithmen und Datenstrukturen, C/C++, Python


erkläre verständlich ertel und visualisiere in svg,  beispiel siehe anhang
passt die Erklärung auf die aufgabenstellung, quelle: Loviscach, Jörn (o. J.): Projekt 2: RC-Servo-Roboterarm. Aufgabenstellung, Wintersemester 2026/27, 1 S. Bielefeld. Datei RC-Servo-Roboterarm.pdf, <https://j3l7h.de/lectures/2627ws/Projekt_2/RC-Servo-Roboterarm.pdf>. Abgerufen am 03.12.2026.


Interaktive Seite + inklusive Visualisierung
prüfe interaktiven seiten auf Fehler: Wertebereich, Querprüfung zwischen Feldern, Plausibilität, Kein NaN, kein leeres Ergebnis, keine JavaScript-Fehler über alle Felder


ABC-Liste (mit kurzer Begriffserklärung, mind. drei Worte, Sinnzusammenhang), KAWA (Birkenbihl) und Begriffsnetz als SVG
```

### wissenschaftlich arbeiten

```text
- Aussagen: Trenne Fakt (gemessen und bestätigt), Tatsachenbehauptung (noch zu prüfen) und Meinung. Trenne Befund und Interpretation.
- Quellen: Primärliteratur vor Sekundär- und Tertiärliteratur. Nenne nur, was du selbst gelesen hast, mit Abschnitt oder Seite und DOI oder gesäubertem Link. Wikipedia und Lehrbücher dienen zum Einstieg.
- Zitate: In eigenen Worten wiedergeben und trotzdem belegen. Wörtlich nur, wenn es auf den Wortlaut ankommt, dann kurz, in Anführungszeichen und mit Seite.
- Sprache: Präzise und mit Zahlen statt „häufig“ oder „deutlich“. Ein Begriff für eine Sache. Fachbegriffe beim ersten Auftreten definieren. Keine Werbesprache, keine Wertung ohne Beleg.
- Diagramme: Achsen als „Größe in Einheit“, Säulen ab null, keine 3D-Effekte und keine Dekoration. Datenreihen auch ohne Farbe unterscheidbar. Art der Fehlerbalken angeben.
- Denkfehler: Kein Cherry Picking, auch Gegenbelege nennen. Einen Zusammenhang nicht als Ursache ausgeben. Ein fehlender Befund beweist kein Fehlen.
- KI-Risiken: Nichts erfinden und Lücken benennen. Nicht aus Gefälligkeit zustimmen, sondern Schwächen nennen. Am Ende eine Zeile „KI-Nutzung“ (Werkzeug, Datum, Zweck) für meine Angabe.
```

### Orientieren

**Prompt:**

```text
Erkläre mir den Aufbau von [BUCH] anhand der angehängten Seiten: Vorwort, Inhaltsverzeichnis und, falls vorhanden, Einleitung. Welche übergeordnete Frage verfolgt das Buch? Formuliere für jeden Hauptteil eine Leitfrage und zeige, wie die Teile aufeinander aufbauen. Nenne zum Schluss eine Lesereihenfolge für mein Ziel: [ZIEL].
```

### Verstehen

**Prompt:**

```text
Erkläre mir [THEMA] anhand der angehängten Datei [BUCH] einfach, aber fachlich korrekt. Zeig den roten Faden und die Zusammenhänge: Was ist das Problem, was wirkt worauf, was folgt daraus? Mein Ziel: [ZIEL].
```

### Stichwortsammlung und Begriffsnetz

**Prompt:**

```text
Schreibe zu [QUELLE] anhand der angehängten Datei eine Stichwortsammlung der tragenden Begriffe. Erstelle daraus ein Begriffsnetz als 16:9-SVG, das zeigt, wie diese Begriffe zusammenhängen. Mein Ziel: [ZIEL].
```



## KI – Spickzettel

### Claude Code

**CLAUDE.md** Richtwert: `< 200` Zeilen, Ideal: `80–120` Zeilen

```bash
# Installation prüfen
claude doctor
# Start
claude
# Standardmodell
/model opus
/effort xhigh
# Projekt initialisieren
/init
# Plan erstellen
/plan
# Modus wechseln
# Shift+Tab: auto → manual → accept edits on → plan
# Remote Control
/remote-control
# Themenwechsel
/clear
# vor einer Pause
/compact
```

#### Mac wach halten

```bash
caffeinate -i
```

### Claude Diagnose

```bash
claude doctor
claude update
sysctl -n hw.optional.arm64
sysctl -n sysctl.proc_translated
sw_vers -productVersion
which -a claude
ls -l ~/.local/bin/claude
codesign --verify --verbose "$(readlink ~/.local/bin/claude)"
npm ls -g @anthropic-ai/claude-code 2>/dev/null | grep claude-code
brew list --cask 2>/dev/null | grep -i claude
print -l $path | grep -nE 'local/bin|nvm|homebrew'
grep -n 'githubcopilot' ~/.claude.json
gh --version
gh auth status
```


