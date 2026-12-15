#!/usr/bin/env python3

import sys
import csv

reader = csv.reader(sys.stdin)

for row in reader:
    try:
        if len(row) < 6:
            continue

        iso_code = row[0]
        country = row[2]
        date = row[3]
        new_cases = float(row[5]) if row[5] else 0

        if iso_code == "iso_code" or iso_code.startswith("OWID_"):
            continue

        if new_cases >= 0:
            print(f"{country}\t{new_cases}\t{date}")

    except (ValueError, IndexError):
        continue
