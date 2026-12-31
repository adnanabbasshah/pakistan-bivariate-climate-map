# Bivariate climate map of Pakistan

Temperature and rain in one map. Orange places are hot and dry, blue places are cooler and wetter, dark places are both hot and wet.

![Bivariate map of temperature and precipitation in Pakistan](images/bivariate_map.png)

**[Read the step by step guide](https://adnanabbasshah.github.io/blog/2025/bivariate-climate-map/)**

## How it works

1. [`era5_export.js`](era5_export.js) runs in the Google Earth Engine code editor. It averages daily ERA5 temperature and rain and saves two GeoTIFF files to Google Drive.
2. [`bivariate_map.R`](bivariate_map.R) cuts both files to Pakistan, puts each cell into one of 16 classes (4 for temperature, 4 for rain) and draws the map with its legend.

## Run it

Put the two GeoTIFF files and a boundary shapefile named `Pakistan_with_Kashmir.shp` in this folder, then in R:

```r
install.packages(c("tidyverse", "sf", "terra", "biscale", "cowplot", "extrafont"))
source("bivariate_map.R")
```

## Data

ERA5 reanalysis from ECMWF, through [Google Earth Engine](https://developers.google.com/earth-engine/datasets/catalog/ECMWF_ERA5_DAILY).

## Good to know

- The map above covers 1980 to 2024. The scripts here ask for 1990 to 2023.
- The daily ERA5 collection used in the export script stops in July 2020. For later years, change it to [ERA5-Land daily](https://developers.google.com/earth-engine/datasets/catalog/ECMWF_ERA5_LAND_DAILY_AGGR), where the band names are different.
- Classes are quantiles, so the colours compare places inside Pakistan with each other. They are not fixed temperature or rain limits.

## License

[MIT](LICENSE)

---

By Adnan Abbas Shah · [Portfolio](https://adnanabbasshah.netlify.app) · [Research site](https://adnanabbasshah.github.io) · [More maps and films](https://github.com/adnanabbasshah/visualizations)
