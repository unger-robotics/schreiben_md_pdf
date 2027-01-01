# Herkunft und Drittlizenzen · schreiben_md_pdf

[Geltungsbereiche und Ausnahmen](LIZENZ.md) · [Nutzungsrechte](docs/nutzungsrechte.md) · Stand 01.01.2027

## Schriften im Satz

| Dateien in `latex/fonts` | Originalbedingungen |
|---|---|
| JetBrains Mono | [SIL OFL 1.1](latex/fonts/OFL-JetBrainsMono.txt) |
| Oswald, Regular und SemiBold geändert | [SIL OFL 1.1](latex/fonts/OFL-Oswald.txt) |
| DejaVu Sans und Serif | [DejaVu mit Bitstream Vera und Arev](latex/fonts/LICENSE-DejaVu.txt) |
| TeX Gyre Pagella | [GUST Font License](latex/fonts/GUST-FONT-LICENSE-TeXGyre.txt) |

In `Oswald-Regular.ttf` und `Oswald-SemiBold.ttf` hat das Leerzeichen seit dem 01.01.2027 eine unsichtbare Kontur aus einem Punkt, damit Acrobat die eingebettete Schrift lesen kann ([BUILD-HINWEISE §21](latex/BUILD-HINWEISE.md)). Alle anderen Glyphen entsprechen dem Original. Auch die geänderten Dateien stehen unter der SIL OFL 1.1.

Beim Weitergeben der Vorlagen mit Fonts auch die jeweiligen Texte beilegen. Eingebettete Fonts und fremde Zitate behalten ihre Bedingungen. Die Textlizenz eines gesetzten Werkes wird vom jeweiligen Autor festgelegt.

## Anwendung

[Quellen und Rechte](docs/leitfaeden/Quellen-angeben-Kfz-Robotik.md) und [Nachweise für KI-Beiträge](docs/leitfaeden/Codex-und-Claude-Code.md) geben Beispiele. Der optionale Befehl `\AmrNutzungsrechte{…}` in [amr-notes-style.tex](latex/amr-notes-style.tex) setzt einen projektspezifischen Absatz. Die Vorlagen enthalten keine pauschale Freigabe für fremde Werke.

## KI-Mitwirkung

Im Projektverlauf nennt der Commit [`25ebe04`](https://github.com/unger-robotics/schreiben_md_pdf/commit/25ebe04) Claude in seiner Mitwirkungszeile. Dieser Nachweis gilt für den betreffenden Beitrag. Am 31.12.2026 unterstützte OpenAI Codex die Arbeiten im Bereich Vorlagenkennzeichnung und Leitfäden. Die Zuordnung fremder Inhalte richtet sich weiterhin nach ihrer Quelle.
