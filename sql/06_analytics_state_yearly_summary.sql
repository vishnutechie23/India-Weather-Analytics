-- India Weather Analytics
-- State-wise Yearly Weather Summary
-- Combines all districts within each state to create one record per state per year.
/* compare states year by year using:
- Total rainfall
- Average temperature
- Highest and lowest temperature
- Hot, cold and rainy days
- Extreme rainfall days
*/

CREATE OR REPLACE VIEW analytics.vw_state_yearly_summary AS

SELECT
    state,
    year,

    COUNT(DISTINCT id) AS total_districts,
    COUNT(*) AS total_records,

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
    state,
    year;

-- total rows
SELECT COUNT(*)
FROM analytics.vw_state_yearly_summary;
