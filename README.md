# Bivariate climate map of Pakistan

Temperature and rain in one map. Orange places are hot and dry, blue places are cooler and wetter, dark places are both hot and wet.

![Bivariate map of temperature and precipitation in Pakistan](images/bivariate_map.png)

**[Read the full guide](https://adnanabbasshah.github.io/blog/2025/bivariate-climate-map/)**

## How to make one

1. **Get two maps.** Take the average temperature and the average rain of many years from ERA5.
2. **Put them on the same grid.** Every cell needs one temperature and one rain value.
3. **Cut both to the country.**
4. **Split each into four classes.** Use quantiles, so every class holds the same number of cells.
5. **Cross them.** Four classes of temperature and four of rain give 16 pairs, and each pair gets its own colour.
6. **Draw the legend as a small square.** One side is temperature, the other is rain. This square is what makes the map readable.

**Tools:** Google Earth Engine for the averages, R with biscale for the map

## Data

ERA5 reanalysis from ECMWF, 1980 to 2024.

## Keep in mind

The colours compare places inside Pakistan with each other. They are not fixed limits of temperature or rain.

---

The code and the data files are not public. For questions, [write to me through my portfolio](https://adnanabbasshah.netlify.app).

By Adnan Abbas Shah · [Portfolio](https://adnanabbasshah.netlify.app) · [Research site](https://adnanabbasshah.github.io) · [More maps and films](https://github.com/adnanabbasshah/visualizations)
