---
titel: "Fahrzeugtechnik und Robotik – Software, Standards und Lernprioritäten"
untertitel: "Lernplan für einen CAN-Prüfstand und mobile Roboter · Ausgabe 3"
typ: leitfaden
tags: [fahrzeugtechnik, robotik, software, can]
---

# Fahrzeugtechnik und Robotik – Software, Standards und Lernprioritäten

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

**Leitfrage · Wie lässt sich eine Fahrzeug- oder Roboterfunktion vom Modell bis zum geprüften Mikrocontroller entwickeln?**

Als erste durchgängige Aufgabe eignet sich die abstandsabhängige Motorfreigabe am CAN-Lernprüfstand. Die Messdaten lassen sich in Python auswerten, die Betriebszustände in Stateflow modellieren und die Freigabelogik in C17 testen. Anschließend lässt sich dieselbe Prüfmethode auf den mobilen Roboter übertragen.

Die Versionsangaben und Lernprioritäten sind eigene Empfehlungen für die Projektarbeit. Die Geräte und Versionskombinationen dienen als Beispiele. **P1** bedeutet jetzt praktisch anwenden, **P2** im nächsten Projektschritt vertiefen und **P3** bei konkretem Bedarf ergänzen.

## Wie die vier Leitfäden zusammenarbeiten

| Frage | Dokument | Ergebnis |
|----------------------------|-------------------------------|-----------------------------------------|
| Was soll die Funktion leisten? | Dieser Lernplan, Abschnitt 3 | Anforderung CAN-01 und sieben erwartete Ergebnisse |
| Wie heißen die Eingaben? | [Namenskonventionen](namenskonventionen_fahrzeugtechnik_robotik.md) | `sample_age_ms`, `is_sample_valid`, nach demselben Muster `distance_mm` |
| Wo steht die genaue Grenze? | [Kommentarregeln](kommentar_konventionen_fahrzeugtechnik_robotik.md) | Vertrag am öffentlichen Funktionskopf mit Einheit und Vergleichsoperator |
| Wie wird eine Änderung geprüft? | [Lokale Tests und Git](Python-C-Cpp-lokal-testen-mit-Git.md) | Grundfälle T01 bis T07 und Zusatzfälle Z01 bis Z03 prüfen, Ergebnisse festhalten und gezielt committen |

Für die praktische Reihenfolge zuerst eine Sprachvariante testen, danach dieselben Daten in weiteren Varianten vergleichen. Die Funktionssignatur für die jeweilige Sprache dabei beibehalten.

## 1. Software und Sprachversionen

Für die erste Messreihe reichen ein Notebook in JupyterLab (Project Jupyter 2026), NumPy für die Berechnung (NumPy o. J.) und Matplotlib für die Darstellung (Matplotlib o. J.). SciPy ergänzt die Auswertung etwa um Filter (SciPy 2026).

| Werkzeug | Empfohlener Stand | Einsatzgebiet und erstes Lernziel | Priorität |
|--------------------------|---------------------|---------------------------------------|--------------|
| Python | 3.13.x | MacBook mit MATLAB R2026a und Messdatenauswertung | P1 |
| Python | 3.12.x | Gemeinsame Sprachversion für R2025b und R2026a bei getrennten Installationen | P1 bei zwei Macs |
| JupyterLab | 4.x | Versuchsablauf, Berechnung und Ergebnis in einem Notebook dokumentieren | P1 |
| NumPy | 2.x | Messreihen als Arrays verarbeiten und Einheiten umrechnen | P1 |
| SciPy | 1.x | Messdaten filtern und Modellparameter bestimmen | P1 |
| Matplotlib | 3.x | Sollwert, Istwert und Fehler über der Zeit darstellen | P1 |
| C | C17, auch C18 genannt | CAN-Daten dekodieren, Wertebereiche und Zeitüberschreitungen prüfen | P1 |
| MATLAB Home und Simulink | R2026a | Dynamisches Modell aufbauen und mit Messdaten vergleichen | P1 |
| Stateflow | R2026a | Zustände, Übergänge und Fehlerreaktionen modellieren | P1 |
| Simscape und Simscape Electrical | R2026a | Motor und Stromversorgung physikalisch modellieren | P1 |
| Control System Toolbox | R2026a | Regelkreis auslegen und Sprungantwort bewerten | P1 |
| C++ und ROS 2 Jazzy | C++17 | Auf dem Raspberry Pi 5 Sensordaten verarbeiten und Odometrie prüfen | P2 |
| C++ und ROS 2 Lyrical | C++20 | Auf dem MacBook einen getrennten Entwicklungsstand testen | P2 |
| C | C23 | Neue Sprachfunktionen mit dem verwendeten Compiler erproben | P3 |
| Python | 3.14.x | Separate Umgebung für eigenständige Notebooks | P3 |

