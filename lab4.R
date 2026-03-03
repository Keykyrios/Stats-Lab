#4.1
x <- c(0,6,0,1,1,5,5,3,2,0,1,6,4,3,3,2,1,1,1,2)
f <- table(x)
f
plot(as.numeric(names(f)), f, type="h", 
     xlab="Number of Calls", ylab="Frequency", 
     main="Column Diagram of Telephone Calls")

L <- cumsum(f)
L
n <- length(x)
G <- n - cumsum(f) + f
G
#4.2
data <- c(1.4, 0.45, -0.37, 0.20, 3.34, -1.88, 1.48, 0.82,
          -0.36, -0.47, 0.80, 1.02, 0.45, 0.31, -1.35, -1.85)

hist(data, main="Histogram of Data", col="lightblue")
boxplot(data, main="Boxplot of Data")
summary(data)
#4.3.1
# Class limits and frequency
lower <- c(2500,3000,3500,4000,4500,5000,5500,6000,6500,7000)
upper <- c(3000,3500,4000,4500,5000,5500,6000,6500,7000,7500)
freq  <- c(53,81,114,195,63,32,20,11,8,3)

# Cumulative frequency
cum_freq <- cumsum(freq)

# Display table
less_than_cf <- cumsum(freq)
more_than_cf <- rev(cumsum(rev(freq)))

plot(upper, less_than_cf, type = "o",
     col = "blue", pch = 16,
     xlab = "Monthly Income (Rs)",
     ylab = "Cumulative Frequency",
     main = "Less Than and More Than Ogives")

lines(lower, more_than_cf, type = "o",
      col = "red", pch = 17)

legend("right",
       legend = c("Less Than Ogive", "More Than Ogive"),
       col = c("blue", "red"),
       pch = c(16, 17),
       lty = 1)
#4.3.2
mid <- (lower + upper)/2
N <- sum(freq)
mid 
N
mean <- sum(freq * mid) / N
mean

variance <- sum(freq * (mid - mean)^2) / N
sd <- sqrt(variance)

variance
sd

mu3 <- sum(freq * (mid - mean)^3) / N
skewness <- mu3 / sd^3

skewness

mu4 <- sum(freq * (mid - mean)^4) / N
kurtosis <- mu4 / sd^4

kurtosis

#4.3.4
modal_class <- which.max(freq)

L <- lower[modal_class]
f1 <- freq[modal_class]
f0 <- freq[modal_class - 1]
f2 <- freq[modal_class + 1]
h <- upper[1] - lower[1]
mode <- L + ((f1 - f0)/(2*f1 - f0 - f2))*h
mode


#at one place
# =====================================================
# GROUPED DATA STATISTICAL ANALYSIS – COMPLETE PROGRAM
# =====================================================

# -----------------------------
# GIVEN DATA
# -----------------------------
lower <- c(2500,3000,3500,4000,4500,5000,5500,6000,6500,7000)
upper <- c(3000,3500,4000,4500,5000,5500,6000,6500,7000,7500)
freq  <- c(53,81,114,195,63,32,20,11,8,3)

N <- sum(freq)
h <- upper[1] - lower[1]

# Class mid-points
mid <- (lower + upper)/2

# -----------------------------
# (i) CUMULATIVE FREQUENCIES & OGIVES
# -----------------------------
less_than_cf <- cumsum(freq)
more_than_cf <- rev(cumsum(rev(freq)))

# Table
cf_table <- data.frame(
  Class = paste(lower, upper, sep="-"),
  Frequency = freq,
  Less_Than_CF = less_than_cf,
  More_Than_CF = more_than_cf
)
print(cf_table)

# Plot both ogives on same graph
plot(upper, less_than_cf, type="o",
     col="blue", pch=16,
     xlab="Monthly Income (Rs)",
     ylab="Cumulative Frequency",
     main="Less Than and More Than Ogives")

lines(lower, more_than_cf, type="o",
      col="red", pch=17)

legend("right",
       legend=c("Less Than Ogive", "More Than Ogive"),
       col=c("blue","red"),
       pch=c(16,17),
       lty=1)

# -----------------------------
# (ii) MOMENT MEASURES
# -----------------------------
mean <- sum(freq * mid) / N

variance <- sum(freq * (mid - mean)^2) / N
sd <- sqrt(variance)

mu3 <- sum(freq * (mid - mean)^3) / N
mu4 <- sum(freq * (mid - mean)^4) / N

moment_skewness <- mu3 / sd^3
moment_kurtosis <- mu4 / sd^4

# -----------------------------
# (iii) QUANTILE MEASURES
# -----------------------------
# Median
median_class <- which(less_than_cf >= N/2)[1]
L <- lower[median_class]
cf_prev <- ifelse(median_class == 1, 0, less_than_cf[median_class - 1])
f <- freq[median_class]

median <- L + ((N/2 - cf_prev) / f) * h

# Quartiles
Q1_class <- which(less_than_cf >= N/4)[1]
L1 <- lower[Q1_class]
cf1 <- ifelse(Q1_class == 1, 0, less_than_cf[Q1_class - 1])
f1 <- freq[Q1_class]

Q1 <- L1 + ((N/4 - cf1) / f1) * h

Q3_class <- which(less_than_cf >= 3*N/4)[1]
L3 <- lower[Q3_class]
cf3 <- less_than_cf[Q3_class - 1]
f3 <- freq[Q3_class]

Q3 <- L3 + ((3*N/4 - cf3) / f3) * h

QD <- (Q3 - Q1) / 2

bowley_skewness <- (Q3 + Q1 - 2*median) / (Q3 - Q1)

# -----------------------------
# (iv) MODE
# -----------------------------
modal_class <- which.max(freq)

L <- lower[modal_class]
f1 <- freq[modal_class]
f0 <- freq[modal_class - 1]
f2 <- freq[modal_class + 1]

mode <- L + ((f1 - f0) / (2*f1 - f0 - f2)) * h

# -----------------------------
# SUMMARY TABLE
# -----------------------------
summary_table <- data.frame(
  Measure = c("Mean", "Median", "Mode",
              "Variance", "Standard Deviation",
              "Quartile Deviation",
              "Moment Skewness", "Bowley Skewness",
              "Moment Kurtosis"),
  Value = c(mean, median, mode,
            variance, sd,
            QD,
            moment_skewness, bowley_skewness,
            moment_kurtosis)
)

print(summary_table)
# Given data
x <- c(18,15,20,9,14,7,12,17,1,15,2,15)
y <- c(-49,3,-91,16,43,33,23,-37,-15,13,4,-2)

# Scatter plot
plot(x, y,
     main = "Scatter Plot of X and Y",
     xlab = "X values",
     ylab = "Y values",
     pch = 19,
     col = "blue")

# Add reference lines
abline(h = 0, v = 0, lty = 2)

