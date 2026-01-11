 
######Testing for overdispersion

poisson_model <- glm(numhit ~ t, data = new_trends_sw_allyr_panel, family = poisson)
negbinom_model <- glm.nb(numhit ~ t, data = new_trends_sw_allyr_panel)

lr_test <- lrtest(poisson_model, negbinom_model)

poisson_dev <- deviance(poisson_model)
negbinom_dev <- deviance(negbinom_model)
test_statistic <- abs(poisson_dev - negbinom_dev)
df <- abs(df.residual(poisson_model) - df.residual(negbinom_model))
p_value <- pchisq(test_statistic, df, lower.tail = FALSE)


# Create a data frame with the test results
results <- data.frame(
  Model = c("Poisson", "Negative Binomial"),
  Test_Statistic = c(test_statistic, NA),  # Replace NA if needed
  DF = c(df, NA),  # Replace NA if needed
  P_Value = c(p_value, NA)  # Replace NA if needed
)

# Display the table using stargazer
stargazer(results, type = "text", title = "Likelihood Ratio Test Results", 
          digits = 4, # Number of decimal places
          out = "table.html"  # Output to an HTML file if needed
)

##############################
######Partitioned series######
##############################

# Define the subsets based on release years
trends_2004_2010 = subset(new_trends_sw_allyr, release  <= 2011) #before 2010
trends_2010_2019 = subset(new_trends_sw_allyr, release  >= 2010) #2010 onward

#Creat subsets for before and after 2010


# Estimate the PPML models for each subset
model_poisson_2004_to_2010 <- pglm(numhit ~ t, data = trends_2004_2010, index = c("keyword", "release"), model = c("within"), family = poisson(link = "log"))
model_poisson_2011_to_2016 <- pglm(numhit ~ t, data = trends_2010_2019 , index = c("keyword", "release"), model = c("within"), family = poisson(link = "log"))

# Print the summary of each PPML model
summary(model_poisson_2004_to_2010)
summary(model_poisson_2011_to_2016)


stargazer(coeftest(model_poisson_2004_to_2010), coeftest(model_poisson_2011_to_2016), type = "text", 
          header = FALSE, 
          column.labels = c("Released 2004 to 2010", "Released 2011 to 2016"))


coes<- data.frame(matrix(ncol = 1, nrow = 6))
coes[1,1] <- coef(model_poisson)
coes[2,1] <- coef(model_poisson_2004_to_2010)
coes[3,1] <- coef(model_poisson_2011_to_2016)

coes[4,1] <- ( 1 - (coes[1,1] * -1 ))^12 - 1
coes[5,1] <- ( 1 - (coes[2,1] * -1 ))^12 - 1
coes[6,1] <- ( 1 - (coes[3,1] * -1 ))^12 - 1

byrelease <- data.frame(matrix(ncol = 4, nrow = 3))

colnames(byrelease) <- c("Period", "Monthly", "Annual", "Service Life" )

byrelease$Period  <- c("All Release Dates", "Released 2004 to 2010", "Released 2011 to 2016")

byrelease[1,2] <- round(coef(model_poisson),              3) * -1 * 100
byrelease[2,2] <- round(coef(model_poisson_2004_to_2010), 3) * -1 * 100
byrelease[3,2] <- round(coef(model_poisson_2011_to_2016), 3) * -1 * 100

byrelease[1,3] <- round((( 1 - (coes[1,1] * -1 ))^12 - 1), 3) * -1 * 100
byrelease[2,3] <- round((( 1 - (coes[2,1] * -1 ))^12 - 1), 3) * -1 * 100
byrelease[3,3] <- round((( 1 - (coes[3,1] * -1 ))^12 - 1), 3) * -1 * 100

byrelease[1,4] <- round( 1/(coes[4,1] * -1),    1) 
byrelease[2,4] <- round( 1/(coes[5,1] * -1),    1) 
byrelease[3,4] <- round( 1/(coes[6,1] * -1),    1) 

byrelease

# Export the data frame to a LaTeX table
kable(byrelease, format = "latex", booktabs = TRUE, caption = "Estimates by release dates")








