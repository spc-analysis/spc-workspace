TEX := report
BUILD := build

.PHONY: report check clean

report:
	mkdir -p $(BUILD)
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory=$(BUILD) $(TEX).tex
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory=$(BUILD) $(TEX).tex
	cp $(BUILD)/$(TEX).pdf ./$(TEX).pdf

check:
	@test -f $(BUILD)/$(TEX).log || { echo "no build log; run 'make report'"; exit 1; }
	@! grep -nE '^!|LaTeX Warning: (Reference|Citation).*undefined' $(BUILD)/$(TEX).log \
		|| { echo "LaTeX errors or undefined references found"; exit 1; }

clean:
	rm -rf $(BUILD) $(TEX).pdf
