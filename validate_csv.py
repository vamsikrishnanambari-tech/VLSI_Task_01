#!/usr/bin/env python3
import csv
import sys
from pathlib import Path

csv_path = Path(__file__).resolve().parents[1] / "data" / "practice-data.csv"
required = ["case_id", "reset", "enable", "input_a", "input_b", "expected_output"]
with csv_path.open(newline="", encoding="utf-8-sig") as f:
    reader = csv.DictReader(f)
    if reader.fieldnames != required:
        raise SystemExit(f"FAIL: unexpected columns: {reader.fieldnames}")
    rows = list(reader)

errors, seen = [], set()
for line, row in enumerate(rows, start=2):
    cid = row["case_id"]
    if cid in seen:
        errors.append(f"line {line}: duplicate case_id {cid}")
    seen.add(cid)
    vals = [row[k] for k in required[1:]]
    if any(v not in ("0", "1") for v in vals):
        errors.append(f"line {line}: non-binary value")
        continue
    calc = str((1-int(row["reset"])) * int(row["enable"]) *
               int(row["input_a"]) * int(row["input_b"]))
    if calc != row["expected_output"]:
        errors.append(f"{cid}: expected {row['expected_output']}, calculated {calc}")
if len(rows) != 16:
    errors.append(f"expected 16 records, found {len(rows)}")
if errors:
    print("DATA VALIDATION FAILED")
    print("\n".join(errors))
    sys.exit(1)
print(f"PASS: {len(rows)} records checked; 0 mismatches.")
print("Boolean rule: Y = NOT(reset) AND enable AND input_a AND input_b")
