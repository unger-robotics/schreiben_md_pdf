---
titel: "Vorlesungen zu den Informatik-Grundlagen"
untertitel: "Geprüfte Hochschulquellen und wofür sie im Selbststudium taugen"
typ: leitfaden
tags: [informatik, studium, vorlesung, literatur]
verwandt: ["[[Informatik-Grundlagen_Universitaeten-und-Lehrbuecher]]", "[[Quellen-angeben-Kfz-Robotik]]"]
status: entwurf
---

# Vorlesungen zu den Informatik-Grundlagen

**KI:** Claude Fable 5.2, von Jan Unger gepromptet und korrigiert · **Version:** 2026-12-07

Ausgangspunkt war die Lehrbuchtabelle der Notiz [[Informatik-Grundlagen_Universitaeten-und-Lehrbuecher]] mit neun Fachgebieten. Zu jedem Fachgebiet wurden Vorlesungen gesucht, deren Material ohne Einschreibung erreichbar ist. Jede Kursseite wurde aufgerufen und gelesen, die meisten am 06. oder 07.12.2026; dabei fielen sieben Funde weg (Abschnitt 4). Gelesen sind die Kursseiten und Medienportale, nicht die Videos selbst. Dateien wurden nicht heruntergeladen. Die Einordnung, wofür eine Quelle im Selbststudium taugt, ist eine Bewertung der KI [KI-Ergänzung].

## 1 Überblick

Die Tabelle ordnet jede übernommene Quelle einem Fachgebiet und einem Zweck zu:

| Quelle | Art und Umfang | Wofür im Selbststudium [KI-Ergänzung] | Zugang |
|:-----------|:--------------|:----------------|:-----------|
| Bast (2026) | Vorlesung *Programmieren in C++*, Universität Freiburg, 12 Termine | C++ von Grund auf, mit Werkzeugen und Projekt | frei; Musterlösungen mit Anmeldung |
| Bast (2025) | Vorlesung *Algorithmen und Datenstrukturen*, Universität Freiburg, 12 Termine | Sortieren, Hashing, Suchbäume, Graphen | Videos auf YouTube; Anmeldung laut Seite nötig |
| Thiemann (2026) | Vorlesung *Einführung in die Programmierung*, Universität Freiburg, läuft | Einstieg in Python | frei |
| Wagner et al. (2019a, 2019b, 2020) | Videoaufzeichnung, KIT, 18 Folgen | Automaten, Sprachen, Berechenbarkeit | frei, als MP4 ladbar |
| Rote (2021) | Videoreihe, FU Berlin, mindestens 18 Vorlesungen in kurzen Videos | Theorie in kleinen Portionen | Videos frei; Folien im Lernportal |
| TU München (o. J.) | Aufzeichnungen *Datenbanksysteme*, 14 Wochen | Datenbanken entlang des Lehrbuchs von Kemper und Eickler | frei ladbar, nur privater Gebrauch |
| FAU Erlangen-Nürnberg (2024) | Folien *Systemnahe Programmierung in C*, 36 Foliensätze | C auf dem Mikrocontroller und unter Linux | Folien frei; Videos gesperrt |
| FAU Erlangen-Nürnberg (2025a, 2025b) | Folien *Web-basierte Systeme*, 14 Kapitel | Web-Grundlagen rund um JavaScript | Folien frei; keine Videos |
| Himmelspach (2023a, 2023b) | Videos der Reihe *KI für Alle 1*, HHU Düsseldorf | erste Python-Programme im Jupyter Notebook | frei, CC BY 4.0 |
| Sipser (2020) | Vorlesung *18.404J*, MIT, englisch | Theorie beim Autor des Lehrbuchs | frei, CC BY-NC-SA 4.0 |
| Demaine et al. (2020) | Vorlesung *6.006*, MIT, 21 Videos, englisch | Algorithmen bis zu kürzesten Wegen und dynamischer Programmierung | frei, CC BY-NC-SA 4.0 |
| Malan (2026); Bell (2022) | *CS50x*, Harvard, und *6.100L*, MIT, englisch | C, Python, SQL und JavaScript im Überblick; Python vertieft | frei |
| Vizzo und Stachniss (2020); Schubert (o. J.); Neumann et al. (2021) | drei C++-Kurse aus Bonn, Paderborn und München, englisch | zweite Erklärung zu Klassen, Speicher und Templates | frei; München nicht bestätigt |
| Clarkson et al. (2026); Thiemann (2021) | Lehrbuch mit Videos zu *CS 3110*, Cornell; Vorlesung *Functional Programming*, Freiburg; englisch | funktionales Programmieren mit OCaml und mit Haskell | frei |
| Grust (2026) | Foliensatz *Tabular Database Systems*, Universität Tübingen, englisch | SQL ohne Vorkenntnisse | frei; keine Videos |
| Universität Helsinki (o. J.); Rosenblum (2021) | Kurs *Full Stack Open*; Folien zu *CS142*, Stanford; englisch | React und JavaScript | frei; Stanford-Videos nur intern |

