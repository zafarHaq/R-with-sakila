source("load_data.R")

result1 <- film[
  rating == "PG" & rental_duration > 5,
  .(film_id, title, rating, rental_duration)
]

print(result1)