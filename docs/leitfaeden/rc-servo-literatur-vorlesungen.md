---
titel: "Vorlesungen und Skripte zu RC-Servos und Roboterarmen"
untertitel: "RC-Servo-Roboterarm, geprüfte Hochschulquellen und wofür sie im Projekt taugen"
typ: leitfaden
tags: [literatur, vorlesung, servo, busservo, kinematik, kamera]
verwandt: ["[[rc-servo-anforderungen]]", "[[rc-servo-motorbauarten]]", "[[Quellen-angeben-Kfz-Robotik]]"]
status: entwurf
---

# Vorlesungen und Skripte zu RC-Servos und Roboterarmen

**KI:** Claude Opus 5.5, von Jan Unger gepromptet und korrigiert · **Version:** 2026-12-06

Ausgangspunkt war eine Liste mit sieben angeblichen Hochschulskripten zu RC-Servos und Roboter-Servos. Jede Quelle wurde am 06.12.2026 aufgerufen und gelesen; dabei fanden sich weitere, besser passende. Am selben Tag kam eine zweite Recherche zu busfähigen Servos hinzu (Abschnitt 3). Die frei verfügbaren Dateien liegen im Ordner `literatur/` im Projekt-Root, zusammen etwa \qty{35}{\mega\byte}. Die Einordnung, wofür eine Quelle im Projekt taugt, ist eine Bewertung der KI [KI-Ergänzung].

## 1 Überblick

Die Tabelle ordnet jede übernommene Quelle einer Stelle im Projekt zu:

| Quelle | Art und Umfang | Wofür im Projekt [KI-Ergänzung] | Datei in `literatur/` |
|:------------|:------------|:-----------------|:-----------------|
| Loviscach (2026a, 2026b, 2026c) | Skripte zur Vorlesung *Cyberphysische Systeme*, Wintersemester 2026/27 | Zustandsautomat, Regelung mit Modell, Kalman-Filter; Stoff des Aufgabenstellers | `loviscach-2026-cps-…` (drei Dateien) |
| Tira-Thompson (2009) | Technischer Bericht, Carnegie Mellon University, 6 S. | Prüfstand für Tragfähigkeit (M2), Stellungsprüfung mit Kamera-Marker, Totzone durch Reibung | `tira-thompson-cmu-digital-servo-calibration.pdf` |
| Universität Ulm (2009) | Praktikumsaufgabe, 3 S. | Servosignal mit Zahlen; Kraft aus dem Servostrom schätzen | `uni-ulm-2009-servos-praktikum.pdf` |
| Zhang (2011a, 2011b) | Vorlesungsfolien, Universität Hamburg, deutsch | Denavit-Hartenberg und inverse Kinematik für Etappe 4 | `zhang-uhh-2011-robotik-v3-…`, `…-v4-…` |
| Lynch und Park (2019) | Lehrbuch als freier Vorabdruck, 644 S. | inverse Kinematik, Gleichstrommotor und Getriebe zum Nachschlagen | `lynch-park-2019-modern-robotics-preprint.pdf` |
| Davison (o. J.) | Praktikumsblatt, Imperial College London, 4 S. | Kamera als ebener Sensor, Homographie Tisch zu Bild | `davison-imperial-practical5-planar-camera-calibration.pdf` |
| Hlaváč (o. J.) | Vorlesungsfolien, ČVUT Prag, 70 Folien | Belege für [[rc-servo-motorbauarten]] | `hlavac-cvut-actuators-in-robotics.pdf` |
| Asfour und Paus (2019) | Videoaufzeichnung, KIT, 91 Minuten | Gelenkregelung, Visual Servoing, PTP-Bahn mit Rampe | nur online |
| Sánchez Muñoz (2017) | Bachelorarbeit, Universidad de Sevilla, spanisch | Bus-Servo und RC-Servo im Vergleich, Vor- und Nachteile | `sanchez-us-tfg-herkulex-smart-servos.pdf` |
| Robotis (o. J.) | Herstellerbeschreibung des Dynamixel-Protokolls 2.0 | Paketaufbau, Halbduplex, Sammelbefehle | nur online |
| Waveshare (o. J.a, o. J.b, 2022); Feetech (o. J.) | Protokoll, Handbuch, Schaltplan und Datenblatt zum ST3215 | Bus-Servo vom selben Hersteller wie der Arm; Anschluss an einen 3,3-V-Mikrocontroller | `waveshare-…` (drei Dateien), `feetech-st3215-c044-specification.pdf` |
| Duclusaud et al. (2025) | Fachartikel, Université de Bordeaux, Vorabdruck | Reibungsmodelle und Pendel-Prüfstand für Servos | `duclusaud-2025-extended-friction-models-servo-actuators.pdf` |

