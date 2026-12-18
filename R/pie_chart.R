#' @title Create a pie chart
#'
#' @description
#' Creates a pie chart showing the frequency of each category.
#'
#' @param data A data frame containing the data.
#' @param x Name of the categorical variable.
#' @param colour Border colour of the pie chart.
#'
#' @return A ggplot object.
#'
#' @examples
#' data <- data.frame(building = c("A", "A", "B", "C"))
#' pie_chart(data, "building")
#'
#' @importFrom ggplot2 ggplot aes geom_bar coord_polar labs theme_void
#' @importFrom rlang .data
#' @export
pie_chart <- function(data, x, colour = "white") {
  
  ggplot2::ggplot(
    data,
    ggplot2::aes(x = "", fill = .data[[x]])
  ) +
    ggplot2::geom_bar(
      colour = colour,
      width = 1
    ) +
    ggplot2::coord_polar(theta = "y") +
    ggplot2::labs(fill = x) +
    ggplot2::theme_void()
}