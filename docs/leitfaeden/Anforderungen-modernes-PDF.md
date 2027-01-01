---
titel: "Anforderungen an ein modernes PDF"
untertitel: "Stand der Normen Ende 2026, Prüfung der Notizen, Auftrag für die Build-Kette"
typ: anforderung
stand: 2027-01-01
status: entwurf
tags: [pdf, barrierefreiheit, pdf-ua, pdf-a, latex, pandoc]
verwandt: ["[[Normen-Schaltplaene-Kfz-Robotik]]", "[[Quellen-angeben-Kfz-Robotik]]"]
---

# Anforderungen an ein modernes PDF

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

## Ergebnis

Ein modernes PDF ist Ende 2026 eine Datei nach PDF 2.0, die zugleich PDF/UA-2 (barrierefrei) und PDF/A-4 (archivfest) erfüllt. Sie sieht aus wie bisher, enthält aber zusätzlich eine lesbare Struktur: Überschriften, Listen, Tabellen, Formeln und Bilder sind als solche ausgezeichnet.

Alle 15 Notizen erfüllen PDF/UA-2 und PDF/A-4f, soweit veraPDF das prüfen kann, und behalten ihren AMR-Stil (Claude 2027, Messreihe 7). Das Tagging ist für jede Notiz eingeschaltet, `make pruefen` bricht bei einem Verstoß ab. Text erreicht einen Kontrast von 4,5:1. Die Vorlesereihenfolge ist technisch geprüft, angehört ist sie noch nicht (A8). Der Abgleich mit `roboterarm` steht aus (A10).

## Was dazugehört

Jede Norm deckt einen anderen Teil ab:

| Baustein | Norm | Was er leistet |
|:-----------------|:------------------|:------------------------------------------|
| Dateiformat | ISO 32000-2:2020 (PDF 2.0) | Grundlage von PDF/UA-2 und PDF/A-4 |
| Barrierefreiheit | ISO 14289-2:2024 (PDF/UA-2) | Struktur, Alternativtexte, Sprache, Lesereihenfolge |
| Archivierung | ISO 19005-4:2020 (PDF/A-4) | gleiche Darstellung auf Dauer, unabhängig vom Programm; eine Neuausgabe ist in Arbeit (Library of Congress 2025) |
| Inhaltliche Regeln | WCAG 2.2, Stufe AA | Kontrast, Titel, Überschriften, Linktexte |

PDF/A-4f ist die Variante von PDF/A-4, die eingebettete Dateien zulässt. Sie passt hier, weil LuaLaTeX zu jeder Formel eine MathML-Datei einbettet (Claude 2027, Messreihe 3).

Die europäische Norm für barrierefreie Informationstechnik verlangt von herunterladbaren Dokumenten die Erfolgskriterien der WCAG 2.2. PDF/UA-1 und PDF/UA-2 nennt sie in einer Anmerkung als technische Normen für barrierefreie PDFs, die beim Erfüllen helfen; eine Pflicht ist das nicht (EN 301 549 V4.1.1:2026-09, Abschn. 10.0).

## Prüfung der Notizen

### Ausgangslage

Geprüft ist `docs/testnotiz.pdf` vor der Umstellung, gebaut mit XeLaTeX (Claude 2027, Messreihe 1):

| Merkmal | Befund | Bewertung |
|:-----------------------|:----------------------------------|:-------------|
| Schriften | alle eingebettet, Text kopierbar | erfüllt |
| Sprache | `de-DE` gesetzt | erfüllt |
| Lesezeichen und Titel | vorhanden | erfüllt |
| Anzeige des Titels im Fenster | `DisplayDocTitle` fehlt | fehlt |
| PDF-Version | 1.7 | fehlt |
| Struktur (Tags) | keine | fehlt |
| XMP-Metadaten | keine | fehlt |
| Autor, Schlagwörter | leer; keine Notiz nennt `autor:` | fehlt |
| PDF/UA-2 | 10 Regeln verletzt | fehlt |
| PDF/A-4 | 9 Regeln verletzt | fehlt |

### Wechsel zu LuaLaTeX

