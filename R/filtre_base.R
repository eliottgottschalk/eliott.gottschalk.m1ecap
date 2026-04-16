#' Filtrer le jeu de donnees base
#'
#' @param data Un data frame, par defaut `base`.
#' @param species Nom de l'espece a conserver.
#' @param min_height Taille minimale.
#'
#' @return Un data frame filtre.
#' @export
filtre_base <- function(data = base, species, min_height = 0) {
  dplyr::filter(
    data,
    .data$species == species,
    !is.na(.data$height),
    .data$height >= min_height
  )
}
