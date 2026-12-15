import csv

input_file = "/home/gunjan/owid-covid-data.csv"
output_file = "/home/gunjan/covid_cleaned.csv"

columns = [
    "iso_code",
    "continent",
    "location",
    "date",
    "total_cases",
    "new_cases",
    "total_deaths",
    "new_deaths",
    "total_deaths_per_million",
    "new_cases_per_million",
    "total_vaccinations",
    "people_fully_vaccinated",
    "stringency_index",
    "median_age",
    "population"
]

with open(input_file, "r", encoding="utf-8", newline="") as source:
    reader = csv.DictReader(source)

    with open(output_file, "w", encoding="utf-8", newline="") as target:
        writer = csv.DictWriter(target, fieldnames=columns)
        writer.writeheader()

        for row in reader:
            writer.writerow({col: row[col] for col in columns})

print("Dataset preparation completed!")
print("Selected columns:", len(columns))
print("Output file:", output_file)
