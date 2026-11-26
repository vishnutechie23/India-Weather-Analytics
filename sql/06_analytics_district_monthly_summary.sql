-- View :- district vise monthly summary : Summarizes daily weather data into monthly records for each district.
-- India Weather Analytics
-- District-wise Monthly Weather Summary

CREATE OR REPLACE VIEW analytics.vw_district_monthly_summary AS

SELECT
    id,
    district,
    state,
    year,
    month,
    month_name,

    COUNT(*) AS total_days,

    ROUND(SUM(rainfall)::numeric, 2) AS total_rainfall,

    ROUND(AVG(rainfall)::numeric, 2) AS avg_daily_rainfall,

    ROUND(AVG(mean_temperature)::numeric, 2) AS avg_mean_temperature,

    ROUND(AVG(max_temperature)::numeric, 2) AS avg_max_temperature,

    ROUND(AVG(min_temperature)::numeric, 2) AS avg_min_temperature,

    ROUND(MAX(max_temperature)::numeric, 2) AS highest_temperature,

    ROUND(MIN(min_temperature)::numeric, 2) AS lowest_temperature,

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
    month,
    month_name;

-- verify view
SELECT COUNT(*)
FROM analytics.vw_district_monthly_summary;

-- records 
SELECT *
FROM analytics.vw_district_monthly_summary
WHERE district = 'MORBI'
  AND state = 'GUJARAT'
  AND year = 2000
ORDER BY month;

