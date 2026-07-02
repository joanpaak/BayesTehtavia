data{
  int n;
  array[n] real y;
  real sigma_fixed;
}

parameters{
  real<lower = 0, upper = 10> mu;
}

model{
  mu ~ uniform(0, 10);
  
  for(i in 1:n){
    y[i] ~ normal(mu, sigma_fixed);
  }
}
