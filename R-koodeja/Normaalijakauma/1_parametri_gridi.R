hist(iris$Sepal.Width)
dx = 0.01
grid_x = seq(2.5, 3.5, dx)
grid_y = rep(NaN, length(grid_x))
sigma_fixed = sd(iris$Sepal.Width)

for(i in 1:length(grid_x)){
  grid_y[i] = prod(dnorm(iris$Sepal.Width, grid_x[i], sigma_fixed))
}

plot(grid_x, grid_y)

# Breaksien määrä vaikuttaa merkittävälläl tavalla
hist(iris$Sepal.Width, prob = TRUE, breaks = 20)

for(i in 1:length(grid_x)){
  curve(dnorm(x, grid_x[i], sigma_fixed), add = TRUE,
        col = rgb(0, 0, 0, grid_y[i] / max(grid_y)))
}


stan_mdl = rstan::stan_model("~/Desktop/BayesTehtäviäHeidille/R-koodeja/Normaalijakauma/1_param_normal.stan")
stan_fit = rstan::sampling(
  stan_mdl,
  data = list(
    y = iris$Sepal.Width,
    n = length(iris$Sepal.Width),
    sigma_fixed = sigma_fixed
  )
  
)

samples = as.matrix(stan_fit)
hist(samples[,1], prob = TRUE)
points(grid_x, grid_y / sum(grid_y) / dx, type="l")