## 2 Die Quellen im Einzelnen

### 2.1 Bast: Programmieren in C++

Hannah Bast hielt die Vorlesung im Sommersemester 2026 an zwölf Dienstagen vom 21.04. bis 14.07.2026, Christoph Ullinger assistierte. Zu jedem Termin sind Videoaufzeichnung, Folien, Übungsblatt und der Code aus der Vorlesung verlinkt. Nur die Musterlösungen zu den Terminen 1 bis 10 verlangen eine Anmeldung (Bast 2026). Der Stoff baut so aufeinander auf:

- **Werkzeuge zuerst:** ein erstes Programm mit allem Drumherum (Termin 1), Compiler, Linker und Bibliotheken (Termin 2), Make (Termin 3).
- **Speicher:** Felder, Strings, Zeiger und Debugger (Termin 4), dynamische Speicherallokation, Const-Korrektheit und Copy-Konstruktor (Termin 6), Move-Konstruktor und Argumentübergabe (Termin 7).
- **Klassen und Generik:** Klassen und Objekte (Termin 5), Templates (Termin 8), die STL (Termin 9), Vererbung (Termin 10).
- **Projekt:** Termin 11 stellt das Projekt vor; Spezifikation, Bewertungsschema und Vorlage sind verlinkt.

Die Termine 1 bis 4 decken zugleich C-nahe Grundlagen ab: übersetzen, binden, Zeiger und Felder [KI-Ergänzung].

### 2.2 Bast: Algorithmen und Datenstrukturen

Die Vorlesung lief im Sommersemester 2025 an zwölf Dienstagen vom 22.04. bis 22.07.2025, Patrick Brosi assistierte. Je Termin gibt es ein Video auf YouTube und als MP4, Folien, ein Übungsblatt und meist Code mit Vorlage (Bast 2025). Die Themen der Reihe nach:

- Sortieren, Laufzeitanalyse von MinSort und MergeSort, untere Schranken (Termine 1 bis 3)
- O-Notation (Termin 4)
- Assoziative Felder und Hash Maps, dynamische Felder (Termine 5 und 6)
- Cache-Effizienz (Termin 7)
- Sortierte Folgen und Suchbäume, Prioritätswarteschlangen und binäre Heaps (Termine 8 und 9)
- Graphen und ihre Exploration (Termin 10), Algorithm Engineering (Termin 11)

> [!note] Zugang zum Material
>
> Die Seite bindet den Zugriff an eine Anmeldung im Kurssystem Daphne (Bast 2025). Welche Teile trotzdem offen sind, zeigt erst der Aufruf der einzelnen Links. Die YouTube-Fassungen der Videos hängen nicht am Kurssystem [KI-Ergänzung].

Eine Programmiersprache für Code und Übungen nennt die Seite nicht.

### 2.3 Thiemann: Einführung in die Programmierung

Peter Thiemann hält die Vorlesung im Wintersemester 2026/27 dienstags und mittwochs, Marius Weidner assistiert. Die Terminliste reicht vom 20.10. bis 09.12.2026. Verlinkt sind Foliensätze mit Handouts, Aufzeichnungen und die Übungsblätter 01 bis 07; vorgesehen sind 14 Blätter, das letzte ist eine Probeklausur (Thiemann 2026). Die Themen laut Terminliste:

- Erste Schritte, Ausdrücke, Funktionen, bedingte Ausführung (20.10. bis 04.11.)
- Sequenzen und Iteration, darunter die while-Schleife (10.11. bis 18.11.)
- Datenklassen, Alternativen und Pattern Matching (24.11. und 25.11.)
- Bäume und Suchbäume (01.12. und 02.12.)
- Veränderliche Daten und Objektorientierung (08.12. und 09.12.)

Die Aufzeichnungen sind nicht lückenlos: Für den 21.10. und 27.10. nennt die Seite einen Aufnahmefehler, der 28.10. ist ohne Ton, der 01.12. ohne Bild. Die Klausur wird in Python ohne Hilfsmittel geschrieben (Thiemann 2026).

