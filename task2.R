source("load_data.R")

result2 <- film[
  , .(avg_rental_rate = mean(rental_rate)), 
  by = rating
]

print(result2)