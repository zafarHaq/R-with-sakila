source("load_data.R")

customer_store <- merge(
  customer[, .(customer_id, first_name, last_name, store_id)],
  store[, .(store_id, address_id)],  # store_id + store's address
  by = "store_id",
  all.x = TRUE
)

customer_store_address <- merge(
  customer_store,
  address[, .(address_id, address)],
  by = "address_id",
  all.x = TRUE
)

result4 <- customer_store_address[
  , .(customer_id, first_name, last_name, store_id, store_address = address)
]

print(result4)