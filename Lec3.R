years <- c(1901,1911,1921,1931,1941,1951,1961,1971,1981,1991,2001)
sex <- c(972,964,955,950,945,946,941,930,934,927,933)

plot(sex,years,
     main = "sex ratio in India in the census years are given in the period 1901 to 2001",type = "l",
     ylab = "Years",
     xlab = "Sex ratio",
     pch = 19,
     col = "pink",
     cex = 1.5
)
State <- c("Himachal Pradesh","Punjab","Uttaranchal","Delhi","Uttar Pradesh","Bihar","West Bengal")
Stats1991 <- c(1010456,3948251,1636908,1154360,36833351,18857757,14366758)
Stats2001 <- c(826595,3636084,1405351,1329783,36504260,21169173,13234798)

illiteracy <- rbind(Stats1991, Stats2001)

barplot(illiteracy, beside=TRUE, col=c("skyblue","salmon"),
        names.arg=State, las=2, cex.names=0.8,
        main="Illiterate Persons in Indian States (1991 vs 2001)",
        ylab="Number of Illiterate Persons")
legend("topright", legend=c("1991","2001"), fill=c("skyblue","salmon"))

Items <- c("Forests",
           "Not available for cultivation",
           "Other cultivated land excluding fallow land",
           "Current fallow",
           "Fallow land other than current fallow",
           "Area sown",
           "Area sown more than once")

Area2001 <- c(689, 416, 284, 144, 98, 1420, 487)
Area2011 <- c(502, 876, 154, 132, 78, 1109, 567)

land_data <- rbind(Area2001, Area2011)

barplot(land_data, beside=TRUE, col=c("skyblue","salmon"),
        names.arg=Items, las=2, cex.names=0.8,
        main="Land Utilization in India (2001 vs 2011)",
        ylab="Area (lakh hectares)")

legend("topright", legend=c("2001","2011"), fill=c("skyblue","salmon"))

 