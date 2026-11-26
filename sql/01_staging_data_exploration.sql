-- inspect available col and dtype
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'staging'
  AND table_name = 'weather_data'
ORDER BY ordinal_position;

-- inspect categories 
SELECT 'Season' AS category,
	season AS value,
	COUNT(*) AS records
FROM staging.weather_data
GROUP BY season

UNION ALL

SELECT 'Rainfall Category', rainfall_category, COUNT(*)
FROM staging.weather_data
GROUP BY rainfall_category

UNION ALL

SELECT 'Temperature Category', temperature_category, COUNT(*)
FROM staging.weather_data
GROUP BY temperature_category

UNION ALL

SELECT 'Temperature Quality', temperature_quality, COUNT(*)
FROM staging.weather_data
GROUP BY temperature_quality

ORDER BY category, value;