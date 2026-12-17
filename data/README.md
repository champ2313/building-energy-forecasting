# Data

This project uses the public [Building Data Genome Project 2](https://github.com/buds-lab/building-data-genome-project-2) (BDG2):
hourly meter readings for 2016 and 2017 from 1,636 non-residential buildings at 19 sites, with weather and building metadata.
Licence: CC BY 4.0. Paper: Miller, C. et al. (2020), *Scientific Data* 7, 368.

Raw files are **not** committed to Git. Get them with:

```bash
python src/download_data.py
```

| File | Size | Content |
| --- | --- | --- |
| `metadata.csv` | 0.3 MB | One row per building: site, use type, floor area, year built |
| `weather.csv` | 19 MB | Hourly weather per site (air temperature, dew point, wind, cloud) |
| `electricity_cleaned.csv` | 177 MB | Hourly electricity (kWh), one column per building |

If the download fails, get the full archive (about 600 MB) from
[Zenodo](https://zenodo.org/record/3887306) and copy the three files above into `data/raw/`.
