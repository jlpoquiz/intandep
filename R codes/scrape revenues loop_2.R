library(rvest)
library(dplyr)
library(magrittr)
library(plyr)
library(qpcR)
library(readr)
library(purrr)
library(curl)
library(devtools)
library(httr)

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/List")

# List of years to loop through
years <- 2005:2016

# Loop through the years
for (year in 2006:2016) {
  # Generate the URL for the current year
  url <- paste0("https://www.the-numbers.com/market/", year, "/top-grossing-movies")
  html <- read_html(url)
  
  tryCatch({
    # Find the movie titles
    movie_titles <- html %>% html_nodes("td:nth-child(2)") %>% html_text()  %>% as.data.frame()
    
    # Select the "td:nth-child(2)" nodes
    nodes <- html %>%   html_nodes("td:nth-child(2)")
    
    # Extract all 'a' tags with 'href' attribute within selected nodes
    links <- nodes %>%   html_nodes("a[href]")
    
    # Get the 'href' attributes
    movie_refs <- links %>%   html_attr("href")
    
    movie_refs_df  <- links %>%   html_attr("href") %>% as.data.frame()
    
    # Print the 'href' attributes
    head(movie_refs_df)
    
    # Combine "https://www.the-numbers.com" with each element in movie_refs
    movie_links <- movie_refs
    
    # Create a new list with the combined links
    movie_links <- list(links = movie_links )
    
    # Print the combined list
    print(movie_links)
    
    for (web in movie_links){
      print(movie_links)
    }
    
    
    # Initialize a data frame to store trevenues data
    rev_data <- data.frame()
    
    for (web in movie_links$links) {  # Access the 'links' component of the list
      # Assuming you have already loaded your HTML content into html_2
      url_2 <- paste0("https://www.the-numbers.com/", web, "/")  # Use 'web' directly
      html_2 <- read_html(url_2)
      
      # Initialize an empty list to store the results
      results_list <- list()
      
      # Loop through indices from 20 to 36
      for (i in 1:36) {
        tryCatch({
          # Extract the table at the current index
          table_data <- html_2 %>%
            html_nodes("table") %>%
            extract2(i) %>%
            html_table(fill = TRUE)
          
          # Store the extracted table in the results list
          results_list[[i]] <- table_data
          
          # Print a message indicating successful extraction
          cat("Table ", i, " extracted successfully.\n")
        }, error = function(e) {
          # If an error occurs, print an error message and continue to the next iteration
          print("Error")
        })
      }
      
      # Initialize an empty list to store the data frames
      df_list <- list()
      
      # Loop through the indices and create data frames
      for (i in 1:36) {
        tryCatch(
          {
            # Attempt to create the data frame
            df <- as.data.frame(results_list[[i]])
            
            # Append the data frame to the list
            df_list[[i]] <- df
          },
          error = function(e) {
            # Handle errors (e.g., print an error message and continue)
            cat("Error while processing results_list[[" , i, "]]: ", conditionMessage(e), "\n")
          }
        )
      }
      
      # Initialize a variable to store the result
      selected_df <- NULL
      
      # Loop through the list of dataframes
      for (i in 1:length(df_list)) {
        # Check if the last column is named "Days"
        if ("Days" %in% colnames(df_list[[i]])) {
          selected_df <- df_list[[i]]
          break  # Exit the loop if found
        }
      }
      
      # Add a new column "start" with the first entry from the "Date" column
      selected_df$start <- selected_df$Date[1]
      
      # Add a new column "end" with the last entry from the "Date" column
      selected_df$end <- selected_df$Date[nrow(selected_df)]
      
      # Find the movie titles
      mov_titles <- html_2 %>% html_nodes("#main h1") %>% html_text()  %>% as.data.frame()
      
      # Add a new column "start" with the first entry from the "Date" column
      selected_df$title <- mov_titles[1,1]
      
      if (is.character(selected_df)) {
        selected_df <- data.frame()
      } else {
        if (is.character(selected_df)) {
          print("Error i")
        } else {
        }
      }
      
      tryCatch({
        rev_data <- rbind.fill(rev_data, selected_df)
      }, error = function(e) {
        cat("Error while appending selected_df: ", conditionMessage(e), "\n")
      })
      
      title <- mov_titles[1, 1]
      print(title)
      
      x <- runif(1, min = 5, max = 20)
      Sys.sleep(x) # Sleep for x seconds before making the next request
    }
    
    # Save the dataframe for the current year
    save(rev_data, file = paste0("rev_", year, ".Rda"))
    
  }, error = function(e) {
    # Handle the timeout error by printing a message and moving to the next year
    cat("Connection timeout error for year ", year, ": ", conditionMessage(e), "\n")
    next  # Skip the current iteration and proceed to the next year
  })
}