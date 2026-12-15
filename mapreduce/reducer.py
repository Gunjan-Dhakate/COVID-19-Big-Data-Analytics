#!/usr/bin/env python3

import sys

current_country = None
max_cases = 0
max_deaths = 0

for line in sys.stdin:
    try:
        country, cases, deaths = line.strip().split("\t")

        cases = float(cases)
        deaths = float(deaths)

        if current_country == country:
            max_cases = max(max_cases, cases)
            max_deaths = max(max_deaths, deaths)

        else:
            if current_country is not None:
                print(f"{current_country}\t{max_cases:.0f}\t{max_deaths:.0f}")

            current_country = country
            max_cases = cases
            max_deaths = deaths

    except ValueError:
        continue

if current_country is not None:
    print(f"{current_country}\t{max_cases:.0f}\t{max_deaths:.0f}")