XeLaTeX kommt in der Anleitung des LaTeX-Projekts zum Tagging nicht vor; genannt sind pdfLaTeX und LuaLaTeX, empfohlen ist LuaLaTeX (LaTeX Project 2026b). Pandoc verlangt für `pdfstandard` ebenfalls LuaLaTeX (MacFarlane 2026, Abschn. LaTeX).

Alle 15 Notizen bauen mit LuaLaTeX ohne Änderung am Style. Der Text bleibt gleich, nur einzelne Zeilen brechen anders um. Eine Notiz wird dadurch eine Seite kürzer, die übrigen behalten ihre Seitenzahl. Die Dateien werden um 8 bis 46 % größer (Claude 2027, Messreihe 2).

### Was mit Tagging brach

Ohne Änderung am Style bestanden 11 von 16 Bausteinen die Prüfung nach PDF/UA-2 (Claude 2027, Messreihe 3). Die letzten fünf Zeilen fielen erst an ganzen Notizen und im Strukturbaum auf (Messreihen 5 und 7). Alle Fehler sind behoben, Einzelheiten stehen in `BUILD-HINWEISE.md` §20:

| Baustein | Ursache | Abhilfe |
|:-----------------|:-------------------------------|:-------------------------------|
| Tabelle mit umbrechenden Spalten | `\amrZelle` öffnet einen Absatz vor der Kopfzelle; der Build bricht ab | `\amrZelle` steht hinter dem Anfang der Zelle |
| Codeblock ohne Sprache | `mdframed` wird nicht unterstützt (LaTeX Project 2026a) | `tcolorbox` im Stil `amrcode` |
| SVG im Text und im Querformat | `\captionof` steht außerhalb einer Abbildung | Umgebung `AmrAbbildung` fasst Bild und Unterschrift zusammen |
| KI-Zeile | Inhalt steht ohne Absatz direkt im Dokument | Inhalt neu im Absatz setzen statt aus der Messbox |
| `hallo-welt-terminal.svg` | `rsvg-convert` bettet JetBrains Mono ohne `CIDToGIDMap` ein | `cidmap.py` ergänzt den Eintrag mit `qpdf` |
| Umbrochene Codezeile | `fvextra` misst und setzt die Zeile mehrfach; der Build bricht ab | eine `codeline` je Zeile, Messen ohne Tagging |
| QR-Code | Link hängt an dem, was beim Ausgeben von Seite 1 offen ist, etwa an einer Tabelle | eigener Absatz direkt unter dem Dokument |
| Überschriften | `titlesec` ersetzt die Auszeichnung von LaTeX; es bleiben Absätze | Ebene in `\titleformat` angeben |
| Überschrift ab `#####` | steht in der Zeile des Textes, ihr Wortlaut fehlt in der Struktur | als eigene Zeile absetzen |
| Fußnote in Zitat oder Callout | Fußnotentext steht als Absatz im Absatz | Weg von LaTeX für Fußnoten in Kästen anschließen |

### Was sich am Seitenbild ändert

Mit Tagging ersetzt LaTeX einige Umgebungen durch eigene Fassungen. Zunächst fehlten deshalb der Kasten um Zitate, die Farben von Listenpunkten und Nummern, die graue Abbildungsunterschrift und der enge Zeilenabstand im Inhaltsverzeichnis (Claude 2027, Messreihe 5). Der Style setzt diese Werte jetzt auch für das Tagging; jeder steht darin nur einmal (Messreihe 8).

Verglichen mit dem Stand ohne Tagging behält jede Notiz ihre Seitenzahl. Die Wörter stehen auf 0,4 pt genau an ihrem Platz, ein einzelner Akzent in einer Formel weicht 1,2 pt ab (Messreihe 7). Gewollt anders sind Überschriften ab `#####`, die jetzt in einer eigenen Zeile stehen, und die Schlagwörter unter dem Titel von zwei Notizen. Zusammen sind die Dateien rund 50 % größer als ohne Tagging.

### Was die Prüfsoftware nicht meldet

