-- COVID-19 Data Analysis
-- Apache Hive: Export Data for Python Visualizations

USE covid_analysis;

-- 1. Monthly vaccination coverage data for India.
INSERT OVERWRITE DIRECTORY
'/user/gunjan/covid_project/visualizations/monthly_vaccination'
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
SELECT
    SUBSTR(report_date, 1, 7) AS month,
    MAX(people_fully_vaccinated) AS fully_vaccinated,
    MAX(population) AS population,
    ROUND(
        MAX(people_fully_vaccinated) * 100.0 /
        MAX(population), 2
    ) AS vaccination_coverage,
    MAX(total_deaths) AS cumulative_deaths
FROM covid_country_data
WHERE location = 'India'
  AND report_date >= '2021-01-01'
  AND report_date <= '2022-12-31'
GROUP BY SUBSTR(report_date, 1, 7)
ORDER BY month;

-- 2. India daily COVID-19 trends.
INSERT OVERWRITE DIRECTORY
'/user/gunjan/covid_project/visualizations/india_daily_trends'
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
SELECT
    report_date,
    new_cases,
    new_deaths,
    total_cases,
    total_deaths
FROM covid_country_data
WHERE location = 'India'
ORDER BY report_date;

-- 3. Country-wise median age and case fatality ratio.
INSERT OVERWRITE DIRECTORY
'/user/gunjan/covid_project/visualizations/age_cfr'
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
SELECT
    location,
    MAX(median_age) AS median_age,
    ROUND(
        MAX(total_deaths) * 100.0 / MAX(total_cases), 2
    ) AS case_fatality_ratio
FROM covid_country_data
GROUP BY location
HAVING MAX(median_age) IS NOT NULL
   AND MAX(total_cases) > 0
   AND MAX(total_deaths) IS NOT NULL;

-- 4. India stringency levels and average daily cases.
INSERT OVERWRITE DIRECTORY
'/user/gunjan/covid_project/visualizations/stringency_cases'
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
SELECT
    CASE
        WHEN stringency_index >= 70 THEN 'High'
        WHEN stringency_index >= 40 THEN 'Moderate'
        WHEN stringency_index IS NOT NULL THEN 'Low'
        ELSE 'Unknown'
    END AS stringency_level,
    COUNT(*) AS days,
    ROUND(AVG(stringency_index), 2) AS avg_stringency,
    ROUND(AVG(new_cases), 2) AS avg_daily_cases
FROM covid_country_data
WHERE location = 'India'
GROUP BY
    CASE
        WHEN stringency_index >= 70 THEN 'High'
        WHEN stringency_index >= 40 THEN 'Moderate'
        WHEN stringency_index IS NOT NULL THEN 'Low'
        ELSE 'Unknown'
    END;
