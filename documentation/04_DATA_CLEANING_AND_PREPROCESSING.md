# Data Cleaning and Preprocessing

## 1. Introduction

Python and Pandas were used to inspect, clean, combine, and prepare the INDmet district weather data for analysis.

The original dataset contained separate daily weather files for different districts.

## 2. Loading and Combining Data

- Loaded the INDmet dataset from Zenodo.
- Read the district mapping file.
- Extracted the daily weather files.
- Combined the available district files into one dataset.
- Added district and state names using the district mapping.

### Initial Dataset Details

| Details | Count |
|---|---:|
| Districts in mapping file | 742 |
| Available weather files | 726 |
| Missing district files | 16 |
| Combined records | 11,667,546 |

## 3. Data Quality Checks

The following checks were performed:

- Missing values
- Duplicate records
- Date formats and data types
- Date range and district count
- Negative rainfall values
- Temperature consistency

### Initial Validation Results

| Check | Result |
|---|---|
| Total records | 11,667,546 |
| Date range | 1981–2024 |
| Available districts | 726 |
| Missing values | 0 |
| Duplicate rows | 0 |
| Negative rainfall records | 0 |

## 4. Temperature Validation

A check identified 9 records where maximum temperature was lower than minimum temperature.

These records were not deleted or modified. Instead, a `temperature_quality` column was created:

- **Valid:** Temperature values passed the check.
- **Review:** Maximum temperature was lower than minimum temperature.

## 5. Date Filtering and Feature Creation

The original data covered 1981–2024. For this project, records from 1 January 2000 to 31 December 2024 were selected.

Additional date columns were created:

- year
- month
- month_name
- quarter
- season

These columns support monthly, quarterly, yearly, and seasonal analysis.

## 6. Final Dataset Validation

| Check | Result |
|---|---:|
| Total records | 6,629,832 |
| Total columns | 23 |
| Missing values | 0 |
| Duplicate rows | 0 |
| Districts | 726 |
| Date range | 2000–2024 |

## 7. Exporting the Final Dataset

The final dataset was saved in two formats:

- CSV: `data/final/india_district_weather_final_2000_2024.csv`
- Parquet: `data/final/india_district_weather_final_2000_2024.parquet`

Parquet was selected as the primary format because it uses less storage space and handles large datasets efficiently.

## 8. Conclusion

The cleaning and preprocessing steps produced a dataset containing 6,629,832 daily weather records across 726 districts from 2000 to 2024.

The final dataset was prepared for PostgreSQL loading, SQL analysis, and Power BI dashboards.