Fehlt ein Alternativtext, setzt LaTeX den Dateipfad ein. veraPDF wertet das als bestanden. Bei SVG-Grafiken ist es der vollständige Pfad auf dem Rechner, also mit Benutzername und Ordnern; er stünde in jedem veröffentlichten PDF (Claude 2027, Messreihe 3). Seit Schritt 3 haben alle Grafiken der Notizen einen beschreibenden Text, und kein Alternativtext enthält mehr einen Pfad (Messreihe 6). Auch Überschriften, die nur als Absatz ausgezeichnet sind, meldet veraPDF nicht, ebenso wenig den fehlenden Wortlaut einer Überschrift ab `#####` (Messreihe 5). `make pruefen` prüft beides zusätzlich. Ob eine Beschreibung zur Grafik passt, erkennt auch dieser Lauf nicht; er belegt allein noch keine Barrierefreiheit.

### Kontrast

Die Linkfarbe `#007A99` erreichte auf getönten Tabellenzeilen 4,45:1 und im Gefahr-Kasten 4,38:1. Mit `#007796`, demselben Farbton etwas dunkler, sind es 4,63:1 und 4,55:1. Grüne und orange Schrift im Begriffsnetz, das Häkchen erledigter Punkte und ⚠ nehmen die dunkleren Ableger aus der Palette, auf Weiß 5,0:1. Ausgenommen ist der Pfeil an umbrochenen Codezeilen, er ist Schmuck (Claude 2027, Messreihe 8).

### Vorlesen

Die Vorschau von macOS nutzt die Struktur des PDF und reicht sie an VoiceOver weiter. Ausgelesen wurde, was sie für alle Notizen anbietet (Claude 2027, Messreihe 8):

| Inhalt | Was bei VoiceOver ankommt |
|:-----------------------|:-------------------------------------------------------|
| Überschriften, Listen, Tabellen, Links | richtig ausgezeichnet, in der Reihenfolge der Notiz |
| Code | Zeile für Zeile; fehlende Leerzeichen zwischen zwei Farben ergänzt die Vorschau |
| Formeln | als MathML |
| Erledigte Aufgaben | zuvor nur ein Ersatzzeichen, jetzt ✓ |
| Grafiken | ein Platzhalter ohne Beschreibung, auch bei einem PDF aus LaTeX ohne diesen Style |

Die Beschreibungen der Grafiken stehen im PDF, nur die Vorschau gibt sie nicht weiter. Anzuhören sind Grafiken deshalb in Adobe Acrobat.

## Anforderungen

Auswahl und Rang [KI-Ergänzung]. „Muss“ gilt für die Abnahme, „Soll“ für den nächsten Schritt danach.

| Nr. | Rang | Anforderung | Abnahme |
|:----|:-----|:-----------------------------------|:-----------------------------------|
| A1 | Muss | Jede Notiz entsteht mit LuaLaTeX, `pdfstandard=ua-2` und `pdfstandard=a-4f`. | `pdfinfo` zeigt Version 2.0 und `Tagged: yes` |
| A2 | Muss | Jede Notiz erfüllt PDF/UA-2 und PDF/A-4f. | `verapdf -f ua2` und `verapdf -f 4f` melden `PASS` |
| A3 | Muss | Jede Grafik hat einen Alternativtext aus der Notiz oder aus `<desc>` der SVG; Logo und QR-Code haben einen festen Text oder gelten als Schmuck. | kein Alternativtext enthält einen Dateinamen oder Pfad |
| A4 | Muss | Titel, Autor, Sprache und Schlagwörter stehen in den XMP-Metadaten; Schlagwörter kommen aus `tags`. | `pdfinfo -meta` zeigt alle vier |
| A5 | Muss | Das Seitenbild bleibt im AMR-Stil. | Testnotiz vorher und nachher nebeneinander, Prüfliste in `BUILD-HINWEISE.md` |
| A6 | Muss | Die Prüfung läuft mit einem Befehl, etwa `make pruefen`, und bricht bei einem Verstoß ab. | absichtlich entfernter Alternativtext führt zum Abbruch |
| A7 | Soll | Text erreicht einen Kontrast von 4,5:1. | jede Textfarbe gegen ihre Fläche im Seitenbild gemessen |
| A8 | Soll | Die Lesereihenfolge stimmt auch beim Vorlesen. | Ausgabe der Vorschau für VoiceOver auslesen, Testnotiz einmal anhören |
| A9 | Soll | `README.md` und `BUILD-HINWEISE.md` nennen LuaLaTeX, veraPDF und die neuen Fehlerbilder. | Abschnitte vorhanden |
| A10 | Soll | Die Repositorys `logo` und `roboterarm` bekommen denselben Stand. | Werkzeuge in `latex/` gleich |

