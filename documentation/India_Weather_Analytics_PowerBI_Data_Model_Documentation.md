# India Weather Analytics — Power BI Data Model Documentation

## 1. Purpose

This document records the Power BI data-modelling work completed for the India Weather Analytics project before dashboard development.

The model uses the existing PostgreSQL data imported into Power BI. No existing SQL staging table or analytical view was rebuilt as part of this modelling work.

## 2. Tables in the Power BI model

The model contains **12 tables**:

- **5 dimension tables** created in Power BI.
- **7 existing data tables/fact tables** imported from PostgreSQL.

### 2.1 Dimension tables

| Dimension table | Columns | Rows expected/verified | Purpose |
|---|---|---:|---|
| `DimDistrict` | `id`, `district`, `state` | 726 | District-level filtering and identification |
| `DimState` | `state` | 35 | State-level filtering |
| `DimYear` | `year` | 25 (2000–2024) | Common year filtering |
| `DimSeason` | `season` | 4 | Seasonal filtering |
| `DimDate` | `Date`, `Year`, `Month Number`, `Month Name`, `Quarter` | 9,132 (2000-01-01 to 2024-12-31) | Daily date, month, quarter and year analysis |

`DimDate` was marked as the Power BI date table using its `Date` column.

The `Month Name` column was sorted by `Month Number` so that months display in calendar order (January to December), not alphabetical order.

### 2.2 Existing fact tables

| Table/view | Grain |
|---|---|
| `staging_weather_data` | One row per district per date |
| `vw_district_yearly_summary` | One row per district per year |
| `vw_district_seasonal_summary` | One row per district per year per season |
| `vw_district_monthly_summary` | One row per district per year per month |
| `vw_state_yearly_summary` | One row per state per year |
| `vw_rainfall_analysis` | One row per district per year |
| `vw_temperature_analysis` | One row per district per year |

The six `vw_...` tables are existing PostgreSQL analytical views. `staging_weather_data` is the daily-level source table.

## 3. Dimension table DAX definitions

The following DAX expressions were used to create the dimension tables.

### 3.1 DimDistrict

```dax
DimDistrict =
SUMMARIZE(
    'staging_weather_data',
    'staging_weather_data'[id],
    'staging_weather_data'[district],
    'staging_weather_data'[state]
)
```

This creates one district record for each unique `id`, district and state combination. The `id` column is used as the district relationship key.

### 3.2 DimState

```dax
DimState =
DISTINCT(
    SELECTCOLUMNS(
        'staging_weather_data',
        "state", 'staging_weather_data'[state]
    )
)
```

This creates the distinct list of states.

### 3.3 DimYear

```dax
DimYear =
DISTINCT(
    SELECTCOLUMNS(
        'staging_weather_data',
        "year", 'staging_weather_data'[year]
    )
)
```

This creates the distinct list of years.

### 3.4 DimSeason

```dax
DimSeason =
DATATABLE(
    "season", STRING,
    {
        {"Winter"},
        {"Summer"},
        {"Monsoon"},
        {"Post-Monsoon"}
    }
)
```

This creates the four season values used by the dataset.

### 3.5 DimDate

```dax
DimDate =
ADDCOLUMNS(
    CALENDAR(
        DATE(2000, 1, 1),
        DATE(2024, 12, 31)
    ),
    "Year", YEAR([Date]),
    "Month Number", MONTH([Date]),
    "Month Name", FORMAT([Date], "MMMM"),
    "Quarter", "Q" & FORMAT([Date], "Q")
)
```

This creates a continuous daily calendar from 1 January 2000 through 31 December 2024.

## 4. Relationships created

All relationships were configured as:

- Cardinality: **One-to-many (1:*)**
- Cross-filter direction: **Single**
- Status: **Active**

### 4.1 DimDistrict relationships — 6

| One side | Many side |
|---|---|
| `DimDistrict[id]` | `staging_weather_data[id]` |
| `DimDistrict[id]` | `vw_district_yearly_summary[id]` |
| `DimDistrict[id]` | `vw_district_seasonal_summary[id]` |
| `DimDistrict[id]` | `vw_district_monthly_summary[id]` |
| `DimDistrict[id]` | `vw_rainfall_analysis[id]` |
| `DimDistrict[id]` | `vw_temperature_analysis[id]` |

### 4.2 DimState relationships — 2

| One side | Many side |
|---|---|
| `DimState[state]` | `DimDistrict[state]` |
| `DimState[state]` | `vw_state_yearly_summary[state]` |

`DimState` filters district-level tables through `DimDistrict`, and filters the state yearly summary directly.

### 4.3 DimYear relationships — 7

`DimYear[year]` is connected to the `year` column in each of the seven fact tables:

1. `staging_weather_data[year]`
2. `vw_district_yearly_summary[year]`
3. `vw_district_seasonal_summary[year]`
4. `vw_district_monthly_summary[year]`
5. `vw_state_yearly_summary[year]`
6. `vw_rainfall_analysis[year]`
7. `vw_temperature_analysis[year]`

### 4.4 DimSeason relationships — 2

| One side | Many side |
|---|---|
| `DimSeason[season]` | `staging_weather_data[season]` |
| `DimSeason[season]` | `vw_district_seasonal_summary[season]` |

### 4.5 DimDate relationship — 1

| One side | Many side |
|---|---|
| `DimDate[Date]` | `staging_weather_data[date]` |

`DimDate` is currently connected only to the daily weather table. The summary views use `DimYear` and, where applicable, `DimSeason` for time filtering.

## 5. Relationship count

| Relationship group | Number |
|---|---:|
| DimDistrict to district-level tables | 6 |
| DimState relationships | 2 |
| DimYear to all fact tables | 7 |
| DimSeason relationships | 2 |
| DimDate to daily weather | 1 |
| **Total** | **18** |

## 6. Validation completed

The user checked the model in Power BI and confirmed:

- 18 relationships are present.
- All relationships are active.
- All relationships use one-to-many cardinality.
- All relationships use single-direction cross-filtering.
- No many-to-many relationships are present.
- No inactive or warning relationships were reported.
- `DimDistrict` contains 726 rows.
- `DimState` contains 35 rows.
- `DimYear` contains 25 years (2000–2024).
- `DimSeason` contains 4 seasons.
- `DimDate` covers 9,132 dates (2000-01-01 to 2024-12-31).
- `DimDate` is marked as the date table.
- `Month Name` is sorted by `Month Number`.

## 7. Current model design notes

1. The district key is `id`, not the district name. District names can repeat, so the name should not be used as the relationship key.
2. The state yearly summary has state-level grain and does not have a district `id`. It is therefore connected through `DimState`, not `DimDistrict`.
3. The summary views have different grains. They should not be connected directly to one another.
4. `DimDate` currently filters the daily fact table only. `DimYear` provides shared year filtering across all seven fact tables.
5. `DimSeason` filters the daily weather table and the district seasonal summary only.

## 8. Next work (not yet completed)

The following tasks are still pending:

- Review the model with report interactions and slicer tests.
- Decide whether additional date-based filtering is required for summary views.
- Plan dashboard pages, KPIs, charts, slicers and visual-level data sources.
- Build and validate the dashboard visuals.

**Important:** This document records the model structure and settings confirmed during the modelling session. It does not claim that dashboard-level filter behaviour or every analytical measure has already been tested.
