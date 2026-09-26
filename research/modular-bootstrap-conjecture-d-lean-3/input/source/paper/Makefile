LATEXMK ?= latexmk
BUILD_DIR ?= /tmp/modular-spectrum-paper-build
OUTPUT_DIR ?= ../output/pdf

.PHONY: pdf

pdf:
	$(LATEXMK) -norc -pdf -interaction=nonstopmode -halt-on-error \
		-synctex=1 -outdir="$(BUILD_DIR)" paper.tex
	mkdir -p "$(OUTPUT_DIR)"
	cp "$(BUILD_DIR)/paper.pdf" "$(OUTPUT_DIR)/modular-spectrum-paper.pdf"
