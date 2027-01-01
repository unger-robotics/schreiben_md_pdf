---
titel: "Quellen angeben in Notizen zu Kfz und Robotik"
untertitel: "Was vom wissenschaftlichen Zitieren bleibt, mit Mustern und Beispielverzeichnis"
typ: uebersicht
status: entwurf
tags: [quellen, zitieren, literaturverzeichnis, kfz, robotik]
verwandt: ["[[stichworte-zitieren]]", "[[stichworte-quellen]]", "[[Normen-Schaltplaene-Kfz-Robotik]]"]
---

# Quellen angeben in Notizen zu Kfz und Robotik

**KI:** Claude Opus 5.6 · **Version:** 2027-01-01

**Grundlage:** Loviscach (2026a, 2026b) über die Stichwortsammlungen [[stichworte-zitieren]] und [[stichworte-quellen]], dazu die Fachbuch-Bibliothek mit ihren Fundstellen aus Kurzname, Kapitel und Seite.

## 1 Was vom wissenschaftlichen Zitieren bleibt

**Leitfrage:** Welche Regeln braucht eine Notiz, die keine wissenschaftliche Arbeit ist?

- **Belegen** – jede fremde Zahl, jeder Grenzwert und jede Pinbelegung bekommt Quelle und Stelle; was in der Werkstatt als gesichert gilt, braucht keinen Beleg
- **Gelesen haben** – nur angeben, was selbst gelesen wurde; fehlt der Volltext einer Norm, steht der Katalogeintrag da oder das Fachbuch, das sie beschreibt
- **Rang der Quelle** – Datenblatt, Norm, Herstellerunterlage und eigene Messung gehen vor das Fachbuch, das Fachbuch vor Forum und Video
- **Fassung nennen** – Auflage beim Buch, Ausgabedatum bei der Norm, Dokumentnummer mit Revision beim Datenblatt, Abrufdatum bei der Webseite
- **Ein Stil** – Autor-Jahr-System: im Text Verfasser, Jahr und Stelle, die volle Angabe einmal im Verzeichnis am Ende, alphabetisch nach Verfasser
- **Wörtlich selten** – wörtlich nur, wo es auf den Wortlaut ankommt, etwa bei einer Definition; sonst in eigenen Worten mit Beleg
- **Links säubern** – Anhängsel wie `?utm_source=…` entfernen; gibt es einen DOI, steht der DOI da

Erst im Studium nötig: „vgl.“ vor dem Verweis, der Konjunktiv zur Distanzierung, Eigenständigkeitserklärung und Sperrvermerk. Den Zitierstil gibt dort das Fach oder die Hochschule vor.

## 2 Muster je Quellenart

Im Text stehen Verfasser, Jahr und Stelle in Klammern oder im Satz („Mitschke und Wallentowitz (2014) zeigen …“). Ab drei Verfassern steht „et al.“, gleicher Verfasser im gleichen Jahr bekommt 2026a und 2026b, ohne Datum steht „o. J.“. Normen stehen mit Nummer und Ausgabe statt mit Verfasser:

| Quellenart | Im Text | Eintrag im Verzeichnis |
|:---------------|:-------------------|:--------------------------------|
| Fachbuch | (Mitschke & Wallentowitz 2014, S. 45) | Name, V.; Name, V. (Jahr): *Titel.* Auflage. Ort: Verlag. DOI oder ISBN. |
| Handbuch mit Kapitelautoren | (Gotzig 2024, S. 270) | Kapitelautor, V. (Jahr): Kapiteltitel. In: Name, V. et al. (Hrsg.): *Titel.* Auflage. Ort: Verlag, S. von–bis. DOI oder ISBN. |
| Norm | (DIN 72552-2:2014-07, Abschn. 3) | Nummer mit Ausgabe: *Titel.* Bei nur gelesenem Katalogeintrag steht das dabei. |
| Datenblatt | (Texas Instruments 2024, Abschn. 3) | Hersteller (Jahr): *Titel.* Dokumentnummer mit Revision, Datum. |
| Herstellerunterlage, Stromlaufplan | (Hersteller Jahr, Blatt 3, Strompfad 12) | Hersteller (Jahr): Art der Unterlage, Fahrzeug, Nummer. Ausgabe. |
| Webseite | (Foote & Purvis 2010, Abschn. Axis Orientation) | Verfasser oder Organisation (Jahr): *Titel.* Fassung. Online unter Host. Abgerufen am Datum. |
| Eigene Messung | (Unger o. J., Messreihe 1) | Name, V. (Jahr): *Thema.* Eigene Messung. Messgröße, Messgerät, Datum. |
| Messung oder Probe der KI | (Claude 2026, Messreihe 1) | Claude (Jahr): *Thema.* Messung der KI Claude [Modell] (Anthropic). Messgröße, Messgerät, Datum. |

