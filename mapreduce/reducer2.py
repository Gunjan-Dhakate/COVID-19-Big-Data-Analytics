#!/usr/bin/env python3

import sys

current_country = None
max_cases = -1
max_date = ""

for line in sys.stdin:
    try:
        country, cases, date = line.strip().split("\t")
        cases = float(cases)

        if current_country == country:

            if cases > max_cases:
                max_cases = cases
                max_date = date

        else:
            if current_country is not None:
                print(f"{current_country}\t{max_date}\t{max_cases:.0f}")

            current_country = country
            max_cases = cases
            max_date = date

    except ValueError:
        continue

if current_country is not None:
    print(f"{current_country}\t{max_date}\t{max_cases:.0f}")
