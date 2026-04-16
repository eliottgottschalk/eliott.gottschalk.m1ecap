#' Calculer une statistique de taille par espece
#'
#' @param data Un data frame, par defaut `base`.
#' @param stat Statistique a calculer : "mean", "median" ou "max".
#'
#' @return Un data frame.
#' @export
stats_base <- function(data = base, stat = "mean") {
  fun <- switch(
    stat,
    mean = mean,
    median = median,
    max = max,
    stop('`stat` doit valoir "mean", "median" ou "max".')
  )

  data |>
    dplyr::filter(!is.na(.data$species), !is.na(.data$height)) |>
    dplyr::group_by(.data$species) |>
    dplyr::summarise(
      height_stat = fun(.data$height, na.rm = TRUE),
      n = dplyr::n(),
      .groups = "drop"
    )
}
