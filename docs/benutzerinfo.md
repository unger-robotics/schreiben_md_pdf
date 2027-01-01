---
titel: "Benutzerinfo · Von der Notiz zum PDF"
untertitel: "Erste Notiz schreiben, bauen, prüfen und drucken"
tags: [markdown, obsidian, pandoc, pdf]
---

# Benutzerinfo · Von der Notiz zum PDF

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

## Einmal einrichten

Du schreibst Markdown in Obsidian oder einem anderen Editor, `make` setzt daraus ein PDF neben der Notiz. Auf dem Mac richtest du das im Terminal ein, [Homebrew](https://brew.sh) ist vorausgesetzt:

```sh
xcode-select --install
brew install pandoc librsvg qpdf poppler verapdf
brew install --cask mactex
git clone https://github.com/unger-robotics/schreiben_md_pdf.git
cd schreiben_md_pdf
```

MacTeX ist mehrere Gigabyte groß. Öffne nach der Installation ein neues Terminal, damit `lualatex` gefunden wird. Die Schriften liegen im Projekt.

Baue zur Probe die Testnotiz und sieh sie dir an. Sie zeigt alle Bausteine, von der Tabelle bis zur Lösung im Anhang:

```sh
make docs/testnotiz.pdf
open docs/testnotiz.pdf
```

## Die erste eigene Notiz

Lege in `docs/` einen Ordner `uebungen` an und speichere darin `spannungsteiler.md`:

```markdown
---
titel: "Spannungsteiler"
tags: [elektronik, messtechnik]
---

# Spannungsteiler

## Rechnung

Zwei gleiche Widerstände halbieren die Spannung:

$$U_2 = U_1 \cdot \frac{R_2}{R_1 + R_2} = \qty{12}{\volt} \cdot \frac{1}{2} = \qty{6}{\volt}$$

> [!warning] Belastung
>
> Ein Verbraucher am Ausgang liegt parallel zu $R_2$ und senkt $U_2$.
```

Baue sie mit ihrem Pfad und der Endung `.pdf`:

```sh
make docs/uebungen/spannungsteiler.pdf
open docs/uebungen/spannungsteiler.pdf
```

Ändere im Text die Spannung auf `\qty{5}{\volt}`, rechne das Ergebnis neu aus und rufe `make` noch einmal auf. Gebaut wird nur, was sich geändert hat.

## Was möchtest du tun?

| Ziel | Weg |
|:-------------------------|:--------------------------------------------------|
| Alle Notizen bauen | `make`, schneller mit `make -j6` |
| Gefundene Notizen anzeigen | `make liste` |
| Eine Notiz auf Barrierefreiheit und Archivnorm prüfen | `make pruefen PDF=docs/uebungen/spannungsteiler.pdf` |
| Grafik, Tabelle, Kasten oder Lösung einfügen | [Schreibregeln](../README.md#schreibregeln-für-notizen-die-der-build-verlangt), Beispiele in der [Testnotiz](testnotiz.md) |
| Quellen angeben | [Quellenregel](../README.md#quellenregel), Muster in [Quellen angeben](leitfaeden/Quellen-angeben-Kfz-Robotik.md) |
| Eigenes Logo und eigenen QR-Code einsetzen | [Logo und QR-Code](../README.md#logo-und-qr-code) |
| Werkzeuge oder Gestaltung ändern | [Entwicklerinfo](entwicklerinfo.md) |

## Wenn etwas nicht stimmt

| Beobachtung | Ursache und Abhilfe |
|:-------------------------------|:-------------------------------------------------|
| Abbruch mit `No \title given` | Im Kopf der Notiz fehlt `titel:`. |
| Im Kasten steht alles fett in der Titelzeile, Messwerte fehlen | Nach `> [!typ] Titel` fehlt die Zeile `>`. |
| Liste im Kasten läuft zu einem Absatz zusammen | Jede Zeile als Listenpunkt schreiben, `> -` oder `> 1.`. |
| Grafik fehlt | Als `![Bildunterschrift](../../images/…/datei.svg)` einbinden, nicht als `![[datei.svg]]`. Der Pfad beginnt bei der Notiz, direkt in `docs/` also mit `../images/`. |
| `make: Nothing to be done` oder `is up to date` | Seit dem letzten Bau hat sich nichts geändert. `make -B` mit dem Pfad erzwingt den Bau. |

Weitere Fehlerbilder stehen in den [Build-Hinweisen](../latex/BUILD-HINWEISE.md).

## Drucken

Drucke auf A4 in tatsächlicher Größe (100 %). Der QR-Code auf Seite 1 hält genug Abstand zum Papierrand.
