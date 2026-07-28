library(dplyr)
library(ggplot2)

# Sample data frame manipulation
df <- data.frame(
  x = c(1, 2, 3, 4, 5),
  y = c(2, 4, 5, 4, 5)
)

print(df)

# Check LSP autocompletion and diagnostic warnings
                  message("R environment initialized successfully!")

a = 1 

 
my_func <- function( x,y ){
    result = x+y
    unused_var <- 10
  return(result)
}

# jarl-ignore any_is_na: <reason>
y <- any(is.na(x))

# jarl-ignore all_equal: <reason>
if (all.equal(x, y)) {
  print("x and y are equal")
}
z <- any(
  is.na(x)
)

any(is.na(x))

if (all.equal(x, y)) {
  print("x and y are equal")
}
