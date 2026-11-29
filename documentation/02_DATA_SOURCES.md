# Data Sources

## 1. Main Weather Dataset

This project uses the **INDmet District Data** dataset, which contains daily rainfall and temperature information for Indian districts.

- **Source:** [Zenodo](https://zenodo.org/records/15430548)
- **Original Data Period:** 1981–2024
- **Analysis Period:** 2000–2024
- **Frequency:** Daily

## 2. Weather Data Columns

| Column | Description |
|---|---|
| year, month, day | Date of the record |
| rainfall | Daily rainfall (mm) |
| max_temperature | Maximum temperature |
| min_temperature | Minimum temperature |
| mean_temperature | Mean temperature |

## 3. District Mapping

The `India_Districts.csv` file was used to connect weather records with district and state names.

- **Location:** `data/raw/India_Districts.csv`
- **Records:** 742 districts
- **Main Columns:** District, STATE, ID

## 4. Final Weather Dataset

The processed weather data is stored in CSV and Parquet formats.

| Format | File |
|---|---|
| CSV | `india_district_weather_final_2000_2024.csv` |
| Parquet | `india_district_weather_final_2000_2024.parquet` |

**Final Dataset Details:**
- 6,629,832 records
- 726 districts
- 23 columns
- Period: 2000–2024

Parquet is used as the primary format because it requires less storage space than CSV.

## 5. Data Note

The dataset contains modelled and reconstructed district-level weather estimates. These are not direct measurements from individual weather stations.