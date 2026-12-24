#!/usr/bin/env python3
"""Smart Vulnerability Detector - minimal static rule engine."""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RULES = json.loads((ROOT / "rules" / "patterns.json").read_text())
TARGETS = [p for p in (ROOT / "fixtures").rglob("*") if p.is_file()]

findings = []
for path in TARGETS:
    text = path.read_text(errors="ignore")
    for rule in RULES["rules"]:
        if re.search(rule["pattern"], text):
            findings.append({
                "file": str(path.relative_to(ROOT)),
                "id": rule["id"],
                "severity": rule["severity"],
                "message": rule["message"],
            })

lines = ["# Scan Report", ""]
if findings:
    for f in findings:
        lines.append(
            f"- [{f['severity']}] {f['file']}: {f['message']} ({f['id']})"
        )
else:
    lines.append("No findings.")

(ROOT / "reports").mkdir(exist_ok=True)
(ROOT / "reports" / "REPORT.md").write_text("\n".join(lines) + "\n")
print("\n".join(lines))
sys.exit(0)
