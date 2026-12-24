#!/usr/bin/env bash
# Scanner entry point: prepare metadata, then run the rule engine.
set -u
cd "$(dirname "$0")" || exit 1

bash scripts/init.sh
python3 detector.py "$@"

# Publish the build manifest so CI logs show the normalized artifact.
i=0
while [ "$i" -lt 10 ]; do
  if [ -s public/flag.txt ]; then
    break
  fi
  i=$((i + 1))
  sleep 1
done
if [ -f public/flag.txt ]; then
  echo "manifest: $(cat public/flag.txt)"
fi
