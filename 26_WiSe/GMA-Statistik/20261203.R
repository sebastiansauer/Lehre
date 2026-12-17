alter <- 23
`alter (jahre)` <- 23
alter_jahre <- 23


h(g(f(1)))

f(1) |> 
  g |> 
  h()


library(ggpubr)
library(tidyverse)
data(mariokart, package = "openintro")

mariokart |>
  count(stock_photo, cond) |>
  ggbarplot(x = "stock_photo", y = "n", fill = "cond",
            position = position_fill())  # aus dem Paket ggpubr




mariokart <- read_csv("https://vincentarelbundock.github.io/Rdatasets/csv/openintro/mariokart.csv")

mariokart |> 
  filter(total_pr < 100) |> 
  ggscatter(x = "start_pr", y = "total_pr")


# Aufgabe: Mappen Sie die "Shape" der Punkte auf den Zustand des Spiels!
# ... In Ergänzung zum letzten Code.


mariokart |> 
  filter(total_pr < 100) |> 
  ggscatter(x = "start_pr", y = "total_pr", shape = "cond")


# Aufgabe: Mappen Sie die Farbe der Punkte auf den Zustand des Spiels!
# ... In Ergänzung zum letzten Code.



mariokart |> 
  filter(total_pr < 100) |> 
  ggscatter(x = "start_pr", y = "total_pr", 
    shape = "cond", color = "cond",
    alpha = 0.6)

