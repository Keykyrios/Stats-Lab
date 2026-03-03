# L4.1 Telephone calls data
calls <- c(0,6,0,1,1,5,5,3,2,0,1,6,4,3,3,2,1,1,1,2)

freq <- table(calls)
freq

plot(as.numeric(names(freq)), as.vector(freq), type="h",
     xlab="Number of Calls", ylab="Frequency", main="Column Diagram")

cum_less <- cumsum(freq)
plot(as.numeric(names(freq)), cum_less, type="s",
     xlab="Number of Calls", ylab="Cumulative Frequency (Less than)",
     main="Step Diagram (Less than type)")

n <- length(calls)
cum_greater <- n - cum_less + freq
plot(as.numeric(names(freq)), cum_greater, type="s",
     xlab="Number of Calls", ylab="Cumulative Frequency (Greater than)",
     main="Step Diagram (Greater than type)")

A <- cbind(as.numeric(names(freq)), cum_less, cum_greater)
matplot(A[,1], A[,2:3], type="s", col=c("blue","red"), lty=1,
        xlab="Number of Calls", ylab="Cumulative Frequency",
        main="Less than & Greater than Step Diagrams")
legend("topright", legend=c("Less than","Greater than"),
       col=c("blue","red"), lty=1)

# L4.2 
data <- c(1.4,0.45,-0.37,0.20,3.34,-1.88,1.48,0.82,-0.36,-0.47,
          0.80,1.02,0.45,0.31,-1.35,-1.85)

hist(data, main="Histogram of Data", xlab="Values", col="lightblue")

boxplot(data, main="Boxplot of Data")

# L4.3
income <- c(2750,3250,3750,4250,4750,5250,5750,6250,6750,7250)
freq_income <- c(53,81,114,195,63,32,20,11,8,3)

cum_income <- cumsum(freq_income)
cum_less <- cumsum(freq_income)
cum_greater <- rev(cumsum(rev(freq_income)))

plot(income, cum_less, type="l", col="blue", lwd=2,
     xlab="Income", ylab="Cumulative Frequency",
     main="Ogive (Less than & Greater than)")
lines(income, cum_greater, type="l", col="red", lwd=2)

legend("topright", legend=c("Less than Ogive", "Greater than Ogive"),
       col=c("blue","red"), lwd=2)

mean_income <- weighted.mean(income, freq_income)
var_income <- sum(freq_income*(income-mean_income)^2)/sum(freq_income)
sd_income <- sqrt(var_income)
skewness <- sum(freq_income*(income-mean_income)^3)/(sum(freq_income)*sd_income^3)
kurtosis <- sum(freq_income*(income-mean_income)^4)/(sum(freq_income)*sd_income^4)

mean_income; var_income; sd_income; skewness; kurtosis

quantiles <- quantile(rep(income, freq_income), probs=c(0.25,0.5,0.75))
quantiles

L <- 4000; h <- 500
fm <- 195; f1 <- 114; f2 <- 63
mode_income <- L + ((fm - f1)/(2*fm - f1 - f2))*h
mode_income

# L4.4 Data
x <- c(18,15,20,9,14,7,12,17,1,15,2,15)
y <- c(-49,3,-91,16,43,33,23,-37,-15,13,4,-2)

plot(x,y, main="Scatter Plot of x and y", xlab="x", ylab="y")

correlation <- cor(x,y)
correlation

# L4
means <- replicate(10, mean(rpois(20,2)))
means
mean(means)

A <- matrix(rnorm(12,2,2), nrow=4, ncol=3)
apply(A,1,sum)  
apply(A,2,prod) 

# L4.5 
marks <- data.frame(
  Mathematics=c(80,75,90,85),
  Statistics=c(70,65,88,92)
)
sapply(marks, mean)
sapply(marks, var)

# L4.6 
speed <- data.frame(
  Highway=c(60,65,70),
  City=c(30,35,40),
  Village=c(45,50,55)
)
sapply(speed, mean)

# L4.7 
diet <- data.frame(
  DietA=c(2.1,2.5,2.8),
  DietB=c(1.5,1.7,1.9),
  DietC=c(3.0,3.2,3.4)
)
sapply(diet, mean)
