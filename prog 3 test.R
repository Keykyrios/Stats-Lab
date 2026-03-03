old_par <- par(no.readonly = TRUE)
par(mfrow = c(2,2))
data_vec <- rnorm(100)
hist(data_vec, col = "salmon", main ="Histogram")
plot(data_vec, type = "l", col = "salmon", main ="Line plot")
boxplot(data_vec, col = "salmon", main ="Boxplot")
plot(data_vec, col = "salmon", main ="Scatter plot")
par(old_par)

