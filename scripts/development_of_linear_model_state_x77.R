#exercise 3
data("state")
st<-data.frame(state.x77)
st

model1 <- lm(Life.Exp ~ Population + Income + Illiteracy + Murder + HS.Grad + Area, data = st)
model1

summary(model1)

anova(model1) #Analysis of Variance

mean(model1$residuals)

