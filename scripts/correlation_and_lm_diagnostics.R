x<-c(3,7,11,15,18,27)
y<-c(5,11,21,16,16,28)
cor.test(x,y)
modely<-lm(y~x)
modely
plot(modely)

#check how to fit the line of best fit on the scatter plot
# Fit a linear regression model
fit <- lm(mpg ~ wt, data = mtcars)

# Add the regression line to the plot
abline(fit, col = "red")

#there is lack of linearity between residuals and the fitted values

#plotting the QQplot to check for normality

#if the red line passes through the points to form a straight line then there is linearity if not otherwise

plot(modely,1)
plot(modely,2)
plot(modely,3)
plot(modely,4)
#explaining the above
#Let's break down what each of these commands does and what the resulting output would be in R-Studio:

#1. `x <- c(3, 7, 11, 15, 18, 27)` and `y <- c(5, 11, 21, 16, 16, 28)`:
#  - These commands create two vectors, `x` and `y`, with the provided values.

#2. `cor.test(x, y)`:
#  - This command performs a correlation test between the vectors `x` and `y`, providing information about the strength and direction of their linear relationship, along with a hypothesis test for the correlation coefficient.
#- The output includes correlation coefficient, p-value, and confidence intervals.

#3. `modely <- lm(y ~ x)`:
#  - This command fits a linear regression model where `y` is regressed on `x`.
#- The output is a linear regression model object (`modely`) that contains coefficients, residuals, fitted values, and other relevant information about the model.

#4. `modely`:
#  - Typing the name of the model object (`modely`) in R-Studio will display the summary of the linear regression model, which includes coefficients, R-squared value, adjusted R-squared value, F-statistic, and p-value for the overall model significance, among other details.

#5. `plot(modely)`:
#  - This command generates a set of diagnostic plots for the linear regression model `modely`, including a plot of residuals against fitted values, a Q-Q plot of residuals, a scale-location plot, and a plot of residuals against leverage.

#6. `plot(modely, 1)`, `plot(modely, 2)`, `plot(modely, 3)`, `plot(modely, 4)`:
#  - These commands generate individual diagnostic plots for the linear regression model `modely`. Each plot corresponds to a specific diagnostic plot described above:
#- `plot(modely, 1)`: Residuals vs Fitted.(used to check linearity of the data)
#- `plot(modely, 2)`: Normal Q-Q.(used to check for normality of the data)
#- `plot(modely, 3)`: Scale-Location(used to check for scale location and homoscodasticity)
#- `plot(modely, 4)`: Cook's distance(auto-corelation).(looks for independent assumption)