### 2.4 Wagner, Sauer und Brückner: Theoretische Grundlagen der Informatik

Das KIT hat die Vorlesung des Wintersemesters 2019/20 vollständig aufgezeichnet: 18 Folgen vom 15.10.2019 bis 04.02.2020, meist eine gute Stunde bis anderthalb Stunden lang, unter KITopen-Lizenz. Jede Folge lässt sich im Medienportal ansehen und als MP4 laden, Folge 01 hat \qty{447}{\mega\byte} (Wagner et al. 2019a). Kapitelmarken führen zu den Themen:

- **Folge 01:** formale Sprachen ab 0:20:06, reguläre Ausdrücke ab 0:38:59, endliche Automaten ab 0:53:09 (Wagner et al. 2019a)
- **Folge 05:** Nerode-Relation ab 0:26:04, Turingmaschinen und Berechenbarkeit ab 1:01:27, formale Definition der Turingmaschine ab 1:11:08 (Wagner et al. 2019b)
- **Folge 15:** Greibach-Normalform ab 0:23:18, Kellerautomaten ab 0:53:04 (Wagner et al. 2020)

Die Reihe passt damit zu den Lehrbüchern von Hopcroft, Motwani und Ullman sowie von Schöning aus der ersten Notiz [KI-Ergänzung].

### 2.5 Rote: Grundlagen der theoretischen Informatik

Günter Rote hat die Vorlesung der FU Berlin im Sommersemester 2021 in kurze Videos zerlegt, meist 2 bis 35 Minuten lang. Ein Inhaltsverzeichnis ordnet sie nach Vorlesungen mit Datum. Jedes Video gibt es als Player-Seite und als MP4; einige Videos mit Quizfragen laufen nur im Player (Rote 2021). Der Aufbau:

- Reguläre Ausdrücke, deterministische und nichtdeterministische Automaten (Vorlesungen 1 bis 3)
- Pumping-Lemma, Satz von Myhill-Nerode, Minimierung von Automaten (Vorlesungen 7 bis 9)
- Turingmaschinen, Church-Turing-These, Unentscheidbarkeit, Satz von Rice (Vorlesungen 10 bis 13)
- Kontextfreie Grammatiken, Chomsky-Hierarchie, Chomsky-Normalform, CYK-Algorithmus (Vorlesungen 14 bis 17)

Die Folien liegen im Lernportal der Universität und sind vermutlich Kursteilnehmenden vorbehalten. Die Seite war beim Lesen nach Vorlesung 18 abgeschnitten; was danach folgt, habe ich nicht gesehen.

### 2.6 TU München: Datenbanksysteme

Die Seite zum Übungsbuch bietet die Vorlesung *Datenbanksysteme* aus dem Wintersemester 2012/13 in 14 Aufzeichnungen an. Zu jeder Woche nennt sie die Folien im Skript und die Stelle im Lehrbuch von Kemper und Eickler, 8. Auflage (TU München o. J.):

| Woche | Thema | Stelle im Buch, 8. Auflage |
|:------|:-----------------------|:-----------------------|
| 1 und 2 | Einleitung, konzeptuelle Modellierung | Kap. 1 und 2, S. 19–69 |
| 2 bis 4 | Relationales Datenmodell | Kap. 3, S. 71–108 |
| 5 bis 7 | Relationale Anfragesprachen | Kap. 4, S. 111–158 |
| 8 bis 10 | Datenintegrität, relationale Entwurfstheorie | Kap. 5 und 6, S. 159–202 |
| 10 bis 12 | Physische Datenorganisation | Kap. 7, S. 203–237 |
| 12 und 13 | Anfragebearbeitung | Kap. 8, S. 241–282 |
| 13 und 14 | Transaktionsverwaltung, Fehlerbehandlung | Kap. 9 und 10, S. 285–314 |

Die Videos werden nicht gestreamt, sondern heruntergeladen; für MP4 empfiehlt die Seite den VLC-Player. Sie sind nur für den privaten Gebrauch gedacht. Dieselbe Seite führt die Anschlussvorlesung *Einsatz und Realisierung von Datenbanksystemen* aus dem Sommersemester 2013 mit acht Aufzeichnungen und ältere Mitschnitte bis zurück ins Jahr 2002 (TU München o. J.). Einen Dozenten nennt sie für 2012/13 nicht ausdrücklich.

### 2.7 FAU Erlangen-Nürnberg: Systemnahe Programmierung in C

