all: fsttcs26.pdf

%.pdf: %.typ
	@echo "Compiling $< to $@..."
	typst compile $< $@
