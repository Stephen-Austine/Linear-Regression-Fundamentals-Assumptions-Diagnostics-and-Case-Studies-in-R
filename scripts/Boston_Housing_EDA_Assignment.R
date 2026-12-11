
# 1
data <- read.csv("/Users/stephen/Desktop/today/BostonHousing.csv")

# 2
boston_df<-as.data.frame(data)

#3
head(boston_df)

# 4. Describe the Dataset
# (a) Instances and Attributes
a <- nrow(boston_df)
b <- ncol(boston_df)
cat("Total Instances:", a, "\n")
cat("Total Attributes:", b, "\n")

#b
str(boston_df)

#c
colSums(is.na(boston_df))

#d
#(MEDV) Median value of owner-occupied homes in $1000s

#5 
summary(boston_df)

#6
summary(boston_df$crim)

#8
library("GGally")
library("ggplot2")
ggpairs(boston_df, columns=1:14, title = "pairwise plot")

#9
# Load necessary libraries
library(corrplot)


correlation_matrix <- cor(boston_df)

# Plot the correlation heatmap
corrplot(correlation_matrix, method = "color", type = "upper", 
         tl.col = "black", tl.srt = 45, addCoef.col = "black", 
         number.cex = 0.7, title = "Correlation Heatmap of Boston Dataset", 
         mar = c(0, 0, 2, 0))
#10 
# Find the correlation of each feature with "medv"
medv_correlation <- abs(correlation_matrix[, "medv"])

# Sort features based on correlation
sorted_correlation <- sort(medv_correlation, decreasing = TRUE)

# Select top 3 most important features
most_important_features <- names(sorted_correlation[2:4])
cat("Most Important Features:", most_important_features, "\n")

#11
# Select top 3 Features to be dropped
least_important_features <- names(sorted_correlation[(length(sorted_correlation)-2):length(sorted_correlation)])

cat("Features to be dropped:", least_important_features, "\n")





