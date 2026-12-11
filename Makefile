# SPDX-License-Identifier: Apache-2.0 OR MIT
# pain001-loader-xlsx developer targets. CI runs the same commands.
.DEFAULT_GOAL := help
PYTHON ?= $(if $(wildcard .venv/bin/python),.venv/bin/python,python3)
BIN := $(dir $(PYTHON))
# Mutation score floor for the loader and the normaliser: 88.2% (217 of
# 246) on 2026-10-21, up from 85.2% (144 of 169) on 2026-09-18 and 68.6%
# before the guard-message tests. The floor sits under it so one flaky
# mutant cannot block a release. Raise it when the score rises; never
# lower it to make a red run green.
MUTATION_FLOOR ?= 86

help: ## Show this help
	@grep -hE '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort -u | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  %-16s %s\n", $$1, $$2}'

dev-install: ## Install the hash-pinned test tree, then the package (lint: requirements/lint.txt)
	$(PYTHON) -m pip install --require-hashes -r requirements/test.txt
	$(PYTHON) -m pip install --no-deps -e .

ifndef GNUMAKEFILE_LOADED
install: dev-install ## Install the hash-pinned test tree, then the package
endif

test: ## Run tests with the 100% line+branch coverage gate
	$(PYTHON) -m pytest tests/ --cov=pain001_loader_xlsx --cov-branch --cov-report=term-missing --cov-fail-under=100 -q

lint: ## Ruff check and format check
	$(PYTHON) -m ruff check .
	$(PYTHON) -m ruff format --check .

format: ## Ruff format and lint fix
	$(PYTHON) -m ruff format .
	$(PYTHON) -m ruff check --fix .

type-check: ## mypy --strict over the package and the gate scripts
	$(PYTHON) -m mypy pain001_loader_xlsx scripts/check_api.py \
		scripts/check_complexity.py scripts/check_dependencies.py \
		scripts/check_links.py scripts/check_reproducible.py \
		scripts/check_suite_consistency.py scripts/release_notes.py \
		scripts/verify_versions.py

verify-versions: ## Every version source agrees with pyproject.toml
	$(PYTHON) scripts/verify_versions.py

complexity: ## Complexity ceilings against complexity-baseline.json (needs requirements/complexity.txt)
	$(PYTHON) scripts/check_complexity.py
	$(BIN)complexipy pain001_loader_xlsx scripts benches examples fuzz --max-complexity-allowed 15 --quiet

dependencies: ## Enforce non-increasing third-party dependency baseline
	$(PYTHON) scripts/check_dependencies.py

api: ## Check public Python API against the newest release tag
	$(PYTHON) scripts/check_api.py

reproducible: ## Build wheel and sdist twice under SOURCE_DATE_EPOCH and compare SHA-256
	$(PYTHON) scripts/check_reproducible.py

doc-coverage: ## 100% docstring coverage
	$(PYTHON) -m interrogate --fail-under 100 pain001_loader_xlsx

docs: ## Build the Sphinx documentation (warnings are errors)
	$(PYTHON) -m sphinx -W --keep-going -b html docs docs/_build/html

docs-lint: ## codespell (requirements/docs-lint.txt) and markdownlint-cli2 (needs Node)
	$(BIN)codespell
	npx --yes markdownlint-cli2@0.23.3 "**/*.md"

linkcheck: ## Validate Markdown links, anchors, CDN image URLs and built HTML author links
	$(PYTHON) scripts/check_links.py

mutate: ## Mutation testing (mutmut 3, config in pyproject)
	rm -rf mutants
	$(PYTHON) -m mutmut run
	$(PYTHON) -m mutmut export-cicd-stats
	$(PYTHON) scripts/mutation_gate.py --floor $(MUTATION_FLOOR)

audit: ## pip-audit every hash-pinned requirements file (needs requirements/audit.txt)
	@for f in requirements/*.txt; do \
		echo "--- $$f"; \
		pip-audit --progress-spinner off --require-hashes --disable-pip -r "$$f" || exit 1; \
	done

# The docs set compiles from Python 3.11.5 (soupsieve 4 needs it, see
# requirements/docs.in). PIP_COMPILE_FLAGS passes extra uv flags, for
# example PIP_COMPILE_FLAGS="-P myst-parser" to lift one existing pin.
pip-compile: ## Regenerate hash-pinned requirements/*.txt from requirements/*.in
	@command -v uv >/dev/null || { echo "uv is required: https://docs.astral.sh/uv/"; exit 1; }
	@for f in requirements/*.in; do \
		[ "$$f" = requirements/fuzz.in ] && continue; \
		pyv=3.11; \
		[ "$$f" = requirements/docs.in ] && pyv=3.11.5; \
		echo "compiling $$f (Python $$pyv)"; \
		uv pip compile --quiet --generate-hashes --universal $(PIP_COMPILE_FLAGS) \
			--python-version "$$pyv" "$$f" -o "$${f%.in}.txt" || exit 1; \
	done
	@echo "compiling requirements/fuzz.in (Linux x86_64, Atheris wheels only)"
	@uv pip compile --quiet --generate-hashes --python-platform x86_64-manylinux_2_17 $(PIP_COMPILE_FLAGS) \
		--python-version 3.12 requirements/fuzz.in -o requirements/fuzz.txt

fuzz: ## Atheris for FUZZ_SECONDS (default 60); Linux x86_64, needs requirements/fuzz.txt
	$(PYTHON) fuzz/fuzz_load_xlsx.py fuzz/corpus -max_total_time=$(or $(FUZZ_SECONDS),60)

demo: ## Re-render .github/demo.gif from .github/demo.tape (needs vhs)
	vhs .github/demo.tape

check: lint type-check complexity verify-versions dependencies api linkcheck test doc-coverage ## Run all gates

.PHONY: help dev-install install test lint format type-check verify-versions complexity \
	dependencies api reproducible doc-coverage docs docs-lint linkcheck \
	mutate audit pip-compile fuzz demo check
