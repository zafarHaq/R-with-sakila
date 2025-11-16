source("load_data.R")

inv_rental <- merge(
  inventory,
  rental[, .(inventory_id, rental_id)],
  by = "inventory_id",
  all.x = TRUE
)

film_rent <- merge(
  film,
  inv_rental,
  by = "film_id",
  all.x = TRUE
)

result6 <- film_rent[is.na(rental_id), .(film_id, title)]

print(result6)
