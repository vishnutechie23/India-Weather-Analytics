# Data Dictionary

## 1. Overview

This document explains the columns in the final weather dataset.

- **Dataset:** `india_district_weather_final_2000_2024.parquet`
- **Records:** 6,629,832
- **Columns:** 23

## 2. Dataset Columns

| Column | Description |
|---|---|
| date | Weather record date |
| ID | District ID from the source mapping |
| District | District name |
| STATE | State name |
| rainfall | Daily rainfall in mm |
| max_temperature | Maximum daily temperature (°C) |
| min_temperature | Minimum daily temperature (°C) |
| mean_temperature | Average daily temperature (°C) |
| temperature_quality | Marks temperature records as Valid or Review |
| year | Year of the record |
| month | Month number (1–12) |
| month_name | Month name |
| quarter | Quarter of the year (Q1–Q4) |
| season | Season based on the month |
| rainfall_category | Category based on daily rainfall |
| temperature_range | Difference between maximum and minimum temperature |
| temperature_category | Category based on mean temperature |
| is_hot_day | True when maximum temperature is 40°C or above |
| is_cold_day | True when minimum temperature is 5°C or below |
| is_rainy_day | True when rainfall is greater than 0 |
| is_extreme_rainfall | True when rainfall is greater than 64.4 mm |
| temperature_anomaly | Difference from the district's monthly average temperature |
| rainfall_deviation | Difference from the district's monthly average rainfall |

## 3. Season Categories

| Season | Months |
|---|---|
| Summer | March–May |
| Monsoon | June–September |
| Post-Monsoon | October–November |
| Winter | December–February |

## 4. Rainfall Categories

| Category | Daily Rainfall |
|---|---|
| No Rain | 0 mm |
| Very Light | Greater than 0 and below 2.5 mm |
| Light | 2.5–15.5 mm |
| Moderate | Greater than 15.5–64.4 mm |
| Heavy | Greater than 64.4–115.5 mm |
| Very Heavy | Greater than 115.5–204.4 mm |
| Extremely Heavy | Greater than 204.4 mm |

## 5. Temperature Categories

| Category | Mean Temperature |
|---|---|
| Cold | Below 10°C |
| Cool | 10°C to below 20°C |
| Moderate | 20°C to below 30°C |
| Warm | 30°C to 35°C |
| Hot | Above 35°C |

## 6. Weather Deviation Features

Both features compare daily values with the district's monthly average calculated over 2000–2024.

- **Temperature Anomaly:** Daily Mean Temperature − District Monthly Average Temperature
- **Rainfall Deviation:** Daily Rainfall − District Monthly Average Rainfall

Positive values indicate values above average. Negative values indicate values below average.

## 7. Important Notes

- Rainfall is measured in millimetres (mm), and temperature in degrees Celsius (°C).
- Temperature records are marked **Review** when maximum temperature is lower than minimum temperature. Original values are not changed.
- Temperature categories and hot/cold-day indicators are project-defined.
- Weather deviation features are based on this dataset's monthly averages, not official climate anomaly measurements.
- Rainfall categories use commonly used IMD daily rainfall intensity thresholds.