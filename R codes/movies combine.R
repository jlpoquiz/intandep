
library(readr)
library(dplyr)
library(emon)


#############################
########Load datasets########
#############################


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/1")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame with "base0" added to its name
  new_name <- paste0("trends_", year, "base1")
  assign(new_name, get(paste0("trends_", year)))
  
  # Remove the original data frame
  rm(list = paste0("trends_", year))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/1")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame with "base1" added to its name
  new_name <- paste0("trends_", year, "base1")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/2")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame with "base2" added to its name
  new_name <- paste0("trends_", year, "base2")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/3")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base3")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/4")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base4")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/5")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base5")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/6")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base6")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/7")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base7")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/8")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base8")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/9")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base9")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/10")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base10")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/11")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base11")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/12")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base12")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/13")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base13")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/14")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base14")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/15")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base15")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/16")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base16")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/17")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base17")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/18")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base18")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/19")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base19")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/20")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base20")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/21")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base21")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/22")

# Loop through the years 2004 to 2019
for (year in 2004:2016) {
  # Load the Google Trends raw data for the current year
  load(paste0("trends_", year, ".Rda"))
  
  # Rename the loaded data frame 
  new_name <- paste0("trends_", year, "base22")
  assign(new_name, get(paste0("trends_data")))
  
  # Remove the original data frame
  rm(list = paste0("trends_data"))
  
}


#################################
########Combine datasets########
################################


setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/movies data/")


trends_2004_all <- rbind(trends_2004base0,
                         trends_2004base1,
                         trends_2004base2,
                         trends_2004base3,
                         trends_2004base4,
                         trends_2004base5,
                         trends_2004base6,
                         trends_2004base7,
                         trends_2004base8,
                         trends_2004base9,
                         trends_2004base10,
                         trends_2004base11,
                         trends_2004base12,
                         trends_2004base13,
                         trends_2004base14,
                         trends_2004base15,
                         trends_2004base16,
                         trends_2004base17,
                         trends_2004base18,
                         trends_2004base19,
                         trends_2004base20,
                         trends_2004base21,
                         trends_2004base22)
                         
trends_2005_all <- rbind(trends_2005base0,
                         trends_2005base1,
                         trends_2005base2,
                         trends_2005base3,
                         trends_2005base4,
                         trends_2005base5,
                         trends_2005base6,
                         trends_2005base7,
                         trends_2005base8,
                         trends_2005base9,
                         trends_2005base10,
                         trends_2005base11,
                         trends_2005base12,
                         trends_2005base13,
                         trends_2005base14,
                         trends_2005base15,
                         trends_2005base16,
                         trends_2005base17,
                         trends_2005base18,
                         trends_2005base19,
                         trends_2005base20,
                         trends_2005base21,
                         trends_2005base22)

trends_2006_all <- rbind(trends_2006base0,
                         trends_2006base1,
                         trends_2006base2,
                         trends_2006base3,
                         trends_2006base4,
                         trends_2006base5,
                         trends_2006base6,
                         trends_2006base7,
                         trends_2006base8,
                         trends_2006base9,
                         trends_2006base10,
                         trends_2006base11,
                         trends_2006base12,
                         trends_2006base13,
                         trends_2006base14,
                         trends_2006base15,
                         trends_2006base16,
                         trends_2006base17,
                         trends_2006base18,
                         trends_2006base19,
                         trends_2006base20,
                         trends_2006base21,
                         trends_2006base22)

trends_2007_all <- rbind(trends_2007base0,
                         trends_2007base1,
                         trends_2007base2,
                         trends_2007base3,
                         trends_2007base4,
                         trends_2007base5,
                         trends_2007base6,
                         trends_2007base7,
                         trends_2007base8,
                         trends_2007base9,
                         trends_2007base10,
                         trends_2007base11,
                         trends_2007base12,
                         trends_2007base13,
                         trends_2007base14,
                         trends_2007base15,
                         trends_2007base16,
                         trends_2007base17,
                         trends_2007base18,
                         trends_2007base19,
                         trends_2007base20,
                         trends_2007base21,
                         trends_2007base22)

trends_2008_all <- rbind(trends_2008base0,
                         trends_2008base1,
                         trends_2008base2,
                         trends_2008base3,
                         trends_2008base4,
                         trends_2008base5,
                         trends_2008base6,
                         trends_2008base7,
                         trends_2008base8,
                         trends_2008base9,
                         trends_2008base10,
                         trends_2008base11,
                         trends_2008base12,
                         trends_2008base13,
                         trends_2008base14,
                         trends_2008base15,
                         trends_2008base16,
                         trends_2008base17,
                         trends_2008base18,
                         trends_2008base19,
                         trends_2008base20,
                         trends_2008base21,
                         trends_2008base22)

