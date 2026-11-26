-- SECTION 1: RAINFALL ANALYSIS
-- Q1. Which are the top 10 states by total rainfall?
-- Period: 2000–2024

SELECT
    state,
    ROUND(SUM(total_rainfall)::numeric, 2) AS total_rainfall_mm
FROM analytics.vw_state_yearly_summary
GROUP BY state
ORDER BY total_rainfall_mm DESC
LIMIT 10;

-- Findings:
-- assam has highest rainfall, uttarpradesh has second highest and madhyapradesh is at third position
-- these are sum of all district day records in each state


-- Q2. Top 10 districts by average mean temperature
SELECT
    district,
    state,
    ROUND(AVG(mean_temperature)::numeric, 2) AS avg_mean_temperature
FROM staging.weather_data
GROUP BY district, state
ORDER BY avg_mean_temperature DESC
LIMIT 10;

-- Findings:
-- Namsai(AP) recorded highest avg mean temp at 29.77 & tamilnadu has 8 of the top 10 districts

-- Q3. Top 10 states by extreme rainfall days
SELECT
    state,
    SUM(extreme_rainfall_days) AS total_extreme_rainfall_days
FROM analytics.vw_state_yearly_summary
GROUP BY state
ORDER BY total_extreme_rainfall_days DESC
LIMIT 10;

-- Findings:
-- assam has highest noof extreme rainfall days which is 4904 followed by U.P. which is 4343 and A.P. which is 3129


-- Q4. Yearly rainfall trend across India
SELECT
    year,
    ROUND(SUM(total_rainfall)::numeric, 2) AS total_rainfall_mm
FROM analytics.vw_state_yearly_summary
GROUP BY year
ORDER BY year;

-- Findings:
-- 2020 recorded the highest cumulative rainfall total
-- (1,079,660.01 mm) across district-day records.
-- 2002 recorded the lowest total (839,427.06 mm).
-- Rainfall totals fluctuated across the 2000–2024 period.
-- Note: These are cumulative district-level rainfall sums, not India's spatial average rainfall.


-- Q5. Top 10 districts by average annual rainfall
SELECT
    district,
    state,
    ROUND(AVG(total_rainfall)::numeric, 2) AS avg_annual_rainfall_mm
FROM analytics.vw_district_yearly_summary
GROUP BY district, state
ORDER BY avg_annual_rainfall_mm DESC
LIMIT 10;

-- Findings:
-- South West Khasi Hills (Meghalaya) recorded the highest avg annual rainfall at 3,998.65 mm.
-- Meghalaya contributed 5 of the top 10 districts. Most districts in the top 10 are from Northeast India.



-- SECTION 2 : Temperature Analysis
-- Q6. Top 10 districts with the highest maximum temperature
SELECT
    district,
    state,
    ROUND(AVG(max_temperature)::numeric, 2) AS avg_max_temperature
FROM staging.weather_data
GROUP BY district, state
ORDER BY avg_max_temperature DESC
LIMIT 10;

-- Findings:
-- Perambalur (Tamil Nadu) recorded the highest average maximum temperature at 34.39°C.
-- Tamil Nadu contributed 9 of the top 10 districts.
-- Namsai (Arunachal Pradesh) ranked third at 34.30°C.


-- Q7. Top 10 districts with the lowest average minimum temperature
SELECT
    district,
    state,
    ROUND(AVG(min_temperature)::numeric, 2) AS avg_min_temperature
FROM staging.weather_data
GROUP BY district, state
ORDER BY avg_min_temperature ASC
LIMIT 10;
-- Findings:
-- Lawngtlai (Mizoram) recorded the lowest average mini temp at 1.86°C.
-- Himalayan districts such as Leh, Kinnaur and Kargil also appeared among the 10 coldest districts.


-- Q8. Top 10 districts by total hot days
SELECT
    district,
    state,
    SUM(hot_days) AS total_hot_days
FROM analytics.vw_temperature_analysis
GROUP BY district, state
ORDER BY total_hot_days DESC
LIMIT 10;

-- Findings:
-- Sawai Madhopur (Rajasthan) recorded the highest number of hot days (1,234).
-- Rajasthan contributed 6 AND Madhya Pradesh contributed 3 districts of the top 10.


-- Q9. Top 10 districts by total cold days
SELECT
    district,
    state,
    SUM(cold_days) AS total_cold_days
FROM analytics.vw_temperature_analysis
GROUP BY district, state
ORDER BY total_cold_days DESC
LIMIT 10;

-- Findings:
-- Lawngtlai (Mizoram) recorded 9,132 cold days, equal to the total number of days in the 2000–2024 period.
-- Muzaffarabad and Uttarkashi ranked second and third.
-- Note: Lawngtlai's result should be reviewed cuz every recorded day is classified as a cold day.


-- Q10. Top 10 districts by average temperature range
SELECT
    district,
    state,
    ROUND(AVG(temperature_range)::numeric, 2) AS avg_temperature_range
FROM staging.weather_data
GROUP BY district, state
ORDER BY avg_temperature_range DESC
LIMIT 10;
-- Findings:
-- Jaisalmer (Rajasthan) recorded the highest average temperature range at 12.95°C.
-- Rajasthan contributed 5 of the top 10 districts & Haryana contributed 3 districts to the top 10.


-- SECTION 3 : Seasonal & Monthly Trends

