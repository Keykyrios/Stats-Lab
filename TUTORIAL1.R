### Q1: Sequences of Dates
# (a) All dates in September 2025
seq(as.Date("2025-09-01"), as.Date("2025-09-30"), by="day")

# (b) Every Monday in September 2025
sep_days <- seq(as.Date("2025-09-01"), as.Date("2025-09-30"), by="day")
sep_days[weekdays(sep_days)=="Monday"]

# (c) First day of each month in 2025
seq(as.Date("2025-01-01"), as.Date("2025-12-01"), by="month")

# (d) Alternate days between 15 Sept 2025 and 25 Sept 2025
seq(as.Date("2025-09-15"), as.Date("2025-09-25"), by="2 days")

# (e) Dates every 45 days in 2025
seq(as.Date("2025-01-01"), as.Date("2025-12-31"), by="45 days")

# (f) First day of each year from 2010 to 2025
seq(as.Date("2010-01-01"), as.Date("2025-01-01"), by="year")


### Q2: Sequences of Letters
# (a) Letters of your name (example: "ram")
c("r","a","m")

# (b) Every third letter in lowercase alphabets
letters[seq(1,26,3)]

# (c) Alternative letters in uppercase alphabets
LETTERS[seq(1,26,2)]

# (d) Vowels
c("a","e","i","o","u")

# (e) "e" "d" "c" "b" "a"
c("e","d","c","b","a")


### Q3: Sorting
# (a) Ascending order of numbers
sort(c(6,4,7,2,4,6,1,4,6,8,1))

# (b) Alphabetical order of characters
sort(c("dog","apple","cat","ball"))


### Q4: Outputs of order()
# (a)
order(c(12, 4, 18, 7, 10), decreasing=TRUE)

# (b)
order(c("dog","apple","cat","ball"), decreasing=TRUE)


mode(c("apple","banana","cherry"))   
mode(c(TRUE,FALSE,TRUE))             
mode(matrix(1:4,nrow=2,ncol=2))      
mode(c(2,4,5,6,7,8))                 


### Q6: Create a list
mylist <- list(
  num = 1:10,
  colors = c("Red","Blue","Orange"),
  mat = matrix(1:4,nrow=2,ncol=2),
  logi = c(TRUE,FALSE)
)
mylist


### Q7: Extract from list
mylist$num[3]        
mylist$colors[2]    
mylist$mat[2,1]      
mylist$logi[2]      


### Q8: Replace in list
mylist$num[4] <- 9         
mylist$colors[3] <- "White" 
mylist$mat[1,1] <- 7 
mylist$logi[1] <- FALSE     
mylist

### Q1
# Construct a 2x2 zero matrix
A <- matrix(0, nrow=2, ncol=2)

# Replace diagonal entries by 1 and other entries by 2
diag(A) <- 1
A[A==0] <- 2
A

# (a) Add, Subtract, Multiply, Divide each entry by 2
A + 2
A - 2
A * 2
A / 2

# (b) Add, Subtract, Multiply, Divide first entry of A by 2
A[1,1] + 2
A[1,1] - 2
A[1,1] * 2
A[1,1] / 2

# (c) Matrix with squared entries of A
A_squared_entries <- A^2
A_squared_entries

# (d) Matrix multiplication of A with itself
A_mult <- A %*% A
A_mult

# (e) Check if matrices in (c) and (d) are same
identical(A_squared_entries, A_mult)


### Q2
# Construct 2x2 diagonal matrix
X <- diag(c(84,120))
rownames(X) <- c("row_1","row_2")
colnames(X) <- c("col_1","col_2")
X

# Replace zero entries by 100 and 101
X[X==0] <- c(100,101)
X

# Sums of row entries
rowSums(X)

# Sums of column entries
colSums(X)

# Means of row entries
rowMeans(X)

# Means of column entries
colMeans(X)

# Transpose
t(X)

# Inverse
solve(X)

# Eigen values and Eigen vectors
eigen(X)

# Determinant
det(X)

# X multiplied by its transpose
X %*% t(X)

# Transpose of X multiplied by X
t(X) %*% X


### Q3
x <- matrix(nrow=2, ncol=2, data=1:4)
x

# (a) 14 - 3 %*% x
14 - 3 %*% x   # matrix multiplication

# (b) 14 - 3 * x
14 - 3 * x     # element-wise multiplication

# (c) 14 - 3 + x
14 - 3 + x     # element-wise addition


### Q4
# Add 5 to first row, subtract 5 from second row
x[1,] <- x[1,] + 5
x[2,] <- x[2,] - 5
# Q6
# a)
x <- 25
(x < 23) || (x > 55) & (x < 25) & (x > 22) || (x == 50)

# b)
x <- c(2, 3, 7, 8, 9)
(x > 6) & (x < 9)

# c)
x <- 13:28
x[(x > 22) & (x < 27)]

# d)
x <- c(1, 2, 3, 4, 5)
(x[(x > 2) & (x < 5)])^2

# e)
x <- c(15, 18, 20, 25, 16)
y <- c(45, 15, 18, 29, 30)
x != y

# Q7
x <- 23:35
x[(x > 25) & (x <= 30)]


 
