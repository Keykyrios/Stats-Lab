set.seed(123)

############################
# L5.1
############################

# (a) X ~ N(5, 4^2)
mu <- 5
sigma <- 4

# (i) P(-7 ≤ X ≤ 19)
prob <- pnorm(19, mu, sigma) - pnorm(-7, mu, sigma)
prob

# (ii) Random sample size 100
sample1 <- rnorm(100, mu, sigma)

# (b) Standard normal sample size 100
sample2 <- rnorm(100, 0, 1)

# (c) Upper 5% and 2.5% points of t with df=3
t_5 <- qt(0.95, df = 3)
t_2.5 <- qt(0.975, df = 3)

t_5
t_2.5


############################
# L5.2
############################

coeff <- rnorm(3)
a <- coeff[1]
b <- coeff[2]
c <- coeff[3]

D <- b^2 - 4*a*c

if (D > 0) {
  cat("Roots are real and distinct\n")
} else if (D == 0) {
  cat("Roots are real and equal\n")
} else {
  cat("Roots are imaginary\n")
}


############################
# L5.3
############################

x <- rnorm(500)

m <- mean(x)
s <- sd(x)

if (any(x > m + 3*s | x < m - 3*s)) {
  result <- median(x)
  cat("Median =", result, "\n")
} else {
  result <- mean(x)
  cat("Mean =", result, "\n")
}


############################
# L5.4
############################

obs <- c(11,36,25,22,19,38,67,45,56,54,43,22,19,38,32,28,15,65,
         43,23,32,38,45,60,10,19,34,23,45,54,56,67,66,30,23,55)

classes <- seq(10, 70, by = 10)
freq <- rep(0, length(classes)-1)

for (i in 1:(length(classes)-1)) {
  freq[i] <- sum(obs >= classes[i] & obs <= classes[i+1]-1)
}

data.frame(
  Class = paste(classes[-length(classes)], "-", classes[-1]-1),
  Frequency = freq
)


############################
# L5.5
############################

x <- 0.4

# 1 + x + x^2 + ...
sum1 <- 1 / (1 - x)

# 1 + 2x + 3x^2 + ...
sum2 <- 1 / (1 - x)^2

sum1
sum2


############################
# L5.6
############################

sizes <- c(10, 50, 100, 1000)

for (n in sizes) {
  
  means <- numeric(1000)
  vars <- numeric(1000)
  
  for (i in 1:1000) {
    samp <- rnorm(n)
    means[i] <- mean(samp)
    vars[i] <- var(samp)
  }
  
  par(mfrow=c(1,2))
  hist(means, main=paste("Mean, n=", n), col="lightblue")
  hist(vars, main=paste("Variance, n=", n), col="lightgreen")
}


############################
# L5.7
############################

x <- rnorm(500)

m <- median(x)
s <- sd(x)

if (any(x > m + 3*s | x < m - 3*s)) {
  result <- median(x)
  cat("Median =", result, "\n")
} else {
  result <- mean(x)
  cat("Mean =", result, "\n")
}