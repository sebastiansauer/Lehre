library(tidyverse)

data("speed_gender_height", package = "openintro")

speed_gender_height

height_summary <- 
  
  speed_gender_height |> 
  mutate(height_cm = height*2.54) |>
  select(height_inch = height, height_cm) |> 
  drop_na() |>
  pivot_longer(everything(), names_to = "Einheit", values_to = "Messwert") |>
  group_by(Einheit) |>
  summarise(q25 = quantile(Messwert, prob = .25),
            q50 = quantile(Messwert, prob = .5),
            q75 = quantile(Messwert, prob = .75))

height_summary