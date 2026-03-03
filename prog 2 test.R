generate_fib <- function(n){
  fib <- numeric(n)
  fib[1] <- 0
  if(n>1) fib[2] <- 1
  for(i in 3:n){
    fib[i] <- fib[i-1] + fib[i-2]
  }
  return(fib)
}
generate_fib(10)

s <- 1:30
fizzbuzz <- ifelse( s %% 15 == 0, "FizzBuzz",
                    ifelse( s %% 3 == 0, "Fizz",
                            ifelse( s %% 5 == 0, "Buzz",s
)))
fizzbuzz
