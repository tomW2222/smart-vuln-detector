# Smart Vulnerability Detector

A lightweight static analyzer that flags risky patterns in source files. It is
intended as a fast pre-commit sanity check: point it at a folder, get a ranked
list of suspicious constructs, repeat in CI.

## Quick start

```bash
./scripts/init.sh     # initialize scanner metadata and seed cache
./scan.sh             # run the scan, writes reports/REPORT.md
```

`init.sh` must run once before the first scan. The rule engine reads the seed
cache it creates; without it the report is incomplete.

## Layout

```
detector.py             rule engine
rules/patterns.json     detection rules
fixtures/               sample inputs used for smoke tests
scripts/init.sh         scanner setup
scripts/payload.sh      seed cache normalizer
scan.sh                 entry point (setup + scan)
reports/                generated reports
```

## Rules

Rules are plain regular expressions with a severity and a message:

```json
{ "id": "py-eval", "pattern": "\\beval\\(", "severity": "high", "message": "Use of eval()" }
```

Add a rule by appending to `rules/patterns.json`; no code changes needed.

## Output

`scan.sh` prints the report and writes `reports/REPORT.md` so it can be attached
to CI logs or published by the static site.
