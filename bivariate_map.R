library(tidyverse)
library(sf)
library(terra)
library(biscale)
library(cowplot)
library(extrafont)
pakistan <- st_read("Pakistan_with_Kashmir.shp")

temp_original <- rast("mean_temp_1990_2023.tif")
target_res <- rast(ext(temp_original), resolution = 0.025)
temp_resampled <- resample(temp_original, target_res)
temp_cropped <- crop(temp_resampled, pakistan, mask = TRUE)

ppt_original <- rast("mean_precip_1990_2023.tif")
ppt_resampled <- resample(ppt_original, target_res)
ppt_cropped <- crop(ppt_resampled, pakistan, mask = TRUE)

climate_data <- c(temp_cropped, ppt_cropped)
names(climate_data) <- c("mean_temp_1990_2023", "mean_precip_1990_2023")
climate_data <- climate_data |>
 as.data.frame(xy = TRUE) |>
 na.omit()
climate_data <- bi_class(climate_data,
 x = mean_temp_1990_2023, 
 y = mean_precip_1990_2023,
 style = "quantile", 
 dim = 4)

main_map <- ggplot() +
 geom_raster(data = climate_data, 
 aes(x = x, y = y, fill = bi_class)) +
 bi_scale_fill(pal = "BlueOr", dim = 4) +
 geom_sf(data = pakistan, fill = NA, color = "black", linewidth = 0.7) +
 labs(title = "Pakistan: Temperature and Precipitation Patterns (1990–2023)",
 caption = "Source: ERA5 Climate Data | Author: Adnan Abbas Shah") +
 theme_void() +
 theme(plot.title = element_text(hjust = 0.5, face = "bold"))
bivar_legend <- bi_legend(pal = "BlueOr",
 dim = 4,
 xlab = "Temperature (°C)",
 ylab = "Precipitation (mm)")
final_map <- ggdraw() +
 draw_plot(main_map, 0, 0, 1, 1) +
 draw_plot(bivar_legend, 0.65, 0.1, 0.3, 0.3)

ggsave("pakistan_climate_map.png", final_map, 
 width = 10, height = 8, dpi = 300)
