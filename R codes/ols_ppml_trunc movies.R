library(plm)
library(lfe)
library(stargazer)
library(ggplot2)
library(coefplot)
library(maxLik)
library(miscTools)
library(pglm)
library(zoo) 
library(lmtest) 
library(coefplot)
library(pglm)
library(MASS)

library(rlang)
library(ggplot2)
library(broom)
library(modelsummary)
library(dplyr)
library(fixest)
library(stringr)
library(extrafont)

library(gridExtra)
library(coefplot)

library(fixest)
library(knitr)
library(xtable)



#setwd("D:/OneDrive/OneDrive - King's College London/research/Estimates/Intangibles/results 2")

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/results 2")

load("intangible set 2.RData") #trimmed dataset

#load("Movie Trends Dataset.RData") #non-trimmed dataset


######################
####Choosing delta####
######################

###delta = 0.5

#Include data of release
new_trends_2004$release <- 2004
new_trends_2005$release <- 2005
new_trends_2006$release <- 2006
new_trends_2007$release <- 2007
new_trends_2008$release <- 2008
new_trends_2009$release <- 2009
new_trends_2010$release <- 2010
new_trends_2011$release <- 2011
new_trends_2012$release <- 2012 
new_trends_2013$release <- 2013 
new_trends_2014$release <- 2014 
new_trends_2015$release <- 2015 
new_trends_2016$release <- 2016 
new_trends_2017$release <- 2017
new_trends_2018$release <- 2018 
new_trends_2019$release <- 2019 



#Combine data set
new_trends_allyr <- rbind(new_trends_2004, new_trends_2005, new_trends_2006, new_trends_2007, new_trends_2008, new_trends_2009, 
                          new_trends_2010, new_trends_2011, new_trends_2012, new_trends_2013, new_trends_2014, new_trends_2015, 
                          new_trends_2016)



#log(hits + d)

d0 = 0.0001
d1 = 0.5
d2 = 1
d3 = 2
d4 = 5

new_trends_allyr$numhitd0 = new_trends_allyr$numhit + d0
new_trends_allyr$numhitd1 = new_trends_allyr$numhit + d1
new_trends_allyr$numhitd2 = new_trends_allyr$numhit + d2
new_trends_allyr$numhitd3 = new_trends_allyr$numhit + d3
new_trends_allyr$numhitd4 = new_trends_allyr$numhit + d4

new_trends_allyr$loghitd0 = log(new_trends_allyr$numhitd0)
new_trends_allyr$loghitd1 = log(new_trends_allyr$numhitd1)
new_trends_allyr$loghitd2 = log(new_trends_allyr$numhitd2)
new_trends_allyr$loghitd3 = log(new_trends_allyr$numhitd3)
new_trends_allyr$loghitd4 = log(new_trends_allyr$numhitd4)

#Ols


model_allyr_d0 <- feols(loghitd0 ~ t | keyword + release, data = new_trends_allyr)

summary(model_allyr_d0)

model_allyr_d1 <- feols(loghitd1 ~ t | keyword + release, data = new_trends_allyr)

summary(model_allyr_d1)

model_allyr_d2 <- feols(loghitd2 ~ t | keyword + release, data = new_trends_allyr)

summary(model_allyr_d2)

model_allyr_d3 <- feols(loghitd3 ~ t | keyword + release, data = new_trends_allyr)

summary(model_allyr_d3)

model_allyr_d4 <- feols(loghitd4 ~ t | keyword + release, data = new_trends_allyr)

summary(model_allyr_d4)


stargazer(coeftest(model_allyr_d0), coeftest(model_allyr_d1), coeftest(model_allyr_d2), type = "text", 
          header = FALSE, 
          column.labels = c("Delta = 0.0001", "Delta = 0.5", "Delta = 1"))

stargazer(coeftest(model_allyr_d0), coeftest(model_allyr_d1), coeftest(model_allyr_d2), type = "latex", 
          header = FALSE, 
          column.labels = c("Delta = 0.01", "Delta = 0.5", "Delta = 1"))

stargazer(coeftest(model_allyr_d2), coeftest(model_allyr_d3), coeftest(model_allyr_d4), type = "text", 
          header = FALSE, 
          column.labels = c("Delta = 1", "Delta = 2", "Delta = 5"))

################################
#########Choosing delta########
###############################

# Create empty vectors to store coefficients and confidence intervals
coeff_t_values <- numeric(0)
lower_ci_values <- numeric(0)
upper_ci_values <- numeric(0)

