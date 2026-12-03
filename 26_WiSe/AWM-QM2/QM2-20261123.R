Kung_path <- paste0(
  "https://raw.githubusercontent.com/sebastiansauer/Lehre/",
  "main/data/Howell1a.csv")

kung <- read.csv(Kung_path) 

library(tidyverse)
library(rstanarm)
library(easystats)


head(kung, n = 5)

kung_erwachsen <- kung |> 
  filter(age >= 18)

nrow(kung_erwachsen)
## [1] 352

# library(rstanarm)  # nicht vergessen, das Paket zu starten
m_kung <- 
  stan_glm(height ~ 1,
  prior_intercept = normal(178, 20),
  prior_aux = exponential(1/8),
  refresh = 0,
  data = kung_erwachsen)  

m_kung_post <- as_tibble(m_kung)
names(m_kung_post) <- c("mu", "sigma")


parameters(m_kung)  # aus Paket `easystats`
