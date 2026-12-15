#!/usr/bin/env python3

import sys
import csv

reader = csv.reader(sys.stdin)

for row in reader:
    try:
        if len(row) < 7:
            continue

        iso_code = row[0]
        country = row[2]

        if iso_code == "iso_code" or iso_code.startswith("OWID_"):
            continue

        cases = float(row[4]) if row[4] else 0
        deaths = float(row[6]) if row[6] else 0

        print(f"{country}\t{cases}\t{deaths}")

    except (ValueError, IndexError):
        continue
