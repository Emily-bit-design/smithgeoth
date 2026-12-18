#' @title pie_chart(): Pie chart of a categorical column
#' @description
#' Draws a pie chart of category counts for a column in the cleaned
#' geothermal schedule. The data should be pre-aggregated (e.g., using 
#' `dplyr::count()`) so that `y` represents the numeric slice sizes.
#'
#' @importFrom ggplot2 ggplot aes geom_bar coord_polar theme_void labs theme element_text
#' @importFrom rlang .data
#'
#' @param data A data frame, typically a summarized version of [clean_data()].
#' @param x Character string naming the categorical column to plot (used for fill).
#' @param y Character string naming the numeric column containing the counts or values.
#' @param title Character string for the plot title. Defaults to `NULL`.
#' @param ... Additional arguments passed to [ggplot2::geom_bar()].
#'
#' @return A `ggplot` object.
#'
#' @examples
#' \dontrun{
#' geothermal <- clean_data()
#' library(dplyr)
#' geothermal_counts <- geothermal %>% count(system)
#' pie_chart(geothermal_counts, "system", "n", title = "Geothermal Systems")
#' }
#'
#' @export
pie_chart <- function(data, x, y, title = NULL, ...) {
  ggplot2::ggplot(
    data = data,
    mapping = ggplot2::aes(x = "", y = .data[[y]], fill = .data[[x]])
  ) +
    ggplot2::geom_bar(stat = "identity", width = 1, color = "white", ...) +
    ggplot2::coord_polar(theta = "y") +
    ggplot2::theme_void() +
    ggplot2::labs(title = title) +
    ggplot2::theme(plot.title = ggplot2::element_text(hjust = 0.5))
}