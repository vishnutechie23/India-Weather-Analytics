# Data Sources

## 1. Main Weather Dataset

For this project, I am using the INDmet District Data dataset, which contains historical daily weather information for Indian districts.

- **Dataset Name:** INDmet District Data
- **Source:** Zenodo
- **Dataset Page:** https://zenodo.org/records/15430548
- **Direct Download:** https://zenodo.org/records/15430548/files/INDmet_District_Data.zip
- **Original Data Period:** 1981–2024
- **Main Analysis Period:** 2000–2024

The dataset contains daily rainfall and temperature information for different districts across India.

## 2. Weather Data Columns

The original weather files contain the following columns:

| Column | Description |
|---|---|
| year | Year of the weather record |
| month | Month of the record |
| day | Day of the record |
| rainfall | Daily rainfall in millimetres |
| max_temperature | Daily maximum temperature |
| min_temperature | Daily minimum temperature |
| mean_temperature | Daily mean temperature |

## 3. District Mapping Data

I used the district mapping file provided with the INDmet dataset to connect weather records with district names and state names.

- **File Name:** India_Districts.csv
- **Location:** `data/raw/India_Districts.csv`
- **Records:** 742 districts
- **Main Columns:** District, STATE, ID

The ID column is used to match each district's weather file with its correct district and state.

## 4. Additional Geographical Data

I also collected geographical data to prepare district-level maps.

### Government District Data

- **File Name:** india_districts_raw.csv
- **Location:** `data/raw/india_districts_raw.csv`
- **Records:** 785 districts
- **Purpose:** Contains district codes, state codes, and district names.

### District Boundary Data

- **File Name:** india_district_boundaries.geojson
- **Location:** `data/raw/india_district_boundaries.geojson`
- **Records:** 785 geographical features
- **Purpose:** Used to generate district coordinates for mapping.

## 5. Processed Geographical Files

After cleaning and processing the geographical data, I created the following files:

| File | Purpose |
|---|---|
| india_district_master.csv | Cleaned district and state information |
| india_district_coordinates_final.csv | District names with latitude and longitude |

These files are stored in the `data/processed/` folder.

## 6. Final Weather Dataset

After combining, cleaning, and processing the weather data, I created the final dataset for analysis.

| File | Location |
|---|---|
| CSV | `data/final/india_district_weather_final_2000_2024.csv` |
| Parquet | `data/final/india_district_weather_final_2000_2024.parquet` |

The final dataset contains:

- 6,629,832 daily weather records
- 726 districts
- 23 columns
- Data from 2000 to 2024

Parquet is used as the primary file format because it requires less storage space than CSV.

## 7. Important Note

The weather dataset contains modelled and reconstructed district-level weather estimates. It should not be treated as direct measurements from individual weather stations.

The geographical datasets are used only for district identification and mapping. They do not contain the weather measurements used in this analysis.
