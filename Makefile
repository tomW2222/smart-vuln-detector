.PHONY: setup scan

setup:
	bash scripts/init.sh

scan: setup
	python3 detector.py
