data("iris")


x <- iris$Sepal.Length
y <- iris$Sepal.Width

m <- mean(x)

a <- lm(y~x)
a

cor.test(x, y)

library(ggplot2)

boxplot(x, y)

summary(a)

beta0 <- 3.41895
beta1 <- -0.06188

#y_hat = beta0 +beta1*m + 0.25356
#y_hat

plot(x,y)


summary.aov(a)
