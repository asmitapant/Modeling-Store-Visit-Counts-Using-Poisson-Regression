# Simulated dataset
store_data <- data.frame(
  Visits = c(23, 45, 12, 50, 38, 26, 9, 60, 41, 18),
  AdBudget = c(2000, 5000, 1500, 5500, 4000, 2500, 1000, 6000, 4200, 1800),
  LocationType = factor(c("Urban", "Urban", "Rural", "Urban", "Urban", 
                          "Suburban", "Rural", "Urban", "Suburban", "Rural"))
)
# Fit Poisson regression model
poisson_model <- glm(Visits ~ AdBudget + LocationType,
                     data = store_data,
                     family = poisson)

# Summary of model
summary(poisson_model)

# Predict visits for new data
new_store <- data.frame(
  AdBudget = c(3000, 4800),
  LocationType = factor(c("Suburban", "Urban"),
                        levels = levels(store_data$LocationType))
)

predict(poisson_model, new_store, type = "response")