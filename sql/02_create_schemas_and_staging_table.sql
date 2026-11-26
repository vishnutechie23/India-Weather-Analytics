-- India Weather Analytics
-- PostgreSQL Database Setup

SELECT version();

-- Create schemas
CREATE SCHEMA staging;
CREATE SCHEMA analytics;
CREATE SCHEMA reporting;

-- Verify schemas
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('staging', 'analytics', 'reporting')
ORDER BY schema_name;

-- creating staging table
CREATE TABLE staging.weather_data (
    date DATE,
    id INTEGER,
    district VARCHAR(100),
    state VARCHAR(100),
    rainfall DOUBLE PRECISION,
    max_temperature DOUBLE PRECISION,
    min_temperature DOUBLE PRECISION,
    mean_temperature DOUBLE PRECISION,
    temperature_quality VARCHAR(20),
    year SMALLINT,
    month SMALLINT,
    month_name VARCHAR(15),
    quarter VARCHAR(5),
    season VARCHAR(20),
    rainfall_category VARCHAR(30),
    temperature_range DOUBLE PRECISION,
    temperature_category VARCHAR(30),
    is_hot_day BOOLEAN,
    is_cold_day BOOLEAN,
    is_rainy_day BOOLEAN,
    is_extreme_rainfall BOOLEAN,
    temperature_anomaly DOUBLE PRECISION,
    rainfall_deviation DOUBLE PRECISION
);

/*
PostgreSQL automatically converts unquoted column names to lowercase, so CSV headers like ID, District, and STATE map to id, district, and state.
*/