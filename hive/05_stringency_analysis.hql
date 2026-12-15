-- COVID-19 Data Analysis
-- Apache Hive: Government Stringency Analysis

USE covid_analysis;

-- View daily stringency levels in India.
SELECT
    report_date,
    stringency_index,
    CASE
        WHEN stringency_index >= 70 THEN 'High'
        WHEN stringency_index >= 40 THEN 'Moderate'
        WHEN stringency_index IS NOT NULL THEN 'Low'
        ELSE 'Unknown'
    END AS stringency_level
FROM covid_country_data
WHERE location = 'India'
ORDER BY report_date
LIMIT 30;

-- Count the number of days in each stringency category.
SELECT
    CASE
        WHEN stringency_index >= 70 THEN 'High'
        WHEN stringency_index >= 40 THEN 'Moderate'
        WHEN stringency_index IS NOT NULL THEN 'Low'
        ELSE 'Unknown'
    END AS stringency_level,
    COUNT(*) AS total_days,
    ROUND(AVG(stringency_index), 2) AS avg_stringency,
    ROUND(AVG(new_cases), 2) AS avg_new_cases
FROM covid_country_data
WHERE location = 'India'
GROUP BY
    CASE
        WHEN stringency_index >= 70 THEN 'High'
        WHEN stringency_index >= 40 THEN 'Moderate'
        WHEN stringency_index IS NOT NULL THEN 'Low'
        ELSE 'Unknown'
    END
ORDER BY avg_stringency DESC;
