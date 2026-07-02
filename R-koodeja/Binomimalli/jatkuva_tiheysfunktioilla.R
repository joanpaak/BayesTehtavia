x = seq(0, 1, 0.01)
y = dbeta(x, 2, 2) * dbinom(0, 1, x) * dbinom(1, 1, x) * dbinom(1, 1, x)

plot(x, y / sum(y) / 0.01)
curve(dbeta(x, 4, 3), add = TRUE, col = "red")

