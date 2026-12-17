# Forecasting hourly electricity use in commercial buildings

> **Status: work in progress (week 1 of 5).** Exploration is done; the forecasting model comes next.

Building owners and energy managers need to know how much electricity a building *should* use, so they can spot waste, plan for peaks and check whether retrofits worked. This project builds a day-ahead forecast of hourly electricity use for office and education buildings, using public meter data from 1,600 buildings.

![Average office load profile, weekdays vs weekends](figures/office_daily_profile.png)

## Data

[Building Data Genome Project 2](https://github.com/buds-lab/building-data-genome-project-2): hourly electricity readings for 2016 and 2017 from 1,636 non-residential buildings at 19 sites, with weather and building metadata (CC BY 4.0). See [data/README.md](data/README.md).

## Approach

1. **Explore** the data with SQL in DuckDB: intensity by building type, daily profiles, weather effects, data quality. *(done)*
2. **Build features** in SQL: hour, weekday, holidays, lagged load, outdoor temperature. *(next)*
3. **Model:** a seasonal baseline, then gradient boosting (LightGBM), tested on later months the model has not seen.
4. **Evaluate** with MAE and CV(RMSE), the accuracy metric used in ASHRAE Guideline 14.

## First findings

- Offices use about 55% more electricity at the weekday afternoon peak than at night, while weekend load stays much flatter. *(Check and rewrite in your own words.)*
- Median electricity intensity ranges from about 100 kWh/m² a year for education buildings to about 160 kWh/m² for healthcare (2017).
- About 2% to 6% of hourly readings are missing, depending on building type, and some meters report long runs of zeros, which must be removed before modelling.

<!-- Add 1 or 2 more findings from notebooks/01_explore.ipynb -->

## What this means for a building owner

*(Write this after the model is done. Example: "A building whose actual use is 15% above its forecast for a week is a good candidate for a fault check.")*

## How to run

```bash
git clone https://github.com/<your-username>/building-energy-forecasting.git
cd building-energy-forecasting
pip install -r requirements.txt
python src/download_data.py   # about 200 MB, once
python src/build_db.py        # builds data/bdg2.duckdb in about 15 seconds
jupyter notebook notebooks/01_explore.ipynb
```

## Repository layout

```
data/            raw data is downloaded here (not committed)
figures/         charts used in this README
notebooks/       01_explore (done), 02_model (coming)
sql/             01_load builds the database, 02_explore holds analysis queries
src/             download and database build scripts
```

## About

Made by Chanachok Chokwitthaya, PhD, a building energy and machine learning researcher in Umeå, Sweden.
<!-- Add your LinkedIn and Google Scholar links -->
