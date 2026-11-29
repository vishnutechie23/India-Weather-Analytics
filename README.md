# India Weather Analytics

An end-to-end data analytics project focused on exploring historical district-level weather patterns across India from 2000 to 2024.

## Project Overview

This project uses the INDmet District Data dataset to analyze historical weather information across Indian districts. The goal is to prepare reliable data, perform SQL-based analysis, and build interactive Power BI dashboards to understand temperature, rainfall, and seasonal weather patterns.

## Dataset

- **Dataset Name:** INDmet District Data
- **Source:** [INDmet District Data – Zenodo](https://zenodo.org/records/15430548)
- **Original Dataset Period:** 1981–2024
- **Analysis Period:** 2000–2024
- **Districts:** 726
- **Records:** 6,629,832
- **Formats:** CSV and Parquet

The dataset contains modelled/reconstructed district-level weather estimates, not direct measurements from weather stations in every district.

### Dataset Attribution

The original dataset was created by:

- Anuj Prakash Kushwaha
- Dipesh Singh Chuphal
- Rajesh Singh
- Vimal Mishra

**Dataset Citation:**

Kushwaha, A. P., Singh Chuphal, D., Singh, R., & Mishra, V. (2025). *INDmet: A High-Resolution (0.05º) Daily Precipitation and Temperature Dataset for India*. Zenodo.

- **DOI:** [10.5281/zenodo.15430548](https://doi.org/10.5281/zenodo.15430548)
- **License:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)

## Technology Stack

- Python
- Pandas
- PostgreSQL
- SQL
- Power BI
- Git and GitHub

## Project Workflow

1. Data collection and inspection
2. Data cleaning and preprocessing
3. Feature engineering
4. District master data preparation
5. Data quality validation
6. PostgreSQL database setup
7. SQL-based data analysis
8. Power BI dashboard development

## Dashboard Preview

The project includes four interactive Power BI dashboard pages.

### 1. Executive Overview

![Executive Overview](screenshots/01_Executive_Overview.png)

### 2. Rainfall Analysis

![Rainfall Analysis](screenshots/02_Rainfall_Analysis.png)

### 3. Temperature Analysis

![Temperature Analysis](screenshots/03_Temperature_Analysis.png)

### 4. Seasonal Analysis

![Seasonal Analysis](screenshots/04_Seasonal_Analysis.png)

## Project Structure

```text
India-Weather-Analytics/
├── data/
│   ├── raw/
│   ├── processed/
│   └── final/
├── documentation/
├── notebooks/
│   └── 01_indmet_data_processing.ipynb
├── PowerBI/
│   └── India_Weather_Analytics.pbix
├── Scripts/
├── screenshots/
│   ├── 01_Executive_Overview.png
│   ├── 02_Rainfall_Analysis.png
│   ├── 03_Temperature_Analysis.png
│   └── 04_Seasonal_Analysis.png
├── sql/
├── Flow.txt
├── learning.txt
└── README.md
```

## Current Progress

- [x] Data inspection and preparation
- [x] Data cleaning and preprocessing
- [x] Feature engineering
- [x] Data quality validation
- [x] District master and coordinate preparation
- [x] SQL analysis scripts
- [x] Power BI dashboard development
- [x] Project documentation
- [x] Final validation and project review

## Data Limitations

- Weather values are modelled/reconstructed estimates.
- Some districts do not have weather files in the source dataset.
- Missing district weather data has not been fabricated.

## Author

**Vishnu Dalvi**

- [GitHub](https://github.com/vishnutechie23)