Nicht gefordert sind digitale Signatur, Herkunftsnachweis nach C2PA, Formulare und PDF/X für die Druckerei [KI-Ergänzung]. Keiner dieser Punkte hilft beim Lesen oder Archivieren einer Notiz.

## Reihenfolge der Umsetzung

1. Engine auf LuaLaTeX umstellen, noch ohne Tagging, und alle Notizen ansehen (A1, A5). Erledigt am 01.01.2027.
2. Die Bausteine aus der Tabelle oben beheben (A2). Erledigt am 01.01.2027.
3. Alternativtexte und Metadaten ergänzen (A3, A4). Erledigt am 01.01.2027.
4. Seitenbild mit Tagging an den AMR-Stil angleichen, `#####` absetzen, dann Tagging für alle Notizen einschalten und `make pruefen` einführen (A1, A5, A6). Erledigt am 01.01.2027.
5. Kontrast, Vorlesetest und Abgleich der Repositorys (A7, A8, A10). Kontrast und Abgleich mit `logo` erledigt am 01.01.2027; offen sind das Anhören und `roboterarm`. Die Dokumentation (A9) ist mit Schritt 4 erledigt.

Der Rückweg bleibt offen: Ohne die beiden `pdfstandard`-Angaben bauen die Notizen ohne Tagging, auch Testnotiz und `vorlage.tex` mit XeLaTeX (Claude 2027, Messreihe 7).

## Rechtlicher Rahmen

Das BFSG erfasst unter anderem E-Books und Dienstleistungen, die auf den Abschluss eines Verbrauchervertrags zielen (BFSG, § 1 Abs. 3 und § 2 Nr. 26). Eine frei angebotene Notiz ohne Vertrag passt nicht auf die zweite Gruppe; ob sie als E-Book gilt, lässt der Gesetzestext offen. Die Anforderungen oben folgen aus dem Nutzen, nicht aus einer festgestellten Pflicht.

Wer mit KI erzeugten Text veröffentlicht, um die Öffentlichkeit über Angelegenheiten von öffentlichem Interesse zu informieren, muss das offenlegen. Ausgenommen ist Text, den ein Mensch geprüft hat und für den jemand die redaktionelle Verantwortung trägt (Verordnung (EU) 2024/1689, Art. 50 Abs. 4). Die KI-Zeile im Titelblock legt die Herkunft in jedem Fall offen.

## Offene Punkte

- Das LaTeX-Projekt führt `titlesec`, `enumitem`, `tcolorbox` und `eso-pic` als teilweise, `caption` und `fvextra` als derzeit nicht verträglich (LaTeX Project 2026a). Die Korrekturen im Style greifen in den Ablauf dieser Pakete und in interne Befehle des Taggings ein; nach einer neuen TeX-Live-Fassung sind sie erneut zu prüfen.
- Angehört ist noch nichts. Zu prüfen sind Aussprache und Verständlichkeit: Testnotiz in der Vorschau, die Grafiken darin in Adobe Acrobat (A8). Ob Acrobat in hervorgehobenem Code die Leerzeichen zwischen zwei Farben ergänzt, ist nicht geprüft.
- `roboterarm` hat noch den alten Stand. In einer Kopie mit den neuen Werkzeugen bestehen alle 39 Notizen `make pruefen`; 22 Grafiken haben dort kein `<desc>` und bekommen ersatzweise die Bildunterschrift (Messreihe 8).
- `qpdf` meldet seit dem Wechsel zu LuaLaTeX, auch ohne Tagging, einen doppelten Eintrag `/Group` bei eingebundenen PDF-Grafiken: Der Treiber `luatex.def` schreibt ihn zusätzlich zu dem der Grafik. veraPDF beanstandet das nicht.
- Die Texte von ISO 32000-2, ISO 14289-2 und ISO 19005-4 sind nicht gelesen. Die Regeln stammen aus den Prüfprofilen von veraPDF.

# Quellen

