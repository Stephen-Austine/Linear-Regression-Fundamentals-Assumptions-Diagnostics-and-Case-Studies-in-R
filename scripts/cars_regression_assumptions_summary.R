# assumptions of linear regression
# y_hat = -17.579 + 3.932 + e
# linear regression model is linear in parameters
# mean of residue is 0
# how to check?
# mean(model$residues)
# if above is close to 0 or 0 then assumption is held true for the model
# checking for correlation between the two variables

data("cars")
head(cars)

x <- cars$speed
y <- cars$dist

m <- mean(x)

model <- lm(y~x)
model

summary(cars)

beta0 <- -17.579
beta1 <- 3.932

y_hat <- beta0 + beta1*m
y_hat

mean(model$residuals)

cor(x,y)
cor.test(x, y)

summary(model)

anova(model)

cor.test(cars$speed, cars$dist)
cor(cars$speed, cars$dist)

# homoscodacity of residues/equal variance = par(mfrow = c(2,2))
# set 2 rows and 2 columns
# if most/ all look flat, then homoscodacity can be accepted

par(mfrow=c(2,2))
plot(model)

data("mtcars")
head("mtcars")
par(mfrow=c(2,2))
model1 <- lm(mtcars$mpg~mtcars$disp, data = mtcars)
plot(model1)

model2 <- lm(cars$dist~cars$speed, data = cars)
model2

cor.test(cars$speed, model2$residuals)


# data should be normal when its not skewwed to the left or right