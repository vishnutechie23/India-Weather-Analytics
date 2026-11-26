/*
Rainfall Analysis : this view will help analyze
- Rainfall category distribution
- Total rainfall by district and year
- Rainy days and extreme rainfall days
- Average and maximum daily rainfall
*/
-- District-wise Yearly Rainfall Analysis
-- This view summarizes yearly rainfall patterns and counts days in each rainfall category for every district.

CREATE OR REPLACE VIEW analytics.vw_rainfall_analysis AS

SELECT
    id,
    district,
    state,
    year,

    COUNT(*) AS total_days,

    ROUND(SUM(rainfall)::numeric, 2) AS total_rainfall,

    ROUND(AVG(rainfall)::numeric, 2) AS avg_daily_rainfall,

    ROUND(MAX(rainfall)::numeric, 2) AS maximum_daily_rainfall,

    COUNT(*) FILTER (WHERE rainfall_category = 'No Rain') AS no_rain_days,

    COUNT(*) FILTER (WHERE rainfall_category = 'Very Light') AS very_light_rain_days,

    COUNT(*) FILTER (WHERE rainfall_category = 'Light') AS light_rain_days,

    COUNT(*) FILTER (WHERE rainfall_category = 'Moderate') AS moderate_rain_days,

    COUNT(*) FILTER (WHERE rainfall_category = 'Heavy') AS heavy_rain_days,

    COUNT(*) FILTER (WHERE rainfall_category = 'Very Heavy') AS very_heavy_rain_days,

    COUNT(*) FILTER (WHERE rainfall_category = 'Extremely Heavy') AS extremely_heavy_rain_days,

    COUNT(*) FILTER (WHERE is_rainy_day = TRUE) AS rainy_days,

    COUNT(*) FILTER (WHERE is_extreme_rainfall = TRUE) AS extreme_rainfall_days

FROM staging.weather_data

GROUP BY
    id,
    district,
    state,
    year;


-- row count
SELECT COUNT(*)
FROM analytics.vw_rainfall_analysis;