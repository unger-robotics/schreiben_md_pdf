# Baut aus jeder Markdown-Notiz in docs/<ordner>/ ein PDF daneben (pandoc + lualatex).
# Bilder im Text sind relativ zur Notiz. Pandoc durchsucht zusätzlich den Projektstamm.
# Meta-Dateien (CLAUDE.md/README.md) sind keine Notizen -> vom PDF-Build ausnehmen
# (haben kein Titel-Frontmatter und ließen den Build sonst mit "No \title" abbrechen).
# Die Notizen liegen eine Ebene tief in Themenordnern (docs/projekt/, docs/hardware/,
# ...); NOTES_DIRS findet jeden Ordner darin, ein neuer Ordner braucht keine
# Änderung hier. Notizen direkt in docs/ werden weiter mitgebaut.
NOTES := docs
NOTES_DIRS := $(NOTES) $(patsubst %/,%,$(wildcard $(NOTES)/*/))
SRC := $(filter-out %/CLAUDE.md %/README.md, $(foreach d,$(NOTES_DIRS),$(wildcard $(d)/*.md)))
PDF := $(SRC:.md=.pdf)
# Jede SVG in images/ und seinen Themenordnern (images/plaene/, images/lernen/, ...)
# bekommt ein PDF daneben (rsvg-convert, Regel unten). Die Musterregel images/%.pdf
# passt auch auf Unterordner, weil % den Schrägstrich mitnimmt.
SVG := $(wildcard images/*.svg images/*/*.svg)
SVGPDF := $(SVG:.svg=.pdf)

STYLE = latex/amr-notes-style.tex
FILTER = latex/callouts.lua
FILTER_TABLE = latex/tabellenkopf.lua
FILTER_LINKS = latex/linkfussnoten.lua
FILTER_CODE = latex/codeblock.lua
FILTER_TABUMBRUCH = latex/tabellenumbruch.lua
FILTER_MDCODE = latex/mdcode.lua
FILTER_LOESUNG = latex/loesungen.lua
FILTER_QUER = latex/querformat.lua
FILTER_FEIN = latex/feinsatz.lua
THEME = latex/amr-code.theme
FONTCONF = latex/fonts.conf
CIDMAP = latex/cidmap.py
PREP = latex/prewiki.py
DATEFMT = latex/gdate.py
TAGS = latex/tags.py
SVGREFS = latex/svgrefs.py

# Autor in den Metadaten jeder Notiz ohne eigenes autor:, wie die Namensnennung in
# LIZENZ.md. Er steht nur in den Metadaten; im Titelblock erscheint weiter nur autor:.
AUTOR = Jan Unger

# Inline-Mathematik der Notizen steht teils als \(...\), nicht nur als $...$;
# tex_math_single_backslash schaltet diese Schreibweise im Reader frei (sonst
# landet \mathrm{...} als roher LaTeX-Text außerhalb des Mathe-Modus).
# pdfstandard schaltet das Tagging ein und verlangt LuaLaTeX aus TeX Live 2026 (§20).
PANDOC_OPTS = -f markdown+tex_math_single_backslash \
	--pdf-engine=lualatex -V pdfstandard=ua-2 -V pdfstandard=a-4f \
	--toc --toc-depth=2 \
	-H $(STYLE) \
	--lua-filter=$(FILTER) \
	--lua-filter=$(FILTER_TABLE) \
	--lua-filter=$(FILTER_LINKS) \
	--lua-filter=$(FILTER_CODE) \
	--lua-filter=$(FILTER_TABUMBRUCH) \
	--lua-filter=$(FILTER_MDCODE) \
	--lua-filter=$(FILTER_LOESUNG) \
	--lua-filter=$(FILTER_QUER) \
	--lua-filter=$(FILTER_FEIN) \
	--syntax-highlighting=$(THEME) \
	-V lang=de-DE \
	-V papersize=a4 \
	-V geometry:margin=3cm \
	-V fontsize=11pt \
	-V colorlinks=true

# Titelbild-Pfad einer Notiz -- aber nur, wenn die Bilddatei wirklich existiert.
# Fehlt sie (oder der Schlüssel), ist das Ergebnis leer und wird NICHT als
# Prerequisite eingetragen: Make schlägt dann nicht hart fehl ("No rule to make
# target ..."), sondern das Rezept warnt und überspringt das Bild.
titleimg = $(shell p=$$(sed -n -E 's/^(titelbild|titleimage|title-image): *"?([^"]*)"?.*/\2/p' '$(1)' | head -1); [ -n "$$p" ] && [ -f "$$p" ] && printf '%s' "$$p")

# Alle per ![...](images/datei.svg) eingebundenen SVGs einer Notiz. make wandelt
# jede SVG mit rsvg-convert in images/datei.pdf um; der Filter querformat.lua
# setzt dieses PDF auf eine eigene Seite im Querformat. svgpdfs liefert die
# PDF-Namen als Prerequisites: Grafik geaendert -> Grafik-PDF und Notiz-PDF
# werden neu gebaut, auch wenn die .md unveraendert blieb. (patsubst steht in
# einer Variable, weil Make ein % in den Prerequisites einer Musterregel durch
# den Stamm ersetzen wuerde.)
# Neue Bildlinks sind relativ zur Notiz, alte Pfade ab Projektstamm bleiben gültig.
svgrefs = $(shell python3 $(SVGREFS) < '$(1)')
svgdeps = $(patsubst ../../images/%,images/%,$(patsubst ../images/%,images/%,$(call svgrefs,$(1))))
svgpdfs = $(patsubst %.svg,%.pdf,$(call svgdeps,$(1)))

all: $(SVGPDF) $(PDF)

# SVG -> PDF. Steht vor der Notiz-Regel %.pdf: %.md, weil GNU Make 3.81 bei
# mehreren passenden Musterregeln die erste nimmt. FONTCONFIG_FILE: rsvg-convert
# findet nur die Schriften aus latex/fonts/ (TeX Gyre Pagella, JetBrains Mono),
# ohne systemweite Installation und ohne Ersatz durch Helvetica (§10).
# PANGOCAIRO_BACKEND=fc: Pango nimmt unter macOS sonst CoreText und übergeht
# fontconfig (dann Menlo statt JetBrains Mono); unter Linux ohne Wirkung.
SVGFONTS = FONTCONFIG_FILE="$(CURDIR)/$(FONTCONF)" PANGOCAIRO_BACKEND=fc
# cidmap.py ergänzt danach den Schrift-Eintrag, den PDF/A und PDF/UA verlangen (§10).
images/%.pdf: images/%.svg $(FONTCONF) $(CIDMAP)
	$(SVGFONTS) rsvg-convert -f pdf -o "$@" "$<"
	python3 $(CIDMAP) "$@"

.SECONDEXPANSION:

# Metadaten aus dem YAML-Frontmatter ziehen. Die Shell-Funktion meta akzeptiert
# den englischen ODER deutschen Schlüssel (title|titel, ...), strippt optionale
# Anführungszeichen und nimmt den ersten Treffer; fehlt ein Schlüssel -> leer.
# Datum: date|datum hat Vorrang, erstellt: ist Rückfallebene (Obsidian-Konvention
# der Notizen). Bewusst zwei getrennte meta-Aufrufe statt der Alternative
# 'date|datum|erstellt': sed liefert den ersten Treffer in DATEI-Reihenfolge, die
# Priorität hinge sonst davon ab, welcher Schlüssel im Frontmatter oben steht.
# Titelbild ist optional und wird geprüft: existiert die Datei, ist sie zugleich
# Prerequisite (Rebuild bei Bildänderung); ist der Schlüssel gesetzt, die Datei
# aber nicht vorhanden, wird gewarnt und übersprungen (\AmrTitleImage leer).
# Datei-Argumente ($<, $@) sind gequotet, damit Sonderzeichen nicht umbrechen.
DEPS = $(STYLE) $(FILTER) $(FILTER_TABLE) $(FILTER_LINKS) $(FILTER_CODE) $(FILTER_TABUMBRUCH) \
	$(FILTER_MDCODE) \
	$(FILTER_LOESUNG) $(FILTER_QUER) $(FILTER_FEIN) latex/kisymbol.lua \
	$(THEME) $(PREP) $(DATEFMT) $(TAGS) $(SVGREFS) $(ASSETS)

# Logo-Kleinform und QR-Code aus dem Style (§15): als Prerequisites, damit eine
# neue Logo-Version (aus design/logo_github) die Notizen neu baut. Die leere Regel
# hält sie aus der Musterregel %.pdf: %.md heraus (sonst sucht Make latex/*.md).
ASSETS = latex/logo-jan-rund-klein.pdf latex/qr-github-unger-robotics.pdf
$(ASSETS): ;

# Notiz-Pfad aus dem Ziel ableiten ($$(basename $$@).md), nicht aus $$*: Bei Zielen mit
# Verzeichnis (docs/projekt/x.pdf) enthält $$* in der zweiten Expansion nur den Stamm
# ohne Verzeichnis (x) -- Titelbild und SVG-Abhängigkeiten fielen dann still weg.
# Nicht $$(@:.pdf=.md) schreiben: Den Doppelpunkt liest Make als Regeltrenner
# ("multiple target patterns").
%.pdf: %.md $(DEPS) $$(call titleimg,$$(basename $$@).md) $$(call svgpdfs,$$(basename $$@).md)
	meta() { sed -n -E 's/^('"$$1"'): *"?([^"]*)"?.*/\2/p' "$<" | head -1; }; \
	img="$$(meta 'titelbild|titleimage|title-image')"; \
	if [ -n "$$img" ] && [ ! -f "$$img" ]; then \
	  echo "WARN: Titelbild '$$img' nicht gefunden -- wird übersprungen" >&2; \
	  img=; \
	fi; \
	dat="$$(meta 'date|datum')"; \
	[ -n "$$dat" ] || dat="$$(meta 'erstellt')"; \
	tags="$$(python3 $(TAGS) < "$<")"; \
	aut="$$(meta 'author|autor')"; \
	python3 $(PREP) < "$<" | pandoc - -o "$@" --resource-path=$(dir $<):. $(PANDOC_OPTS) \
	  -M title="$$(meta 'title|titel')" \
	  -M subtitle="$$(meta 'subtitle|untertitel')" \
	  -M author="$$aut" \
	  -M author-meta="$${aut:-$(AUTOR)}" \
	  -V keywords="$$tags" \
	  -M date="$$(python3 $(DATEFMT) "$$dat")" \
	  -V header-includes="\def\AmrTitleImage{$$img}" \
	  -V header-includes="\def\AmrTags{$$tags}"

clean:
	rm -f $(PDF) $(SVGPDF)

.PHONY: all clean

# Alle PDFs bauen und prüfen: PDF/UA-2 und PDF/A-4f mit veraPDF, dazu Alternativtexte,
# Metadaten und Überschriften (latex/pruefen.py, §20). Bricht bei einem Verstoß ab.
# Nur eine Notiz: make pruefen PDF=docs/<ordner>/<notiz>.pdf
VERAPDF ?= verapdf
pruefen: all
	@VERAPDF="$(VERAPDF)" python3 latex/pruefen.py $(PDF)

.PHONY: pruefen

# Welche Notizen make findet, eine je Zeile: make liste
liste:
	@printf '%s\n' $(SRC)

.PHONY: liste
