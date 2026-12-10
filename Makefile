LEAN ?= $(shell command -v lean 2>/dev/null || echo $(HOME)/.elan/bin/lean)
PYTHON ?= python3
UV ?= uv

.PHONY: all verify-lean verify-py figures paper clean

all: verify-lean verify-py figures paper

verify-lean:
	$(LEAN) -o Master_EM_W3_Theorem.olean Master_EM_W3_Theorem.lean
	LEAN_PATH=. $(LEAN) anti_vacuity_check.lean
	@sha256sum Master_EM_W3_Theorem.lean anti_vacuity_check.lean

verify-py:
	$(UV) run --with numpy --with scipy --with sympy $(PYTHON) verify/verify_all_methods_1e12.py
	$(UV) run --with numpy --with scipy --with sympy $(PYTHON) verify/step3_coupled_4x4_and_cones.py
	$(UV) run --with numpy --with scipy --with sympy $(PYTHON) verify/step4_shapiro_cemz_controls.py

figures:
	$(UV) run --with matplotlib --with numpy --with scipy $(PYTHON) paper/make_figures.py

paper: figures
	cd paper && pdflatex -interaction=nonstopmode main.tex && bibtex main && pdflatex -interaction=nonstopmode main.tex && pdflatex -interaction=nonstopmode main.tex && pdflatex -interaction=nonstopmode main.tex

clean:
	rm -f Master_EM_W3_Theorem.olean
	rm -f paper/*.aux paper/*.log paper/*.bbl paper/*.blg paper/*.out paper/*.toc paper/*.fls paper/*.fdb_latexmk paper/*.synctex.gz
