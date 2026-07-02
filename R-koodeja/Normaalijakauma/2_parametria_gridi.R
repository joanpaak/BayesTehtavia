
dx = 0.02
dy = 0.01
grid_x = seq(2.5, 3.5, dx)
grid_y = seq(0.1, 1.0, dy)

grid_z = matrix(NaN, ncol = length(grid_x),
                nrow = length(grid_y))
for(i in 1:length(grid_x)){
  for(j in 1:length(grid_y)){
    grid_z[j,i] = prod(dnorm(iris$Sepal.Width, grid_x[i], grid_y[j]))
  }
}

contour(grid_x, grid_y, t(grid_z))
abline(v = mean(iris$Sepal.Width), lty = 3)
abline(h = sd(iris$Sepal.Width), lty = 3)

# Breaksien määrä vaikuttaa merkittävälläl tavalla
hist(iris$Sepal.Width, prob = TRUE, breaks = 20)

# Gridi koostuu "palkeista", joiden tilavuuksien
# tulisi summautua ykköseen
grid_z = grid_z / sum(grid_z) / (dx * dy)
# Palkkien summa on 1.0:
sum(dx * dy * grid_z)

plot(grid_x, colSums(grid_z) * dy)
plot(grid_y, rowSums(grid_z) * dx)

# HUOMAA: kun marginalisoidaan niin integroidaan 
# toisen ulottuvuuden yli jolloin tarvitaan dx tai dy
sum(grid_x * (colSums(grid_z) * dy) * dx)
sum(grid_y * (rowSums(grid_z) * dx) * dy)


hist(iris$Sepal.Width, prob = TRUE)

for(i in 1:length(grid_x)){
  for(j in 1:length(grid_y)){
    curve(dnorm(x, grid_x[i], grid_y[j]), add = TRUE,
          col = rgb(0, 0, 0, grid_z[j,i] / max(grid_z)))
  }
}
