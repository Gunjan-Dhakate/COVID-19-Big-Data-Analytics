-- COVID-19 Data Analysis
-- Apache Hive: Parquet Storage and Partitioning

USE covid_analysis;

-- Convert country-level data into Parquet format.
CREATE TABLE IF NOT EXISTS covid_parquet
STORED AS PARQUET
AS
SELECT *
FROM covid_country_data;

-- Verify Parquet table.
SELECT COUNT(*) FROM covid_parquet;

DESCRIBE FORMATTED covid_parquet;

-- Create a partitioned Parquet table.
CREATE TABLE IF NOT EXISTS covid_parquet_partitioned (
    iso_code STRING,
    continent STRING,
    location STRING,
    report_date STRING,
    total_cases DOUBLE,
    new_cases DOUBLE,
    total_deaths DOUBLE,
    new_deaths DOUBLE,
    total_deaths_per_million DOUBLE,
    new_cases_per_million DOUBLE,
    total_vaccinations DOUBLE,
    people_fully_vaccinated DOUBLE,
    stringency_index DOUBLE,
    median_age DOUBLE,
    population DOUBLE
)
PARTITIONED BY (covid_year INT)
STORED AS PARQUET;

-- Enable dynamic partitioning.
SET hive.exec.dynamic.partition=true;
SET hive.exec.dynamic.partition.mode=nonstrict;

-- Insert records into year-wise partitions.
INSERT OVERWRITE TABLE covid_parquet_partitioned
PARTITION (covid_year)
SELECT
    iso_code,
    continent,
    location,
    report_date,
    total_cases,
    new_cases,
    total_deaths,
    new_deaths,
    total_deaths_per_million,
    new_cases_per_million,
    total_vaccinations,
    people_fully_vaccinated,
    stringency_index,
    median_age,
    population,
    CAST(SUBSTR(report_date, 1, 4) AS INT) AS covid_year
FROM covid_country_data;

-- Verify partitions and records.
SHOW PARTITIONS covid_parquet_partitioned;

SELECT COUNT(*) FROM covid_parquet_partitioned;

-- Analyze 2021 data using partition filtering.
SELECT
    location,
    MAX(total_cases) AS total_cases,
    MAX(total_deaths) AS total_deaths
FROM covid_parquet_partitioned
WHERE covid_year = 2021
GROUP BY location
ORDER BY total_cases DESC
LIMIT 10;

-- Examine partition-wise record distribution.
SELECT
    covid_year,
    COUNT(*) AS total_records
FROM covid_parquet_partitioned
GROUP BY covid_year
ORDER BY covid_year;

-- Inspect query execution and partition pruning.
EXPLAIN
SELECT COUNT(*)
FROM covid_parquet_partitioned
WHERE covid_year = 2021;
