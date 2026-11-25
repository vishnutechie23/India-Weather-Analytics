# India Weather Analytics

## 1. Project Overview

India Weather Analytics is a data analytics project where I analyze historical weather data across Indian districts from 2000 to 2024.

The main aim of this project is to understand weather patterns in different parts of India, including rainfall, temperature changes, seasonal patterns, and extreme weather conditions.

I am using Python for data cleaning and processing, PostgreSQL for storing and analyzing data, and Tableau Public for creating interactive dashboards.

## 2. Project Objectives

- Analyze historical weather data across Indian districts.
- Compare weather conditions between different states and districts.
- Understand monthly and yearly temperature changes.
- Analyze rainfall patterns across different seasons.
- Identify days with high temperatures and heavy rainfall.
- Study temperature and rainfall changes over time.
- Create interactive dashboards to present the analysis.

## 3. Dataset Overview

| Details | Information |
|---|---|
| Dataset Name | INDmet District Data |
| Data Source | Zenodo |
| Time Period | 2000–2024 |
| Weather Records | 6,629,832 |
| Districts with Weather Data | 726 |
| Total Columns | 23 |
| Data Frequency | Daily |
| Main File Format | Parquet |
| Other File Format | CSV |

## 4. Weather Information

The dataset contains the following main weather columns:

- Rainfall
- Maximum Temperature
- Minimum Temperature
- Mean Temperature

I have also created additional columns to study seasonal patterns, rainfall categories, temperature conditions, and weather changes.

## 5. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and processing |
| Pandas | Data manipulation and analysis |
| PostgreSQL | Data storage |
| SQL | Data analysis |
| Tableau Public | Dashboard creation |
| Git and GitHub | Project management and version control |

## 6. Project Workflow

1. Collect weather and district-related datasets.
2. Inspect the raw data.
3. Clean and combine district-wise weather files.
4. Check missing values, duplicates, and incorrect records.
5. Create additional columns for analysis.
6. Prepare district geographical data.
7. Export the final dataset.
8. Store the data in PostgreSQL.
9. Perform analysis using SQL.
10. Create interactive dashboards in Tableau.
11. Upload the project and documentation to GitHub.

## 7. Expected Results

Through this project, I aim to:

- Understand weather patterns across India.
- Find districts with higher and lower temperatures.
- Analyze rainfall differences between states and districts.
- Study seasonal weather changes.
- Identify extreme rainfall and temperature conditions.
- Present the results through interactive dashboards.

## 8. Data Limitations

- The dataset contains modelled and reconstructed district-level weather estimates. These are not direct weather station measurements for every district.
- The original district mapping contains 742 districts, but weather data is available for 726 districts.
- The main analysis covers 2000 to 2024.
- Some additional temperature and rainfall categories are created for this project and are not official IMD classifications.

## 9. Dataset Source

**INDmet District Data**

- Dataset Page: https://zenodo.org/records/15430548
- Direct Download: https://zenodo.org/records/15430548/files/INDmet_District_Data.zip

## 10. Project Status

- [x] Data collection
- [x] Data inspection
- [x] Data cleaning and processing
- [x] Feature engineering
- [x] Final dataset preparation
- [ ] PostgreSQL database setup
- [ ] SQL analysis
- [ ] Tableau dashboards
- [ ] Final project documentation
- [ ] GitHub and portfolio update
