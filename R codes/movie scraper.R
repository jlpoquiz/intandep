library(rvest)
library(dplyr)


setwd("D:/OneDrive/OneDrive - King's College London/research/Estimates/Intangibles/List")


movies_2020_gross = data.frame()

for (page_result in seq(from = 1, to = 1501 , by = 50)) {
  link = paste0("https://www.imdb.com/search/title/?title_type=feature&year=2020-01-01,2020-12-31&start=", 
                page_result, "&ref_=adv_nxt")
  
page = read_html(link)
  
  name = page %>% html_nodes(".lister-item-header a") %>% html_text()
  movie_links = page %>% html_nodes(".lister-item-header a") %>%
    html_attr("href") %>% paste("https://www.imdb.com", ., sep="")
  year = page %>% html_nodes(".text-muted.unbold") %>% html_text()
  rating = page %>% html_nodes(".ratings-imdb-rating strong") %>% html_text()
  director = page %>% html_nodes(".text-muted+ p a:nth-child(1)") %>% html_text() %>% as.data.frame()
  run = page %>% html_nodes(".runtime") %>% html_text() %>% as.data.frame()
  genre = page %>% html_nodes(".genre") %>% html_text() %>% as.data.frame()
  
  skip_to_next <- FALSE
  
  movies_2020_1 = tryCatch(rbind(movies_2020, data.frame(name, year, run, rating, director, stringsAsFactors = FALSE)), error = function(e) { skip_to_next <<- TRUE})
  
  # Note that print(b) fails since b doesn't exist
  
  if(skip_to_next) { next }  
  
  print(paste("Page:", page_result))  
}

View(movies_2020_1)

write.csv(movies_2020_1,"Movies_2020_1.csv", row.names = FALSE)
