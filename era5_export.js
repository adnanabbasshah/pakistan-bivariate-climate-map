var pakistan = ee.FeatureCollection('FAO/GAUL/2015/level0')
    .filter(ee.Filter.eq('ADM0_NAME', 'Pakistan'));
var startDate = ee.Date('1990-01-01');
var endDate = ee.Date('2023-12-01');
var era5 = ee.ImageCollection('ECMWF/ERA5/DAILY')
    .filterDate(startDate, endDate)
    .filterBounds(pakistan);
var dailyMean = era5.map(function(img) {
    var tavg = img.select('minimum_2m_air_temperature')
        .add(img.select('maximum_2m_air_temperature'))
        .divide(2)
        .subtract(273.15)
        .rename('daily_mean_temp');
    return tavg.copyProperties(img, ['system:time_start']);
});
var dailyPrecip = era5.select('total_precipitation')
    .map(function(img) {
        return img.multiply(1000).rename('precip_mm_day');
    });
Export.image.toDrive({
    image: dailyMean.mean(),
    description: 'mean_temp_1990_2023',
    region: pakistan.geometry().bounds(),
    scale: 27830,
    maxPixels: 1e9
});
Export.image.toDrive({
    image: dailyPrecip.mean(),
    description: 'mean_precip_1990_2023',
    region: pakistan.geometry().bounds(),
    scale: 27830,
    maxPixels: 1e9
});