## 2 Die Quellen im Einzelnen

### 2.1 Loviscach: Cyberphysische Systeme

Der Aufgabensteller hält im selben Semester die Vorlesung *Cyberphysische Systeme* und stellt die Skripte frei ins Netz (Loviscach 2026d). Drei davon passen zum Projekt:

- **Autonome Systeme und Multi-Agenten** (Loviscach 2026c, Abschnitt „Entscheidungsfindung“): Endliche Zustandsautomaten zerlegen das Verhalten in Zustände mit Übergängen bei Ereignissen; das Beispiel ist eine Lieferdrohne mit einem Zustand „Notlandung“. Verhaltensbäume beheben die Unübersichtlichkeit, wenn die Zahl der Zustände wächst. Das passt zu den drei Firmware-Zuständen und zum Sortierablauf.
- **Intelligente Regelung** (Loviscach 2026b): Modellbildung und Simulation als Grundlage, dazu MPC. In der kaskadierten Form gibt MPC Sollwerte an unterlagerte PID-Regler. Für den Arm ist das der Rahmen, in dem die Regelung im Servo die unterste Ebene bildet.
- **Das Extended Kalman Filter** (Loviscach 2026a, 5 S.): Zustand schätzen aus bekannten Stellgrößen und Sensorwerten. Das passt zur Lernwerkstatt mit `kalman_abstand`.

> [!note] Wie die Skripte entstanden sind
>
> Laut ihrem Kopf sind die Skripte von Claude-Modellen ausgearbeitet und von Loviscach gepromptet und korrigiert (Loviscach 2026a, 2026b, 2026c). Sie gelten hier als Lehrskripte des Aufgabenstellers. Für Zahlen und Grenzwerte bleiben Datenblatt und Messung die erste Quelle.

Weitere Skripte der Vorlesung liegen nur online, darunter Architektur, Sensorik und Vernetzung. Die Termine zu Safety am 18.12.2026 und zu Entwicklungsprozessen mit V-Modell und SIL/HIL-Tests am 15.01.2027 stehen noch aus (Loviscach 2026d).

### 2.2 Tira-Thompson: Kalibrieren und Modellieren digitaler Servos

Der Bericht untersucht Dynamixel-Servos (AX-12), seine Zahlen gelten also nicht für MG996R und MG90S. Übertragbar sind die Verfahren, die ausdrücklich ohne teure Messtechnik auskommen sollen (Tira-Thompson 2009, S. 1):

- **Stellung mit Kamera prüfen:** ein Karton mit einem dünnen Streifen als Marker, die Richtung des Streifens wertet die Bildverarbeitung aus (S. 2). Über sieben Servos wich die Stellung im Mittel um \qty{0,36}{\degree} vom Ziel ab (S. 3). Das ist im Kern der ArUco-Ansatz aus [[rc-servo-kinematik-aruco-erklaeren]].
- **Prüfstand für die Last:** eine starre Stange mit Aufhängepunkten, Massen von 0, 113, 200, 313 und \qty{500}{\gram} an Radien von \qtyrange{75}{150}{\milli\metre}, gehoben bis \qty{45}{\degree} über die Waagrechte und zurück (S. 4). Das ist eine Vorlage für die Tragfähigkeit in M2.
- **Totzone durch Reibung:** Unterhalb eines Mindestbefehls bewegt die Haftreibung im Getriebe den Servo nicht (S. 3). Diesen Effekt wird die Messung der Wiederholgenauigkeit zeigen.

### 2.3 Universität Ulm: Servosteuerung

Ein Aufgabenblatt aus einem Praktikum im Sommersemester 2009, kein Skript (Universität Ulm 2009). Teil 1 nennt die üblichen Zahlen: \qty{1,5}{\milli\second} für die Mitte, \qty{1}{\milli\second} und \qty{2}{\milli\second} für die Ausschläge, für größere Bereiche \qtyrange{0,7}{2,3}{\milli\second}, bei einer Periode von meist \qty{20}{\milli\second} (S. 1).