trends_2009_all <- rbind(trends_2009base0,
                         trends_2009base1,
                         trends_2009base2,
                         trends_2009base3,
                         trends_2009base4,
                         trends_2009base5,
                         trends_2009base6,
                         trends_2009base7,
                         trends_2009base8,
                         trends_2009base9,
                         trends_2009base10,
                         trends_2009base11,
                         trends_2009base12,
                         trends_2009base13,
                         trends_2009base14,
                         trends_2009base15,
                         trends_2009base16,
                         trends_2009base17,
                         trends_2009base18,
                         trends_2009base19,
                         trends_2009base20,
                         trends_2009base21,
                         trends_2009base22)

trends_2010_all <- rbind(trends_2010base0,
                         trends_2010base1,
                         trends_2010base2,
                         trends_2010base3,
                         trends_2010base4,
                         trends_2010base5,
                         trends_2010base6,
                         trends_2010base7,
                         trends_2010base8,
                         trends_2010base9,
                         trends_2010base10,
                         trends_2010base11,
                         trends_2010base12,
                         trends_2010base13,
                         trends_2010base14,
                         trends_2010base15,
                         trends_2010base16,
                         trends_2010base17,
                         trends_2010base18,
                         trends_2010base19,
                         trends_2010base20,
                         trends_2010base21,
                         trends_2010base22)

trends_2011_all <- rbind(trends_2011base0,
                         trends_2011base1,
                         trends_2011base2,
                         trends_2011base3,
                         trends_2011base4,
                         trends_2011base5,
                         trends_2011base6,
                         trends_2011base7,
                         trends_2011base8,
                         trends_2011base9,
                         trends_2011base10,
                         trends_2011base11,
                         trends_2011base12,
                         trends_2011base13,
                         trends_2011base14,
                         trends_2011base15,
                         trends_2011base16,
                         trends_2011base17,
                         trends_2011base18,
                         trends_2011base19,
                         trends_2011base20,
                         trends_2011base21,
                         trends_2011base22)

trends_2012_all <- rbind(trends_2012base0,
                         trends_2012base1,
                         trends_2012base2,
                         trends_2012base3,
                         trends_2012base4,
                         trends_2012base5,
                         trends_2012base6,
                         trends_2012base7,
                         trends_2012base8,
                         trends_2012base9,
                         trends_2012base10,
                         trends_2012base11,
                         trends_2012base12,
                         trends_2012base13,
                         trends_2012base14,
                         trends_2012base15,
                         trends_2012base16,
                         trends_2012base17,
                         trends_2012base18,
                         trends_2012base19,
                         trends_2012base20,
                         trends_2012base21,
                         trends_2012base22)

trends_2013_all <- rbind(trends_2013base0,
                         trends_2013base1,
                         trends_2013base2,
                         trends_2013base3,
                         trends_2013base4,
                         trends_2013base5,
                         trends_2013base6,
                         trends_2013base7,
                         trends_2013base8,
                         trends_2013base9,
                         trends_2013base10,
                         trends_2013base11,
                         trends_2013base12,
                         trends_2013base13,
                         trends_2013base14,
                         trends_2013base15,
                         trends_2013base16,
                         trends_2013base17,
                         trends_2013base18,
                         trends_2013base19,
                         trends_2013base20,
                         trends_2013base21,
                         trends_2013base22)

trends_2014_all <- rbind(trends_2014base0,
                         trends_2014base1,
                         trends_2014base2,
                         trends_2014base3,
                         trends_2014base4,
                         trends_2014base5,
                         trends_2014base6,
                         trends_2014base7,
                         trends_2014base8,
                         trends_2014base9,
                         trends_2014base10,
                         trends_2014base11,
                         trends_2014base12,
                         trends_2014base13,
                         trends_2014base14,
                         trends_2014base15,
                         trends_2014base16,
                         trends_2014base17,
                         trends_2014base18,
                         trends_2014base19,
                         trends_2014base20,
                         trends_2014base21,
                         trends_2014base22)

trends_2015_all <- rbind(trends_2015base0,
                         trends_2015base1,
                         trends_2015base2,
                         trends_2015base3,
                         trends_2015base4,
                         trends_2015base5,
                         trends_2015base6,
                         trends_2015base7,
                         trends_2015base8,
                         trends_2015base9,
                         trends_2015base10,
                         trends_2015base11,
                         trends_2015base12,
                         trends_2015base13,
                         trends_2015base14,
                         trends_2015base15,
                         trends_2015base16,
                         trends_2015base17,
                         trends_2015base18,
                         trends_2015base19,
                         trends_2015base20,
                         trends_2015base21,
                         trends_2015base22)

trends_2016_all <- rbind(trends_2016base0,
                         trends_2016base1,
                         trends_2016base2,
                         trends_2016base3,
                         trends_2016base4,
                         trends_2016base5,
                         trends_2016base6,
                         trends_2016base7,
                         trends_2016base8,
                         trends_2016base9,
                         trends_2016base10,
                         trends_2016base11,
                         trends_2016base12,
                         trends_2016base13,
                         trends_2016base14,
                         trends_2016base15,
                         trends_2016base16,
                         trends_2016base17,
                         trends_2016base18,
                         trends_2016base19,
                         trends_2016base20,
                         trends_2016base21,
                         trends_2016base22)

##################################
########Create master file########
##################################

