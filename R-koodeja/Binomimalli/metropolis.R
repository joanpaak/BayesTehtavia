posterior = function(theta, y){
  dbinom(1, 1, theta) * dbinom(1, 1, theta) * dbinom(0, 1, theta) * 
    dbeta(theta, 2, 2)
}

n = 10000
theta = matrix(NaN, ncol = 1, nrow = n)
theta[1,1] = 0.5
sigma = 0.2

for(i in 2:n){
  proposal = theta[i-1] + rnorm(1, 0, sigma)
  p_accept = posterior(proposal) / posterior(theta[i-1, 1])
  
  if(is.nan(p_accept)) p_accept = 0
  
  if(runif(1) < p_accept){
    theta[i,1] = proposal
  } else {
    theta[i,1] = theta[i-1,1]
  }
}

plot(theta, type = "l")
hist(theta, prob = TRUE)
curve(dbeta(x, 4, 3), add = TRUE)