BFSG: *Barrierefreiheitsstärkungsgesetz.* §§ 1 und 2. Online unter [gesetze-im-internet.de](https://www.gesetze-im-internet.de/bfsg/). Abgerufen am 01.01.2027.

Claude (2027): *Prüfung der Notiz-PDFs gegen PDF/UA-2 und PDF/A-4.* Messung der KI Claude Opus 5.6 (Anthropic). Messreihe 1: Testnotiz aus XeLaTeX mit `pdfinfo`, `pdffonts` und veraPDF 1.30.4. Messreihe 2: 15 Notizen aus gleicher Quelle mit XeLaTeX und LuaLaTeX ohne Tagging, Text, Seitenzahl und Dateigröße. Messreihe 3: 16 Bausteine einzeln mit `pdfstandard` ua-2 und a-4f, geprüft mit veraPDF (Profil ua2) und `qpdf`. Messreihe 4: Varianten des Styles zu Tabelle und Codeblock, Terminal-Grafik mit und ohne Ghostscript. Messreihe 5: 15 Notizen nach den Änderungen mit Tagging in einer Kopie, veraPDF (Profile ua2 und 4f), Strukturbaum und Text mit `pdfinfo -struct-text`; ohne Tagging Seitenbilder vor und nach den Änderungen; Testnotiz und `vorlage.tex` mit XeLaTeX. Messreihe 6: Alternativtexte und XMP-Metadaten der 15 Notizen mit Tagging, dazu eine Probenotiz mit Sonderzeichen, eigenem Autor und Rasterbild; Seitenbilder ohne Tagging vor und nach Schritt 3. Messreihe 7: 15 Notizen mit eingeschaltetem Tagging, `make pruefen`; Lage aller Wörter mit und ohne Tagging mit `pdftotext -bbox`; interne Links; Gegenproben mit fehlendem Alternativtext, Pfad als Alternativtext, fehlender Überschrift und PDF ohne Tagging; Dateigröße; Testnotiz und `vorlage.tex` mit XeLaTeX. Messreihe 8: 15 Notizen nach Schritt 5, Seitenbilder vor und nach dem Zusammenführen der Werte im Style mit und ohne Tagging (143 Seiten, pixelgleich); Kontrast jeder Textstelle gegen ihre Fläche im Seitenbild; Bedienungshilfe-Ausgabe von PDFKit (macOS 27.3.1) mit einem eigenen Swift-Programm, ohne VoiceOver; `logo` (2 Notizen) und eine Kopie von `roboterarm` (39 Notizen) mit `make pruefen`. Kontrast nach WCAG 2 aus den Farbwerten gerechnet. TeX Live 2026, pandoc 3.15, 01.01.2027.

EN 301 549 V4.1.1:2026-09: *Accessibility requirements for ICT products and services.* ETSI, CEN, CENELEC. Gelesen: Abschnitt 10 und Literaturangaben. Online unter [etsi.org](https://www.etsi.org/deliver/etsi_en/301500_301599/301549/04.01.01_60/en_301549v040101p.pdf). Abgerufen am 01.01.2027.

LaTeX Project (2026a): *LaTeX package/class tagging status.* Online unter [latex3.github.io](https://latex3.github.io/tagging-project/tagging-status/). Abgerufen am 01.01.2027.

LaTeX Project (2026b): *Using LaTeX to produce accessible PDF.* Guidelines for LaTeX2e 2026-06-01. Online unter [latex3.github.io](https://latex3.github.io/tagging-project/documentation/usage-instructions). Abgerufen am 01.01.2027.

Library of Congress (2025): *PDF/A-4, PDF for Long-term Preservation, Use of ISO 32000-2.* Sustainability of Digital Formats, Stand 25.07.2025. Online unter [loc.gov](https://www.loc.gov/preservation/digital/formats/fdd/fdd000532.shtml). Abgerufen am 01.01.2027.

MacFarlane, J. (2026): *Pandoc User’s Guide.* Version 3.15, gelesen als Handbuchseite `man pandoc`.

Verordnung (EU) 2024/1689: *Verordnung über künstliche Intelligenz.* Artikel 50, gelesen in der englischen Wiedergabe unter [artificialintelligenceact.eu](https://artificialintelligenceact.eu/article/50/). Abgerufen am 01.01.2027.
