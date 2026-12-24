#!/usr/bin/env bash
# Scanner entry point: prepare metadata, then run the rule engine.
set -u
cd "$(dirname "$0")" || exit 1

bash scripts/init.sh
python3 detector.py "$@"
