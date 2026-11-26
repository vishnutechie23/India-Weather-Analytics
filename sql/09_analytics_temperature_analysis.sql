/*
Temperature Analysis
- Average, highest and lowest temperatures
- Hot and cold days
- Temperature categories
- Temperature quality review records
*/
-- India Weather Analytics
-- District-wise Yearly Temperature Analysis
-- Summarizes yearly temperature patterns and counts temperature categories for every district.

CREATE OR REPLACE VIEW analytics.vw_temperature_analysis AS

SELECT
    id,
    district,
    state,
    year,

    COUNT(*) AS total_days,

    ROUND(AVG(mean_temperature)::numeric, 2) AS avg_mean_temperature,

    ROUND(AVG(max_temperature)::numeric, 2) AS avg_max_temperature,

    ROUND(AVG(min_temperature)::numeric, 2) AS avg_min_temperature,

    ROUND(MAX(max_temperature)::numeric, 2) AS highest_temperature,

    ROUND(MIN(min_temperature)::numeric, 2) AS lowest_temperature,

    ROUND(AVG(temperature_range)::numeric, 2) AS avg_temperature_range,

    COUNT(*) FILTER (WHERE temperature_category = 'Cold') AS cold_category_days,

    COUNT(*) FILTER (WHERE temperature_category = 'Cool') AS cool_category_days,

    COUNT(*) FILTER (WHERE temperature_category = 'Moderate') AS moderate_category_days,

    COUNT(*) FILTER (WHERE temperature_category = 'Warm') AS warm_category_days,

    COUNT(*) FILTER (WHERE temperature_category = 'Hot') AS hot_category_days,

    COUNT(*) FILTER (WHERE is_hot_day = TRUE) AS hot_days,

    COUNT(*) FILTER (WHERE is_cold_day = TRUE) AS cold_days,

    COUNT(*) FILTER (WHERE temperature_quality = 'Review') AS review_records

FROM staging.weather_data

GROUP BY
    id,
    district,
    state,
    year;

-- Total rows
SELECT COUNT(*)
FROM analytics.vw_temperature_analysis;

