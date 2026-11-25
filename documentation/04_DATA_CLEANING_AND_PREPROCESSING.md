# Data Cleaning and Preprocessing

## 1. Introduction

In this project, I used Python and Pandas to inspect, clean, combine, and prepare the historical weather data.

The original dataset contained separate daily weather files for different districts. I combined these files into one dataset and performed data quality checks before preparing the final dataset for analysis.

## 2. Loading the Data

- Loaded the INDmet ZIP file using Python.
- Read the district mapping file.
- Extracted the daily weather files for each district.
- Checked the available district IDs and compared them with the mapping file.

### Initial Dataset Details

| Details | Count |
|---|---:|
| Districts in mapping file | 742 |
| Available district weather files | 726 |
| Missing district weather files | 16 |
| Records after combining | 11,667,546 |

## 3. Combining District Files

All available district-wise weather files were combined into a single dataset.

The district mapping file was used to add the correct district name and state name to each weather record.

The combined dataset contained these columns:

- date
- ID
- District
- STATE
- rainfall
- max_temperature
- min_temperature
- mean_temperature

## 4. Data Quality Checks

I performed the following checks:

- Checked missing values.
- Checked duplicate records.
- Verified date formats and data types.
- Checked the minimum and maximum dates.
- Checked the number of unique districts.
- Checked for negative rainfall values.
- Checked temperature values for consistency.

### Initial Validation Results

| Check | Result |
|---|---|
| Total records | 11,667,546 |
| Date range | 1981–2024 |
| Available districts | 726 |
| Missing values | 0 |
| Duplicate rows | 0 |
| Negative rainfall records | 0 |

## 5. Temperature Validation

I checked whether maximum temperature was lower than minimum temperature.

A total of 9 records were identified where maximum temperature was lower than minimum temperature.

Instead of changing or deleting these values, I created a new column called `temperature_quality`.

- Valid: Records that passed the temperature check.
- Review: Records where maximum temperature was lower than minimum temperature.

This helped me keep the original weather values unchanged while identifying records that need further review.

## 6. Date Filtering

The original dataset contained weather records from 1981 to 2024.

For this project, I selected the period from 1 January 2000 to 31 December 2024.

This gave me the main analytical dataset.

| Details | Result |
|---|---:|
| Start Date | 2000-01-01 |
| End Date | 2024-12-31 |
| Total Records | 6,629,832 |
| Districts | 726 |

## 7. Additional Date Columns

I created the following columns from the date:

- year
- month
- month_name
- quarter
- season

These columns will help with monthly, quarterly, yearly, and seasonal analysis.

## 8. Final Data Validation

After cleaning and feature engineering, I performed another round of validation.

| Check | Result |
|---|---|
| Total records | 6,629,832 |
| Total columns | 23 |
| Missing values | 0 |
| Duplicate rows | 0 |
| Districts | 726 |
| Date range | 2000–2024 |

## 9. Exporting the Final Dataset

The final dataset was saved in two formats:

- CSV: `data/final/india_district_weather_final_2000_2024.csv`
- Parquet: `data/final/india_district_weather_final_2000_2024.parquet`

I selected Parquet as the primary format because it takes less storage space and is more efficient for working with large datasets.

## 10. Conclusion

After combining and checking the district-wise weather files, I prepared a final dataset containing 6.63 million daily weather records across 726 districts from 2000 to 2024.

The dataset is ready for PostgreSQL database loading and further analysis using SQL and Tableau.