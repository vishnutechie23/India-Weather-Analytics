# Feature Engineering

## 1. Introduction

Python and Pandas were used to create additional columns from the cleaned weather data.

These features help analyze rainfall, temperature, seasonal patterns, and weather deviations.

## 2. Date-Based Features

The following columns were created using the `date` column:

| Feature | Description |
|---|---|
| year | Year of the record |
| month | Month number |
| month_name | Month name |
| quarter | Quarter of the year |
| season | Season based on the month |

### Season Classification

- Summer: March–May
- Monsoon: June–September
- Post-Monsoon: October–November
- Winter: December–February

## 3. Rainfall Features

### Rainfall Category

The `rainfall_category` column classifies daily rainfall:

| Category | Daily Rainfall |
|---|---|
| No Rain | 0 mm |
| Very Light | Greater than 0 and below 2.5 mm |
| Light | 2.5–15.5 mm |
| Moderate | Greater than 15.5–64.4 mm |
| Heavy | Greater than 64.4–115.5 mm |
| Very Heavy | Greater than 115.5–204.4 mm |
| Extremely Heavy | Greater than 204.4 mm |

### Rainfall Indicators

- `is_rainy_day`: True when rainfall is greater than 0 mm.
- `is_extreme_rainfall`: True when rainfall is greater than 64.4 mm.

## 4. Temperature Features

| Feature | Description |
|---|---|
| temperature_range | Difference between maximum and minimum temperature |
| temperature_category | Category based on mean temperature |
| is_hot_day | True when maximum temperature is 40°C or above |
| is_cold_day | True when minimum temperature is 5°C or below |

### Temperature Range Formula

Maximum Temperature − Minimum Temperature

### Temperature Categories

| Category | Mean Temperature |
|---|---|
| Cold | Below 10°C |
| Cool | 10°C to below 20°C |
| Moderate | 20°C to below 30°C |
| Warm | 30°C to 35°C |
| Hot | Above 35°C |

## 5. Weather Deviation Features

### Temperature Anomaly

Compares daily mean temperature with the district's average temperature for the same calendar month.

**Formula:** Daily Mean Temperature − District Monthly Average Temperature

### Rainfall Deviation

Compares daily rainfall with the district's average rainfall for the same calendar month.

**Formula:** Daily Rainfall − District Monthly Average Rainfall

Positive values indicate values above average. Negative values indicate values below average.

Both averages are calculated using data from 2000–2024.

## 6. Feature Summary

The project includes the following additional columns:

- **5 Date Features:** year, month, month_name, quarter, season.
- **9 Weather Features:** rainfall_category, temperature_range, temperature_category, is_hot_day, is_cold_day, is_rainy_day, is_extreme_rainfall, temperature_anomaly, rainfall_deviation.
- **1 Quality Flag:** temperature_quality.

**Total: 15 additional columns.**

## 7. Important Notes

- Rainfall categories use commonly used IMD daily rainfall intensity thresholds.
- Temperature categories and hot/cold-day indicators are project-defined.
- Weather deviations are based on district-level monthly averages from 2000–2024.
- These deviations are not official climate anomaly measurements.