### Welche Versionen gehören zusammen?

- **MATLAB und Python.** MathWorks unterstützt für die Python-Schnittstelle und MATLAB Engine in R2026a Python 3.9 bis 3.13 und ab R2026b auch 3.14 (MathWorks o. J.a). Für eine neue gemeinsame Umgebung mit R2026a ist 3.13 die höchste unterstützte Version.
- **MacBook und iMac.** R2026a läuft lokal auf dem MacBook mit Apple Silicon. Für den Intel-iMac ist R2025b die letzte unterstützte MATLAB-Ausgabe (MathWorks o. J.b). Wenn beide Macs dieselbe Python-Version mit ihrer jeweiligen MATLAB-Ausgabe nutzen sollen, bietet sich 3.12 an.
- **ROS 2.** Die Python-Version der jeweiligen ROS-Installation beibehalten. Für die Notebook-Arbeit eine eigene virtuelle Umgebung verwenden. Jazzy setzt auf C++17 (Open Robotics o. J.a, Abschn. C++), Lyrical auf C++20 (Open Robotics o. J.b, Abschn. C++). Beide Entwicklungsumgebungen getrennt bauen und testen.
- **ESP32-S3.** Die Programmiersprache hängt auch vom Projekt ab. Arduino-Sketches verwenden C++. Für neue, unabhängig testbare C-Module eignet sich C17. ESP-IDF 6.1.1 übersetzt C ohne eigene Angabe als C23 mit GNU-Erweiterungen (Espressif o. J., Abschn. C Version), C17 ist deshalb ausdrücklich einzustellen. Vor Änderungen in PlatformIO die Framework-Version und die Compileroptionen prüfen.
- **Reproduzierbarkeit.** Angaben mit x, etwa 4.x, bezeichnen Versionsreihen. Was nach einem Test ins Versuchsprotokoll gehört, steht in Abschnitt 6.

### Was bedeutet ein zusätzlicher Testlauf?

| Einsatz | Grundstand | Zusätzlicher Vergleich |
| --- | --- | --- |
| CAN-01 auf dem Entwicklungsrechner | C17 und Python | C23 prüft die Übersetzbarkeit mit einem neueren Sprachstand. |
| C++-Übung | C++17 wie beim Jazzy-Lernpfad | C++20 als Vorbereitung auf Lyrical. Ein Einzeltest prüft keine ROS-Integration. |
| ROS 2 | Jazzy auf dem Pi 5 unverändert | Lyrical separat aufbauen, mit eigenem Build-Verzeichnis und passender Systemumgebung. |
| Mikrocontroller | Tatsächliche Toolchain des Projekts | Erst nach dem Rechnertest auf dem Zielsystem Timing und Ein-/Ausgänge prüfen. |

Für den Versionsvergleich den Sprachmodus ausdrücklich auswählen. Ein erfolgreicher C23-Lauf macht C23 weder zur Voraussetzung des C17-Moduls noch zum Nachweis einer MISRA-Prüfung. Bei C-Quellen mit C++-Tests das C-Modul als C übersetzen und die Schnittstelle für den C++-Aufrufer mit C-Sprachbindung bereitstellen.

## 2. Standards und Richtlinien

