library(ggplot2)
library(data.table)

source("load_data.R")

# Histogram of rental rates
ggplot(film, aes(x = rental_rate)) +
  geom_histogram(binwidth = 0.3, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Film Rental Rates",
    x = "Rental Rate",
    y = "Number of Films"
  ) +
  theme_minimal()
