---
titel: "Python, C und C++ lokal testen und mit Git sichern"
untertitel: "Übung CAN-01 · Ausgabe 3"
typ: leitfaden
tags: [python, c, cpp, git, can]
---

# Python, C und C++ lokal testen und mit Git sichern

**KI:** Codex · **Version:** 2026-12-28

**Leitfrage – Ist die eigene Änderung getestet und landet genau diese Änderung im richtigen Repository?**

CAN-01 simuliert eine Motorfreigabe ([Lernplan und Testtabelle CAN-01](Fahrzeugtechnik-Robotik-Software-und-Standards.md)). Eine Nachricht muss vorliegen, gültig und jünger als 50 ms sein. Der Abstand muss über 200 mm liegen. Die Grenze selbst entscheidet in beiden Fällen gegen die Freigabe. Alle Werte sind für die Übung gewählt. Der Test läuft vollständig auf dem Rechner und steuert keine Hardware.

## 1. Arbeitsverzeichnis prüfen

Verwende einen neuen Übungsordner außerhalb bestehender Repositories. Unter macOS oder Linux brauchst du Python 3.8 oder neuer, Git und für Abschnitt 3 je einen C- und C++-Compiler. Alle Beispiele laufen ohne externe Testbibliothek und ohne Makefile.

```bash
mkdir can01-uebung && cd can01-uebung && git init
pwd
git rev-parse --show-toplevel
git status --short
python3 --version
cc --version
c++ --version
```

Beide Pfade müssen den Übungsordner bezeichnen. Existiert er schon, wähle einen freien Namen und wiederhole die Einrichtung.

## 2. Unabhängiger Vergleich für CAN-01

Speichere die beiden folgenden Blöcke in dieser Reihenfolge als **eine Datei** `test_can01.py`. Sage die Ergebnisse für T03 und Z01 voraus. Der Fahrwunsch beträgt in den zehn Fällen jeweils 50 %.

### Funktion und feste Erwartungswerte

```python
"""Prüfe CAN-01 in Python und wahlweise in übersetzten Programmen."""

import subprocess
import sys

STOP_DISTANCE_MM = 200
TIMEOUT_MS = 50
REQUEST_PCT = 50


def reference_command_pct(
    has_sample: bool, is_sample_valid: bool, distance_mm: int, sample_age_ms: int
) -> int:
    """Liefere den Sollwert in Prozent für die Übung CAN-01.

    Abstand und Alter sind ganze Zahlen in mm und ms.
    Ein negatives Alter sperrt die Freigabe.
    Ohne Nachricht haben Abstand und Alter keine Bedeutung.
    """
    if not has_sample or not is_sample_valid:
        return 0
    if distance_mm <= STOP_DISTANCE_MM or not 0 <= sample_age_ms < TIMEOUT_MS:
        return 0
    return REQUEST_PCT


# ID, Empfang, Signal gültig, Abstand in mm, Alter in ms, Soll in %
cases = [
    ("T01", False, False, 0, 0, 0),
    ("T02", True, True, 201, 49, 50),
    ("T03", True, True, 200, 10, 0),
    ("T04", True, True, 199, 10, 0),
    ("T05", True, False, 500, 10, 0),
    ("T06", True, True, 500, 50, 0),
    ("T07", True, True, 500, 60, 0),
    ("Z01", True, True, 201, 10, 50),
    ("Z02", True, True, 500, 49, 50),
    ("Z03", False, True, 500, 10, 0),
]
```

### Testlauf mit den gleichen Eingaben für alle Sprachen

Diesen Block in derselben Datei unter der Liste `cases` ergänzen. Ohne weitere Argumente läuft nur die Python-Funktion. Für die eigenen Programme aus Abschnitt 3 übergibt der Test Empfang, Gültigkeit, Abstand, Alter und Fahrwunsch als fünf ganze Zahlen.

```python
failures = 0
for case_id, *inputs, expected_pct in cases:
    results = {"Python": reference_command_pct(*inputs)}
    values = [int(value) for value in inputs] + [REQUEST_PCT]
    line = " ".join(map(str, values)) + "\n"
    for program in sys.argv[1:]:
        output = subprocess.run(
            [program], input=line, text=True, capture_output=True, check=True
        )
        results[program] = int(output.stdout)

    for name, actual_pct in results.items():
        passed = actual_pct == expected_pct
        failures += int(not passed)
        status = "OK" if passed else "FEHLER"
        print(case_id, name, status, expected_pct, actual_pct)

raise SystemExit(1 if failures else 0)
```

```bash
python3 test_can01.py
```

**Erwartung** – Zehn Zeilen mit `OK` und Exitcode 0. Die letzten beiden Zahlen jeder Zeile sind Soll- und Istwert in Prozent. Z01 und Z02 prüfen je eine Grenze isoliert. Z03 simuliert widersprüchliche Eingaben. Auch bei scheinbar plausiblen Restdaten verhindert der fehlende Empfang die Freigabe.

## 3. Mit C17 und C++17 vergleichen

Speichere das Beispiel als `can01.c`. Der gemeinsame Quelltext lässt sich in beiden Sprachmodi übersetzen. Die Eingabe ist auf die kleinen ganzzahligen Testwerte aus Abschnitt 2 beschränkt.

