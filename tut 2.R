get_mode <- function(x) {
  uniq <- unique(x)
  uniq[which.max(tabulate(match(x, uniq)))]
}

sizes <- c(100, 1000, 10000, 100000, 500000, 1000000)

results <- list()

for (n in sizes) {
  data <- rnorm(n, mean = 2, sd = sqrt(3))  
  
  mean_val <- mean(data)
  median_val <- median(data)
  mode_val <- get_mode(round(data, 2)) 
  sd_val <- sd(data)
  
  # Probabilities within 1, 2, 3 sigma
  p1 <- mean(data > (mean_val - sd_val) & data < (mean_val + sd_val))
  p2 <- mean(data > (mean_val - 2*sd_val) & data < (mean_val + 2*sd_val))
  p3 <- mean(data > (mean_val - 3*sd_val) & data < (mean_val + 3*sd_val))
  
  results[[as.character(n)]] <- list(
    mean = mean_val,
    median = median_val,
    mode = mode_val,
    sd = sd_val,
    p1 = p1,
    p2 = p2,
    p3 = p3,
    data = data
  )
}

par(mfrow = c(2,3))  

for (n in sizes) {
  hist(results[[as.character(n)]]$data,
       main = paste("Histogram for n =", n),
       xlab = "Value",
       col = "salmon",
       border = "black")
}

for (n in sizes) {
  cat("\nSample size:", n, "\n")
  cat("Mean   :", results[[as.character(n)]]$mean, "\n")
  cat("Median :", results[[as.character(n)]]$median, "\n")
  cat("Mode   :", results[[as.character(n)]]$mode, "\n")
  cat("SD     :", results[[as.character(n)]]$sd, "\n")
  cat("P(|X-μ| < σ)   :", results[[as.character(n)]]$p1, "\n")
  cat("P(|X-μ| < 2σ)  :", results[[as.character(n)]]$p2, "\n")
  cat("P(|X-μ| < 3σ)  :", results[[as.character(n)]]$p3, "\n")
}
