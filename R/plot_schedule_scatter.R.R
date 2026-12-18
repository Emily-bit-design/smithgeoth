#' Plot scheduled duration by start date
#'
#'A scatter plot of scheduled start dates and durations,
#' with a linear trend line for the two construction phase.
#' 
#' @param data A data frame with start, end, and phase columns.
#'   A building column is also required when filtering by building.
#' @param building A character vector of building names to include.
#'   Names must match the building column exactly.
#'   NULL, the default, includes all buildings.
#' @return A ggplot graph
#' @examples
#' plot_schedule_scatter(schedule_clean,building = "Ford")
#' @export
plot_schedule_scatter <- function(data,building = NULL) {
  if (!is.null(building)) {
    data <- data[
      !is.na(data$building) & data$building %in% building,
      ,
      drop = FALSE
    ]
  }
  
  data$start <- as.Date(data$start)
  data$end <- as.Date(data$end)
  data$scheduled_days <- as.numeric(data$end - data$start)
  
  data <- data[
    !is.na(data$start) &
      !is.na(data$scheduled_days) &
      data$scheduled_days >= 0 &
      !is.na(data$phase) &
      data$phase != "",
  ]
  
  if (nrow(data) == 0) {
    stop("No valid schedule records found. Check building names and dates.")
  }
  
  ggplot2::ggplot(
    data,
    ggplot2::aes(
      x = .data$start,
      y = .data$scheduled_days,
      color = .data$phase
    )
  ) +
    ggplot2::geom_point(
      size = 3,
      alpha = 0.7
    ) +
    ggplot2::geom_smooth(
      method = "lm",
      formula = y ~ x,
      se = FALSE
    ) +
    ggplot2::labs(
      title = "Scheduled duration versus start date",
      subtitle = if (is.null(building)) {
        "All buildings | Grouped by construction phase"
      } else {
        paste("Buildings:", paste(building, collapse = ", "))
      },
      x = "Scheduled start date",
      y = "Scheduled duration (calendar days)",
      color = "Construction phase",
      caption = "Each point represents one schedule record."
    ) +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      legend.position = "top"
    )
}