```c
#include <stdio.h>

static int motor_command_pct(int has_sample, int is_sample_valid,
                             int distance_mm, int sample_age_ms,
                             int request_pct)
{
    if (has_sample != 1 || is_sample_valid != 1) {
        return 0;
    }
    if (distance_mm <= 200 || sample_age_ms < 0 || sample_age_ms >= 50) {
        return 0;
    }
    return request_pct;
}

int main(void)
{
    int received, valid, distance_mm, age_ms, request_pct;
    if (scanf("%d%d%d%d%d", &received, &valid, &distance_mm,
              &age_ms, &request_pct) != 5) {
        return 2;
    }
    printf("%d\n", motor_command_pct(received, valid, distance_mm,
                                      age_ms, request_pct));
    return 0;
}
```

### Übersetzen und ausführen

`-x c++` wählt für die Datei mit der Endung `.c` ausdrücklich C++ aus. Die Verkettung mit `&&` hält den Ablauf an, sobald ein Befehl scheitert. So vermeidest du einen Test mit alten Programmen nach einem Übersetzungsfehler.

```bash
cc -std=c17 -Wall -Wextra -pedantic can01.c -o can01-c &&
c++ -x c++ -std=c++17 -Wall -Wextra -pedantic can01.c -o can01-cpp &&
python3 test_can01.py ./can01-c ./can01-cpp
```

**Erwartung** – 30 Zeilen mit `OK`, je zehn für Python, C17 und C++17. Jede Ausgabe wird gegen einen festen Sollwert geprüft. Die beiden Sprachmodi verwenden dieselbe Logik. Wer eine eigene C++-Lösung schreibt, kann sie mit demselben Ein- und Ausgabeformat testen.

### Erkennt der Test einen Fehler?

Ändere in `can01.c` probeweise nur `sample_age_ms >= 50` in `sample_age_ms > 50`. Übersetze erneut und prüfe **T06**. Die beiden übersetzten Programme liefern fälschlich 50 %, Python liefert 0 %. Stelle die richtige Grenze wieder her und wiederhole den gesamten Lauf vor dem Commit.

**Erweiterung** – Ergänze einen Fall mit negativem Alter und dem Sollwert 0 %. Prüfe anschließend einen Fahrwunsch von 37 %. Dafür den Fahrwunsch je Fall übergeben und den erwarteten Wert unabhängig davon festlegen. So fällt eine fest eingebaute Ausgabe von 50 % auf.

## 4. Nur die geprüfte Änderung sichern

Beide Quelltexte gehören in das Übungsrepository. Die erzeugten Programme bleiben lokal. Prüfe Zielordner und Änderungen vor dem Commit.

```bash
git rev-parse --show-toplevel
git status --short
git add -- test_can01.py can01.c &&
git diff --cached --check &&
git diff --cached
```

Die letzte Ausgabe zeigt alle vorgemerkten Änderungen. Kontrolliere die Dateien und die Grenzwerte. Prüfe mit `git diff -- test_can01.py can01.c`, ob sich seit dem Vormerken noch etwas geändert hat. Bei weiteren Änderungen erneut testen, vormerken und prüfen.

```bash
git commit -m "CAN-01 in Python, C17 und C++17 testen" -- test_can01.py can01.c &&
git show --stat -1 &&
git status --short
```

Die explizite Dateiliste begrenzt den Commit auf die beiden Quelltexte in ihrem aktuellen Arbeitsstand. Die Programme `can01-c` und `can01-cpp` können weiterhin als unversioniert erscheinen. Ein Commit bleibt lokal, bis ein Push erfolgt.

## 5. Fehler eingrenzen

| Meldung oder Beobachtung | Nächster Schritt |
| --- | --- |
| `No such file or directory` | Arbeitsordner, Dateinamen und den Pfad mit `./` prüfen. |
| `CalledProcessError` | Rückgabewert des aufgerufenen Programms prüfen. Bei 2 das Eingabeformat kontrollieren. |
| `ValueError` beim Einlesen | Das Programm soll genau eine ganze Zahl auf der Standardausgabe liefern. |
| T03 oder T06 schlägt fehl | Vergleichsoperatoren bei genau 200 mm und genau 50 ms prüfen. |
| Nur zehn Zeilen mit `OK` | Prüfen, ob beim Python-Aufruf beide Programmpfade angegeben sind. |

Für eigene Module gelten die [Namenskonventionen](namenskonventionen_fahrzeugtechnik_robotik.md) und die [Kommentarregeln](kommentar_konventionen_fahrzeugtechnik_robotik.md). Formatierung, Namensprüfung, Funktionstests und Hardwaremessungen beantworten jeweils andere Fragen.

**Quellen** · [Git – Änderungen vormerken und sichern](https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository) · [Git – Commit mit Dateiliste](https://git-scm.com/docs/git-commit) · [Python – subprocess.run](https://docs.python.org/3/library/subprocess.html#subprocess.run) · [GCC – C-Sprachversionen](https://gcc.gnu.org/projects/c-status.html)
