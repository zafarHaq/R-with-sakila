library(DBI)
library(RMySQL)
library(data.table)

con <- dbConnect(
  RMySQL::MySQL(),
  dbname   = "sakila",
  host     = "localhost",
  port     = 3306,
  user     = "root",
  password = "Qwer1234"
)

dbListTables(con)

film <- dbReadTable(con, "film")
film <- as.data.table(film)

language <- dbReadTable(con, "language")
language <- as.data.table(language)

customer <- dbReadTable(con, "customer")
customer <- as.data.table(customer)

inventory <- dbReadTable(con, "inventory")
inventory <- as.data.table(inventory)

rental <- dbReadTable(con, "rental")
rental <- as.data.table(rental)

payment <- dbReadTable(con, "payment")
payment <- as.data.table(payment)

staff <- dbReadTable(con, "staff")
staff <- as.data.table(staff)

store <- dbReadTable(con, "store")
store <- as.data.table(store)

address <- dbReadTable(con, "address")
address <- as.data.table(address)
