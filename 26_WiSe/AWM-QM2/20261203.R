# 20261203
# QM2

library(rstanarm)
library(tidyverse)
library(easystats)

kung_path <- paste0(
  "https://raw.githubusercontent.com/sebastiansauer/",
  "Lehre/main/data/Howell1a.csv")

kung <- read.csv(kung_path)


kung_erwachsen <- kung |> filter(age > 18)

describe_distribution(kung_erwachsen)

kung_zentriert <-
  kung_erwachsen |> 
  mutate(weight_c = weight - mean(weight))



m_kung_starkes_beta1 <-
  stan_glm(
    height ~ weight_c,  # Regressionsformel
    prior = normal(5, 3),  # Regressionsgewicht (beta 1)
    prior_intercept = normal(178, 20),  # beta 0
    prior_aux = exponential(0.1),  # sigma
    refresh = 0,  # zeig mir keine Details
    data = kung_zentriert)

parameters(m_kung_starkes_beta1)
