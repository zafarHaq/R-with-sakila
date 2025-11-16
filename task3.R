source("load_data.R")

# Join
film_lang <- merge(
  film, 
  language,
  by.x = "language_id",
  by.y = "language_id"
)

# Count films
result3 <- film_lang[
  , .(total_films = .N),
  by = name
]

print(result3)