# GMA_20261123

library(tidyverse)  # oder library(readr)

mariokart_roh_path <- "https://raw.githubusercontent.com/sebastiansauer/statistik1/main/data/mariokart_roh.csv"
# Auktionsnummer (id) als Text einlesen, sonst zeigt R sie als 1.1e+11 an
mariokart_roh <- read_csv(mariokart_roh_path, col_types = cols(id = "c"))


mean(mariokart_roh$total_pr)


mariokart_roh |>
  count(id) |>
  filter(n > 1)

mariokart_roh |>
  summarise(across(everything(), \(x) sum(is.na(x))))
