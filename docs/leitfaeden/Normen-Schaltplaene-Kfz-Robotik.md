---
titel: "Normen für Schaltpläne und Platinen in Kfz und Robotik"
untertitel: "Schaltplan mit SVG und PDF, Platine mit KiCad, Normenstand"
typ: uebersicht
stand: 2026-11-26
status: entwurf
tags: [normen, schaltplan, platine, kicad, svg, kfz, robotik, can]
verwandt: ["[[Quellen-angeben-Kfz-Robotik]]"]
---

# Normen für Schaltpläne und Platinen in Kfz und Robotik

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

Der Ausgabestand jeder Norm stammt aus den Katalogen von DIN Media, DIN, ISO, VDE Verlag und GlobalSpec vom 26. November 2026, bei IEC 81346-2 vom 1. Januar 2027. Die Normtexte selbst sind kostenpflichtig und wurden nicht gelesen. Gelesen sind das Inhaltsverzeichnis von DIN EN 61082-1 und Teile der Handbücher zu KiCad 10.0.

## Schaltplan nach Norm mit SVG und PDF

DIN EN 61082-1 regelt, wie ein Schaltplan als Dokument aussieht. Die Abschnittsnummern stammen aus ihrem Inhaltsverzeichnis (DIN EN 61082-1:2015-10, Inhaltsverzeichnis). Was ein Abschnitt im Einzelnen verlangt, ist nicht gelesen.

### Planarten

Die Norm führt diese Planarten:

| Planart | Abschnitt | Zweck [KI-Ergänzung] |
|:----------------------|:----------|:----------------------------------------------|
| Übersichtsschaltplan | 7.2 | zeigt die Baugruppen und ihre Verbindungen auf einem Blatt |
| Funktionsschaltplan | 7.3 | zeigt die Wirkungsweise ohne Pinlage |
| Stromlaufplan | 7.4 | zeigt jede Verbindung mit Bauteil und Anschluss; in KiCad ist das der Schaltplan der Platine |
| Verbindungsschaltplan | 7.5 | zeigt Kabel, Leitungen und Adern zwischen den Baugruppen |
| Anordnungsplan | 8.3 | zeigt die Lage der Bauteile; in KiCad ist das der Bestückungsdruck |

### Regeln für das Blatt

Die mittlere Spalte nennt Norm und Abschnitt, die rechte eine mögliche Umsetzung:

| Thema | Norm und Abschnitt | Umsetzung im SVG [KI-Ergänzung] |
|:---------------|:-----------------------|:------------------------------------|
| Blattformat | DIN EN ISO 5457; DIN EN 61082-1, 5.4 | A4 quer oder A3 quer; viewBox in Millimetern, bei A4 quer also `0 0 297 210` |
| Seitenaufteilung und Schriftfeld | DIN EN 61082-1, 5.7 und Anhang B; DIN EN ISO 7200 | Inhaltsfeld und unten ein Identifikationsfeld mit Titel, Planart, Blatt, Datum, Stand und Ersteller; dort einmal die Normzeile |
| Schrift | DIN EN 61082-1, 5.1, 5.2 und 5.11 | Schrifthöhe mindestens \qty{2,5}{\milli\metre}; Text von unten oder von rechts lesbar |
| Linien | DIN EN 61082-1, 5.10 | zwei Breiten: \qty{0,25}{\milli\metre} für Verbindungen, \qty{0,5}{\milli\metre} zum Hervorheben |
| Schaltzeichen | IEC 60617; DIN EN 61082-1, 5.12 und Anhang A | ein Symbolsatz im Generator, alle im Raster von \qty{2,5}{\milli\metre}; für ein fehlendes Symbol gilt Anhang A |
| Fluss und Verbindungslinien | DIN EN 61082-1, 7.1.1 und 7.1.3 | Energie und Signal laufen von links nach rechts und von oben nach unten; Linien nur waagerecht und senkrecht, Abzweig mit Punkt |
| Kennzeichen | DIN EN 61082-1, 5.20 bis 5.22; DIN EN IEC 81346-2; DIN 72552 | Referenzkennzeichen am Symbol mit Bindestrich (-R201), Klemmen 30, 15 und 31 am Anschluss, Signalnamen wie in KiCad |
| Farben | DIN EN 61082-1, 5.3 und 5.15; DIN EN IEC 60757; DIN 72551-7 | Farbe trägt nie allein eine Aussage; Aderfarbe als Kurzzeichen an der Leitung |

