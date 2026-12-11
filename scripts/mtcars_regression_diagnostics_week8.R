mtcars
sapply(mtcars, function (x)sum(is.na(x)))
model1<-lm(mpg~wt+hp,data = mtcars)
summary(model1)

# Load data
data(mtcars)

# Fit the model
model <- lm(mpg ~ wt, data = mtcars)

# Linearity
#Test by examining residual vs fitted plots
# If the residuals are randomly scattered around zero 
#with no discernible pattern, the linearity assumption is satisfied.
plot(model, which = 1)

# Normality
#Tested by observing Q-Q plots of residuals 
#If the points lie approximately along the reference line, the normality assumption is satisfied.
plot(model, which = 2)

#Another way to test for normality is using Shapiro walk test.
#A p-value greater than 0.05 suggests that the residuals are normally distributed.
shapiro.test(residuals(model))


# Independence
#A p-value greater than 0.05 suggests that 
#there is no significant autocorrelation, supporting the independence assumption.
library(lmtest)
dwtest(model)

# Homoscedasticity
# can be tested by observing Scale-Location plot
#If the residuals are evenly spread across the range of fitted values, 
#the homoscedasticity assumption is satisfied.
plot(model, which = 3)

#Another test can be performed using Breusch-Pagan test
# A p-value of above 0.05 shows the residuals are homoscedasic
bptest(model)
