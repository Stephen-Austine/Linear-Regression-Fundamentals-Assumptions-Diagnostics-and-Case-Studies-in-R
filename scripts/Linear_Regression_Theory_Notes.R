#In linear regression we consider the frequency distribution of one variable(y) at each of several levels of a second variable.
#y is the dependent variable
#x is known as the independent variable
#dependent variable can be one while independent variables can be many
# simple linear regression has only one dependent and one independent variable
# before checking for linearity we first check for correlation. to check for correlation from data we first create a scatterplot.
# the goal of a regression is to draw the line of bestfit through the points.
# the line of best fit, fits y = bo + b1x + € where, bo is the y- intercept and b1 is the slope(gradient) and € is the error.

#Effects

x= c(2, 4, 6, 8, 10, 12)
y= c(21,27,29,64,86,92)

#***

x1<-mean(x)
y1<-mean(y)

xy=c(x*y)
a=(x-x1)
b=(y-y1)
c=(x-x1)**2
d=(y-y1)**2
e=(y-y1)*(x-x1)

tablem <- data.frame(x,y)
# Print the table
print(tablem)

plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis")

data.frame(x,y,xy,a,b,c,d,e)
cor.test(x,y) # this gives a strong positive correlation

beta1=(sum(e))/(sum(c))# gradient
beta1

beta0=y1-beta1*x1 #y intercept
beta0

#equation is y=beta0 + beta1 that is y =  -3.533333 + 8.1x

#***

# all of (#***) the above can be done as: model<-lm(sales~test_scores), where model is the variable name.