### Vom SVG zum PDF

Geprüft am 26.11.2026 mit rsvg-convert 2.58.0 an einem Blatt mit `viewBox="0 0 297 210"` (Claude 2026):

- Ohne Größenangabe gilt eine Einheit als $0{,}75\,\mathrm{pt}$. Das PDF misst dann $222{,}75 \times 157{,}5\,\mathrm{pt}$ und ist nicht maßhaltig.
- Mit `-w 297mm -h 210mm` entsteht A4 quer. Eine Einheit der viewBox ist dann \qty{1}{\milli\metre} auf dem Papier, eine Schrift mit `font-size="2.5"` also \qty{2,5}{\milli\metre} hoch.
- Dieselbe Wirkung haben `width="297mm"` und `height="210mm"` im SVG. Für Grafiken in Notizen verlangt die Build-Kette aber ein SVG nur mit viewBox, deshalb gehört die Größe in den Aufruf.
- Die Schrift wird eingebettet. Sie muss auf dem bauenden Rechner liegen, sonst wird sie ersetzt und die Textbreiten ändern sich [KI-Ergänzung].

Befehle für ein maßhaltiges Blatt:

```bash
rsvg-convert -f pdf -w 297mm -h 210mm -o plan.pdf plan.svg
pdfinfo plan.pdf | grep "Page size"   # 841.89 x 595.276 pts (A4)
pdffonts plan.pdf                      # Spalte emb überall „yes“
```

## Platine nach Norm mit KiCad

### Regelwerke und Schritte

IPC-Dokumente sind Regelwerke eines Branchenverbands, keine DIN- oder ISO-Normen [KI-Ergänzung]. Für den Entwurf zählen diese:

| Regelwerk | Inhalt | Stand |
|:-----------------|:----------------------------------|:------------------|
| IPC-2221 | Grundregeln für den Entwurf von Leiterplatten | Revision C von 2023-12 |
| IPC-2222 | Zusatz für starre Leiterplatten; Typ 2 ist die zweilagige Platine | Ausgabe 2020-10 |
| IPC-2152 | Strombelastbarkeit von Leiterbahnen | Ausgabe 2009 |
| DIN EN IEC 61188-6-1 | Anschlussflächen, allgemeine Anforderungen | Ausgabe 2022-08 |
| DIN EN IEC 61188-6-3 | Anschlussflächen für Bauteile der Steckmontage | Ausgabe 2026-07 |

So greifen die Regeln in KiCad 10:

| Schritt | Regel | In KiCad |
|:---------------|:-----------------|:------------------------------------------|
| Schaltzeichen | IEC 60617 | Symbole der KiCad-Bibliothek im Raster 50 mil (KiCad o. J.f); beim Widerstand die rechteckige Form [KI-Ergänzung] |
| Bezeichner | DIN EN IEC 81346-2 | Feld „Reference“ des Symbols auf den Normbuchstaben setzen, danach nummerieren |
| Blatt und Schriftfeld | DIN EN ISO 5457, DIN EN ISO 7200 | eigener Zeichnungsrahmen als Datei `.kicad_wks` (KiCad o. J.b) |
| Prüfung des Schaltplans | – | ERC findet falsche und fehlende Verbindungen (KiCad o. J.f) |
| Entwurfsregeln | IPC-2221, Grenzen des Fertigers | Mindestwerte in Board Setup gelten absolut; Netzklassen geben je Netz den Abstand vor, ihre Bahnbreite und ihr Via sind Vorgabewerte, die der DRC nicht prüft (KiCad o. J.d) |
| Bahnbreite | IPC-2221 | Rechner „Track Width“ (KiCad o. J.a) |
| Prüfung der Platine | – | DRC findet Abstands- und Breitenfehler und fehlende Verbindungen (KiCad o. J.d) |
| Fertigungsdaten | – | Gerber und Bohrdateien; KiCad schreibt auch IPC-2581 und ODB++ (KiCad o. J.d) |

Den Schaltplan selbst gibt KiCad als PDF oder SVG aus (KiCad o. J.f).

### Bezeichner und Relaisklemmen

KiCad gibt die Buchstaben seiner Bibliothek vor (KiCad o. J.c, Regel S6.1). Hier weichen sie von DIN EN IEC 81346-2 ab:

