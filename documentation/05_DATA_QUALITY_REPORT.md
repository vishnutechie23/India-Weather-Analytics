# Data Quality Report

## 1. Introduction

Data quality checks are important to make sure the dataset is suitable for analysis.

In this project, I used Python and Pandas to check missing values, duplicate records, incorrect values, date coverage, and temperature consistency.

## 2. Dataset Summary

| Details | Result |
|---|---:|
| Total Records | 6,629,832 |
| Total Columns | 23 |
| Available Districts | 726 |
| Start Date | 2000-01-01 |
| End Date | 2024-12-31 |

## 3. Missing Values Check

I checked all columns for missing values.

<badge color="success">Passed</badge>

- Total missing values: 0
- All 23 columns have complete values.

## 4. Duplicate Records Check

I checked the final dataset for duplicate rows.

<badge color="success">Passed</badge>

- Duplicate rows: 0

## 5. Rainfall Validation

I checked rainfall values to identify negative values.

<badge color="success">Passed</badge>

- Negative rainfall records: 0
- Minimum rainfall: 0 mm
- Maximum rainfall: 587.07 mm

## 6. Temperature Validation

I checked the relationship between maximum, minimum, and mean temperature.

| Check | Result |
|---|---:|
| Maximum temperature below minimum temperature | 9 |
| Mean temperature outside minimum and maximum temperature | 0 |

The 9 records where maximum temperature was lower than minimum temperature were marked as `Review` in the `temperature_quality` column.

The original values were kept unchanged.

## 7. Data Coverage

| Attribute | Result |
|---|---:|
| Weather data districts | 726 |
| District mapping records | 742 |
| Districts without available weather files | 16 |
| Data frequency | Daily |
| Analysis period | 2000–2024 |

The 16 districts without weather files were not given artificial or estimated weather records.

## 8. Final Quality Check

| Validation | Result |
|---|---|
| Missing values | Passed |
| Duplicate records | Passed |
| Negative rainfall | Passed |
| Date range | Passed |
| District mapping | Passed |
| Temperature consistency | 9 records marked for review |

## 9. Conclusion

The final dataset contains 6,629,832 records across 726 districts, with no missing values or duplicate rows.

A total of 9 temperature records were identified for review. These records were retained without changing their original values.

The dataset is prepared for further analysis using PostgreSQL, SQL, and Tableau.

