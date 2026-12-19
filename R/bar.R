#' @title bar(): Plot bar graph for Smith geothermal data
#' @description
#' Draws a horizontal bar chart of counts for a categorical column in the 
#' cleaned geothermal schedule. The coordinates are flipped so that category 
#' labels sit on the vertical axis for easier readability.
#'
#' @importFrom ggplot2 ggplot aes geom_bar theme_minimal coord_flip labs
#' @importFrom rlang .data
#'
#' @param data A data frame (e.g. output of [clean_data()]).
#' @param x Character string naming the categorical column to plot.
#' @param title Optional character. Plot title. `NULL` (default) omits it.
#' @param xlab Optional character. Label for the category axis. `NULL` (default) omits it.
#' @param ylab Optional character. Label for the count axis. `NULL` (default) omits it.
#' @param ... Additional arguments passed to [ggplot2::geom_bar()] (e.g., `fill = "steelblue"` for a solid color).
#'
#' @return A `ggplot` object.
#'
#' @examples
#' \dontrun{
#' geothermal <- clean_data()
#' bar(geothermal, "system", title = "System Types", fill = "steelblue")
#' }
#'
#' @export
bar <- function(data, x, title = NULL, xlab = NULL, ylab = NULL, ...) {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]])) +
    ggplot2::geom_bar(...) +
    ggplot2::labs(title = title, x = xlab, y = ylab) +
    ggplot2::theme_minimal() +
    ggplot2::coord_flip()
}