| Bauteil | KiCad | Norm [KI-Ergänzung] | Klasse [KI-Ergänzung] |
|:-----------------------|:-------|:----------------|:----------------------------|
| Diode | D | R | Begrenzen |
| Leuchtdiode als Anzeige | D | P | Information anzeigen |
| Akku | BT | G | Energie bereitstellen |
| Baustein, Modul | U | K oder T | Signale verarbeiten oder Energie umformen |
| Signaltransistor | Q | K | Signale verarbeiten |
| Taster, Schalter | SW | S | Handbetätigung in Signal wandeln |
| Stecker, Steckbrücke, Prüfpunkt | J, JP, TP | X | Verbinden |
| Befestigungsloch | H | U | Halten, befestigen |

Gleich bleiben R, C, F und Q für den Leistungstransistor [KI-Ergänzung]. Maßgeblich ist die Liste Zuordnung_81346.md im Projekt CAN-Lernprüfstand.

**Nummerieren:** Der Dialog „Annotate“ kennt die erste freie Nummer, die Blattnummer mal 100 oder mal 1000 und dazu eine Startzahl (KiCad o. J.e). Mit der Startzahl 200 beginnt die Aktorplatine bei R201 [KI-Ergänzung]. In KiCad steht der Bezeichner ohne Bindestrich, im Plan mit.

**Relaisklemmen:** Die Relaissymbole der KiCad-Bibliothek tragen A1 und A2 an der Spule und zweistellige Kontaktnummern nach EN 50005 (KiCad o. J.c, Regel G3.1). Ein Kfz-Relais mit Klemmen nach DIN 72552 braucht deshalb ein eigenes Symbol oder geänderte Pinnummern [KI-Ergänzung].

### Fertigergrenzen und Bahnbreite

JLCPCB nennt für starre Platinen diese Grenzen (JLCPCB o. J.):

| Merkmal | Grenze |
|:---------------------------------------------|:-------------------------------------|
| Bahnbreite und Abstand, Kupfer \qty{35}{\micro\metre} | \qty{0,10}{\milli\metre} |
| Bahnbreite und Abstand, zwei Lagen, Kupfer \qty{70}{\micro\metre} | \qty{0,16}{\milli\metre} |
| Via bei zwei Lagen | Bohrung ab \qty{0,15}{\milli\metre}, bevorzugt ab \qty{0,2}{\milli\metre}; Durchmesser ab \qty{0,25}{\milli\metre} |
| Restring an durchkontaktierter Bohrung | mindestens \qty{0,18}{\milli\metre}, empfohlen \qty{0,25}{\milli\metre}; bei Kupfer \qty{70}{\micro\metre} mindestens \qty{0,254}{\milli\metre} |
| Abstand von durchkontaktierter Bohrung zur Bahn | mindestens \qty{0,28}{\milli\metre}, empfohlen \qty{0,35}{\milli\metre} |
| Bestückungsdruck | Linie ab \qty{0,15}{\milli\metre}, Schrifthöhe ab \qty{1,0}{\milli\metre} |
| Kupfer außen bei zwei Lagen | \qty{35}{\micro\metre} (1 oz) und \qty{70}{\micro\metre} (2 oz), dazu dickere Stufen bis 4,5 oz |

Die Grenzen sind kein Entwurfsziel: Für handgelötete Steckbauteile bleiben die Werte in KiCad deutlich darüber [KI-Ergänzung].

Der Rechner „Track Width“ nutzt die Formeln der IPC-2221 (KiCad o. J.a). Die Konstanten der Näherung für Außenlagen stehen im Rechner von DigiKey (DigiKey o. J.). Mit dem Strom $I$ in \unit{\ampere}, der Erwärmung $\Delta T$ in \unit{\kelvin} und dem Querschnitt $A$ in Quadrat-mil lautet sie, in dieser Form [KI-Ergänzung]:

$$
I = 0{,}048 \cdot \Delta T^{0{,}44} \cdot A^{0{,}725}
$$

Beispielrechnung, keine Auslegung:

| Strom | \qty{35}{\micro\metre}, \qty{10}{\kelvin} | \qty{35}{\micro\metre}, \qty{20}{\kelvin} | \qty{70}{\micro\metre}, \qty{10}{\kelvin} | \qty{70}{\micro\metre}, \qty{20}{\kelvin} |
|:------|------:|------:|------:|------:|
| \qty{1}{\ampere} | 0,30 | 0,20 | 0,15 | 0,10 |
| \qty{3}{\ampere} | 1,37 | 0,90 | 0,68 | 0,45 |
| \qty{8}{\ampere} | 5,29 | 3,47 | 2,64 | 1,74 |
| \qty{10}{\ampere} | 7,19 | 4,72 | 3,60 | 2,36 |

