---
titel: "Codex und Claude Code"
untertitel: "Stärken, Schwächen und Zusammenarbeit im Git-Projekt"
tags: [codex, claude-code, git, qualitaetssicherung]
---

# Codex und Claude Code

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

## Welches Werkzeug für welche Aufgabe?

Beide Werkzeuge können planen, Code ändern und testen. **Für die Prüfung eines Commits** empfiehlt sich Codex, **für offene Entwurfsfragen** der Planungsmodus von Claude Code. Für kleine Änderungen reicht ein Werkzeug. [KI-Ergänzung]

### Codex

**Stärken** · Prüfe mit `codex review --commit <SHA>` einen bestimmten Commit. Mit `codex review --uncommitted` prüfst du offene Änderungen. `codex exec` kann in einem Skript Fehlerprotokolle nach festen Kriterien auswerten (OpenAI o. J.a, o. J.b).

**Schwächen** · `--uncommitted` erfasst auch neue, unversionierte Dateien. Grenze den Auftrag vorher ein. Codex liest `AGENTS.md` vom Projektstamm bis zum Arbeitsordner. Tiefer liegende Regeln können fehlen (OpenAI o. J.c).

### Claude Code

**Stärken** · Mit `claude --permission-mode plan` prüfst du Risiken vor dem ersten Eingriff. `claude --worktree versuch` trennt einen Versuch vom bisherigen Git-Arbeitsverzeichnis. `claude -p` automatisiert Einzelaufträge (Anthropic o. J.a, o. J.b).

**Schwächen** · Im neuen Worktree fehlen lokale Änderungen ohne Commit und standardmäßig auch Commits, die noch nicht gepusht sind (Anthropic o. J.d). Liegt eine `CLAUDE.md` im Arbeitsordner oder darüber, liest Claude Code die `AGENTS.md` standardmäßig nicht. Binde gemeinsame Regeln dann mit `@AGENTS.md` in `CLAUDE.md` ein (Anthropic o. J.c).

## Wie arbeiten beide zusammen?

**Ein Werkzeug ändert die Dateien, das andere sucht unabhängig nach Fehlern.** Tausche die Rollen je nach Aufgabe. [KI-Ergänzung]

| Aufgabe | Erster Auftrag | Unabhängige Prüfung |
|----------------------|-----------------------------------|---------------------------------------|
| Änderung am PDF-Stil | Claude Code passt den Stil an und baut die Testnotiz. | Codex prüft im PDF die betroffene Seite und eine zweite Notiz mit demselben Stil. |
| Fehler im Programm | Codex reproduziert den Fehler, ergänzt einen Test und korrigiert den Code. | Claude Code sucht einen bisher fehlenden Grenzfall und führt ihn aus. |
| Lernkarten mit Formeln | Claude Code erstellt Karten mit Belegen und einer lokalen Vorschau. | Codex prüft die Herleitung, rechnet nach und vergleicht die Darstellung in RemNote. |

### Was gehört in die Übergabe?

Übergib **Ziel, Git-Stand, Dateien, Prüfbefehl und offene Frage**. Lass das zweite Werkzeug zuerst selbst prüfen. Das spart Kontext und reduziert den Einfluss der ersten Einschätzung.

Vergleiche bei der Übergabe `git rev-parse --short HEAD` und `git status --short`. Für Änderungen ohne Commit nutze nacheinander dasselbe Arbeitsverzeichnis oder übergib den vollständigen Patch samt neuen Dateien. Nur ein Werkzeug übernimmt den freigegebenen Push.

**Beispiel für einen Auftrag an Codex**

```text
Behebe [Fehler] in [Datei]. Zeige zuerst, wie er auftritt.
Ändere nur die betroffene Stelle. Führe [Prüfbefehl] aus.
Nenne Git-Stand, geänderte Dateien, Ergebnis und offene Risiken.
Lass die Änderungen zur Gegenprüfung im Arbeitsverzeichnis.
```

**Beispiel für die Gegenprüfung mit Claude Code im selben Ordner**

```text
Prüfe [Änderung] anhand von [Anforderung]. Ändere keine Quellen.
Kontrolliere Git-Stand, Diff und neu angelegte Dateien.
Wähle einen Grenzfall, den der bisherige Test nicht abdeckt.
Vergleiche Soll und Ist. Nenne Fundstelle und Prüfbefehl.
Kennzeichne alles, was du nicht selbst prüfen konntest.
```

