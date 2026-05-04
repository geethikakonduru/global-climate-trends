-- Global Climate Trends Analysis
-- Dataset: Berkeley Earth Surface Temperatures (1900-2023)

-- Query 1: Yearly global average temperature
SELECT
    year,
    ROUND(AVG(avg_temp), 2) AS global_avg_temp
FROM temperatures
GROUP BY year
ORDER BY year;

-- Query 2: Top 10 warmest countries by all-time average
SELECT
    country,
    ROUND(AVG(avg_temp), 2) AS mean_temp
FROM temperatures
GROUP BY country
ORDER BY mean_temp DESC
LIMIT 10;

-- Query 3: Warming delta pre vs post 1980
SELECT
    country,
    ROUND(AVG(CASE WHEN year >= 1980 THEN avg_temp END), 2) AS avg_after_1980,
    ROUND(AVG(CASE WHEN year < 1980 THEN avg_temp END), 2)  AS avg_before_1980,
    ROUND(
        AVG(CASE WHEN year >= 1980 THEN avg_temp END) -
        AVG(CASE WHEN year < 1980 THEN avg_temp END), 2
    ) AS warming_delta
FROM temperatures
GROUP BY country
ORDER BY warming_delta DESC
LIMIT 20;

-- Query 4: Seasonal patterns by month
SELECT
    month,
    ROUND(AVG(avg_temp), 2) AS monthly_avg
FROM temperatures
GROUP BY month
ORDER BY month;

-- Query 5: Average temperature by decade
SELECT
    (year / 10) * 10 AS decade,
    ROUND(AVG(avg_temp), 2) AS avg_temp
FROM temperatures
GROUP BY decade
ORDER BY decade;