: Muster je Quellenart im Autor-Jahr-System [KI-Ergänzung]

## 3 Beispielverzeichnis

Im Text stehen die Stellen so:

- Busspannung $\qtyrange{0}{36}{\volt}$, eigene Versorgung $\qtyrange{2,7}{5,5}{\volt}$ (Texas Instruments 2024, Abschn. 3)
- x zeigt nach vorn, y nach links, z nach oben (Foote & Purvis 2010, Abschn. Axis Orientation)
- die Ausgabe 2014-07 ist aktuell (DIN 72552-2:2014-07, Katalogeintrag)
- Datenübertragung mit CAN (ISO 11898-1:2024, Katalogeintrag), Koordinatensysteme von Robotern (ISO 9787:2013, Katalogeintrag)
- ein Buch als Ganzes ohne Seite (Spanner 2019), ab drei Verfassern „et al.“ (Thrun et al. 1999/2000)
- Ultraschallsensorik (Gotzig 2024, S. 269–286): Im Handbuch schreibt jedes Kapitel jemand anderes, deshalb steht der Kapitelautor im Text und das Handbuch nur im Verzeichnis

Das Verzeichnis dazu, alphabetisch nach Verfasser, Normen nach ihrer Nummer:

DIN 72552-2:2014-07: *Klemmenbezeichnungen in Kraftfahrzeugen – Teil 2: Bedeutungen.* Gelesen ist nur der Katalogeintrag, online unter [dinmedia.de](https://www.dinmedia.de/de/norm/din-72552-2/205509508). Abgerufen am 26.11.2026.

Foote, T.; Purvis, M. (2010): *REP 103 – Standard Units of Measure and Coordinate Conventions.* ROS Enhancement Proposal, erstellt am 7. Oktober 2010. Online unter [reps.openrobotics.org](https://reps.openrobotics.org/rep-0103/). Abgerufen am 26.11.2026.

Gotzig, H. (2024): Ultraschallsensorik. In: Winner, H. et al. (Hrsg.): *Handbuch Assistiertes und Automatisiertes Fahren. Grundlagen, Komponenten und Systeme für assistiertes und automatisiertes Fahren.* 4. Aufl. Wiesbaden: Springer Vieweg, S. 269–286. DOI 10.1007/978-3-658-38486-9.

ISO 11898-1:2024: *Road vehicles – Controller area network (CAN) – Part 1: Data link layer and physical coding sublayer.* Gelesen ist nur der Katalogeintrag, online unter [iso.org](https://www.iso.org/standard/86384.html). Abgerufen am 26.11.2026.

ISO 9787:2013: *Robots and robotic devices – Coordinate systems and motion nomenclatures.* Gelesen ist nur der Katalogeintrag, online unter [iso.org](https://www.iso.org/standard/59444.html). Abgerufen am 26.11.2026.

Mitschke, M.; Wallentowitz, H. (2014): *Dynamik der Kraftfahrzeuge.* 5. Aufl. Wiesbaden: Springer Vieweg. DOI 10.1007/978-3-658-05068-9.

Spanner, G. (2019): *Robotik und Künstliche Intelligenz.* Aachen: Elektor Verlag. ISBN 978-3-89576-345-8.

Texas Instruments (2024): *INA226 36V, 16-Bit, Ultra-Precise I2C Output Current, Voltage, and Power Monitor With Alert.* Datenblatt SBOS547B, Juni 2011, überarbeitet September 2024. Online unter [ti.com](https://www.ti.com/lit/pdf/sbos547).

Thrun, S.; Burgard, W.; Fox, D. (1999/2000): *Probabilistic Robotics.* Early Draft. Seitenzahlen beziehen sich auf diesen Vorabdruck.

Unger, J. (o. J.): *Anzugsspannung des Relais Hella 4RA 933 791-061.* Eigene Messung am CAN-Lernprüfstand mit Labornetzteil. Datum und Messgerät nicht festgehalten.

> [!tip] Fassung nennen am Beispiel
>
> Das Datenblatt des INA226 gibt es nach der Erstausgabe von 2011 in drei Revisionen: A von 2015, B von 2024 und C vom August 2026. Der Link führt immer zur neuesten. Im Verzeichnis steht deshalb die Revision, die gelesen wurde, hier B.

## 4 Verzeichnis und literatur.bib

Die Angaben zu den Büchern stehen schon in latex/literatur.bib, das Verzeichnis einer Notiz wird trotzdem von Hand getippt. Zwei Wege:

1. **Von Hand wie bisher** – die Angaben aus literatur.bib in das Muster aus Abschnitt 2 übertragen und das Jahr hinter die Verfasser stellen. Einfach, bleibt in Obsidian lesbar, braucht keine Änderung am Build.
2. **Von pandoc erzeugen** – eine Zeile im Makefile und eine Zeile im YAML-Kopf, dann setzt pandoc die genannten Bücher unter die letzte Überschrift der Notiz.

Der zweite Weg ist am 01.01.2027 mit pandoc 3.15 in einer Kopie des Notizordners geprüft. Zeile im Makefile, hinter dem letzten Lua-Filter:

```makefile
	--citeproc --bibliography=latex/literatur.bib -M lang=de-DE \
```

Zeile im YAML-Kopf der Notiz:

```yaml
nocite: "@mitschke, @winner-handbuch"
```

Was die Probe gezeigt hat:

- Die Zeile muss hinter den Lua-Filtern stehen. Steht sie davor, verschiebt linkfussnoten.lua die DOI-Links aus dem Verzeichnis in Fußnoten.
- Erst `-M lang=de-DE` liefert „Hrsg.“ und „Aufl.“; das vorhandene `-V lang=de-DE` wirkt auf das Verzeichnis nicht.
- Im Text ändert sich nichts, solange dort kein `[@kurzname]` steht.
- Die Form ist Autor und Jahr nach dem Standardstil von pandoc. Vom Muster aus Abschnitt 2 weicht sie ab: Vornamen ausgeschrieben, Jahr ohne Klammern, kein Ort. Für eine genaue Übereinstimmung braucht es eine eigene Stildatei.
- testnotiz.md baut mit der geänderten Zeile unverändert, gleicher Text und keine Warnung.

Der zweite Weg deckt nur Bücher ab, weil literatur.bib genau einen Eintrag je Buch führt. Normen, Datenblätter, Webseiten und Messungen bleiben in beiden Fällen Handarbeit oder brauchen eine zweite Datei.

## 5 Nutzungsrechte in der PDF-Ausgabe

Die Lizenz einer Satzvorlage regelt ihren Code. Dokumentiere für Text, Messreihe, Foto, CAD-Modell und Software jeweils die tatsächliche Quelle und Freigabe. Was bei der Weitergabe eigener Texte gilt, steht in den [Nutzungsrechten](../nutzungsrechte.md).

In Markdown reicht der Hinweis als normaler letzter Absatz. Ein Beispiel in LaTeX für einen eigenen, dafür freigegebenen Text:

```tex
\AmrNutzungsrechte{Jan Unger, Lernblatt Fahrantrieb,
  \href{https://creativecommons.org/licenses/by/4.0/}{CC BY 4.0}.
  Beispielwerte simuliert. Logo ausgenommen.}
```

Der Quellenverweis soll direkt zur benutzten Fassung führen. Neuen eigenen Hardwareentwürfen liegt CERN-OHL-S-2.0 zugrunde. Bestehende Sonderregelungen bleiben maßgeblich.

# Quellen

Loviscach, J. (2026a): *Das wissenschaftliche Zitieren: Grundlagen und Praxis.* Version 2026-10-22. Gelesen als Stichwortsammlung [[stichworte-zitieren]].

Loviscach, J. (2026b): *Quellen in der Wissenschaft.* Version 2026-10-14. Gelesen als Stichwortsammlung [[stichworte-quellen]].

Die Buchangaben in Abschnitt 3 stammen aus `latex/literatur.bib` im Notizordner, Einträge mitschke, winner-handbuch, spanner-robotik und thrun.
