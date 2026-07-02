setwd("~/Desktop/BayesTehtäviäHeidille/Tehtavat/Binomimalli/")

bin_mod = rstan::stan_model("binomial_model.stan")

fit = rstan::sampling(
  bin_mod,
  data = list(
    n = 3,
    y = c(1, 1, 0)
  )
)

theta = as.matrix(fit)

hist(theta[,1], prob = TRUE)
