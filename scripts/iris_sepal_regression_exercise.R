#assignment

data("iris")
#find the sepal width, sepal length

a<-iris$Sepal.Length
b<-iris$Sepal.Width
a
b
x<-mean(a)


iris1<-lm(b~a) #iris1 is the model
iris1

#y_hat =  3.41895 + (-0.06188 * x) + 'Error' from y_hat = beta0 + beta1x + error

beta0<-a
beta1<-b

summary(iris1) # multiple-R is the correlation, a is the gradient such that when negative they are -vely corr if +ve then they sre +vely correlated.

cor.test(a,b)

plot(a,b)

summary.aov(iris1) #analysis of variance, Df is degree of freedom



