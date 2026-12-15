-- COVID-19 Data Analysis
-- Apache Hive: Database and Table Setup
-- Guide: Prof. Suvidha Shaha

CREATE DATABASE IF NOT EXISTS covid_analysis;

USE covid_analysis;

-- Create the main COVID-19 dataset table.
CREATE TABLE IF NOT EXISTS covid_data (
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
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
TBLPROPERTIES ("skip.header.line.count"="1");

-- Load the cleaned COVID-19 dataset.
-- Run this LOAD command only when the source file is available
-- and the table has not already been loaded.
LOAD DATA INPATH
'/user/gunjan/covid_project/input/covid_cleaned.csv'
INTO TABLE covid_data;

-- Verify table structure and records.
DESCRIBE covid_data;

SELECT COUNT(*) FROM covid_data;

SELECT * FROM covid_data LIMIT 10;
