# Data Dictionary

## 1. Overview

The final India Weather Analytics dataset contains 23 columns. These columns include original weather information, date details, data quality indicators, and additional features created during data processing.

**Dataset:** `india_district_weather_final_2000_2024.parquet`

**Total Records:** 6,629,832

**Total Columns:** 23

## 2. Original Weather Columns

| Column | Description |
|---|---|
| date | Date of the weather record |
| ID | Unique district ID from the INDmet mapping |
| District | Name of the district |
| STATE | Name of the state |
| rainfall | Daily rainfall in millimetres |
| max_temperature | Maximum daily temperature in °C |
| min_temperature | Minimum daily temperature in °C |
| mean_temperature | Mean daily temperature in °C |

## 3. Data Quality and Date Columns

| Column | Description |
|---|---|
| temperature_quality | Shows whether the temperature record is Valid or Review |
| year | Year extracted from the date |
| month | Month number (1–12) |
| month_name | Name of the month |
| quarter | Quarter of the year (Q1–Q4) |
| season | Season based on the month |

### Season Categories

- Summer: March to May
- Monsoon: June to September
- Post-Monsoon: October to November
- Winter: December to February

## 4. Rainfall and Temperature Features

| Column | Description |
|---|---|
| rainfall_category | Category based on daily rainfall intensity |
| temperature_range | Difference between maximum and minimum temperature |
| temperature_category | Category based on mean temperature |
| is_hot_day | True when maximum temperature is 40°C or above |
| is_cold_day | True when minimum temperature is 5°C or below |
| is_rainy_day | True when rainfall is greater than 0 |
| is_extreme_rainfall | True when rainfall is greater than 64.4 mm |

### Rainfall Categories

| Category | Daily Rainfall |
|---|---|
| No Rain | 0 mm |
| Very Light | Greater than 0 and below 2.5 mm |
| Light | 2.5 to 15.5 mm |
| Moderate | Greater than 15.5 to 64.4 mm |
| Heavy | Greater than 64.4 to 115.5 mm |
| Very Heavy | Greater than 115.5 to 204.4 mm |
| Extremely Heavy | Greater than 204.4 mm |

### Temperature Categories

| Category | Mean Temperature |
|---|---|
| Cold | Below 10°C |
| Cool | 10°C to below 20°C |
| Moderate | 20°C to below 30°C |
| Warm | 30°C to 35°C |
| Hot | Above 35°C |

## 5. Weather Deviation Features

| Column | Description |
|---|---|
| temperature_anomaly | Difference between daily mean temperature and the district's average temperature for the same calendar month |
| rainfall_deviation | Difference between daily rainfall and the district's average rainfall for the same calendar month |

Both features use the district's monthly average calculated from the 2000–2024 dataset.

### Calculation

**Temperature Anomaly**

Daily Mean Temperature − District Monthly Average Temperature

**Rainfall Deviation**

Daily Rainfall − District Monthly Average Rainfall

Positive values indicate values above the monthly average, while negative values indicate values below the monthly average.

## 6. Important Notes

- Rainfall values are measured in millimetres (mm).
- Temperature values are measured in degrees Celsius (°C).
- `temperature_quality` is marked as Review when maximum temperature is lower than minimum temperature.
- The original weather values are not modified for records marked Review.
- Temperature categories and hot/cold-day indicators are project-defined.
- Temperature anomaly and rainfall deviation are calculated using monthly averages for each district across 2000–2024. They are not official climate anomaly measurements.
- Rainfall categories follow commonly used IMD daily rainfall intensity thresholds.