Die Kursseite des Sommersemesters 2024 verlinkt alle Foliensätze als PDF. Als Erster unter den Dozenten und Betreuern steht Volkmar Sieh. Die Veranstaltung baut auf einer Grundlagenvorlesung und erster Java-Erfahrung auf (FAU Erlangen-Nürnberg 2024). Der Semesterplan nach Kalenderwochen:

- **KW 16 bis 18:** Java versus C, Datentypen, Operatoren, Kontrollstrukturen, Funktionen, Variablen, Präprozessor, Module, Zeiger und Felder (Foliensätze 03 bis 13)
- **KW 20 und 21:** Verbundtypen, Mikrocontroller mit Prozessor und Peripherie, Unterbrechungen und Nebenläufigkeit (Foliensätze 14 bis 20)
- **KW 23:** dynamische Speicherallokation und Speicherorganisation (Foliensätze 33 bis 36)
- **KW 24 bis 27:** Betriebssysteme, Dateisysteme, Prozesse, Signale, nebenläufige Fäden (Foliensätze 21 bis 32)

Geübt wird am SPiCboard mit Aufgaben wie *blink*, *led-modul* und *ampel*; die Seite verlinkt eine Bauanleitung und einen Simulator. Den Typ des Mikrocontrollers nennt sie nicht. Aufzeichnungen gibt es für Außenstehende nicht (Abschnitt 4).

### 2.8 FAU Erlangen-Nürnberg: Web-basierte Systeme

Rüdiger Kapitza leitet die Veranstaltung im Wintersemester 2025/26. Die Vorlesung behandelt die Technik des Webs, JavaScript selbst steht in der Übung: Grundlagen der Sprache, clientseitige Programmierung, Web APIs und serverseitige Programmierung (FAU Erlangen-Nürnberg 2025a). Als Literatur nennt die Seite *Eloquent JavaScript* von Haverbeke in der 4. Auflage, also das Lehrbuch aus der ersten Notiz.

Zu 13 der 14 Kapitel ist ein Foliensatz verlinkt, darunter HTML, CSS, HTTP, Browser-Schnittstellen, WebAssembly, Architektur moderner Browser, clientseitige und serverseitige Architekturmuster und WebSecurity. Kein Kapiteltitel nennt JavaScript. Videos erwähnt die Seite nicht (FAU Erlangen-Nürnberg 2025b).

### 2.9 Himmelspach: KI für Alle 1

Die Reihe der HHU Düsseldorf hat 90 Teile und steht unter CC BY 4.0 im AV-Portal der TIB. Zwei Videos des Programmierteils habe ich aufgerufen: Das eine zeigt, wie man im Jupyter Notebook ein erstes Python-Programm schreibt, ausführt und kommentiert (Himmelspach 2023b), das andere führt Listen ein (Himmelspach 2023a). Wie viele Programmier-Videos die Reihe insgesamt enthält, zeigen die beiden Seiten nicht.

## 3 Englischsprachige Vorlesungen zu den Lehrbüchern

Für funktionale Programmierung, JavaScript und React fand sich keine deutschsprachige Vorlesung mit frei zugänglichen Aufzeichnungen. Dieser Abschnitt nennt englischsprachige Angebote, vor allem solche, die zu den Lehrbüchern der ersten Notiz gehören.

### 3.1 Theoretische Informatik: Sipser am MIT

Michael Sipser liest *18.404J Theory of Computation* nach seinem eigenen Lehrbuch in der 3. Auflage; behandelt werden unter anderem die Kapitel 1 bis 5 und 7 bis 8. Der Kurs gliedert sich in zwei Wochen Automaten und Sprachen, drei Wochen Berechenbarkeit und sieben Wochen Komplexität, mit zwei Vorlesungen von je anderthalb Stunden pro Woche. Vorhanden sind Videos, Vorlesungsnotizen, Aufgaben und Klausuren unter CC BY-NC-SA 4.0. Vorausgesetzt werden zwei Mathematik-Kurse zu diskreten Strukturen (Sipser 2020).

### 3.2 Algorithmen: 6.006 am MIT

Erik Demaine, Jason Ku und Justin Solomon halten *6.006 Introduction to Algorithms*. Die Galerie zeigt 21 Vorlesungsvideos, dazu acht Übungssitzungen und drei Wiederholungen vor den Tests (Demaine et al. 2020):

- Datenstrukturen und dynamische Felder, Sortieren, Hashing (Vorlesungen 2 bis 5)
- Binärbäume, AVL-Bäume, binäre Heaps (Vorlesungen 6 bis 8)
- Breiten- und Tiefensuche, kürzeste Wege mit Bellman-Ford und Dijkstra (Vorlesungen 9 bis 14)
- Dynamische Programmierung in vier Teilen (Vorlesungen 15 bis 18)

