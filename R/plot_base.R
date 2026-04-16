#' Tracer un graphique des tailles par espece
#'
#' @param data Un data frame, par defaut `base`.
#' @param stat Statistique a calculer : "mean", "median" ou "max".
#'
#' @return Un objet ggplot.
#' @export
plot_base <- function(data = base, stat = "mean") {
  stats <- stats_base(data = data, stat = stat)

  ggplot2::ggplot(
    stats,
    ggplot2::aes(
      x = reorder(.data$species, .data$height_stat),
      y = .data$height_stat
    )
  ) +
    ggplot2::geom_col() +
    ggplot2::coord_flip() +
    ggplot2::theme_minimal()
}