: Mindestbreite der Leiterbahn in mm auf der Außenlage, je Kupferdicke und Erwärmung

Für \qty{8}{\ampere} braucht eine Bahn auf \qty{35}{\micro\metre} Kupfer bei \qty{10}{\kelvin} Erwärmung also gut \qty{5}{\milli\metre}. Doppelt so dickes Kupfer halbiert die Breite. IPC-2152 hat 2009 die Diagramme der IPC-2221 abgelöst, die auf über 50 Jahre alten Daten beruhten (Circuit World 2010).

## Normenstand

### Dokumente und Kennzeichen

Diese Normen gelten für jeden Schaltplan:

| Norm | Inhalt | Stand |
|------------------|--------------------------|----------------------------|
| DIN EN 61082-1 (VDE 0040-1) | Regeln für Dokumente der Elektrotechnik, darunter die Schaltpläne | Ausgabe 2015-10 mit Berichtigung 1 von 2016-10 |
| DIN EN 60617 | Schaltzeichen für Schaltpläne | Teil 2 in der Ausgabe 1997-08, bei DIN weiter als aktuell geführt |
| IEC 60617-DB | dieselben Schaltzeichen als gepflegte Datenbank der IEC | aktuell; empfohlen anstelle der ersatzlos zurückgezogenen europäischen Teile EN 60617-2 bis -11 |
| DIN EN IEC 81346-1 | Regeln für den Aufbau eindeutiger Referenzkennzeichen | Ausgabe 2024-07, löste die Ausgabe 2010-05 ab |
| DIN EN IEC 81346-2 | Kennbuchstaben für Bauteile | Ausgabe 2020-10, löste die Ausgabe 2010-05 ab; international seit Dezember 2026 durch die 3. Ausgabe IEC 81346-2:2026 ersetzt |
| DIN EN ISO 5457 | Blattformate und Zeichnungsvordrucke; A4 ist quer und hoch zulässig | Ausgabe 2017-10 |
| DIN EN ISO 7200 | Datenfelder im Schriftfeld | Ausgabe 2004-05; ISO 7200 zuletzt 2025 bestätigt |
| DIN EN IEC 60757 (VDE 0197-757) | Kennbuchstaben für Farben | Ausgabe 2023-10 |

Diese Normen stammen aus der Industrie. DIN EN IEC 81346-2 nennt im Titel „Industrielle Systeme, Anlagen und Ausrüstungen und Industrieprodukte“. Im Fahrzeug lassen sie sich anwenden, vorgeschrieben sind sie dort nicht.

### Kfz

Diese Normen kommen im Fahrzeug dazu:

| Norm | Inhalt | Stand |
|------------------|--------------------------|----------------------------|
| DIN 72552 | Klemmenbezeichnungen im Fahrzeug, etwa 15, 30, 31 und 50 | Teil 2 (Bedeutungen) in der Ausgabe 2014-07; Teil 1 (Grundsätze) und Teil 3 (Anwendungsbeispiele) von 1971-03, Teil 4 (Übersicht) von 2014-06 |
| DIN 72551-7 | Farben und Farbkennzeichnung der Adern von Niederspannungsleitungen | Ausgabe 2014-12 |
| ISO 2575 | Symbole für Bedienteile, Anzeigen und Kontrollleuchten | 9. Ausgabe von 2021 mit Änderung 1 von 2024 |
| ISO 19642 | Kfz-Leitungen: Begriffe, Prüfverfahren, Maße und Anforderungen | Nachfolger der zurückgezogenen ISO 6722 und der ISO 14572; Teile 1 und 2 in der Ausgabe 2023 |
| ISO 11898-1 | CAN: Sicherungsschicht und physikalische Codierung | 3. Ausgabe von 2024 |
| ISO 11898-2 | CAN: Busankopplung für High-Speed-CAN | 4. Ausgabe von 2026, löste die Ausgabe 2024 ab |
| ISO 26262 | Funktionale Sicherheit im Fahrzeug | Ausgabe 2018; die 3. Ausgabe liegt als Entwurf vor |
| DIN ISO 8855 | Fahrzeug-Koordinatensystem und Begriffe der Fahrdynamik | Ausgabe 2013-11, ersetzte DIN 70000 |

