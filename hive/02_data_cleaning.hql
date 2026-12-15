-- COVID-19 Data Analysis
-- Apache Hive: Data Cleaning

USE covid_analysis;

-- Remove aggregate OWID records and invalid header rows.
CREATE TABLE IF NOT EXISTS covid_country_data AS
SELECT *
FROM covid_data
WHERE SUBSTR(iso_code, 1, 5) != 'OWID_'
  AND iso_code != 'iso_code';

-- Verify cleaned records.
SELECT COUNT(*) FROM covid_country_data;

-- Preview cleaned country-level data.
SELECT * FROM covid_country_data LIMIT 10;
