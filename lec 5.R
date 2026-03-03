### Lecture 5.1 Solutions ###

# i)
p1 <- pnorm(19, mean=5, sd=4) - pnorm(-7, mean=5, sd=4)
p1

# ii)
sample_normal <- rnorm(100, mean=5, sd=4)
head(sample_normal)  

# (b) 
sample_standard <- rnorm(100, mean=0, sd=1)
head(sample_standard)

# (c) 
upper_5 <- qt(0.95, df=3)   # 95th percentile
upper_2.5 <- qt(0.975, df=3) # 97.5th percentile
upper_5; upper_2.5

### Lecture 5.2 ###
coeff <- rnorm(3)
a <- coeff[1]; b <- coeff[2]; c <- coeff[3]
coeff  
D <- b^2 - 4*a*c

if(D > 0){
  cat("Roots are real and distinct\n")
} else if(D == 0){
  cat("Roots are real and equal\n")
} else {
  cat("Roots are imaginary\n")
}

### Lecture 5.3 ###
sample <- rnorm(500)

m <- mean(sample)
s <- sd(sample)

outliers <- any(sample > m + 3*s | sample < m - 3*s)

if(outliers){
  result <- median(sample)
  cat("Outliers found. Median =", result, "\n")
} else {
  result <- mean(sample)
  cat("No extreme outliers. Mean =", result, "\n")
}

### Lecture 5.4 ###
obs <- c(11,36,25,22,19,38,67,45,56,54,43,22,19,38,32,28,15,65,
         43,23,32,38,45,60,10,19,34,23,45,54,56,67,66,30,23,55)

breaks <- seq(11, 70, by=10)

freq_table <- data.frame(Class=character(), Frequency=integer())
for(i in 1:(length(breaks)-1)){
  lower <- breaks[i]
  upper <- breaks[i+1]-1
  freq <- sum(obs >= lower & obs <= upper)
  freq_table <- rbind(freq_table,
                      data.frame(Class=paste(lower,"-",upper),
                                 Frequency=freq))
}
freq_table

### Lecture 5.5 ###
x <- 0.4

sum1 <- 1/(1-x)

sum2 <- 1/(1-x)^2

sum1; sum2

### Lecture 5.6 ###
set.seed(123)  
sample_sizes <- c(10,50,100,1000)

results <- list()
for(n in sample_sizes){
  means <- replicate(1000, mean(rnorm(n,0,1)))
  vars <- replicate(1000, var(rnorm(n,0,1)))
  results[[paste0("n=",n)]] <- list(means=means, vars=vars)
  
  hist(means, main=paste("Histogram of Sample Means (n=",n,")"),
       xlab="Sample Mean", col="lightblue")
  hist(vars, main=paste("Histogram of Sample Variances (n=",n,")"),
       xlab="Sample Variance", col="lightgreen")
}

### Lecture 5.7 ###
results_median <- list()
for(n in sample_sizes){
  medians <- replicate(1000, median(rnorm(n,0,1)))
  results_median[[paste0("n=",n)]] <- medians
  
  hist(medians, main=paste("Histogram of Sample Medians (n=",n,")"),
       xlab="Sample Median", col="lightpink")
}