### Wann lohnt sich der zweite Durchgang?

**Rechnung** · Prüfe eine komplizierte Formel an einem einfachen symmetrischen Fall. Zwei Sensoren liegen \qty{60}{\centi\metre} auseinander. Beide messen zum selben Punkt \qty{50}{\centi\metre}. Der gesuchte senkrechte Abstand zur Sensorlinie ergibt sich aus einem rechtwinkligen Dreieck.

$$h = \sqrt{(\qty{50}{\centi\metre})^2 - (\qty{30}{\centi\metre})^2} = \qty{40}{\centi\metre}$$

Rechne in Metern nach. Das Ergebnis muss \qty{0,40}{\metre} betragen. So lässt sich ein falscher Exponent entdecken, selbst wenn beide Werkzeuge dieselbe Vorlage verwenden.

**PDF** · Führe `make` aus. Öffne anschließend die geänderte Seite und prüfe Formeln und Umbrüche. Ein erfolgreicher Build allein erkennt abgeschnittene Inhalte nicht.

**RemNote** · Importiere den Satz einmal. Nutze auf MacBook, iPhone und iPad dasselbe Konto und dieselbe synchronisierte Wissensdatenbank. Warte den Abgleich ab. Vergleiche Kartenzahl, Lernstand und Reihenfolge der Antwortpunkte. Prüfe ohne Antwortaufzeichnung, ob alle Exponenten sichtbar sind. Setze lange Gleichungen in mehrere Zeilen (RemNote o. J.a, o. J.b).

## Nachweis der KI-Mitwirkung

Nenne bei der geänderten Datei das belegte Werkzeug, das Datum, die Aufgabe und das Prüfergebnis. Eine Modellversion nur aus einem tatsächlichen Protokoll übernehmen. Trenne eigene Messungen, Simulation, Übernahme aus einer Quelle und KI-Vorschlag. Die Rechte externer Abbildungen und Codebeispiele bleiben einzeln zu prüfen.

Beispiel für dieses Projekt am 31.12.2026: Codex ergänzte SPDX-Köpfe in beiden Satzdateien und einen optionalen Rechteabsatz. Der Vergleich mit der Projektlizenz betrifft den Satzcode. Logo, QR-Grafiken und Schriftdateien behalten ihre eigenen Bedingungen. Vertrauliche Prompts und Zugangsdaten gehören nicht ins öffentliche Protokoll.

# Quellen

Anthropic (o. J.a): *Common workflows.* Online unter [code.claude.com](https://code.claude.com/docs/en/common-workflows). Abgerufen am 28.12.2026.

Anthropic (o. J.b): *CLI reference.* Online unter [code.claude.com](https://code.claude.com/docs/en/cli-reference). Abgerufen am 28.12.2026.

Anthropic (o. J.c): *How Claude remembers your project.* Online unter [code.claude.com](https://code.claude.com/docs/en/memory). Abgerufen am 28.12.2026.

Anthropic (o. J.d): *Run parallel sessions with worktrees.* Online unter [code.claude.com](https://code.claude.com/docs/en/worktrees). Abgerufen am 01.01.2027.

OpenAI (o. J.a): *Codex CLI.* Online unter [learn.chatgpt.com](https://learn.chatgpt.com/docs/codex/cli). Abgerufen am 28.12.2026.

OpenAI (o. J.b): *Non-interactive mode.* Online unter [learn.chatgpt.com](https://learn.chatgpt.com/docs/non-interactive-mode). Abgerufen am 28.12.2026.

OpenAI (o. J.c): *Custom instructions with AGENTS.md.* Online unter [learn.chatgpt.com](https://learn.chatgpt.com/docs/agent-configuration/agents-md). Abgerufen am 28.12.2026.

RemNote (o. J.a): *Multiple Knowledge Bases.* Online unter [help.remnote.com](https://help.remnote.com/en/articles/7867942-multiple-knowledge-bases). Abgerufen am 29.12.2026.

RemNote (o. J.b): *Practicing Specific Flashcards.* Online unter [help.remnote.com](https://help.remnote.com/en/articles/6904503-practicing-specific-flashcards). Abgerufen am 28.12.2026.
