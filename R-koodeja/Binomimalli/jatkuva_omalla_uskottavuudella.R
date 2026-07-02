x = seq(0, 1, 0.01)
y = dbeta(x, 2, 2) * (1 - x) * (x) * (x)

plot(x, y / sum(y) / 0.01)
curve(dbeta(x, 4, 3), add = TRUE, col = "red")