| Dokument | Was regelt es? | Praktische Anwendung | Priorität |
|------------------------|--------------------------|------------------------------------|--------------|
| ISO/IEC 9899:2018 · C17 (Free Software Foundation o. J.) | Syntax und Verhalten der Sprache C | Datentypen, Zeiger und Ganzzahlarithmetik verstehen | P1 |
| MISRA C:2025 | Regeln und Empfehlungen zur Verwendung von C in kritischen Systemen | Typumwandlungen, Speicherzugriffe und Kontrollfluss prüfen | P2 |
| ISO 26262:2018, besonders Teil 6 | Funktionale Sicherheit bei der Entwicklung von Fahrzeugsoftware | Anforderungen mit Entwurf, Implementierung und Tests verknüpfen | P2 |
| ISO/IEC 9899:2024 · C23 (Free Software Foundation o. J.) | Neuere Ausgabe des C-Sprachstandards | Neue Funktionen getrennt auf Compilerunterstützung prüfen | P3 |

MISRA C:2025 deckt laut Herausgeber C11, C18 und frühere C-Versionen ab (MISRA o. J.). Deshalb ist C17 für die MISRA-Übungen die geeignete Grundlage. Die Einhaltung von Codierregeln allein belegt keine funktionale Sicherheit.

## 3. Was behandelt ISO 26262 Teil 6?

**ISO 26262-6:2018 – Produktentwicklung auf Softwareebene** beschreibt, wie sicherheitsbezogene Anforderungen an Fahrzeugsoftware spezifiziert, umgesetzt und überprüft werden. Funktionale Sicherheit betrifft hier Risiken, die durch Fehlverhalten elektrischer oder elektronischer Fahrzeugsysteme entstehen können.

Gelesen sind nur Inhaltsverzeichnis und Katalogeintrag der Norm. Die Normenreihe richtet sich an sicherheitsbezogene Systeme in Serienstraßenfahrzeugen (ISO 26262-6:2018, Katalogeintrag). Am Lernprüfstand dient der Ablauf als Lernmethode. Für den Roboter oder den Prüfstand ergibt sich daraus keine automatische Einstufung nach ISO 26262.

### Vom Sicherheitsziel zum Test

Die linke Spalte folgt den Abschnitten 5 bis 11 der Norm (ISO 26262-6:2018, Inhaltsverzeichnis), die Übertragung ist [KI-Ergänzung]:

| Arbeitsschritt nach Teil 6 | Übertragung auf den CAN-Lernprüfstand | Ergebnis für das Laborheft |
|-------------------------------|-------------------------------------------|--------------------------|
| Entwicklung vorbereiten | Werkzeuge, Codierregeln und Prüfverfahren festlegen | Prüfplan |
| Software-Sicherheitsanforderungen festlegen | Definieren, wann ein Abstandswert ungültig oder veraltet ist und wie schnell die Software reagieren muss | Nummerierte Anforderung |
| Softwarearchitektur entwerfen | CAN-Empfang, Datenprüfung, Freigabe und Motorausgabe trennen | Blockdiagramm und Schnittstellen |
| Softwareeinheiten entwerfen und implementieren | Freigabefunktion mit Abstand, Gültigkeit und Datenalter als Eingaben entwickeln | C17-Modul |
| Einzelne Einheiten verifizieren | Grenzwerte und Fehlerfälle mit vorgegebenen Eingaben testen | Automatisierte Modultests |
| Software integrieren und verifizieren | Zusammenspiel von CAN-Empfang, Zeitüberwachung und Freigabe testen | Protokoll mit Zeitstempeln |
| Eingebettete Software testen | Verhalten auf dem ESP32-S3 am abgesicherten Prüfstand überprüfen | Messkurve und Soll-Ist-Vergleich |

**Verifikation** bedeutet hier, anhand von Prüfungen nachzuweisen, dass eine festgelegte Anforderung erfüllt ist. **Rückverfolgbarkeit** bedeutet, vom Testergebnis über den Testfall bis zur ursprünglichen Anforderung zurückgehen zu können.

### Übung CAN-01 · Wann muss die Motorfreigabe entfallen?

Die folgenden Werte sind frei gewählte Übungswerte für eine Simulation. Sie sind keine Vorgaben der ISO 26262 und keine Freigabe für einen realen Antrieb.

