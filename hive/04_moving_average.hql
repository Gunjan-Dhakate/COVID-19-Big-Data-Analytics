-- COVID-19 Data Analysis
-- Apache Hive: India Daily Trends and Moving Average

USE covid_analysis;

-- Calculate the 7-day moving average of daily new cases.
SELECT
    location,
    report_date,
    new_cases,
    AVG(new_cases) OVER (
        PARTITION BY location
        ORDER BY report_date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS seven_day_avg
FROM covid_country_data
WHERE location = 'India'
ORDER BY report_date
LIMIT 30;

-- Identify the highest 7-day average case periods.
-- Exclude negative, null and unusually large daily case values.
SELECT
    report_date,
    new_cases,
    ROUND(seven_day_avg, 2) AS seven_day_avg
FROM (
    SELECT
        report_date,
        new_cases,
        AVG(new_cases) OVER (
            PARTITION BY location
            ORDER BY report_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS seven_day_avg
    FROM covid_country_data
    WHERE location = 'India'
      AND new_cases IS NOT NULL
      AND new_cases >= 0
      AND new_cases < 1000000
) t
WHERE report_date >= '2021-01-01'
ORDER BY seven_day_avg DESC
LIMIT 10;

-- Inspect selected dates for daily reporting anomalies.
SELECT
    location,
    report_date,
    new_cases,
    total_cases,
    new_deaths,
    total_deaths
FROM covid_country_data
WHERE location = 'India'
  AND report_date IN ('2021-06-06', '2021-04-11');

-- Inspect daily cases during April 2021.
SELECT
    report_date,
    new_cases,
    new_cases_per_million,
    total_cases
FROM covid_country_data
WHERE location = 'India'
  AND report_date BETWEEN '2021-04-01' AND '2021-04-15'
ORDER BY report_date;