Für das Projekt wertvoller ist Teil 2 (S. 3): Der Servo regelt seine Kraft über die Einschaltdauer zwischen den Steuerpulsen. Über einen Shunt und einen Komparator wird daraus ein Digitalsignal gewonnen, aus dem sich die Kraft auf den Servo ableiten lässt. Das ist ein Weg, Last und Drehmoment am Arm ohne Kraftsensor abzuschätzen [KI-Ergänzung].

### 2.4 Zhang: Kinematik und inverse Kinematik

Zwei Foliensätze der Vorlesung *Einführung in die Robotik* der Universität Hamburg vom April 2011, auf Deutsch. Zhang (2011a) führt die Denavit-Hartenberg-Konvention ein und warnt, dass ihre Notation nicht eindeutig ist (S. 9). Zhang (2011b) zeigt am PUMA 560 eine algebraische und eine geometrische Lösung der inversen Kinematik und die Mehrdeutigkeit der Gelenkwinkel zu einem Zielpunkt (S. 1, 4, 5). Für den 4-Achsen-Arm reicht der geometrische Weg [KI-Ergänzung].

### 2.5 Lynch und Park: Modern Robotics

Das Lehrbuch liegt als Vorabdruck der aktualisierten ersten Auflage frei vor. Für das Projekt sind drei Stellen interessant (Lynch und Park 2019):

- Abschnitt 6.1, analytische inverse Kinematik (S. 219)
- Abschnitt 6.2, numerische inverse Kinematik (S. 224)
- Abschnitt 8.9.1, Gleichstrommotoren und Getriebe (S. 307)

Das Buch ist mathematisch anspruchsvoller als die Hamburger Folien und eignet sich eher zum Nachschlagen [KI-Ergänzung].

### 2.6 Davison: Kamera als ebener Sensor

Das Praktikumsblatt kalibriert eine Kamera so, dass sie Punkte auf einer Ebene vermisst (Davison o. J., Abschn. 1). Weil die Kamera fest über dem Boden steht, beschreibt eine einzige Homographie, eine 3-mal-3-Matrix, die Abbildung zwischen Bodenebene und Bild (Abschn. 6). Die Kamera am Stativ über der Arbeitsfläche ist genau dieser Fall.

### 2.7 Hlaváč: Actuators in robotics

Die Folien geben einen Überblick über Antriebe in der Robotik, RC-Servos kommen nicht vor. Sie belegen zwei Aussagen aus [[rc-servo-motorbauarten]], die dort noch als [KI-Ergänzung] stehen: Der Schrittmotor kommt mit Ein-Aus-Signalen ohne Winkelmessung aus (Hlaváč o. J., Folie 39), und der BLDC braucht für die Kommutierung meist Hallsensoren (Folie 45).

### 2.8 Asfour und Paus: Robotik I am KIT

Die Vorlesung *Robotik I* des KIT ist als Videoaufzeichnung frei zugänglich; die Folien waren nicht frei als PDF zu finden. Folge 10 aus dem Wintersemester 2019/20 passt am besten (Asfour und Paus 2019):

- Gelenkregelung als Kaskadenregelung, ab 0:07:46
- positionsbasiertes Visual Servoing, ab 0:34:14
- PTP-Steuerung mit Rampenprofil, ab 1:14:01, dazu ab 1:25:29 asynchrone und synchrone PTP-Bahnen

Die Rampen und die Frage, ob alle Achsen gleichzeitig ankommen, betreffen die Bewegungsanforderungen B und die Rampen in der Firmware.

## 3 Busfähige Roboter-Aktuatoren

Busfähige Servos, oft „Smart Servos“ genannt, hängen an einer gemeinsamen seriellen Leitung und melden Werte zurück. Der Arm des Projekts nutzt nach R2 RC-Servos mit Pulssignal; dieser Abschnitt dient dem Vergleich und der Leitfrage, ob der Arm mehr als Spielzeug ist [KI-Ergänzung].

### 3.1 Was einen Bus-Servo vom RC-Servo unterscheidet

Die Bachelorarbeit von Sánchez Muñoz (2017, Abschn. 2.3, S. 29–32) stellt beide Bauformen gegenüber, auf Spanisch:

