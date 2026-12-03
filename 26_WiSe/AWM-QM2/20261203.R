# 20261203
# QM2

library(rstanarm)
library(tidyverse)
library(easystats)

kung_path <- paste0(
  "https://raw.githubusercontent.com/sebastiansauer/",
  "Lehre/main/data/Howell1a.csv")

kung <- read.csv(kung_path)


kung_erwachsen <- 
  kung |> filter(age > 18)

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

m_kung_starkes_beta1_post <- 
m_kung_starkes_beta1 |> 
  as_tibble() 

m_kung_starkes_beta1_post |> 
  count(gross = `(Intercept)` >= 155) |> 
  mutate(prop = n / sum(n))


mu45 <-
  m_kung_starkes_beta1_post |>
  mutate(mu45 = `(Intercept)`)

mu50 <-
  mu45 |>
  mutate(mu55 = `(Intercept)` + 10 * weight_c)

head(mu50)

# Übungsaufgabe

b0 = 165  # Körpergröße bei zentriertem x
b1 = 1
x_Anna = 70
x_mw = 65  # Mittelwert des Gewichts

x_Anna_zentriert = x_Anna - x_mw

# Frage: Wie groß ist Anna laut diesem Modell?

mu = b0 + b1*x_Anna_zentriert
mu
  


# Aufgabe https://sebastiansauer.github.io/datenwerk/posts/regression1a/regression1a.html

y = b0 + x*b1