**Anforderung CAN-01.** Bei fehlender Nachricht, ungültigem Messwert, einem Abstand von höchstens 200 mm, einem negativen Datenalter oder einem Datenalter ab 50 ms muss die Freigabelogik bei ihrer nächsten Ausführung den Sollwert auf 0 % setzen. Das gilt auch beim Start vor der ersten gültigen Nachricht. Für die Übung liegt ein Fahrwunsch von 50 % an. Alle übrigen Freigaben gelten als erfüllt.

| Test | Abstand | Alter | Messwert gültig | Sollwert |
|---------------------------------|-------------:|---------------:|------------------|------------------:|
| T01 · Start ohne Nachricht | – | – | Nein | 0 % |
| T02 · Knapp oberhalb der Grenze | 201 mm | 49 ms | Ja | 50 % |
| T03 · Exakt an der Abstandsgrenze | 200 mm | 10 ms | Ja | 0 % |
| T04 · Unterhalb der Grenze | 199 mm | 10 ms | Ja | 0 % |
| T05 · Ungültiges Signal | 500 mm | 10 ms | Nein | 0 % |
| T06 · Zeitgrenze erreicht | 500 mm | 50 ms | Ja | 0 % |
| T07 · Nachricht ausgeblieben | 500 mm | 60 ms | Ja | 0 % |

### Eindeutiger Vertrag für alle Sprachvarianten

Bei Freigabe übernimmt die Funktion den angeforderten Fahrwunsch, sonst liefert sie 0 %. In der Tabelle beträgt der Fahrwunsch 50 %.

Im Testmodell zeigt `has_sample` den Empfang an, `is_sample_valid` beschreibt die Signalqualität der zuletzt empfangenen Nachricht. Bei T01 bleiben Abstand und Alter unbenutzt. Für T05 liegt eine Nachricht vor, deren Inhalt ungültig ist. Bei T06 und T07 war das Signal gültig, ist jetzt aber zu alt.

Ein negatives Alter weist auf einen Zeitstempel in der Zukunft hin. Die Beispiele prüfen das vorzeichenbehaftete Alter direkt. Verwendet eine eigene Umsetzung einen vorzeichenlosen Datentyp, muss sie die Zeitangaben bereits vor der Subtraktion prüfen.

**Freigabe** gilt genau dann, wenn alle vier Bedingungen erfüllt sind:

```text
has_sample AND is_sample_valid AND distance_mm > 200 AND 0 <= sample_age_ms < 50
```

| Größe | Letzter gesperrter bzw. freigegebener Wert | Nächster ganzzahliger Wert |
|---------------------------|------------------------------------------|-------------------------------|
| Abstand bei 10 ms | 200 mm → 0 % | 201 mm → 50 % |
| Alter bei 500 mm | 49 ms → 50 % | 50 ms → 0 % |

In beiden Zeilen liegt eine gültige Nachricht vor. Vergleiche T03 mit **Z01** und **Z02** mit T06. In jedem Paar ändert sich genau eine Eingabe. **Z03** prüft, dass ohne Empfang selbst bei scheinbar gültigen Restdaten keine Freigabe erfolgt. Alle zehn Fälle stehen in der Liste `cases` im [Leitfaden zum lokalen Testen](Python-C-Cpp-lokal-testen-mit-Git.md).

**Abgleich mit den Namenskonventionen.** Dort gilt für die eigenständige Übung `sample_age_ms <= max_age_ms` mit einem eingeschlossenen Höchstalter von 30 ms. CAN-01 verwendet eine Ausschaltgrenze von 50 ms. Ein direkter Aufruf von `wheel_is_sample_fresh(age, 50)` würde T06 falsch bewerten. Für CAN-01 eignet sich der Name `timeout_ms` zusammen mit `sample_age_ms < timeout_ms`.

### Zeitverhalten