Bis Vorlesung 10 läuft der Stoff parallel zur Freiburger Vorlesung; kürzeste Wege und dynamische Programmierung kommen hinzu [KI-Ergänzung].

### 3.3 Programmieren im Überblick: CS50x und 6.100L

*CS50x* von David J. Malan an der Harvard University führt in elf Wochen durch mehrere Sprachen: C in den Wochen 1 bis 5 mit Feldern, Algorithmen, Speicher und Datenstrukturen, danach Python (Woche 6), SQL (Woche 7) sowie HTML, CSS und JavaScript (Woche 8). Jede Woche hat eine Vorlesung, kurze Zusatzvideos und ein Aufgabenblatt. Der Kurs ist kostenlos; wer Aufgaben einreichen will, braucht ein edX-Konto (Malan 2026).

*6.100L* von Ana Bell am MIT vertieft Python. Die Kursseite bietet Vorlesungsvideos, Folien, Code, kurze Übungen je Vorlesung und Aufgabenblätter unter CC BY-NC-SA 4.0 (Bell 2022).

### 3.4 C++: Bonn, Paderborn und München

Drei Kurse erklären denselben Stoff wie die Freiburger Vorlesung ein zweites Mal:

- **Universität Bonn:** Der Kurs *Modern C++* von 2020 hat zehn Vorlesungen, von den Grundlagen über Build-Werkzeuge, Funktionen und die STL bis zu Klassen, Speicherverwaltung und Templates. Die Videos liegen auf YouTube, Folien und Hausaufgaben als PDF. Einzelne Teile wie die Abgabe der Hausaufgaben sind intern (Vizzo und Stachniss 2020).
- **Universität Paderborn:** Philipp Schubert hat seinen Kurs von 2016/17 zum Selbststudium freigegeben. Zu den Einheiten 00 bis 13 gibt es Folien und Videos, zu den meisten auch Übungsblatt und Code (Schubert o. J.).
- **TU München:** *Systems Programming in C++* aus dem Sommersemester 2021 verlinkt zu jeder Einheit Folien und eine Aufzeichnung als MP4. Als Hauptliteratur stehen dort Lippman, Stroustrup und Meyers. Ob die Aufzeichnungen ohne Anmeldung laden, sagt die Seite nicht (Neumann et al. 2021).

### 3.5 Funktionale Programmierung: Cornell und Freiburg

Das Lehrbuch zu *CS 3110* der Cornell University liegt in der Ausgabe vom Herbst 2026 vor. Über 200 YouTube-Videos sind eingebettet und auch als Playlist erreichbar. Die Kapitel führen von den Grundlagen von OCaml über Datentypen, Funktionen höherer Ordnung und Module bis zu Korrektheit, Datenstrukturen und Interpretern. Das Buch steht unter CC BY-NC-ND 4.0 (Clarkson et al. 2026).

Peter Thiemann las *Functional Programming* im Sommersemester 2021 in Freiburg mit Haskell. Folien und Code liegen auf GitHub, acht Übungsblätter haben meist eine Lösung. Die Aufzeichnungen sind ungeschnittene Bildschirmmitschnitte aus den Durchgängen 2017 und 2019 im Archiv der Universität; nur die Einführung liegt auf YouTube (Thiemann 2021).

### 3.6 Datenbanken: Grust in Tübingen

Torsten Grust stellt die Folien seines Kurses *Tabular Database Systems* frei bereit. Der Kurs läuft über 15 Wochen, arbeitet mit DuckDB und setzt keine SQL-Kenntnisse voraus. Die Kapitel 6 bis 8 behandeln SQL, Unterabfragen, Gruppierung und Aggregation. Videos nennt die Seite nicht (Grust 2026).

### 3.7 JavaScript und React: Helsinki und Stanford

*Full Stack Open* der Universität Helsinki ist kostenlos, auch Zertifikat und ECTS-Punkte kosten nichts; der Kurs zählt 5 bis 14 Punkte. Die Teile der Reihe nach (Universität Helsinki o. J.):

- Teil 0 bis 2: Grundlagen von Web-Anwendungen, Einführung in React, Kommunikation mit dem Server
- Teil 3 und 4: Server mit Node.js und Express, Tests, Benutzerverwaltung
- Teil 5 bis 7: Tests für React, React Router, Zustandsverwaltung, eigene Hooks
- Teil 8 bis 13: GraphQL, TypeScript, React Native, CI/CD, Container, relationale Datenbanken

