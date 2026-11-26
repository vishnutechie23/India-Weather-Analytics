-- view : district yearly summary

CREATE OR REPLACE VIEW analytics.vw_district_yearly_summary AS
SELECT
    id,
    district,
    state,
    year,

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

    COUNT(*) FILTER (WHERE is_extreme_rainfall = TRUE) AS extreme_rainfall_days,

    COUNT(*) FILTER (WHERE temperature_quality = 'Review') AS review_records

FROM staging.weather_data
GROUP BY
    id, district, state, year;


-- verify view 
SELECT *
FROM analytics.vw_district_yearly_summary
LIMIT 10;

-- row count
SELECT COUNT(*)
FROM analytics.vw_district_yearly_summary;