**Klemmen an Relais:** Kfz-Relais tragen Klemmen nach DIN 72552. Am Schließer-Relais sind das 85 und 86 für die Spule sowie 30 und 87 für den Lastkontakt [KI-Ergänzung].

Die Industrienorm EN 50005 mit Klemmen wie 11, 12, 14, A1 und A2 ist zurückgezogen. Das gilt für DIN EN 50005 in der Ausgabe 1977-07 und auf europäischer Ebene seit November 2010. DIN Media empfiehlt an ihrer Stelle DIN EN 60947-1. Deren aktuelle Ausgabe ist DIN EN IEC 60947-1 (VDE 0660-100) von 2022-03.

**Kennbuchstaben der Hersteller:** Die Kennbuchstaben in VW-Stromlaufplänen sind ein eigenes Schema des Herstellers und keine DIN. Beispiele aus Unterlagen von Volkswagen:

| Buchstabe | Bedeutung | Beispiel |
|------------|------------------------|--------------------------------------|
| J | Steuergeräte und Relais | J220 Steuergerät für Motronic (Volkswagen 2006, Blatt 1/4), J226 Relais für Anlasssperre und Rückfahrlicht (Volkswagen 1996, Blatt 20/2) |
| G | Geber | G28 Geber für Motordrehzahl (Volkswagen 1996, Blatt 3/3) |
| N | Ventile, auch Zündspulen | N75 Magnetventil für Ladedruckbegrenzung (Volkswagen 2006, Blatt 19/6), N70 Zündspule 1 mit Leistungsendstufe (Volkswagen 2007, S. 29) |

### Robotik und Maschinen

Diese Normen gelten für Roboter und Maschinen:

| Norm | Inhalt | Stand |
|------------------|--------------------------|----------------------------|
| ISO 10218-1 | Sicherheit von Industrierobotern | 3. Ausgabe von 2025 |
| ISO 10218-2 | Sicherheit von Roboteranwendungen und Roboterzellen | 2. Ausgabe von 2025 |
| DIN EN 60204-1 (VDE 0113-1) | Elektrische Ausrüstung von Maschinen, darunter Leiterfarben, Not-Halt und Kennzeichnung [KI-Ergänzung] | Ausgabe 2026-06, löste die Ausgabe 2019-06 ab |
| DIN EN ISO 13849-1 | Sicherheitsbezogene Teile von Steuerungen (Performance Level) | Ausgabe 2023-12, löste die Ausgabe 2016-06 ab |
| ISO 8373 | Begriffe der Robotik | 3. Ausgabe von 2021; eine Neufassung liegt als Entwurf vor |
| ISO 9787 | Koordinatensysteme und Bewegungsbezeichnungen von Robotern | 3. Ausgabe von 2013, 2025 bestätigt |
| ISO 1219 | Schaltzeichen und Schaltpläne der Fluidtechnik | Teil 1 von 2012 mit Änderung von 2016; Teil 2 von 2012, deutsch als DIN ISO 1219-2 von 2019-01; Teil 3 von 2016 |

ISO 10218 enthält seit der Ausgabe 2025 Anforderungen zur Cybersicherheit. ISO 9787 legt rechtshändige Koordinatensysteme fest, darunter das Welt-, das Basis- und das Flanschkoordinatensystem.

**ROS-Konvention REP 103:** REP 103 ist keine Norm, in der Praxis aber verbreitet. Das Dokument hat den Status „aktiv“ und gilt als Information. Es legt fest:

- Einheiten nach dem SI, Winkel in Radiant
- rechtshändige Koordinatensysteme
- bezogen auf den Körper zeigt x nach vorn, y nach links und z nach oben

## Anwendung in den Projekten

**CAN-Lernprüfstand**

- Schaltpläne als SVG: DIN EN 61082-1 für Planart und Blatt, DIN EN 60617 für die Schaltzeichen, DIN EN IEC 81346-2 für die Kennbuchstaben, DIN 72552 für die Klemmen
- CAN-Bus: ISO 11898, genauer die Teile 1 und 2
- Platinen in KiCad: Bezeichner nach DIN EN IEC 81346-2, Bahnbreite nach dem Rechner „Track Width“, Grenzen von JLCPCB als Mindestwerte

**RC-Servo-Roboterarm**

