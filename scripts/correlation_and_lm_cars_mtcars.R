#QUESTION 3
head(cars)
cars
y<-cars$dist
x<-cars$speed

#model
model<-lm(y~x)
model

cor.test(x,y)

plot(model,1)
plot(model,2)
plot(model,3)
plot(model,4)

#explain above

#QUESTION 4
modelx<-lm(mtcars$mpg~mtcars$wt,data=mtcars)
modelx
cor.test(mtcars$mpg,mtcars$wt)

# Create a scatter plot
plot(mtcars$wt, mtcars$mpg, 
     xlab = "Weight", ylab = "Miles per Gallon", 
     main = "Scatter Plot of Weight vs. Miles per Gallon")

plot(modelx,1)
plot(modelx,2)
plot(modelx,3)
plot(modelx,4)
#explain above

#check how to fit the line of best fit on the scatter plot
# Fit a linear regression model
fit <- lm(mpg ~ wt, data = mtcars)

# Add the regression line to the plot
abline(fit, col = "red")

