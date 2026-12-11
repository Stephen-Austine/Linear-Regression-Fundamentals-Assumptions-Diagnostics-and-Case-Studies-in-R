xy_df_model <- lm(xy_df$y~xy_df$x,data = xy_df)
plot(xy_df_model,1)

⁠ Check for linearity of the data, if the line is approximately horizontal the data is linear. 
Else non linear
⁠{r}
plot(xy_df_model,2)

⁠ QQ plot is used to check for normality, if it approximately follows a straight line the data is normal. 
Else it is skewed
⁠{r}
plot(xy_df_model,3)

⁠ Tests for homoscedasticity, shows the residual spread along the range of the predictors.
If a horizontal line with equal spread points are present ~
  ⁠{r}
plot(xy_df_model,5)
```
Test for auto correlation, Independence assumption between the errors.