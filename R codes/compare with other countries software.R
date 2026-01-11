
library(plm)
library(lfe)
library(stargazer)
library(ggplot2)
library(coefplot)
library(maxLik)
library(dplyr)
library(tidyverse)
library(ggplot2)
library(knitr)



setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/sw")

coefs <- data.frame(matrix(ncol = 4, nrow = 3))

colnames(coefs) <- c("Model", "Coeff (t)", "Upper CI", "Lower CI")

coefs$Model <- c("OLS", "PPML", "NB")

###OLS

model_ols   <- readRDS("ols.rds")

# Extract coefficients and CI from the PPML model
ols_coef_t <- coef(model_ols)["t"]
ols_ci <- confint(model_ols)["t", ]

# Assign these values to the first row of your matrix
coefs[1, 2] <- ols_coef_t
coefs[1, 3] <- ols_ci[2]  # Upper CI
coefs[1, 4] <- ols_ci[1]  # Lower CI

###PPML

model_poisson   <- readRDS("ppml.rds")

# Extract coefficients and CI from the PPML model
ppml_coef_t <- coef(model_poisson)["t"]
ppml_ci <- confint(model_poisson)["t", ]

# Assign these values to the first row of your matrix
coefs[2, 2] <- ppml_coef_t
coefs[2, 3] <- ppml_ci[2]  # Upper CI
coefs[2, 4] <- ppml_ci[1]  # Lower CI

###Negative binomial

# Extract coefficients and CI from the negative binomial model
negbinom_coef_t <- coef(model_negbinom)["t"]
negbinom_ci <- confint(model_negbinom)["t", ]

# Assign these values to the second row of your matrix
coefs[3, 2] <- negbinom_coef_t
coefs[3, 3] <- negbinom_ci[2]  # Upper CI
coefs[3, 4] <- negbinom_ci[1]  # Lower CI

##Compare with other countries

country_ann <- data.frame(matrix(ncol = 9, nrow = 1))

colnames(country_ann) <- c("OLS", "PPML", "NB", "USA", "Canada", "France", "Germany", "Italy", "UK" )


country_ann$OLS     <-((1 - (coefs[1,2] * -1))^12 - 1 ) * -1
country_ann$PPML    <-((1 - (coefs[2,2] * -1))^12 - 1 ) * -1
country_ann$NB      <-((1 - (coefs[3,2] * -1))^12 - 1 ) * -1

country_ann$USA     <- 0.550
country_ann$Canada  <- 0.330
country_ann$France  <- 0.244
country_ann$Germany <- 0.359
country_ann$Italy   <- 0.325 
country_ann$UK      <- 0.256

country_df <- data.frame(country_ann)

country_annw <- data.frame(matrix(ncol = 2, nrow = 9))

colnames(country_annw) <- c("Country", "Depreciation" )

country_annw$Country <- c("OLS", "PPML", "NB", "UK (ONS)", "US and Canada (Packaged)", "US and Canada (Custom Software*)", "France", "Germany", "Italy")

country_annw[1,2]   <-  (( 1 - (coefs[1,2] * -1 ))^12 - 1) * -1
country_annw[2,2]   <-  (( 1 - (coefs[2,2] * -1 ))^12 - 1) * -1
country_annw[3,2]   <-  (( 1 - (coefs[3,2] * -1 ))^12 - 1) * -1

country_annw[4,2]   <- 0.256 #UK
country_annw[5,2]   <- 0.550 #US Packaged
country_annw[6,2]   <- 0.330 #Custom
country_annw[7,2]   <- 0.244 #France  
country_annw[8,2]   <- 0.359 #Germany
country_annw[9,2]   <- 0.325 #Italy

write.csv(country_annw, "country_annl.csv", row.names = FALSE)

# Add color column
colors <- c(rep("lightblue", 3), "blue", rep("blue", 5))
country_annw$color <- colors

# Create bar plot

comcon <- ggplot(data=country_annw, aes(x=reorder(Country, -Depreciation), y=Depreciation, fill=color)) +
  geom_bar(stat="identity") +
  geom_text(aes(label = sprintf("%.3f", Depreciation)), vjust = -0.1, hjust = -0.1) + # Add data labels
  scale_fill_manual(values=c("green4"="green4", "blue"="blue")) +
  theme_minimal() +
  labs(x="Country", y="Depreciation", title="Comparison of Depreciation by Country") +
  coord_flip() +
  theme(plot.title = element_text(hjust = 0.5, size=14, face="bold"), axis.text.y=element_text(size=12), axis.text.x=element_text(size=12), axis.title=element_text(size=14)) +
  scale_y_continuous(limits = c(0, 1), breaks = seq(0, 1, 0.2)) +
  scale_x_discrete(limits = c("US and Canada (Packaged)", "US and Canada (Custom Software*)", "Germany", "Italy","France", "UK (ONS)", "NB", "PPML", "OLS")) +
  theme(legend.position = "none");comcon

ggsave("compare_country_sw_2.pdf", comcon, width = 8.5, height = 6, units = "in")

#Calculating the implied service life

country_tab <- data.frame(matrix(ncol = 2, nrow = 9))

colnames(country_tab) <- c("Country", "Implied Service Life" )

country_tab$Country <- c("OLS", "PPML", "NB", "UK (ONS)", "US and Canada (Packaged)", "US and Canada (Custom Software*)", "France", "Germany", "Italy")

country_tab[1,2]   <-  round(1/country_annw[1,2], 1)
country_tab[2,2]   <-  round(1/country_annw[2,2], 1)
country_tab[3,2]   <-  round(1/country_annw[3,2], 1)

country_tab[4,2]   <-  round(1/country_annw[4,2], 1)
country_tab[5,2]   <-  round(1/country_annw[5,2], 1)
country_tab[6,2]   <-  round(1/country_annw[6,2], 1)
country_tab[7,2]   <-  round(1/country_annw[7,2], 1)
country_tab[8,2]   <-  round(1/country_annw[8,2], 1)
country_tab[9,2]   <-  round(1/country_annw[9,2], 1)


library(knitr)

# Export the data frame to a LaTeX table
kable(country_tab, format = "latex", booktabs = TRUE, caption = "Implied Service Life by Country")





# Export the data frame to a LaTeX table
kable(country_tab, format = "latex", booktabs = TRUE, caption = "Implied Service Life by Country")
