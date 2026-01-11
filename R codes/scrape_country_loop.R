library(rvest)
library(dplyr)
library(magrittr)

# Set your working directory
setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/List")

# Initialize an empty list to store movie links
movie_links <- list()

# Loop through the years from 2004 to 2015
for (year in 2004:2015) {
  # Construct the URL for the current year
  url <- paste0("https://www.imdb.com/search/title/?title_type=feature&year=", year, "-01-01,", year, "-12-31&")
  
  for (page_result in seq(from = 1, to = 1501, by = 50)) {
    link = paste0(url, "start=", page_result, "&ref_=adv_nxt")
    
    html = read_html(link)
    
    # Find the movie titles
    movie_titles <- html %>% html_nodes(".lister-item-header a") %>% html_text()
    
    # Select the "td:nth-child(2)" nodes
    nodes <- html %>% html_nodes("h3.lister-item-header")
    
    # Extract all 'a' tags with 'href' attribute within selected nodes
    links <- nodes %>% html_nodes("a[href]")
    
    # Get the 'href' attributes
    movie_refs <- links %>% html_attr("href")
    
    # Append the current links to the list
    movie_links <- c(movie_links, movie_refs)
    
    print(page_result)
  }
}

#############


# Initialize an empty data frame to store country data
country_data <- data.frame()

for (web in movie_links) {  # Access the elements in the list directly
  url_2 <- paste0("https://www.imdb.com/", web, "/")
  html_2 <- read_html(url_2)
  
  # Find the movie titles
  tit <- html_2 %>% html_nodes("h1 span")
  
  print(tit)
  
  # Find the movie titles
  title <- html_2 %>% html_nodes("h1 span") %>% html_text()  %>% as.data.frame()
  
  # Initialize an empty vector to store the extracted values
  countries <- character(0)
  
  # Loop through the indices from 20 to 100
  for (i in 1:length(html_2 %>% html_nodes("li a"))) {
    country <- html_2 %>%
      html_nodes("li a") %>%
      html_text(trim = TRUE) %>%
      extract2(i) %>%
      as.character()
    
    # Check if the extracted value is one of the desired countries
    if (country %in% c("United States", "United Kingdom", "Germany", "France", "Italy")) {
      countries <- c(countries, country)
    }
  }
  
  # Filter out non-desired values
  filtered_countries <- countries[countries %in% c("United States", "United Kingdom", "Germany", "France", "Italy")]
  
  # Combine matching values into a single cell
  combined_result <- toString(filtered_countries)
  
  # Create a data frame with the combined result
  result_df <- data.frame(Country = combined_result)
  
  title_con <- cbind(title, result_df)
  
  country_data <- rbind(country_data, title_con)
}