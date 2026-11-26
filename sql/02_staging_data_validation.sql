-- 1.total records 
SELECT COUNT(*)
FROM staging.weather_data;
-- Expected rows: 6,629,832
-- Imported rows: 6,629,832

-- 2. start and end dates and district with total records 
SELECT
    MIN(date) AS start_date,
    MAX(date) AS end_date,
    COUNT(DISTINCT district) AS total_districts,
    COUNT(*) AS total_records
FROM staging.weather_data;

-- To check district names correctly cuz in final dataset it is 726 and distinct is 717 may be it's same district name but diff state that's why 
SELECT
    COUNT(DISTINCT id) AS unique_district_ids,
    COUNT(DISTINCT (district, state)) AS unique_district_state_pairs,
    COUNT(DISTINCT district) AS unique_district_names,
    COUNT(DISTINCT state) AS total_states
FROM staging.weather_data;


-- 3.missing values 
SELECT
    COUNT(*) FILTER (WHERE date IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE district IS NULL) AS missing_districts,
    COUNT(*) FILTER (WHERE state IS NULL) AS missing_states,
    COUNT(*) FILTER (WHERE rainfall IS NULL) AS missing_rainfall,
    COUNT(*) FILTER (WHERE max_temperature IS NULL) AS missing_max_temp,
    COUNT(*) FILTER (WHERE min_temperature IS NULL) AS missing_min_temp,
    COUNT(*) FILTER (WHERE mean_temperature IS NULL) AS missing_mean_temp
FROM staging.weather_data;

-- 4.duplicates records 
SELECT 
	COUNT(*) AS Total_records,
	COUNT(DISTINCT (
		date, id
	)) AS unique_district_date
FROM staging.weather_data;


-- 5.Check rainfall and temperature values for invalid records.
SELECT
    COUNT(*) FILTER (WHERE rainfall < 0) AS negative_rainfall,
    COUNT(*) FILTER (WHERE max_temperature < min_temperature) AS invalid_temperature,
    COUNT(*) FILTER (WHERE temperature_quality = 'Review') AS review_records
FROM staging.weather_data;

/*
Those 9 temperature records have max_temperature < min_temperature,
We are retaining the original values and marking them as Review, not modifying them

6,629,832 records imported
726 unique district IDs.
No missing values in checked columns.
No duplicate date-district records.
No negative rainfall.
9 temperature records flagged for review.
*/