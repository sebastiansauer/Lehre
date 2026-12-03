# GMA 20261130

library(tidyverse)
library(janitor)

umfrage_path <- "https://raw.githubusercontent.com/sebastiansauer/statistik1/main/data/umfrage_roh.csv"
umfrage_naiv <- read_csv(umfrage_path)

umfrage <-
  read_csv(umfrage_path,
           skip = 1,                          # Notizzeile überspringen
           na = c("", "NA", "k.A.", "-99")) |>  # Fehlcodes laut Data-Dictionary
  # Spaltennamen laut Data-Dictionary
  # clean_names()
  rename(id = ID,
         alter = `alter (Jahre)`,
         geschlecht = Geschlecht,
         studiengang = STUDIENGANG,
         semester = Semester,
         pendelweg_min = `Pendelweg [min]`,
         verkehrsmittel = `verkehrsmittel (häufigstes)`,
         zufriedenheit = `Zufriedenheit (1-5)`,
         schlaf_std = `Schlaf in Std.`,
         wohnort_entfernung_km = `Wohnort-Entfernung (km)`) |>
  # Zeilen, die keine Fälle sind: leere Zeilen, wiederholte Kopfzeile, Summenzeile
  filter(!is.na(id), id != "ID", id != "Summe") |>
  # Spaltentypen neu bestimmen, jetzt ohne die störenden Zeilen
  type_convert()

glimpse(umfrage)

umfrage |> 
  count(id) |> 
  filter(n > 1)
