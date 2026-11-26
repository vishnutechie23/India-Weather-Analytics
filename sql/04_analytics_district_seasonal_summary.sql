-- view : district seasonal summary
-- India Weather Analytics
-- District-wise Seasonal Weather Summary
/*
What this view gives us:
- Seasonal rainfall totals.
- Seasonal average temperatures.
- Hot and cold days per season.
- Rainy and extreme rainfall days.
- District-wise comparison across all four seasons.
*/

CREATE OR REPLACE VIEW analytics.vw_district_seasonal_summary AS

SELECT
    id,
    district,
    state,
    year,
    season,

    COUNT(*) AS total_days,

    ROUND(SUM(rainfall)::numeric, 2) AS total_rainfall,

    ROUND(AVG(rainfall)::numeric, 2) AS avg_daily_rainfall,

    ROUND(AVG(mean_temperature)::numeric, 2) AS avg_mean_temperature,

    ROUND(AVG(max_temperature)::numeric, 2) AS avg_max_temperature,

    ROUND(AVG(min_temperature)::numeric, 2) AS avg_min_temperature,

    COUNT(*) FILTER (WHERE is_hot_day = TRUE) AS hot_days,

    COUNT(*) FILTER (WHERE is_cold_day = TRUE) AS cold_days,

    COUNT(*) FILTER (WHERE is_rainy_day = TRUE) AS rainy_days,

    COUNT(*) FILTER (WHERE is_extreme_rainfall = TRUE) AS extreme_rainfall_days

FROM staging.weather_data

GROUP BY
    id,
    district,
    state,
    year,
    season;

-- verify 
SELECT *
FROM analytics.vw_district_seasonal_summary
LIMIT 10;

-- total rows
SELECT COUNT(*)
FROM analytics.vw_district_seasonal_summary;