Bei 100 Hz beträgt die nominelle Zyklusdauer 10 ms. Die Zeitgrenze von 50 ms entspricht fünf solchen Intervallen. Der tatsächliche Zeitpunkt der Reaktion hängt auch von der Lage des Empfangszeitpunkts im Zyklus und von Verzögerungen ab. Bei idealem Zeitraster treffe eine gültige Nachricht mit 500 mm bei 3 ms ein. Ohne weitere Nachrichten beträgt das Alter bei der Prüfung nach 50 ms erst 47 ms und nach 60 ms bereits 57 ms. Erst dann sperrt die Logik. Empfang, Prüfzeitpunkt und Änderung am Ausgang im Versuch getrennt erfassen. Eine neue ungültige Nachricht sperrt bereits beim nächsten Aufruf, auch wenn die alte gültige Nachricht jünger als 50 ms ist.

**Entscheidende Grenze des Beispiels.** Ein Sollwert von 0 % beweist keinen mechanischen Stillstand. Bremsverhalten, Restbewegung, zulässige Gesamtreaktionszeit und Wiederanlauf benötigen eigene Anforderungen und Prüfungen. Die Testtabelle enthält erwartete Ergebnisse, keine Messwerte.

## 4. Lernaufgaben nach Projekt

| Projekt | Werkzeug und Lernschwerpunkt | Überprüfbares Ergebnis | Priorität |
|-----------------------|--------------------------|-------------------------------------|--------------|
| CAN-Lernprüfstand | C17, Stateflow, Python | T01 bis T07 im Modell und im C-Modul vergleichen, Abweichungen protokollieren | P1 |
| AMR · autonomer mobiler Roboter | ESP32-S3, FreeRTOS | Zykluszeiten messen und die aus Raddrehungen berechnete Wegstrecke mit einer Referenzstrecke vergleichen | P1 |
| RC-Servo-Roboterarm | JupyterLab, NumPy, MATLAB | Drehmoment bei 130 mm Hebelarm berechnen und Messreihen für 14 g und 26 g vergleichen | P1 |
| Zehnkanal-Schaltmodul | C oder C++, PlatformIO, Oszilloskop | Taster entprellen und die Zuordnung aller zehn Kanäle eines Moduls prüfen | P1 |
| Akku und Batteriemanagement | Simscape Electrical, Stateflow | Unterspannung und Sensorausfall im Modell simulieren und Zustandsverlauf dokumentieren | P2 |
| Solarnachführung | MATLAB, Simulink, Stateflow | Sollwinkel und gemessene Neigung vergleichen, Fehlerfall simulieren | P2 |
| AMR · Auswertung auf dem Pi 5 | ROS 2 Jazzy, C++17 | Sensordaten verarbeiten und die Odometrie an derselben Referenzstrecke prüfen | P2 |
| AMR · paralleler Entwicklungsstand | ROS 2 Lyrical, C++20 | Aufgezeichnete Sensordaten mit beiden Softwareständen auswerten, ohne den Pi 5 umzustellen | P2 |

## 5. Werkzeuge und optionale Erweiterungen

Git dokumentiert den Entwicklungsstand pro Projekt. CMake organisiert den Bau von C- und C++-Programmen. Für Tests eignen sich pytest für Python und GoogleTest für C++ oder eingebundene C-Module. PlatformIO und ESP-IDF unterstützen die Mikrocontrollerentwicklung. Linux und Docker helfen, ROS-Umgebungen voneinander zu trennen. KiCad und FreeCAD ergänzen die Arbeit an Elektronik und Mechanik.

Für kleine Trainingsbeispiele im Deep Learning zuerst die Laufzeit auf der CPU messen. Für den Vergleich mit einer GPU dasselbe Modell, dieselben Daten und dieselbe Batchgröße verwenden. Die Aufwärmphase getrennt erfassen.

Die erste CAN-Übung lässt sich allein mit C17 und Python bearbeiten. Für den Modellvergleich zuerst mit `ver` in MATLAB prüfen, ob Simulink und Stateflow installiert sind, und die Lizenzverfügbarkeit beim Start prüfen. Für spätere Aufgaben kommen folgende Home-Erweiterungen infrage (MathWorks o. J.c):

