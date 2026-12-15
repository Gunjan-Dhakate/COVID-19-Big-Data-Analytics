-- COVID-19 Analysis using Apache Pig
-- Objective: Find the top 15 countries by maximum deaths per million.

covid = LOAD '/user/gunjan/covid_project/input/covid_cleaned.csv'
USING PigStorage(',')
AS (
    iso_code:chararray,
    continent:chararray,
    location:chararray,
    date:chararray,
    total_cases:double,
    new_cases:double,
    total_deaths:double,
    new_deaths:double,
    total_deaths_per_million:double,
    new_cases_per_million:double,
    total_vaccinations:double,
    people_fully_vaccinated:double,
    stringency_index:double,
    median_age:double,
    population:double
);

-- Remove CSV header and aggregate OWID records.
clean_covid = FILTER covid BY
    iso_code != 'iso_code'
    AND SUBSTRING(iso_code, 0, 5) != 'OWID_';

-- Count filtered records.
filtered_count = GROUP clean_covid ALL;
record_count = FOREACH filtered_count GENERATE COUNT(clean_covid);
DUMP record_count;

-- Calculate country-wise maximum statistics.
grouped_covid = GROUP clean_covid BY location;

country_stats = FOREACH grouped_covid GENERATE
    group AS country,
    MAX(clean_covid.total_cases) AS max_cases,
    MAX(clean_covid.total_deaths) AS max_deaths,
    MAX(clean_covid.total_deaths_per_million) AS deaths_per_million;

-- Sort by deaths per million and select top 15.
sorted_countries = ORDER country_stats BY deaths_per_million DESC;
top15_countries = LIMIT sorted_countries 15;

-- Display and save results.
DUMP top15_countries;

STORE top15_countries
INTO '/user/gunjan/covid_project/pig_output/top15_deaths_github_test'
USING PigStorage('\t');