- **Richtung der Daten:** Der RC-Servo empfängt nur das Pulssignal, zurück kommt nichts. Der Bus-Servo spricht in beide Richtungen, üblich sind TTL-Halbduplex, TTL-Vollduplex und RS-485 (S. 29–30).
- **Rückmeldung:** Stellung und Temperatur lassen sich abfragen, etwa um Überhitzung zu vermeiden. Für Roboterarme nennt die Arbeit das wesentlich, weil die Stellung jedes Gelenks bekannt sein muss (S. 30).
- **Verkabelung:** Jeder Bus-Servo hat zwei Stecker und wird mit dem nächsten verbunden; jeder braucht eine eigene ID (S. 30–31).
- **Einstellbar:** Höchstgeschwindigkeit, Stellung und Sicherheitsgrenzen lassen sich über den Bus setzen; Stellung und Geschwindigkeit können zusammen vorgegeben werden (S. 31).
- **Nachteile:** Es gibt keinen gemeinsamen Standard, wer sich für einen Hersteller entscheidet, bleibt bei dessen Protokoll und Halterungen. Sehr kleine Bauformen fehlen, und der Preis liegt deutlich über dem eines RC-Servos (Abschn. 2.3.3, S. 32).

### 3.2 Das Protokoll am Beispiel Dynamixel

Die Herstellerbeschreibung des Protokolls 2.0 legt fest (Robotis o. J., Abschn. 1, 2, 3 und 5):

- **Leitung:** asynchrone serielle Übertragung im Halbduplex mit 8 Datenbits, einem Stoppbit und ohne Parität. Alle Servos teilen sich die Leitung, der Mikrocontroller schaltet zwischen Senden und Empfangen um.
- **Befehlspaket:** Kopf `FF FF FD 00`, Paket-ID, Länge, Befehl, Parameter und eine CRC-Prüfsumme. Das Antwortpaket ist gleich gebaut und trägt zusätzlich ein Fehlerfeld.
- **Rundruf:** Die ID 254 (`0xFE`) erreicht alle Servos; geantwortet wird nur auf Ping und auf die Lesebefehle Sync Read und Bulk Read.
- **Sammelbefehle:** Sync Write und Bulk Write erreichen mehrere Servos in einem Paket, Sync Read und Bulk Read lesen mehrere aus.

### 3.3 Waveshare und Feetech: der ST3215

Waveshare, der Hersteller des Arms, verkauft mit dem ST3215 einen Bus-Servo, den Feetech baut. Sein Protokoll unterscheidet sich vom Dynamixel-Protokoll 2.0 schon im Kopf und in der Prüfsumme (Waveshare o. J.a):

- **Rahmen:** Kopf `FF FF`, ID, Länge, Befehl, Parameter und eine Prüfsumme, die die bitweise invertierte Summe der Bytes ist (S. 2–3). Ein Zeichen hat ein Startbit, acht Datenbits und ein Stoppbit, ohne Parität (S. 2).
- **Rundruf:** ID 254; außer auf PING antwortet dann kein Servo (S. 3).
- **Gleichzeitig fahren:** REG WRITE speichert einen Befehl, ACTION löst alle gespeicherten zugleich aus (S. 4, 7–8); SYNC WRITE schreibt mehrere Servos in einem Rahmen (S. 9).
- **Falle:** Servos mit Potentiometer und solche mit Magnetgeber legen Zwei-Byte-Werte in umgekehrter Reihenfolge ab (S. 2).

Das Datenblatt gilt für die Variante ST-3215-C044 mit \qty{7,4}{\volt} Nennspannung und Getriebe 1:191 (Feetech o. J.):

| Größe | Wert | Stelle |
|:---------------|:----------------------|:------|
| Spannungsbereich | \qtyrange{5}{8,4}{\volt} | S. 4, Nr. 5-1 |
| Blockiermoment bei \qty{6}{\volt} und \qty{7,4}{\volt} | \qty{12,5}{\kilo\gram\centi\metre} und \qty{16}{\kilo\gram\centi\metre} | S. 4, Nr. 5-5 |
| Blockierstrom bei \qty{6}{\volt} und \qty{7,4}{\volt} | \qty{3,2}{\ampere} und \qty{3,8}{\ampere} | S. 4, Nr. 5-6 |
| Momentkonstante | \qty{3,9}{\kilo\gram\centi\metre\per\ampere} | S. 5, Nr. 5-10 |
| Getriebe | 1:191 | S. 6, Nr. 6-10 |
| Auflösung | \qty{0,088}{\degree} je Schritt, 4096 Schritte je Umdrehung, Mitte bei 2048 | S. 6, Nr. 7-6 und 7-8 |
| Bus | ID 0 bis 253, \qty{38400}{\baud} bis \qty{1}{\mega\baud} | S. 6, Nr. 7-3 und 7-4 |
| Rückmeldung | Last, Stellung, Geschwindigkeit, Eingangsspannung, Strom, Temperatur | S. 6, Nr. 7-10 |

