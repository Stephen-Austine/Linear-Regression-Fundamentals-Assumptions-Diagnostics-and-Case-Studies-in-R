#development of linear model using R
test_scores<-c(40,70,50,60,80,50,90,40,60,60)
sales<-c(2.5,6,4,5,4,2.5,5.5,3,4.5,3)
cor.test(test_scores,sales)

#running linear model(lm)
model<-lm(sales~test_scores)
model

#model equation

#y_hat=beta0+beta1x + error is given as below

#y_hat = 0.75 + (0.05417 * test_scores) + 'Error'

summary(model)

boxplot(sales,test_scores)
scatter.smooth(sales,test_scores)


