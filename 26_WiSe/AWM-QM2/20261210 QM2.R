# 20261210 QM2

library(tidyverse)
library(rstanarm)
library(easystats)

data(mtcars)
mtcars


# Regressionsformel für die Forschungsfrage:
# av  ~ uv
# mpg ~ am

# Stan-Befehl: Hey Stan, berechne die Regression!

model_mpg_am <- 
  stan_glm(
    mpg ~ am,
    data = mtcars)


parameters(model_mpg_am)


rope(model_mpg_am) |> plot()