Der Kurs verlangt gute Programmierkenntnisse, Grundwissen zu Web und Datenbanken und Umgang mit Git. Eine deutsche Fassung gibt es nicht. Ob das Material aus Text oder Videos besteht, sagt die Übersichtsseite nicht.

Aus Stanford ist ein Foliensatz von Mendel Rosenblum zu React öffentlich: 26 Folien zu Komponenten, JSX, Zustand, Ereignissen und Lebenszyklus. Die Hauptbeispiele verwenden Klassen-Komponenten; Funktions-Komponenten und Hooks kommen erst am Ende (Rosenblum 2021). Die Aufzeichnungen der Vorlesung liegen im Kurssystem der Universität (Stanford University 2023).

### 3.8 Was das für das Selbststudium bedeutet

Die folgenden Punkte sind Schlüsse der KI aus den Quellen, keine Ergebnisse [KI-Ergänzung]:

- **Deutsch mit Video:** Für Theoretische Informatik, C++, Python, Algorithmen und Datenbanken gibt es je eine vollständige deutschsprachige Reihe.
- **Deutsch ohne Video:** Für C bleiben die Erlanger Folien. Die Freiburger C++-Termine 1 bis 4 und die Wochen 1 bis 5 von CS50x füllen die Lücke.
- **Nur Englisch:** Funktionale Programmierung, JavaScript und React.
- **Reihenfolge:** Python bei Thiemann, danach C++ und Algorithmen bei Bast. Theorie und Datenbanken hängen davon kaum ab und lassen sich parallel hören.
- **React zuletzt:** *Full Stack Open* setzt Programmiererfahrung voraus und ist kein Einstiegskurs. Die Stanford-Folien zeigen einen älteren Stil; für den heutigen Stand bleibt die offizielle Einführung aus der ersten Notiz die Ergänzung.

## 4 Geprüft und nicht übernommen

Sieben Funde halten der Prüfung nicht stand:

| Quelle | Was zu erwarten war | Was tatsächlich drinsteht |
|:-----------|:----------------|:--------------------|
| FAU Erlangen-Nürnberg (2021) | Aufzeichnungen zu *Systemnahe Programmierung in C*, auf die die Kursseite von 2023 verweist | 45 Clips zu den Übungen aus den Sommersemestern 2020 und 2021; gesperrt, nur für FAU-Angehörige mit Anmeldung |
| RWTH Aachen (o. J.) | Mitschnitte der Video AG zu Automatentheorie, Berechenbarkeit und funktionaler Programmierung | Die Seiten liefern beim Abruf nur Navigation; Inhalt und Zugang waren nicht lesbar |
| Naumann (2024) | vollständige Reihe *Datenbanksysteme I* | sechs Aufzeichnungen ohne Titel; ob sie ohne Anmeldung laufen, steht nicht auf der Seite |
| Universität des Saarlandes (2026a, 2026b) | Skripte und Folien zu *Programmierung 1* und *2* | öffentlich sind Startseite, Zeitplan und Team; das Material liegt im Kurssystem hinter einer Anmeldung |
| Grust und Bamberg (2025) | Haskell-Vorlesung mit Folien und Videos | die Kursseite nennt weder Folien noch Aufzeichnungen |
| bykof (o. J.) | React-Kurs einer Hochschule | Textseiten und Übungen ohne Videos; weder Person noch Hochschule sind genannt |
| Universität Freiburg (2026) | *Algorithmen und Datenstrukturen*, Sommersemester 2026 | die Seite war am 07.12.2026 nicht erreichbar |

Die Fassung dieser Notiz vom 06.12.2026 führte die Aachener Mitschnitte, die Reihe von Naumann und die Saarbrücker Kurse noch als nutzbare Quellen und ließ den Zugang zu den Erlanger Aufzeichnungen offen. Das ist hiermit berichtigt. Gestrichen ist auch der Hinweis auf YouTube-Reihen von Grust aus dem Jahr 2020: Den Artikel dazu kannte ich nur aus einem Suchtreffer.

# Quellen

Webseiten abgerufen am 06. und 07.12.2026; ein älterer Lesestand steht beim Eintrag. Dateien wurden nicht heruntergeladen.

