students<- data.frame(
  studentid = 1:10,
  Marks1 = sample(30:100, 10),
  Marks2 = sample(30:100, 10),
  Marks3 = sample(30:100, 10)
)
students$Total <- rowSums(students[, 2:4])
students$Average<-students$Total/3
students$Grade<- ifelse(students$Average >= 75, "A",
                        ifelse(students$Average >= 60, "B",
                               ifelse(students$Average >= 40, "C",
                                      "Fail"
                        )))
students$Grade

df_clean <- students[rowSums(is.na(students))<=1, ]
df_clean