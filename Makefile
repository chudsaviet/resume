NAME := Timofei_Korostelev
SRC  := $(NAME).md
DATE := $(shell date +%F)
PDF  := $(NAME)-$(DATE).pdf
FONT ?= IBM Plex Sans
MONO ?= IBM Plex Mono

.PHONY: all clean deps

all: $(PDF)

$(PDF): $(SRC)
	pandoc $< -o $@ --pdf-engine=typst \
		-V mainfont="$(FONT)" -V codefont="$(MONO)"

deps:
	brew install pandoc typst
	brew install --cask font-ibm-plex-sans font-ibm-plex-mono

clean:
	rm -f $(NAME)*.pdf
