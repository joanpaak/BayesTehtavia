data {
	int n;
	array[n] int y;	
}

parameters {
	real<lower = 0, upper = 1> p;
}

model{
	p ~ beta(2, 2);
	
	for(i in 1:n){
		y[i] ~ binomial(1, p);
	}
}
