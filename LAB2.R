
diet_data <- list(
  A = c(2, 5, 9, 1, 7),
  B = c(3, 3, 1),
  C = c(5, 7, 3, 8)
)
diet_data$B
mean(diet_data$A)
sd(diet_data$C)

#1
date_sep<-seq(as.Date("2025-09-01"),
as.Date("2025-09-30"),
by = "day")
date_sep

#2
monday<-date_sep[
weekdays(date_sep)=="Monday"]
monday


#3
date_2025<-seq(as.Date("2025-01-01"),
as.Date("2025-12-01"),
by = "month")
date_2025

#4
alternate_sep<-seq(as.Date("2025-09-15"),
as.Date("2025-09-25"),
by = "2 days")
alternate_sep

#5
days_2025<-seq(as.Date("2025-01-01"),
as.Date("2025-12-31"),
by = "45 days")
days_2025

#6
days_2025<-seq(as.Date("2000-01-01"),
as.Date("2025-01-01"),
by = "year")
days_2025

# 2.1
name<- "saikiran"
letters_name<-strsplit(name,"")[[1]]
letters_name

#2.2
letters[seq(1,26,by = 3)]

#2.3

LETTERS[seq(1,26,by = 2)]

#2.4
vowels<-c("a","e","i","o","u")
vowels

#2.5
rev(letters[1:5])

#3.1
data<-c(6,4,7,2,4,1,6,8,1)
sort(data)

#3.2
dara<-c("dog","apple","ball","cat")
sort(dara)

#4.1
order(c(12,4,18,7,10),decreasing = TRUE)

#4.2
order(c("dog","apple","ball","cat"),decreasing = TRUE)

#5.1
mode(c("dog","apple","ball","cat"))
mode(c)

#5.2
mode(c(TRUE,FALSE))
#5.3
mode(c(3,4,5))

#6
my_list <- list(
  numbers = 1:10,
  colors = c("red", "blue", "green"),
  mat = matrix(1:4, nrow = 2, ncol = 2),
  logical_values = c(TRUE, FALSE)
)
my_list
my_list$numbers

#7.1
my_list$numbers[3]
#7.2
my_list$colors[2]
#7.3
my_list$mat[2,1]
#7.4
my_list$logical_values[2]

#8.1
my_list$numbers[4]<-9
my_list$numbers
#8.2
my_list$colors[3]<-"white"
my_list$colors

#8.3
my_list$mat[1,1]<-7
my_list$mat

#8.4

my_list$logical_values[1]<-FALSE
my_list$logical_values


#1.1
x<-matrix(0,nrow = 2, ncol = 2)
x

#1.2
A<- matrix(2, nrow = 2, ncol = 2)
diag(A)<- 1
A

#1.3
A+2
A-2
A*2
A/2

#1.4
A1<- A
A1[1,1]<-A1[1,1]+2
A1
A1[1,1]<-A1[1,1]*2
A1
A1[1,1]<-A1[1,1]/2
A1

A1[1,1]<-A1[1,1]-2
A1

#1.5
A2<-A^2
A2

#1.6
c<- A%*%A
c
#2.1
x<- diag(c(84,120),nrow = 2, ncol = 2)
rownames(x)<-c("row_1","row_2")
colnames(x)<-c("col_1","col_2")

x


#2.2
x[1,2]<-100
x[2,1]<- 101
x

#2.3
rowSums(x)
colSums(x)
rowMeans(x)
colMeans(x)

t(x)
solve(x)

eigen(x)
det(x)


x%*%t(x)
t(x)%*%x



#DATAFRAMES

library(MASS)
painters

pd.read("file.csv")
















































