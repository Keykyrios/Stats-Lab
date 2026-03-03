# UNIFORM (a,b)
a <- 0
b <- 1
n <- 1000
x1 <- runif(n, a, b)
s <- seq(a, b, length = 11) 
par(mfrow = c(1,1))
hist(x1, col = 5, probability = T, breaks = s, main = 'UNIFORM (0,1)') 
lines(dunif(s, a, b) ~ s, col = 2, lwd = 2, lty = 2) 

# NORMAL (mu, sigma)
mu = 0 
sigma = 1 
n <- 1000
x1 <- rnorm(n, mu, sigma)
s <- seq(min(x1), max(x1), by = 0.05)
par(mfrow = c(1,1))
hist(x1, probability = T, breaks = 100, col = 8, main = 'NORMAL (0,1)')
lines(dnorm(s, mean = 0, sd = 1) ~ s, col = 2, lwd = 3)

# Chi 2-distribution
df <- 5 
n <- 1000
x1 <- rchisq(n, df = df)
s <- seq(0, max(x1), length = 100)
par(mfrow = c(1,1))
hist(x1, probability = T, breaks = 100, ylim = c(0,2), main = "chi squared")
lines(dchisq(s, df) ~ s, col = 'salmon', lwd = 2)

# T-DISTRIBUTION
df <- 4 
n <- 1000
x1 <- rt(n, df = df) 
s <- seq(min(x1), max(x1), length = 100) 
par(mfrow = c(1,1))
hist(x1, probability = T, breaks = 100, main = "T-DISTRIBUTION") 
lines(dt(s, df) ~ s, col = 'red', lwd = 2)
lines(dnorm(s, mean = 0, sd = 1) ~ s, col = 'green', lwd = 3)


# Beta from uniform

nn <- 10000 
a <- 3 
b <- 7 
m <- a + b - 1 
d <- array(0, dim = c(nn)) 

for(i in 1:nn) {
  u <- runif(m, min = 0, max = 1) 
  u_sort <- sort(u, decreasing = FALSE) 
  d[i] <- u_sort[a] 
}

hist(d, probability = T, breaks = 100, main = "rth order statistic") 
s <- seq(0, 1, length = 100)
lines(dbeta(s, a, b) ~ s, col = 'red', lwd = 2) 

# NORMAL (mu, sigma) Comparing robustness of mean and median
mu = 0 
sigma = 1 
ss <- 1000 
n <- 1001 
dmedian <- array(0, dim = c(ss))
dMEAN <- array(0, dim = c(ss))

for(i in 1:ss) { 
  x1 <- rnorm(n, mu, sigma) 
  x1[1:10] <- x1[1:10] + rnorm(10, 3, 0.1)
  x1sort <- sort(x1, decreasing = F)
  dmedian[i] <- x1sort[501] 
  dMEAN[i] <- mean(x1)
}

par(mfrow = c(2,1)) 
hist(dmedian, breaks = 100, probability = T, main="Histogram of dmedian")
hist(dMEAN, breaks = 100, probability = T, main="Histogram of dMEAN")