- DIN EN 60617 für die Elektrik
- ISO 9787 für die Koordinaten
- ISO 1219 nur, falls Pneumatik dazukommt
- REP 103, falls der Arm mit ROS läuft

# Quellen

Circuit World (2010): Meldung zum Erscheinen der IPC-2152. *Circuit World* 36, Heft 1. Online unter [emerald.com](https://emerald.com/insight/content/doi/10.1108/cw.2010.21736aab.003/full/html). Abgerufen am 26.11.2026.

Claude (2026): *Maßhaltiges PDF aus SVG.* Probe der KI Claude Fable 5.2 (Anthropic) mit rsvg-convert 2.58.0 an einem Blatt mit 297 mal 210 Einheiten, Seitengröße mit pdfinfo gelesen, 26.11.2026.

DigiKey (o. J.): *PCB Trace Width Calculator.* Gelesen sind die Konstanten, die Gleichung selbst steht dort als Bild. Online unter [digikey.com](https://www.digikey.com/zh/resources/conversion-calculators/conversion-calculator-pcb-trace-width). Abgerufen am 26.11.2026.

DIN EN 61082-1 (VDE 0040-1):2015-10: *Dokumente der Elektrotechnik – Teil 1: Regeln.* Gelesen ist nur das Inhaltsverzeichnis in der Vorschau des VDE Verlags vom 26.11.2026, sie ist am 01.01.2027 nicht mehr abrufbar. Produktseite online unter [vde-verlag.de](https://www.vde-verlag.de/standards/0090056/din-en-61082-1-vde-0040-1-2015-10.html).

JLCPCB (o. J.): *Rigid PCB Capabilities.* Online unter [jlcpcb.com](https://jlcpcb.com/capabilities/pcb-capabilities). Abgerufen am 26.11.2026.

KiCad (o. J.a): *Calculator Tools.* Handbuch zu KiCad 10.0, Stand KiCad 10.0.8. Online unter [docs.kicad.org](https://docs.kicad.org/10.0/en/pcb_calculator/pcb_calculator.pdf). Abgerufen am 26.11.2026.

KiCad (o. J.b): *Drawing Sheet Editor.* Handbuch zu KiCad 10.0. Online unter [docs.kicad.org](https://docs.kicad.org/10.0/en/pl_editor/pl_editor.html). Abgerufen am 01.01.2027.

KiCad (o. J.c): *KiCad Library Convention.* Version 3.0.67. Gelesen sind Regel S6.1 zu den Bezeichnern, online unter [klc.kicad.org](https://klc.kicad.org/symbol/s6/s6.1.html), und Regel G3.1 zu den Relais, online unter [klc.kicad.org](https://klc.kicad.org/general/g3/g3.1.html). Abgerufen am 26.11.2026.

KiCad (o. J.d): *PCB Editor.* Handbuch zu KiCad 10.0. Gelesen ist der Anfang bis zu den Netzklassen. Online unter [docs.kicad.org](https://docs.kicad.org/10.0/en/pcbnew/pcbnew.html). Abgerufen am 26.11.2026.

KiCad (o. J.e): *Quelltext zu den Optionen der Nummerierung.* Online unter [docs.kicad.org](https://docs.kicad.org/doxygen/panel__eeschema__annotation__options_8cpp_source.html). Abgerufen am 26.11.2026.

KiCad (o. J.f): *Schematic Editor.* Handbuch zu KiCad 10.0. Gelesen ist der Anfang bis zu den Symbolen. Online unter [docs.kicad.org](https://docs.kicad.org/10.0/en/eeschema/eeschema.html). Abgerufen am 26.11.2026.

Volkswagen (1996): Stromlaufpläne, Golf/Vento, Nr. 3, Dieselmotor 1,9 l mit 47 kW, Blatt 3/3, Ausgabe 04.1996, und Nr. 20, Automatisches Getriebe, Blatt 20/2, Ausgabe 03.1996.

Volkswagen (2006): Stromlaufpläne, Golf/Vento, Nr. 1, Grundausstattung, Blatt 1/4, und Nr. 19, Turbodieselmotor 1,9 l mit 81 kW, Blatt 19/6. Ausgabe 08.2006.

Volkswagen (2007): *Der 1,4l-90kW-TSI-Motor mit Turboaufladung.* Selbststudienprogramm 405, Nr. 000.2812.05.00, Technischer Stand 09.2007.

Katalogeinträge zum Ausgabestand, abgerufen am 26.11.2026:

**Dokumente und Kennzeichen**

- [DIN EN 61082-1 bei DIN](https://www.din.de/en/wdc-beuth:din21:235350315)
- [DIN EN 60617-2 bei DIN](https://www.din.de/en/standard/din-en-60617-2/3020113)
- [IEC 60617-DB bei DIN Media](https://www.dinmedia.de/en/standard/iec-60617-db/48038479)
- [DIN EN IEC 81346-1 bei DIN Media](https://www.dinmedia.de/de/norm/din-en-iec-81346-1/371543012)
- [DIN EN IEC 81346-2 bei DIN Media](https://www.dinmedia.de/en/standard/din-en-iec-81346-2/320735342)
- [IEC 81346-2:2026, Vorschau bei ANSI](https://webstore.ansi.org/preview-pages/IEC/preview_iec81346-2%7Bed3.0%7Den.pdf)
- [DIN EN ISO 5457 bei DIN Media](https://www.dinmedia.de/de/norm/din-en-iso-5457/278410251)
- [DIN EN ISO 7200 bei DIN](https://www.din.de/en/wdc-beuth:din21:69093619)
- [ISO 7200 bei ISO](https://www.iso.org/standard/35446.html)
- [DIN EN IEC 60757 bei DIN Media](https://www.dinmedia.de/de/norm/din-en-iec-60757/359627764)

**Leiterplatte**

- [IPC-2221C bei DIN Media](https://www.dinmedia.de/en/standard/ipc-2221c/377902590)
- [IPC-2222 bei GlobalSpec](https://standards.globalspec.com/std/14335634/ipc-2222)
- [IPC-2152 bei DIN Media](https://dinmedia.de/en/standard/ipc-2152/139219877)
- [DIN EN IEC 61188-6-1 bei DIN](https://www.din.de/en/wdc-beuth:din21:354319995)
- [DIN EN IEC 61188-6-3 bei DIN](https://www.din.de/en/wdc-beuth:din21:401522817)

**Kfz**

- [DIN 72552-2 bei DIN Media](https://www.dinmedia.de/de/norm/din-72552-2/205509508)
- [DIN 72551-7 bei DIN Media](https://www.dinmedia.de/de/norm/din-72551-7/220988632)
- [ISO 2575 bei ISO](https://www.iso.org/standard/68409.html)
- [ISO 6722-1 bei ISO](https://www.iso.org/standard/50022.html)
- [ISO 19642-1 bei ISO](https://www.iso.org/standard/81326.html)
- [ISO 11898-1 bei ISO](https://www.iso.org/standard/86384.html)
- [ISO 11898-2 bei ISO](https://www.iso.org/standard/90697.html)
- [Entwurf ISO/DIS 26262-2 bei ISO](https://www.iso.org/contents/data/standard/09/00/90021.html)
- [DIN ISO 8855 bei DIN Media](https://www.dinmedia.de/de/norm/din-iso-8855/170878818)
- [DIN EN 50005 bei DIN Media](https://dinmedia.de/en/standard/din-en-50005/791098)
- [DIN EN IEC 60947-1 beim VDE Verlag](https://www.vde-verlag.de/standards/0600357/din-en-iec-60947-1-vde-0660-100-2022-03.html)

**Robotik und Maschinen**

- [ISO 10218-1 bei ISO](https://committee.iso.org/standard/73933.html)
- [ISO 10218-2 bei ISO](https://www.iso.org/standard/73934.html)
- [TÜV Rheinland zu ISO 10218 in der Ausgabe 2025](https://www.tuv.com/landingpage/de/robotics/main/standard-update-alert/)
- [DIN EN 60204-1 bei DIN Media](https://www.dinmedia.de/de/norm/din-en-60204-1/400530593)
- [DIN EN ISO 13849-1 bei DIN Media](https://www.dinmedia.de/de/norm/din-en-iso-13849-1/367893072)
- [ISO 8373 bei ISO](https://www.iso.org/standard/75539.html)
- [ISO 9787 bei ISO](https://www.iso.org/standard/59444.html)
- [ISO 1219-1 bei ISO](https://www.iso.org/standard/60184.html)
- [ISO 1219-2 bei ISO](https://www.iso.org/standard/51200.html)
- [DIN ISO 1219-2 bei DIN](https://www.din.de/en/wdc-beuth:din21:297840821)
- [REP 103 bei Open Robotics](https://reps.openrobotics.org/rep-0103/)
