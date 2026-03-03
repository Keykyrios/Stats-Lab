# Create vectors
Mathematics <- c(87,65,32,99,47,65,76,81,55,69,85,90,49,76,21)
Statistics  <- c(92,87,55,84,90,95,47,79,83,84,65,60,81,99,50)
Gender      <- c("M","M","F","F","M","M","M","F","M","M","F","M","F","M","F")

# Combine into a data frame
df <- data.frame(Mathematics, Statistics, Gender)
df$Statistics
df$Mathematics[3]
df[3,]
df[,2]
df[df$Statistics>75,]
df[,3]
df[df$Gender=='F',]
df[df$Mathematics>70,]
mean(df$Mathematics)
sd(df$Statistics)


plot(x,type = "l") 
barplot(x)

#L3.1
years <- c(1901,1911,1921,1931,1941,1951,1961,1971,1981,1991)
sex_ratio <- c(972,964,955,945,946,941,930,934,927,933)

plot(years, sex_ratio,
     type = "o",
     col = "blue",
     xlab = "Census Years",
     ylab = "Census Sex-Ratio",
     main = "Sex-Ratio Census of India")
grid()
#L3.2




x<- c(-3,-3,-3,-2,-2,1,2,2,3,3,3)
barplot(x)

grid()








13234798