| Erweiterung | Zukauf sinnvoll, sobald … |
|---|---|
| Robotics System Toolbox | die Gelenkwinkel für vorgegebene Greiferpositionen berechnet werden sollen. |
| Simscape Multibody | Gelenke, Massen und Bewegung des Roboterarms als mechanisches Modell benötigt werden. |
| ROS Toolbox | MATLAB oder Simulink direkt mit dem ROS-2-System kommunizieren soll. |
| Navigation Toolbox | Lokalisierung, Kartenaufbau und Pfadplanung im Mittelpunkt stehen. |
| Simscape Driveline | Getriebe und Antriebsstränge modelliert werden sollen. |

## 6. Was gehört ins Laborheft?

Pro Lauf Projekt und Variante, Git-Commit samt lokalen Änderungen, Betriebssystem, Compiler mit Sprachmodus oder Python-Interpreter, genaue Paketversionen, Test-ID, Eingaben, Sollwert, Istwert und Ergebnis festhalten. Bei mehreren Repositories auch den Stand der zentralen Tests erfassen. Ein Referenzlauf, ein Test der eigenen Lösung und eine Hardwaremessung sind getrennte Nachweise.

# Quellen

Alle Webseiten abgerufen am 01.01.2027.

Espressif (o. J.): *C Support.* ESP-IDF Programming Guide v6.1.1, ESP32-S3. Online unter [docs.espressif.com](https://docs.espressif.com/projects/esp-idf/en/stable/esp32s3/api-guides/c.html).

Free Software Foundation (o. J.): *Language Standards Supported by GCC.* Using the GNU Compiler Collection, Abschn. 2. Online unter [gcc.gnu.org](https://gcc.gnu.org/onlinedocs/gcc/Standards.html).

ISO 26262-6:2018: *Road vehicles – Functional safety – Part 6: Product development at the software level.* Gelesen sind nur das Inhaltsverzeichnis, online unter [din.de](https://www.din.de/de/mitwirken/normenausschuesse/naautomobil/veroeffentlichungen/wdc-beuth:din21:300423967/toc-3032791/download), und der Katalogeintrag, online unter [boutique.afnor.org](https://www.boutique.afnor.org/standard/iso-26262-62018/road-vehicles-functional-safety-part-6-product-development-at-the-software-level/article/870323/xs128657).

MathWorks (o. J.a): *Versions of Python Compatible with MATLAB Products by Release.* Online unter [mathworks.com](https://www.mathworks.com/support/requirements/python-compatibility.html).

MathWorks (o. J.b): *MATLAB on Apple Silicon Macs.* Online unter [de.mathworks.com](https://de.mathworks.com/support/requirements/apple-silicon.html).

MathWorks (o. J.c): *Neue Jahreslizenz für MATLAB.* Produktliste zur Home-Lizenz. Online unter [de.mathworks.com](https://de.mathworks.com/store/products/home/ML).

Matplotlib (o. J.): *Matplotlib documentation.* Version 3.11.2. Online unter [matplotlib.org](https://matplotlib.org/stable/).

MISRA (o. J.): *MISRA C.* Online unter [misra.org.uk](https://misra.org.uk/misra-c/).

NumPy (o. J.): *NumPy Documentation.* Online unter [numpy.org](https://numpy.org/doc/).

Open Robotics (o. J.a): *Code style and language versions.* ROS 2 Documentation, Jazzy, gelesen im Quelltext. Online unter [github.com](https://github.com/ros2/ros2_documentation/blob/jazzy/source/The-ROS2-Project/Contributing/Code-Style-Language-Versions.rst).

Open Robotics (o. J.b): *Code style and language versions.* ROS 2 Documentation, Lyrical, gelesen im Quelltext. Online unter [github.com](https://github.com/ros2/ros2_documentation/blob/lyrical/source/The-ROS2-Project/Contributing/Contributing-to-code/Code-Style-Language-Versions.rst).

Project Jupyter (2026): *jupyterlab.* Python-Paket, Version 4.7.0 vom 14.12.2026. Online unter [pypi.org](https://pypi.org/project/jupyterlab/).

SciPy (2026): *Signal processing (scipy.signal).* SciPy v1.18.0 Manual, 19.06.2026. Online unter [docs.scipy.org](https://docs.scipy.org/doc/scipy/reference/signal.html).