Waveshare bewirbt den ST3215 dagegen mit \qty{30}{\kilo\gram\centi\metre} bei \qty{12}{\volt}. Das ist eine andere Variante; vor einem Kauf ist zu klären, welche geliefert wird [KI-Ergänzung].

Wie ein Mikrocontroller mit \qty{3,3}{\volt} an die eine Datenleitung kommt, zeigt der Schaltplan von Waveshare (2022): Zwei Tri-State-Puffer SN74LVC1G125 und SN74LVC1G126 legen je nach Signal TXEN entweder den Sendeausgang oder den Empfangseingang auf die Leitung. Das Handbuch beschreibt vor allem die Treiberplatine mit ESP32, ihre Weboberfläche und die Arduino-Beispiele (Waveshare o. J.b). Daraus wichtig: Servos mit gleicher ID stören sich bei der Abfrage. Deshalb wird jeder einzeln angeschlossen und umnummeriert, bevor er in die Kette kommt (S. 15–16).

### 3.4 Messen und Modellieren

Duclusaud et al. (2025) bestimmen die Reibung von Servos an einem Pendel-Prüfstand: ein starrer Arm der Länge $l$ mit einer Punktmasse am Ende (S. 2). Sie vergleichen das übliche Modell aus Haft- und Gleitreibung mit erweiterten Modellen, die den Stribeck-Effekt und eine lastabhängige Reibung berücksichtigen, an Dynamixel MX-64 und MX-106 und an zwei Antrieben eRob80 mit Wellgetriebe. An zweigelenkigen Armen sagen die erweiterten Modelle die Bewegung deutlich genauer voraus (S. 1, Abb. 1). Für die Tragfähigkeit in M2 ergänzt der Prüfstand den von Tira-Thompson (2009, S. 4) [KI-Ergänzung].

### 3.5 Was das für den Arm bedeutet

Die folgenden Punkte sind Schlüsse der KI aus den Quellen, keine Ergebnisse [KI-Ergänzung]:

- **Rückmeldung:** Ein Bus-Servo meldet Stellung, Last und Strom. Die Ist-Stellung wäre ohne Kamera bekannt, und über die Momentkonstante ließe sich das Moment aus dem Strom schätzen; die Reibung im Getriebe verfälscht diese Schätzung, wie Duclusaud et al. (2025) zeigen.
- **Versorgung:** Schon ein ST-3215-C044 zieht blockiert \qtyrange{3,2}{3,8}{\ampere}. Der 5-V-Regler des HAT liefert nach R7 höchstens \qty{3}{\ampere} für alle Servos. Bus-Servos bräuchten eine eigene Versorgung; der Spannungsbereich passt zu den \qty{7,0}{\volt} des Labornetzteils aus R6.
- **Anschluss:** Der XIAO hätte mit einem UART und der Halbduplex-Schaltung aus Waveshare (2022) eine passende Schnittstelle; der PCA9685 fiele weg.
- **Grenze:** R2 legt den Arm mit MG996R und MG90S fest. Bus-Servos wären ein Umbau und gehören deshalb als offene Frage in die Anforderungen, nicht in eine Etappe.

## 4 Geprüft und nicht übernommen

Drei Einträge der Ausgangsliste halten der Prüfung nicht stand:

| Quelle | Was die Liste behauptete | Was tatsächlich drinsteht |
|:-----------|:----------------|:--------------------|
| Hoffmann (o. J.) | Hochschul-Grundlagen zu Motor und Elektronik im RC-Servo | Werbetext eines Servoherstellers; Getriebe, Potentiometer und Elektronik fehlen, die Angaben zu den Anschlussdrähten widersprechen sich |
| Brodtmann (2012) | Tutorial zum Unterschied Modellbau-Servo und Servoantrieb | private Fachschrift ohne Hochschule; Modellbau-Servos klammert sie ausdrücklich aus |
| Oubbati (2007) | Servomotoren als Aktoren im Roboter | Skript zu mobilen Robotern; Servomotoren und Denavit-Hartenberg kommen nicht vor |

