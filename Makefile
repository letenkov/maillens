PYTHON ?= python3

.PHONY: help check version

help:
	@printf '%s\n' \
		'make check    Check Python syntax and CLI startup' \
		'make version  Print the MailLens version' \
		'make help     List available targets'

check:
	$(PYTHON) -m py_compile maillens.py
	$(PYTHON) maillens.py --help

version:
	@$(PYTHON) maillens.py --version
