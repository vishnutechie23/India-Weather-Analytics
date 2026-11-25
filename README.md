# India Weather Analytics

An end-to-end data analytics project focused on exploring historical district-level weather patterns across India from 2000 to 2024.

## Project Overview

This project uses the INDmet District Data dataset to analyze historical weather information across Indian districts. The goal is to prepare reliable data, perform SQL-based analysis, and build interactive dashboards to understand temperature, rainfall, and weather patterns.

## Dataset

- **Source:** [INDmet District Data – Zenodo](https://zenodo.org/records/15430548)
- **Period:** 2000–2024
- **Districts:** 726
- **Records:** 6,629,832
- **Format:** CSV and Parquet

The dataset contains modelled/reconstructed district-level weather estimates, not direct measurements from weather stations in every district.

## Technology Stack

- Python
- Pandas
- PostgreSQL
- SQL
- Tableau Public
- Git and GitHub

## Project Workflow

1. Data collection and inspection
2. Data cleaning and preprocessing
3. Feature engineering
4. District master data preparation
5. Data quality validation
6. PostgreSQL database setup
7. SQL analysis
8. Tableau dashboard development

## Project Structure

```text
India-Weather-Analytics/
├── data/
│   ├── raw/
│   ├── processed/
│   └── final/
├── documentation/
├── notebooks/
├── Scripts/
├── sql/
├── tableau/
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
- [ ] PostgreSQL database setup
- [ ] SQL analysis
- [ ] Tableau dashboards
- [ ] Final project documentation

## Data Limitations

Weather values are modelled/reconstructed estimates. Some districts do not have weather files in the source dataset. Missing district weather data has not been fabricated.

## Author

**Vishnu Dalvi**

[GitHub](https://github.com/vishnutechie23)