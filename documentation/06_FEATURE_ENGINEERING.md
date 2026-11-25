# Feature Engineering

## 1. Introduction

After cleaning the weather data, I created additional columns using Python and Pandas.

The main purpose of feature engineering was to make the dataset more useful for analysis and to identify different weather patterns.

The final dataset contains 23 columns, including 8 additional features.

## 2. Date-Based Features

I created the following columns using the date column:

| Feature | Description |
|---|---|
| year | Extracted year |
| month | Extracted month number |
| month_name | Name of the month |
| quarter | Quarter of the year |
| season | Season based on the month |

### Season Classification

- Summer: March to May
- Monsoon: June to September
- Post-Monsoon: October to November
- Winter: December to February

These categories help compare weather conditions across different seasons.

## 3. Rainfall Features

### Rainfall Category

I created `rainfall_category` to classify daily rainfall into different intensity levels.

| Category | Rainfall |
|---|---|
| No Rain | 0 mm |
| Very Light | Greater than 0 and below 2.5 mm |
| Light | 2.5 to 15.5 mm |
| Moderate | Greater than 15.5 to 64.4 mm |
| Heavy | Greater than 64.4 to 115.5 mm |
| Very Heavy | Greater than 115.5 to 204.4 mm |
| Extremely Heavy | Greater than 204.4 mm |

### Is Rainy Day

The `is_rainy_day` column identifies days when rainfall is greater than 0 mm.

### Is Extreme Rainfall

The `is_extreme_rainfall` column identifies days when rainfall is greater than 64.4 mm.

This includes Heavy, Very Heavy, and Extremely Heavy rainfall categories.

## 4. Temperature Features

### Temperature Range

The `temperature_range` column calculates the difference between maximum and minimum temperature.

**Formula:**

Temperature Range = Maximum Temperature - Minimum Temperature

### Temperature Category

I created `temperature_category` using mean temperature.

| Category | Mean Temperature |
|---|---|
| Cold | Below 10°C |
| Cool | 10°C to below 20°C |
| Moderate | 20°C to below 30°C |
| Warm | 30°C to 35°C |
| Hot | Above 35°C |

### Is Hot Day

The `is_hot_day` column identifies days when maximum temperature is 40°C or above.

### Is Cold Day

The `is_cold_day` column identifies days when minimum temperature is 5°C or below.

## 5. Temperature Anomaly

I created `temperature_anomaly` to compare daily mean temperature with the average temperature of the same calendar month for that district.

**Formula:**

Temperature Anomaly = Daily Mean Temperature - District Monthly Average Temperature

A positive value means the temperature was above the district's monthly average.

A negative value means the temperature was below the district's monthly average.

## 6. Rainfall Deviation

I created `rainfall_deviation` to compare daily rainfall with the average rainfall of the same calendar month for that district.

**Formula:**

Rainfall Deviation = Daily Rainfall - District Monthly Average Rainfall

Positive values indicate rainfall above the monthly average, while negative values indicate rainfall below the monthly average.

## 7. Final Feature Summary

The 8 additional features created for this project are:

1. temperature_range
2. temperature_category
3. is_hot_day
4. is_cold_day
5. is_rainy_day
6. is_extreme_rainfall
7. temperature_anomaly
8. rainfall_deviation

## 8. Important Notes

- Rainfall categories use commonly used IMD daily rainfall intensity thresholds.
- Temperature categories are created for this project and are not official IMD classifications.
- Hot-day and cold-day conditions use project-defined thresholds.
- Temperature anomaly and rainfall deviation use district-level monthly averages calculated across 2000–2024.
- These deviations are project-defined comparisons and should not be treated as official climate anomalies.

## 9. Conclusion

These additional features make it easier to study rainfall intensity, temperature conditions, seasonal patterns, and changes from district-level monthly averages.

They will also be useful for SQL analysis and Tableau dashboards.