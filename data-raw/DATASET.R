library(dplyr)
library(purrr)
library(readr)

url_jeu_de_donnees <- "https://dplyr.tidyverse.org/reference/starwars.html"

base <- dplyr::starwars %>%
  mutate(
    films = map_chr(films, ~ paste(.x, collapse = " | ")),
    vehicles = map_chr(vehicles, ~ paste(.x, collapse = " | ")),
    starships = map_chr(starships, ~ paste(.x, collapse = " | "))
  )

write_csv(base, "data-raw/base.csv")

usethis::use_data(base, overwrite = TRUE)
