#' Compare scheduled duration between two construction phases
#' 
#' Creates box plots comparing scheduled duration between Enabling
#' and Final Connection. Jittered points show individual schedule
#' records.
#'  @param data A data frame with start, end, and phase columns.
#'   A building column is also required when filtering by building.
#' @param building A character vector of building names to include.
#'   Names must match the building column exactly.
#'   NULL, the default, includes all buildings.
#' @return A ggplot graph
#' @examples
#' plot_schedule_box(schedule_clean,building = "Ford")
#' @importFrom rlang .data
#' @export
plot_schedule_box <- function(data,building = NULL) {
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
      x = .data$phase,
      y = .data$scheduled_days,
      fill = .data$phase
    )
  ) +
    ggplot2::geom_boxplot(
      width = 0.4,
      alpha = 0.5,
      outlier.shape = NA
    ) +
    ggplot2::geom_jitter(
      ggplot2::aes(color = .data$phase),
      width = 0.12,
      height = 0,
      size = 2,
      alpha = 0.6
    ) +
    ggplot2::labs(
      title = "Scheduled duration by construction phase",
      subtitle = if (is.null(building)) {
        "All buildings"
      } else {
        paste("Buildings:", paste(building, collapse = ", "))
      },
      x = "Construction phase",
      y = "Scheduled duration (calendar days)",
      caption = "Each point represents one schedule record."
    ) +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      legend.position = "none"
    )
}
