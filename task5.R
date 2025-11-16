source("load_data.R")

payment_staff <- merge(
  payment,
  staff[, .(staff_id, first_name, last_name)],
  by = "staff_id",
  all.x = TRUE
)

result5 <- payment_staff[
  , .(payment_id, amount, payment_date,
      staff_firstname = first_name,
      staff_lastname = last_name)
]

print(result5)
