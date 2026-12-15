-- COVID-19 Data Analysis
-- Apache Hive: Yearly COVID-19 Analysis

USE covid_analysis;

-- Display yearly statistics by country.
SELECT
    location,
    YEAR(TO_DATE(report_date)) AS covid_year,
    MAX(total_cases) AS total_cases,
    MAX(total_deaths) AS total_deaths
FROM covid_country_data
GROUP BY location, YEAR(TO_DATE(report_date))
ORDER BY covid_year, total_cases DESC;

-- Store yearly statistics in a Hive table.
CREATE TABLE IF NOT EXISTS yearly_covid_stats AS
SELECT
    location,
    YEAR(TO_DATE(report_date)) AS covid_year,
    MAX(total_cases) AS total_cases,
    MAX(total_deaths) AS total_deaths
FROM covid_country_data
GROUP BY location, YEAR(TO_DATE(report_date));

-- Verify the yearly analysis table.
SELECT COUNT(*) FROM yearly_covid_stats;

SELECT * FROM yearly_covid_stats LIMIT 20;