Bast, H. (2025): *Algorithmen und Datenstrukturen.* Vorlesung, Universität Freiburg, Sommersemester 2025. Online unter [ad-wiki.informatik.uni-freiburg.de](https://ad-wiki.informatik.uni-freiburg.de/teaching/AlgoDatSS2025).

Bast, H. (2026): *Programmieren in C++.* Vorlesung, Universität Freiburg, Sommersemester 2026. Online unter [ad-wiki.informatik.uni-freiburg.de](https://ad-wiki.informatik.uni-freiburg.de/teaching/ProgrammierenCplusplusSS2026).

Bell, A. (2022): *6.100L Introduction to CS and Programming using Python*, Fall 2022: Materials by Type. MIT OpenCourseWare. Lesestand 13.11.2026. Online unter [ocw.mit.edu](https://ocw.mit.edu/courses/6-100l-introduction-to-cs-and-programming-using-python-fall-2022/pages/materials-by-type).

bykof (o. J.): *Webengineering Course.* Kursseite ohne Angabe von Person und Hochschule. Online unter [bykof.github.io](https://bykof.github.io/webengineering-course/).

Clarkson, M. R. et al. (2026): *OCaml Programming: Correct + Efficient + Beautiful.* Online-Lehrbuch zu CS 3110, Cornell University, Fall 2026 Edition. Online unter [cs3110.github.io](https://cs3110.github.io/textbook/cover.html).

Demaine, E.; Ku, J.; Solomon, J. (2020): *6.006 Introduction to Algorithms*, Spring 2020: Lecture Videos. MIT OpenCourseWare. Lesestand 05.12.2026. Online unter [ocw.mit.edu](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/video_galleries/lecture-videos).

FAU Erlangen-Nürnberg (2021): *Systemnahe Programmierung in C (Übungen).* Videoreihe 1074 im Portal fau.tv, Sommersemester 2020 und 2021, 45 Clips. Online unter [fau.tv](https://www.fau.tv/course/id/1074).

FAU Erlangen-Nürnberg (2023): *Systemnahe Programmierung in C.* Kursseite Sommersemester 2023. Online unter [sys.cs.fau.de](https://sys.cs.fau.de/lehre/ss23/spic).

FAU Erlangen-Nürnberg (2024): *Systemnahe Programmierung in C.* Kursseite Sommersemester 2024. Online unter [sys.cs.fau.de](https://sys.cs.fau.de/lehre/ss24/spic).

FAU Erlangen-Nürnberg (2025a): *Web-basierte Systeme.* Kursseite Wintersemester 2025/26. Online unter [sys.cs.fau.de](https://sys.cs.fau.de/lehre/ws25/wbs).

FAU Erlangen-Nürnberg (2025b): *Web-basierte Systeme: Vorlesung.* Folienseite Wintersemester 2025/26. Online unter [sys.cs.fau.de](https://sys.cs.fau.de/lehre/ws25/wbs/vorlesung).

Grust, T. (2026): *Tabular Database Systems.* Kursmaterial, Universität Tübingen, Stand 19.03.2026. Online unter [duckdb.org](https://duckdb.org/library/tabular-database-systems/).

Grust, T.; Bamberg, B. (2025): *Functional Programming.* Kursseite, Universität Tübingen. Das Semester steht nur in der Adresse. Datum des Lesestands unbekannt. Online unter [db.cs.uni-tuebingen.de](https://db.cs.uni-tuebingen.de/teaching/ss25/functional-programming/).

Himmelspach, L. (2023a): *Programmierung – Einführung in Listen.* Video der Reihe „KI für Alle 1: Einführung in die Künstliche Intelligenz“, Heinrich-Heine-Universität Düsseldorf. Online unter [av.tib.eu](https://av.tib.eu/media/65505).

Himmelspach, L. (2023b): *Programmierung – Einführung in Jupyter Notebook.* Video derselben Reihe. Online unter [av.tib.eu](https://av.tib.eu/media/65508).

Malan, D. J. (2026): *CS50x 2026.* Kursseite, Harvard University. Online unter [cs50.harvard.edu](https://cs50.harvard.edu/x/2026/).

Naumann, F. (2024): *Datenbanksysteme I (SS 2024).* Vorlesungsreihe im Portal tele-task. Datum des Lesestands unbekannt. Online unter [tele-task.de](https://tele-task.de/series/1502).

Neumann, T.; Freitag, M.; Sichert, M. (2021): *Systems Programming in C++.* Kursseite, TU München, Sommersemester 2021. Online unter [db.cit.tum.de](https://db.cit.tum.de/teaching/ss21/c++praktikum/).

Rosenblum, M. (2021): *CS142 Lecture Notes: ReactJS Introduction.* Folien, Stanford University, 26 Folien. Das Jahr folgt aus der Archivkennung. Lesestand 25.10.2026. Online unter [web.stanford.edu](https://web.stanford.edu/class/archive/cs/cs142/cs142.1216/lectures/ReactJS.pdf).

Rote, G. (2021): *Grundlagen der theoretischen Informatik, Sommersemester 2021: Inhaltsverzeichnis der Videos.* Freie Universität Berlin. Online unter [page.mi.fu-berlin.de](https://page.mi.fu-berlin.de/rote/Lere/Grundlagen-der-theoretischen-Informatik-SS2021-Inhaltsverzeichnis.html).

RWTH Aachen (o. J.): *Veranstaltungsübersicht der Video AG.* Online unter [video.fsmpi.rwth-aachen.de](https://video.fsmpi.rwth-aachen.de/courses).

Schubert, P. D. (o. J.): *C++ Programming.* Kursseite, Universität Paderborn, Heinz Nixdorf Institut; Kurs von 2016/17. Online unter [hni.uni-paderborn.de](https://www.hni.uni-paderborn.de/sse/lehre/c-programming).

Sipser, M. (2020): *18.404J Theory of Computation*, Fall 2020: Syllabus. MIT OpenCourseWare. Online unter [ocw.mit.edu](https://ocw.mit.edu/courses/18-404j-theory-of-computation-fall-2020/pages/syllabus).

Stanford University (2023): *CS142 Course Information.* Spring 2023. Lesestand 01.10.2026. Online unter [web.stanford.edu](https://web.stanford.edu/class/cs142/info.html).

Thiemann, P. (2021): *Functional Programming.* Kursseite, Universität Freiburg, Sommersemester 2021. Online unter [proglang.informatik.uni-freiburg.de](https://proglang.informatik.uni-freiburg.de/teaching/functional-programming/2021/).

Thiemann, P. (2026): *Einführung in die Programmierung.* Vorlesung, Universität Freiburg, Wintersemester 2026/27. Online unter [proglang.github.io](https://proglang.github.io/teaching/26ws/eidp.html).

TU München (o. J.): *Datenbanksysteme: Vorlesungsaufzeichnungen mit Buchzuordnung.* Online unter [db.in.tum.de](https://db.in.tum.de/DB-Uebungsbuch/vorl/videos.shtml).

Universität des Saarlandes (2026a): *Programmierung 1.* Kursseite Wintersemester 2026/27. Online unter [cms.sic.saarland](https://cms.sic.saarland/prog1_26/).

Universität des Saarlandes (2026b): *Programmierung 2.* Kursseite Sommersemester 2026. Online unter [cms.sic.saarland](https://cms.sic.saarland/prog2_26/).

Universität Freiburg (2026): *Algorithmen und Datenstrukturen.* Vorlesung Sommersemester 2026. Am 07.12.2026 nicht erreichbar. Online unter [ac.informatik.uni-freiburg.de](https://ac.informatik.uni-freiburg.de/teaching/ss_26/ad-lecture.php).

Universität Helsinki (o. J.): *Full Stack Open: About course.* Online unter [fullstackopen.com](https://fullstackopen.com/en/about/).

Vizzo, I.; Stachniss, C. (2020): *Modern C++ Course: Lectures and Tutorials (2020).* Universität Bonn. Online unter [ipb.uni-bonn.de](https://www.ipb.uni-bonn.de/cpp-course-2020).

Wagner, D.; Sauer, J.; Brückner, G. (2019a): *Theoretische Grundlagen der Informatik*, Folge 01, Vorlesung vom 15.10.2019. Videoaufzeichnung, Karlsruher Institut für Technologie, Wintersemester 2019/20, 1:06:54. KIT-Bibliothek DIVA-2019-754. Online unter [medienportal.bibliothek.kit.edu](https://medienportal.bibliothek.kit.edu/details/DIVA-2019-754).

Wagner, D.; Sauer, J.; Brückner, G. (2019b): *Theoretische Grundlagen der Informatik*, Folge 05, Vorlesung vom 31.10.2019. Videoaufzeichnung, 1:24:34. KIT-Bibliothek DIVA-2019-810. Online unter [medienportal.bibliothek.kit.edu](https://medienportal.bibliothek.kit.edu/details/DIVA-2019-810).

Wagner, D.; Sauer, J.; Brückner, G. (2020): *Theoretische Grundlagen der Informatik*, Folge 15, Vorlesung vom 14.01.2020. Videoaufzeichnung, 1:27:06. KIT-Bibliothek DIVA-2020-25. Online unter [medienportal.bibliothek.kit.edu](https://medienportal.bibliothek.kit.edu/details/DIVA-2020-25).
