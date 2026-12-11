x<-c(2,4,6,8,10,12)
y<-c(21,27,29,64,86,92)

modely<-lm(y~x)
summary(modely)

plot(modely)