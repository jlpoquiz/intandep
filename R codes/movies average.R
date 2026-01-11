
library(readr)
library(dplyr)
library(emon)
library(progress)


#############################
########Load datasets########
#############################


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data")

load("trends_all.Rda")

#################################
#########Bind dataframes########
################################


# Initialize an empty list to store dataframes
all_unique_list <- list()


# Loop through the years 2004 to 2016
for (year in 2004:2016) {
  # Construct the dataframe name, e.g., trends_2004_all_unique
  df_name <- paste("trends", year, "all_unique", sep = "_")
  
  # Get the dataframe by name
  current_df <- get(df_name)
  
  # Convert all columns to characters
  current_df <- mutate_all(current_df, as.character)
  
  # Add a "release" column with the current year
  current_df$release <- as.character(year)
  
  # Append the dataframe to the list
  all_unique_list[[df_name]] <- current_df
}

# Combine the dataframes in the list into a single dataframe
trends_all_unique <- bind_rows(all_unique_list, .id = "year")

trends_all_unique <- trends_all_unique %>%
  rename(hit0 = hits.y)

###########################
#Count the number of NAs#
#########################

# Create a table to show count and percentage of NAs for hit0, hit1, ..., hit22
na_table <- data.frame(
  Variable = paste0("hit", 0:22),
  Count = colSums(is.na(trends_all_unique[, paste0("hit", 0:22)])),
  Percentage = colSums(is.na(trends_all_unique[, paste0("hit", 0:22)])) / nrow(trends_all_unique) * 100
)

# Print the table
print(na_table)

########################
#Take the average hits#
#######################


#Conver to numeric
numeric_cols <- grepl("^hit", colnames(trends_all_unique))
trends_all_unique[, numeric_cols] <- lapply(trends_all_unique[, numeric_cols], as.numeric)

#Take mean, standard deviation and CV
trends_all_unique$hits <- rowMeans(trends_all_unique[, numeric_cols], na.rm = TRUE)
trends_all_unique$sthhits <- apply(trends_all_unique[, numeric_cols], 1, sd, na.rm = TRUE)
trends_all_unique$cvhits <- trends_all_unique$sthhits / trends_all_unique$hits

# View the resulting dataframe
head(trends_all_unique)

# Assuming your dataframe is trends_all_unique
result_table <- trends_all_unique %>%
  group_by(release) %>%
  summarize(
    avg_sthhits = mean(sthhits, na.rm = TRUE),
    avg_cvhits = mean(cvhits, na.rm = TRUE)
  ) %>%
  ungroup()

# View the resulting table
print(result_table)


########################
#MAPEs#
#######################

trends_all_unique$mape1 <- abs((trends_all_unique$hit1 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit1 + 1)
trends_all_unique$mape2 <- abs((trends_all_unique$hit2 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit2 + 1)
trends_all_unique$mape3 <- abs((trends_all_unique$hit3 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit3 + 1)
trends_all_unique$mape4 <- abs((trends_all_unique$hit4 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit4 + 1)
trends_all_unique$mape5 <- abs((trends_all_unique$hit5 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit5 + 1)
trends_all_unique$mape6 <- abs((trends_all_unique$hit6 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit6 + 1)
trends_all_unique$mape7 <- abs((trends_all_unique$hit7 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit7 + 1)
trends_all_unique$mape8 <- abs((trends_all_unique$hit8 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit8 + 1)
trends_all_unique$mape9 <- abs((trends_all_unique$hit9 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit9 + 1)
trends_all_unique$mape10 <- abs((trends_all_unique$hit10 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit10 + 1)
trends_all_unique$mape11 <- abs((trends_all_unique$hit11 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit11 + 1)
trends_all_unique$mape12 <- abs((trends_all_unique$hit12 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit12 + 1)
trends_all_unique$mape13 <- abs((trends_all_unique$hit13 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit13 + 1)
trends_all_unique$mape14 <- abs((trends_all_unique$hit14 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit14 + 1)
trends_all_unique$mape15 <- abs((trends_all_unique$hit15 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit15 + 1)
trends_all_unique$mape16 <- abs((trends_all_unique$hit16 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit16 + 1)
trends_all_unique$mape17 <- abs((trends_all_unique$hit17 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit17 + 1)
trends_all_unique$mape18 <- abs((trends_all_unique$hit18 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit18 + 1)
trends_all_unique$mape19 <- abs((trends_all_unique$hit19 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit19 + 1)
trends_all_unique$mape20 <- abs((trends_all_unique$hit20 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit20 + 1)
trends_all_unique$mape21 <- abs((trends_all_unique$hit21 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit21 + 1)
trends_all_unique$mape22 <- abs((trends_all_unique$hit22 + 1) - (trends_all_unique$hits + 1)) / (trends_all_unique$hit22 + 1)

trends_all_unique$amape <- rowMeans(trends_all_unique[, grepl("^mape", colnames(trends_all_unique))], na.rm = TRUE)

# Assuming your dataframe is trends_all_unique
table_mape <- trends_all_unique %>%
  group_by(release) %>%
  summarize(
    avg_sthhits = mean(amape, na.rm = TRUE)
  ) %>%
  ungroup()
