#' @title geothermal_map
#' @description A function that creates an interactive map of the Smith Geothermal Project.
#' @import leaflet
#' @import sf
#' @returns An interactive map of the Smith College Geothermal Project
#' @param end_date The date by which all mapped buildings will have their geothermal project done. Must be a date object or object that can be coerced to date. By default, 2026-09-03.
#' @param include_na_end_date Logical. Whether to map buildings for which the end date is NA.
#' @param buildings String or list. Buildings to include in the map. By default, all.
#' @param color_by String. Variable to color code the map by. Must be a variable from the schedule_clean dataset. By default, no color coding applied.
#' @examples
#' \dontrun{
#' geothermal_map()
#' geothermal_map(end_date = "2026-02-27")
#' geothermal_map(end_date = "2026-02-27", include_na_end_date = FALSE)
#' # 'buildings' can be a string (see schedule_clean for building names)
#' geothermal_map(buildings = "Campus Center")
#' # 'buildings' can also be a list.
#' geothermal_map(buildings = c("Campus Center", "Lyman Plant House", "Tyler"))
#' # 'color_by' can be any variable from the schedule_clean dataset.
#' geothermal_map(color_by = "code")
#' # However, it is recommended that color_by be set to 'code', 'system', 'spaces',
#' # or 'phase' to avoid an overcrowded legend.
#' }
#' @export
geothermal_map <- function(end_date = as.Date("2026-09-03"), include_na_end_date = TRUE, buildings = NULL, color_by = "none") {
  #create an interactive map of smith college geothermal project
  requireNamespace("leaflet")
  if(!lubridate::is.Date(end_date)) {
    end_date <- as.Date(end_date)
  }
  
  smith_college_sf <- sf::st_as_sf(smithgeoth::smith_college_sf)
  
  smith_geothermal_sf <- smith_college_sf |>
    dplyr::select(RefName, geometry) |>
    dplyr::right_join(
      smithgeoth::schedule_clean,
      dplyr::join_by(RefName == building)
    ) |>
    dplyr::filter(end <= end_date | is.na(end))
  
  if (include_na_end_date == FALSE) {
    smith_geothermal_sf <- smith_geothermal_sf |>
    dplyr::filter(!is.na(end))
  }
 
  if (length(buildings) > 0) {
    if (length(buildings) == 1) {
    smith_geothermal_sf <- smith_geothermal_sf |>
      dplyr::filter(RefName == buildings)
    }
    else {
      smith_geothermal_sf <- smith_geothermal_sf |>
        dplyr::filter(RefName %in% unlist(buildings))
    }
  } 

 geothermal_map <- leaflet(smith_geothermal_sf, width = "100%") |>
    setView(lng = -72.6407, lat = 42.316, zoom = 15) |>
    addProviderTiles(providers$Esri.WorldGrayCanvas)
  
  if (color_by == "none") {
    geothermal_map <- geothermal_map |> 
      addPolygons(
                color = "black",
                fillOpacity = 0.5, weight = 1,
                popup = ~paste0(smith_geothermal_sf$RefName, "\n",
                                smith_geothermal_sf$spaces, "\n", 
                                smith_geothermal_sf$system, "\n",
                                smith_geothermal_sf$start, " - ", smith_geothermal_sf$end))
    }
  else {
    vec <- smith_geothermal_sf[[color_by]]
    color_pal <- colorFactor(palette = viridis::viridis(dplyr::n_distinct(vec)), domain = vec)
    
      geothermal_map <- geothermal_map |> 
        addPolygons(fillColor = ~color_pal(vec),
                  color = "black",
                  fillOpacity = 0.5, weight = 1,
                  popup = ~paste0(smith_geothermal_sf$RefName, "\n",
                                  smith_geothermal_sf$spaces, "\n", 
                                  smith_geothermal_sf$system, "\n",
                                  smith_geothermal_sf$start, " - ", smith_geothermal_sf$end)
                  ) |>
        addLegend(position = "topleft",
                 pal = color_pal,
                 values = vec,
                 title = color_by)
  }
  geothermal_map
}