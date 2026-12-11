# Load required packages
library(ggplot2)
library(car)
library(magrittr)

# Load data
data("Prestige")

# Run the model
Model <- lm(prestige ~ education + income, data = Prestige)

# Assess assumptions

# a) Assumption 1 – Linearity of relationship

# Plot residuals vs. fitted values to check for linearity
plot(Model, which = 1)

# Interpretation: If the plot shows a random scatter around the zero line, the linearity assumption is met.

# b) Assumption 2 – Independence of variables

# Check for multicollinearity using variance inflation factor (VIF)
vif_values <- car::vif(Model)

# Print VIF values
print(vif_values)

# Interpretation: If VIF values are less than 10, it suggests that there is no severe multicollinearity.

# c) Assumption 3 – Normal distribution of residuals

# Plot histogram of residuals
hist(Model$residuals)

# Check for normality using Q-Q plot
qqnorm(Model$residuals)
qqline(Model$residuals)

# Interpretation: If the histogram appears to be approximately normally distributed and the Q-Q plot shows the points close to the straight line, the normality assumption is met.

# d) Assumption 4 – Homoscedasticity or equal variance of residuals

# Plot residuals vs. fitted values to check for homoscedasticity
plot(Model, which = 3)

# Interpretation: If the plot shows a random scatter around the zero line without any pattern, the homoscedasticity assumption is met.
