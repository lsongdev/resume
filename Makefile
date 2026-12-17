.DEFAULT_GOAL := all

PANDOC := pandoc
PANDOC_FLAGS := --from=markdown --standalone --data-dir=templates
PDF_VIEWS := frontend backend lead platform product
PDFS := resume.pdf $(addprefix resume-,$(addsuffix .pdf,$(PDF_VIEWS)))
FONT_DIR := .cache/fonts
SERIF_URL := https://raw.githubusercontent.com/google/fonts/8b0a1d0f5983c89bc2b93f1b5fb55f9e252744b5/ofl/notoserifsc
EMOJI_URL := https://raw.githubusercontent.com/google/fonts/8b0a1d0f5983c89bc2b93f1b5fb55f9e252744b5/ofl/notoemoji
FONTS := $(FONT_DIR)/NotoSerifSC.ttf $(FONT_DIR)/NotoEmoji.ttf
LICENSES := $(FONT_DIR)/notoserifsc-OFL.txt $(FONT_DIR)/notoemoji-OFL.txt

.PHONY: all html pdf technical setup clean
all: html pdf
html: resume.html
pdf: $(PDFS)
setup: $(FONTS) $(LICENSES)
technical: resume-technical.html resume-technical.pdf

resume.html: resume.md templates/resume.html templates/resume.css templates/translations/zh.yaml Makefile
	@set -eu; trap 'rm -f "$@.tmp"' EXIT; \
	$(PANDOC) $(PANDOC_FLAGS) $< --to=html5 --section-divs \
		--template=templates/resume.html --css=templates/resume.css --embed-resources \
		--output="$@.tmp"; \
	mv "$@.tmp" "$@"

$(PDFS): resume.md templates/resume.typst scripts/resume-view.lua templates/translations/zh.yaml Makefile $(FONTS) $(LICENSES)
	@set -eu; tmp="$(@:.pdf=.tmp.pdf)"; trap 'rm -f "$$tmp"' EXIT; \
	$(PANDOC) $(PANDOC_FLAGS) $< --to=typst --pdf-engine=typst \
		--template=templates/resume.typst --lua-filter=scripts/resume-view.lua \
		--metadata=resume-view:$(if $(filter resume.pdf,$@),all,$(patsubst resume-%.pdf,%,$@)) \
		--pdf-engine-opt=--font-path=$(FONT_DIR) --pdf-engine-opt=--ignore-system-fonts \
		--output="$$tmp"; \
	mv "$$tmp" "$@"

resume-technical.html: resume-technical.md templates/resume.html templates/resume.css templates/translations/zh.yaml Makefile
	@set -eu; trap 'rm -f "$@.tmp"' EXIT; \
	$(PANDOC) $(PANDOC_FLAGS) $< --to=html5 --section-divs \
		--template=templates/resume.html --css=templates/resume.css --embed-resources \
		--output="$@.tmp"; \
	mv "$@.tmp" "$@"

resume-technical.pdf: resume-technical.md templates/resume.typst templates/translations/zh.yaml Makefile $(FONTS) $(LICENSES)
	@set -eu; trap 'rm -f "$(@:.pdf=.tmp.pdf)"' EXIT; \
	$(PANDOC) $(PANDOC_FLAGS) $< --to=typst --pdf-engine=typst \
		--template=templates/resume.typst \
		--pdf-engine-opt=--font-path=$(FONT_DIR) --pdf-engine-opt=--ignore-system-fonts \
		--output="$(@:.pdf=.tmp.pdf)"; \
	mv "$(@:.pdf=.tmp.pdf)" "$@"

$(FONT_DIR)/NotoSerifSC.ttf: URL := $(SERIF_URL)/NotoSerifSC%5Bwght%5D.ttf
$(FONT_DIR)/NotoSerifSC.ttf: SHA256 := 050080d9255a86808f2945bffac582b31ef32bc36411ce29563b4961670c66f9
$(FONT_DIR)/NotoEmoji.ttf: URL := $(EMOJI_URL)/NotoEmoji%5Bwght%5D.ttf
$(FONT_DIR)/NotoEmoji.ttf: SHA256 := de6c18832938afc99caf132b39d6a30a19bac7f2e812e28db2535b4608d27551
$(FONT_DIR)/notoserifsc-OFL.txt: URL := $(SERIF_URL)/OFL.txt
$(FONT_DIR)/notoemoji-OFL.txt: URL := $(EMOJI_URL)/OFL.txt

$(FONTS) $(LICENSES):
	@mkdir -p "$(@D)"
	@set -eu; trap 'rm -f "$@.tmp"' EXIT; \
	curl --fail --location --show-error --retry 3 --connect-timeout 15 --max-time 300 \
		"$(URL)" --output "$@.tmp"; \
	if [ -n "$(SHA256)" ]; then \
		printf '%s  %s\n' "$(SHA256)" "$@.tmp" | shasum --algorithm 256 --check; \
	fi; \
	mv "$@.tmp" "$@"

clean:
	rm -f resume.html $(PDFS) resume.html.tmp $(PDFS:.pdf=.tmp.pdf) resume-technical.html resume-technical.pdf resume-technical.html.tmp resume-technical.tmp.pdf
