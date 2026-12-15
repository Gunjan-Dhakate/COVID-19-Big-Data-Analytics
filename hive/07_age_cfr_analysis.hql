-- COVID-19 Data Analysis
-- Apache Hive: Median Age and Case Fatality Ratio Analysis

USE covid_analysis;

-- Identify countries with the highest median age.
SELECT
    location,
    MAX(median_age) AS median_age,
    MAX(total_cases) AS total_cases,
    MAX(total_deaths) AS total_deaths,
    ROUND(
        MAX(total_deaths) * 100.0 / MAX(total_cases), 2
    ) AS case_fatality_ratio
FROM covid_country_data
GROUP BY location
HAVING MAX(median_age) IS NOT NULL
   AND MAX(total_cases) > 0
ORDER BY median_age DESC
LIMIT 25;

-- Calculate correlation between median age and CFR.
SELECT
    ROUND(CORR(median_age, case_fatality_ratio), 3)
        AS age_cfr_correlation,
    COUNT(*) AS total_countries
FROM (
    SELECT
        location,
        MAX(median_age) AS median_age,
        MAX(total_deaths) * 100.0 /
        MAX(total_cases) AS case_fatality_ratio
    FROM covid_country_data
    GROUP BY location
    HAVING MAX(median_age) IS NOT NULL
       AND MAX(total_cases) > 0
       AND MAX(total_deaths) IS NOT NULL
) country_stats;