# Loop through the years 2004 to 2016
for (year in 2004:2016) {
  # Construct the dataframe name, e.g., trends_2004_all
  df_name <- paste("trends", year, "all", sep = "_")
  
  # Get the dataframe by name
  current_df <- get(df_name)
  
  # Concatenate date and keyword into a new variable datekey
  current_df$datekey <- paste(current_df$date, current_df$keyword, sep = "")
  
  # Identify and keep only unique rows based on datekey
  unique_rows <- !duplicated(current_df$datekey)
  current_df_unique <- current_df[unique_rows, ]
  
  # Assign the result back to the environment with a new name, e.g., trends_2004_all_unique
  unique_df_name <- paste(df_name, "unique", sep = "_")
  assign(unique_df_name, current_df_unique)
}

######count

# Create an empty list to store unique dataframes
unique_dfs_list <- list()

# Loop through the years 2004 to 2016
for (year in 2004:2016) {
  # Construct the dataframe name, e.g., trends_2004_all
  df_name <- paste("trends", year, "all", sep = "_")
  
  # Get the dataframe by name
  current_df <- get(df_name)
  
  # Identify and keep only unique rows based on datekey
  unique_rows <- !duplicated(current_df$keyword)
  current_df_unique <- current_df[unique_rows, ]
  
  # Assign the result back to the environment with a new name, e.g., trends_2004
  unique_df_name <- paste(df_name, "names", sep = "_")
  assign(unique_df_name, current_df_unique)
  
  # Store the unique dataframe in the list
  unique_dfs_list[[year - 2003]] <- current_df_unique
}

# Create a summary dataframe showing the number of unique keywords per year
summary_df <- data.frame(
  Year = 2004:2016,
  UniqueKeywordsCount = sapply(unique_dfs_list, function(df) nrow(df))
)

# Print or use the summary_df as needed
print(summary_df)


################################
########Combine datasets########
################################



# Loop through the years 2004 to 2016
for (year in 2004:2016) {
  # Loop through the base0 to base22 dataframes for the current year
  for (i in 0:22) {
    # Construct the dataframe name, e.g., trends_2004base0
    df_name <- paste("trends_", year, "base", i, sep = "")
    
    # Get the dataframe by name
    current_df <- get(df_name)
    
    # Concatenate date and keyword into a new variable datekey
    current_df$datekey <- paste(current_df$date, current_df$keyword, sep = "")
    
    # Update the original dataframe
    assign(df_name, current_df)
  }
}



# Loop through the years 2004 to 2016
for (year in 2004:2016) {
  # Construct the unique master dataframe name, e.g., trends_2004_all_unique
  unique_df_name <- paste("trends_", year, "_all_unique", sep = "")
  
  # Get the unique master dataframe by name
  master_df <- get(unique_df_name)
  
  # Loop through the base0 to base22 dataframes for the current year
  for (i in 0:22) {
    # Construct the dataframe name, e.g., trends_2004base0
    df_name <- paste("trends_", year, "base", i, sep = "")
    
    # Get the dataframe by name
    current_df <- get(df_name)
    
    # Check if the required columns exist in the current_df
    if ("datekey" %in% colnames(current_df) && "hits" %in% colnames(current_df)) {
      # Merge the current dataframe with the master dataframe using the "datekey" variable
      merged_df <- merge(master_df, current_df[c("datekey", "hits")], by = "datekey", all.x = TRUE)
      
      # Rename the "hits" variable from the current dataframe with a new name (e.g., hit0, hit1, ..., hit22)
      new_col_name <- paste("hit", i, sep = "")
      colnames(merged_df)[colnames(merged_df) == "hits"] <- new_col_name
      
      # Update the master dataframe
      master_df <- merged_df
    } else {
      warning(paste("Required columns are missing in", df_name))
    }
  }
  
  # Assign the updated master dataframe back to the environment
  assign(unique_df_name, master_df)
}


#### sort by keyword

# Loop through the years 2004 to 2016
for (year in 2004:2016) {
  # Construct the dataframe name, e.g., trends_2004_all_unique
  df_name <- paste("trends", year, "all_unique", sep = "_")
  
  # Get the dataframe by name
  current_df <- get(df_name)
  
  # Check if the required columns exist in the current_df
  if ("keyword" %in% colnames(current_df) && "date" %in% colnames(current_df)) {
    # Sort the dataframe by keyword and date
    current_df <- current_df %>%
      arrange(keyword, date)
    
    # Update the dataframe in the environment
    assign(df_name, current_df)
  } else {
    warning(paste("Required columns are missing in", df_name))
  }
}

save(trends_2004_all_unique,				
     trends_2005_all_unique,			
     trends_2006_all_unique,			
     trends_2007_all_unique,			
     trends_2008_all_unique,			
     trends_2009_all_unique,			
     trends_2010_all_unique,			
     trends_2011_all_unique,			
     trends_2012_all_unique,			
     trends_2013_all_unique,			
     trends_2014_all_unique,			
     trends_2015_all_unique,			
     trends_2016_all_unique, file = "trends_all.Rda")			