Die Ausgangsliste nannte außerdem eine Publikation zur Modellierung von Dynamixel-Servos aus der Neurorobotik. Gefunden wurde sie so nicht; inhaltlich passt der Bericht von Tira-Thompson (2009). Die Robot Academy der Queensland University of Technology war am 06.12.2026 nicht erreichbar. Bei der Recherche zu Bus-Servos fielen zwei Funde weg: Das Handbuch zum Dynamixel AX-12 auf einer Kursseite der Northeastern University ist nicht mehr online, und die Kopie der Protokollbeschreibung an der Universität Aalborg lieferte keine PDF-Datei.

# Quellen

Alle Webseiten abgerufen am 06.12.2026. Heruntergeladene Dateien liegen in `literatur/`.

Asfour, T.; Paus, F. (2019): *Robotik I – Einführung in die Robotik*, Folge 10, Vorlesung vom 25.11.2019. Videoaufzeichnung, Karlsruher Institut für Technologie, Wintersemester 2019/20, 1:31:30. KIT-Bibliothek DIVA-2019-919. Online unter [medienportal.bibliothek.kit.edu](https://medienportal.bibliothek.kit.edu/details/DIVA-2019-919).

Brodtmann, N. L. (2012): *Servomotore und deren Ansteuerung.* Tutorial, Stand 08.08.2012, 13 S. Online unter [cnc-mac.de](http://www.cnc-mac.de/Servomotore_und_deren_Ansteuerung_Tutorial_04.pdf). Nicht heruntergeladen.

Davison, A. (o. J.): *Robotics, Practical 5: Planar Camera Calibration.* Praktikumsblatt, Imperial College London, 4 S. Online unter [doc.ic.ac.uk](https://www.doc.ic.ac.uk/~ajd/Robotics/RoboticsResources/questions5.pdf).

Duclusaud, M.; Passault, G.; Padois, V.; Ly, O. (2025): *Extended Friction Models for the Physics Simulation of Servo Actuators.* Vorabdruck arXiv:2410.08650, Fassung 4 vom 04.11.2025, 7 S. Université de Bordeaux. Online unter [arxiv.org](https://arxiv.org/abs/2410.08650v4).

Feetech (o. J.): *Product Specification ST-3215-C044.* Shenzhen Feetech RC Model Co., Ltd., Ausgabe A/0, 13 S., chinesisch und englisch. Online beim Händler unter [akizukidenshi.com](https://akizukidenshi.com/goodsaffix/ST-3215-C044%20SEPC.pdf).

Hlaváč, V. (o. J.): *Actuators in robotics.* Vorlesungsfolien, Czech Technical University in Prague, Czech Institute of Informatics, Robotics, and Cybernetics, 70 Folien. Online unter [people.ciirc.cvut.cz](https://people.ciirc.cvut.cz/~hlavac/TeachPresEn/55AutonomRobotics/060ActuatorsForRobots.pdf).

Hoffmann, W. (o. J.): *Was steckt in einem RC-Servo?* RC OMG Germany. Online unter [jimcontent.com](https://s23cedd1d6d096e94.jimcontent.com/download/version/1696507428/module/8321075163/name/Was%20steckt%20in%20einem%20RC%20Servo%20Dt.pdf). Nicht heruntergeladen.

Loviscach, J. (2026a): *Das Extended Kalman Filter (EKF).* Skript zur Vorlesung Cyberphysische Systeme, Stand 28.10.2026, 5 S. Online unter [j3l7h.de](https://j3l7h.de/lectures/2627ws/Cyberphysische_Systeme/Skripte/Extended_Kalman_Filter.pdf).

Loviscach, J. (2026b): *Intelligente Regelung.* Skript zur Vorlesung Cyberphysische Systeme, Version 2026-11-07. Word-Datei. Online unter [j3l7h.de](https://j3l7h.de/lectures/2627ws/Cyberphysische_Systeme/Skripte/Intelligente_Regelung.docx).

Loviscach, J. (2026c): *Autonome Systeme und Multi-Agenten.* Skript zur Vorlesung Cyberphysische Systeme, Version 2026-11-30. Word-Datei. Online unter [j3l7h.de](https://j3l7h.de/lectures/2627ws/Cyberphysische_Systeme/Skripte/Autonome_Systeme.docx).

Loviscach, J. (2026d): *Cyberphysische Systeme: Themen und Termine.* Wintersemester 2026/27. Online unter [j3l7h.de](https://j3l7h.de/lectures/2627ws/Cyberphysische_Systeme/ThemenUndTermine.html).

Lynch, K. M.; Park, F. C. (2019): *Modern Robotics: Mechanics, Planning, and Control.* Vorabdruck der aktualisierten 1. Aufl., Stand 30.12.2019, 644 S. Druckfassung Cambridge University Press 2017. Online unter [hades.mech.northwestern.edu](https://hades.mech.northwestern.edu/images/2/25/MR-v2.pdf).

Oubbati, M. (2007): *Robotik – Skript zur Vorlesung.* Institut für Neuroinformatik, Universität Ulm, Wintersemester 2007. Online unter [uni-ulm.de](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.130/Arbeitsgruppen/Robotics/Robotik/Robotik-Skript_07-08.pdf). Nicht heruntergeladen.

Robotis (o. J.): *DYNAMIXEL Protocol 2.0.* e-Manual. Online unter [emanual.robotis.com](https://emanual.robotis.com/docs/en/dxl/protocol2/). Webseite, nicht heruntergeladen.

Sánchez Muñoz, J. M. (2017): *Evaluación experimental de servo motores para robótica aérea.* Trabajo Fin de Grado, Departamento de Ingeniería de Sistemas y Automática, Universidad de Sevilla, 121 S., spanisch. Online unter [biblus.us.es](https://biblus.us.es/bibing/proyectos/abreproy/91345/fichero/Memoria+TFG+Jos%C3%A9+Manuel+S%C3%A1nchez.pdf).

Tira-Thompson, E. (2009): *Digital Servo Calibration and Modeling.* Technical Report CMU-RI-TR-09-41, Robotics Institute, Carnegie Mellon University, 6 S. Das Jahr steht nur in der Berichtsnummer. Online unter [publications.ri.cmu.edu](https://publications.ri.cmu.edu/storage/publications/pub_files/2009/3/CMU-RI-TR-09-41.pdf).

Universität Ulm (2009): *Servosteuerung.* Praktikumsaufgabe, Sommersemester 2009, 3 S., ohne Verfasser. Online unter [uni-ulm.de](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.050/vorlesungen/sose09/lrob/servos.pdf).

Waveshare (2022): *Bus servo control circuit.* Schaltplan, Rev. 1.0 vom 31.05.2022, 1 Blatt. Online unter [files.waveshare.com](https://files.waveshare.com/wiki/CF35-12/Bus_servo_control_circuit.pdf).

Waveshare (o. J.a): *Communication Protocol User Manual.* Protokoll der Serial-Bus-Servos, 12 S. Online unter [files.waveshare.com](https://files.waveshare.com/upload/2/27/Communication_Protocol_User_Manual-EN%28191218-0923%29.pdf).

Waveshare (o. J.b): *ST3215 Servo User Manual.* Handbuch mit der Treiberplatine Servo Driver with ESP32, 26 S. Online unter [files.waveshare.com](https://files.waveshare.com/upload/f/f4/ST3215_Servo_User_Manual.pdf).

Zhang, J. (2011a): *Einführung in die Robotik*, Vorlesung vom 19. April 2011: Kinematik-Gleichungen. Folien, Universität Hamburg, Fachbereich Informatik, Arbeitsbereich TAMS, 14 S. Online unter [tams.informatik.uni-hamburg.de](https://tams.informatik.uni-hamburg.de/lectures/2011ss/vorlesung/Introduction_to_robotics/folien/Vorlesung3_druck2to1.pdf).

Zhang, J. (2011b): *Einführung in die Robotik*, Vorlesung vom 26. April 2011: Inverse Kinematik von Manipulatoren. Folien, Universität Hamburg, Fachbereich Informatik, Arbeitsbereich TAMS, 19 S. Online unter [tams.informatik.uni-hamburg.de](https://tams.informatik.uni-hamburg.de/lectures/2011ss/vorlesung/Introduction_to_robotics/folien/Vorlesung4_druck2to1.pdf).