-- Q11. Average rainfall by season across India
SELECT
    season,
    ROUND(AVG(total_rainfall)::numeric, 2) AS avg_rainfall_mm
FROM analytics.vw_district_seasonal_summary
GROUP BY season
ORDER BY avg_rainfall_mm DESC;
-- Findings:
-- Monsoon recorded the highest average seasonal rainfall at 994.15 mm.
-- Winter recorded the lowest average seasonal rainfall at 47.12 mm.
-- Rainfall is heavily concentrated during the Monsoon season.


-- Q12. Average mean temperature by season
SELECT
    season,
    ROUND(AVG(avg_mean_temperature)::numeric, 2) AS avg_temperature
FROM analytics.vw_district_seasonal_summary
GROUP BY season
ORDER BY avg_temperature DESC;
-- Findings:
-- Monsoon recorded the highest average mean temperature at 28.41°C, followed by Summer at 27.82°C.
-- Winter recorded the lowest average temperature at 18.99°C.


-- Q13. Average rainfall by month across India
SELECT
    month,
    month_name,
    ROUND(AVG(total_rainfall)::numeric, 2) AS avg_rainfall_mm
FROM analytics.vw_district_monthly_summary
GROUP BY month, month_name
ORDER BY month;
-- Findings:
-- July recorded the highest average monthly rainfall at 312.74 mm, followed by August at 280.60 mm.
-- December recorded the lowest average rainfall at 12.93 mm.
-- Rainfall increased from June and peaked during July.


-- Q14. Average mean temperature by month
SELECT
    month,
    month_name,
    ROUND(AVG(avg_mean_temperature)::numeric, 2) AS avg_temperature
FROM analytics.vw_district_monthly_summary
GROUP BY month, month_name
ORDER BY month;
-- Findings:
-- May recorded the highest average mean temperature at 30.36°C.
-- January recorded the lowest average temperature at 17.68°C.
-- Average temperature generally increased from January to May and declined towards the end of the year.


-- Q15. Top 10 years by average Monsoon rainfall
SELECT
    year,
    ROUND(AVG(total_rainfall)::numeric, 2) AS avg_monsoon_rainfall_mm
FROM analytics.vw_district_seasonal_summary
WHERE season = 'Monsoon'
GROUP BY year
ORDER BY avg_monsoon_rainfall_mm DESC
LIMIT 10;

-- Findings:
-- 2011 recorded the highest average Monsoon rainfall at 1,088.03 mm
-- 2020 and 2013 ranked second and third respectively.



-- SECTION 4 : District & State Comparison

-- Q16. Top 10 States by Average Annual Cumulative District Rainfall
SELECT
    state,
    ROUND(AVG(total_rainfall)::numeric, 2) AS avg_annual_rainfall_mm
FROM analytics.vw_state_yearly_summary
GROUP BY state
ORDER BY avg_annual_rainfall_mm DESC
LIMIT 10;
-- Findings:
-- Assam recorded the highest average annual cumulative rainfall at 83,646.80 mm.
-- Uttar Pradesh and Madhya Pradesh ranked second and third.
-- Maharashtra ranked sixth at 47,186.45 mm.

-- Q17. Top 10 states by average mean temperature
SELECT
    state,
    ROUND(AVG(avg_mean_temperature)::numeric, 2) AS avg_mean_temperature
FROM analytics.vw_state_yearly_summary
GROUP BY state
ORDER BY avg_mean_temperature DESC
LIMIT 10;
-- Findings:
-- Puducherry recorded the highest average mean temperature at 28.26°C
-- Tamil Nadu and Goa ranked second with 27.98°C each
-- Maharashtra ranked ninth at 26.68°C.


-- Q18. Top 10 states by total hot days
SELECT
    state,
    SUM(hot_days) AS total_hot_days
FROM analytics.vw_temperature_analysis
GROUP BY state
ORDER BY total_hot_days DESC
LIMIT 10;

-- Findings:
-- Uttar Pradesh recorded the highest number of hot days (45,851), followed by Madhya Pradesh (38,526).
-- Rajasthan ranked third with 29,543 hot days & Maharashtra ranked fourth with 15,797 hot days.


-- Q19. Top 10 states by total cold days
SELECT
    state,
    SUM(cold_days) AS total_cold_days
FROM analytics.vw_temperature_analysis
GROUP BY state
ORDER BY total_cold_days DESC
LIMIT 10;

-- Findings:
-- Jammu and Kashmir recorded the highest number of cold days (33,625), followed by Himachal Pradesh (16,469).
-- Mizoram ranked third with 9,335 cold days.
-- Most states in the top 10 are from northern and northeastern India.


-- Q20. Top 10 districts by annual rainfall variability
SELECT
    district,
    state,
    ROUND(STDDEV(total_rainfall)::numeric, 2) AS rainfall_stddev
FROM analytics.vw_district_yearly_summary
GROUP BY district, state
ORDER BY rainfall_stddev DESC
LIMIT 10;

-- Findings:
-- South Garo Hills (Meghalaya) recorded the highest annual rainfall variability with a standard deviation of 1,293.55 mm
-- Meghalaya contributed 6 of the top 10 districts
-- Pune (Maharashtra) ranked ninth with 647.32 mm
-- Higher standard deviation indicates greater variation in annual rainfall across the 2000–2024 period.