# Loop through different values of d
for (d in 0.5:200) {
  # Create new variables with the specified d
  new_trends_allyr$numhitd <- new_trends_allyr$numhit + d
  new_trends_allyr$loghitd <- log(new_trends_allyr$numhitd)
  
  # Fit the model
  model_allyr_d <- feols(loghitd ~ t | keyword + release, data = new_trends_allyr)
  
  # Extract coefficients for t
  coef_t <- coef(model_allyr_d)["t"]
  
  # Calculate confidence intervals
  ci <- confint(model_allyr_d)["t", ]
  
  # Append coefficients and confidence intervals to the vectors
  coeff_t_values <- c(coeff_t_values, coef_t)
  lower_ci_values <- c(lower_ci_values, ci[1])
  upper_ci_values <- c(upper_ci_values, ci[2])
}

# Create a sequence from 1 to 100 for the x-axis
x_values <- 0.5:200

# Create a plot
plot(x_values, coeff_t_values, type = "n", xlab = "Delta values", ylab = "Coefficient (t)", 
     main = "Change in Coefficient (t) with Different Values of Delta")

# Add a horizontal line at the average coefficient value


abline(h = median(coeff_t_values), col = "red")

# Add shaded confidence intervals as a lighter blue ribbon
polygon(c(x_values, rev(x_values)), c(lower_ci_values, rev(upper_ci_values)), col = rgb(0, 0, 1, alpha = 0.3), border = NA)

# Add confidence intervals as lines on top of the ribbon
lines(x_values, lower_ci_values, col = "blue")
lines(x_values, upper_ci_values, col = "blue")

# Add point estimates as red lines connecting the points
lines(x_values, coeff_t_values, col = "red")

abline(h = min(coeff_t_values), col = "green")

#5.19 x 7
ggsave("coefdelta.pdf", width = 8.5, height = 6, units = "in")


#####################################
####Inverse hyperbolic functions####
#####################################

new_trends_allyr$numhitihs = log( new_trends_allyr$numhit + sqrt(new_trends_allyr$numhit^2 + 1) )

model_allyr_ihs <- feols(numhitihs ~ t | keyword + release, data = new_trends_allyr)

summary(model_allyr_ihs)


#https://marcfbellemare.com/wordpress/12856

##################################
####PPML and Negative Binomial####
##################################

# Convert data to panel data format
new_trends_allyr_panel <- pdata.frame(new_trends_allyr, index = c("keyword", "release"))

# Estimate the PPML model
model_poisson <- pglm(numhit ~ t, data = new_trends_allyr_panel, index = c("keyword", "release"), model=c("within"), family = poisson(link = "log"))

# Print the summary of the PPML model
summary(model_poisson)

# Estimate the negative binomial model
model_negbinom <- glm.nb(numhit ~ t , data = new_trends_allyr)

# Print the summary of the negative binomial model
summary(model_negbinom)

stargazer(coeftest(model_allyr_d2), coeftest(model_poisson), coeftest(model_negbinom), type = "text", 
          header = FALSE, 
          column.labels = c("OLS Delta = 1", "PPML", "Negative Binomial"))

stargazer(coeftest(model_allyr_d2), coeftest(model_poisson), coeftest(model_negbinom), type = "latex", 
          header = FALSE, 
          column.labels = c("OLS Delta = 1", "PPML", "Negative Binomial"))

stargazer(coeftest(model_allyr_d2), coeftest(model_allyr_ihs), coeftest(model_poisson), type = "text", 
          header = FALSE, 
          column.labels = c("OLS Delta = 1", "IHS", "PPML"))

stargazer(coeftest(model_allyr_d0), coeftest(model_allyr_d2), coeftest(model_poisson), type = "text", 
          header = FALSE, 
          column.labels = c("Delta = 0.0001", "Delta = 1", "PPML"))


stargazer(coeftest(model_allyr_d0), coeftest(model_allyr_d2), coeftest(model_poisson), type = "latex", 
          header = FALSE, 
          column.labels = c("Delta = 0.0001", "Delta = 1", "PPML"))


saveRDS(model_allyr_d2, file = "ols.rds")

saveRDS(model_poisson, file = "ppml.rds")

saveRDS(model_negbinom, file = "nb.rds")

######Testing for overdispersion

poisson_model <- glm(numhit ~ t, data = new_trends_allyr_panel, family = poisson)
negbinom_model <- glm.nb(numhit ~ t, data = new_trends_allyr_panel)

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
trends_2004_2010 = subset(new_trends_allyr, release  <= 2011) #before 2010
trends_2010_2019 = subset(new_trends_allyr, release  >= 2010) #2010 onward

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

#######################
######Imputation######
######################


# Replace 0 values with NA
new_trends_allyr$numhitimput <- new_trends_allyr$numhit

# Replace 0 values with NA
new_trends_allyr$numhitimput[new_trends_allyr$numhitimput == 0] <- NA

new_trends_allyr %>%
  group_by(keyword) %>%
  mutate_at(vars(matches("numhitimput")), list(interp=na.approx), na.rm=FALSE)

