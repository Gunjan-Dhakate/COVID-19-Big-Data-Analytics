-- COVID-19 Data Analysis
-- Apache Hive: Vaccination Analysis

USE covid_analysis;

-- Inspect India's vaccination and death statistics during 2021.
SELECT
    report_date,
    total_vaccinations,
    people_fully_vaccinated,
    total_deaths
FROM covid_country_data
WHERE location = 'India'
  AND report_date BETWEEN '2021-01-01' AND '2021-12-31'
ORDER BY report_date
LIMIT 30;

-- Calculate monthly vaccination coverage.
SELECT
    SUBSTR(report_date, 1, 7) AS covid_month,
    MAX(total_vaccinations) AS total_vaccinations,
    MAX(people_fully_vaccinated) AS fully_vaccinated,
    MAX(total_deaths) AS total_deaths,
    ROUND(
        MAX(people_fully_vaccinated) * 100.0 /
        MAX(population), 2
    ) AS fully_vaccinated_percentage
FROM covid_country_data
WHERE location = 'India'
  AND report_date BETWEEN '2021-01-01' AND '2022-12-31'
GROUP BY SUBSTR(report_date, 1, 7)
ORDER BY covid_month;

-- Compare monthly vaccination coverage with additional deaths.
WITH monthly_stats AS (
    SELECT
        SUBSTR(report_date, 1, 7) AS covid_month,
        MAX(people_fully_vaccinated) AS fully_vaccinated,
        MAX(population) AS population,
        MAX(total_deaths) AS total_deaths
    FROM covid_country_data
    WHERE location = 'India'
      AND report_date BETWEEN '2021-01-01' AND '2022-12-31'
    GROUP BY SUBSTR(report_date, 1, 7)
),
death_trends AS (
    SELECT
        covid_month,
        fully_vaccinated,
        population,
        total_deaths,
        LAG(total_deaths, 1, 0) OVER (
            ORDER BY covid_month
        ) AS previous_month_deaths
    FROM monthly_stats
)
SELECT
    covid_month,
    ROUND(fully_vaccinated * 100.0 / population, 2)
        AS vaccination_percentage,
    total_deaths,
    total_deaths - previous_month_deaths
        AS additional_deaths
FROM death_trends
ORDER BY covid_month;
