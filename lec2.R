meth <- c(87,65,32,99,47,65,76,81,55,69,85,90,49,76,21)
stat <- c(92,87,55,84,90,95,47,79,83,84,65,60,81,99,50)
Gender <- c("M","M","F","F","M","M","M","F","M","F","F","M","F","M","F")

aa <- data.frame(meth, stat, Gender)
aa

aa$stat

aa[3, "meth"]

aa[3, ]

summary(aa$stat)

aa[aa$stat > 75, ]


aa[aa$Gender == "F", ]

aa[aa$meth > 70 & aa$stat > 80, ]

aa[aa$meth > 70 | aa$stat > 80, ]

aa[aa$Gender != "M", ]

aa$meth[aa$stat > 65]

mean(aa$meth)

sd(aa$stat)
