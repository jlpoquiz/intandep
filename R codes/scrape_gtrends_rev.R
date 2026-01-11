library(rvest)
library(dplyr)
library(magrittr)
library(plyr)
library(qpcR)
library(readr)
library(purrr)
library(curl)
library(httr)
library(lubridate)


library("curl")
library("gtrendsR")
library("readr")
library("purrr")
library("rvest")
library("dplyr")
library("plyr")
library("qpcR")


#setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/List")

#setwd("D:/OneDrive/OneDrive - King's College London/research/Estimates/Intangibles/List")

#setwd("D:/OneDrive/OneDrive - King's College London/research/Estimates/Intangibles/revgtrends 19 Oct 2023")

setwd("C:/Users/k20065105/OneDrive - King's College London/research/Estimates/Intangibles/revgtrends 20 Oct 2023")

load("rev_2004.Rda")
rev_2004 <- rev_data

load("rev_2005.Rda")
rev_2005 <- rev_data

load("rev_2006.Rda")
rev_2006 <- rev_data

load("rev_2007.Rda")
rev_2007 <- rev_data

load("rev_2008.Rda")
rev_2008 <- rev_data

load("rev_2009.Rda")
rev_2009 <- rev_data

load("rev_2010.Rda")
rev_2010 <- rev_data

load("rev_2011.Rda")
rev_2011 <- rev_data

load("rev_2012.Rda")
rev_2012 <- rev_data

load("rev_2013.Rda")
rev_2013 <- rev_data

load("rev_2014.Rda")
rev_2014 <- rev_data

load("rev_2015.Rda")
rev_2015 <- rev_data

load("rev_2016.Rda")
rev_2016 <- rev_data

##Convert date to proper format

rev_2004<- rev_2004%>% mutate(start = mdy(start), end = mdy(end))
rev_2005<- rev_2005%>% mutate(start = mdy(start), end = mdy(end))
rev_2006<- rev_2006%>% mutate(start = mdy(start), end = mdy(end))
rev_2007<- rev_2007%>% mutate(start = mdy(start), end = mdy(end))
rev_2008<- rev_2008%>% mutate(start = mdy(start), end = mdy(end))
rev_2009<- rev_2009%>% mutate(start = mdy(start), end = mdy(end))
rev_2010<- rev_2010%>% mutate(start = mdy(start), end = mdy(end))
rev_2011<- rev_2011%>% mutate(start = mdy(start), end = mdy(end))
rev_2012<- rev_2012%>% mutate(start = mdy(start), end = mdy(end))
rev_2013<- rev_2013%>% mutate(start = mdy(start), end = mdy(end))
rev_2014<- rev_2014%>% mutate(start = mdy(start), end = mdy(end))
rev_2015<- rev_2015%>% mutate(start = mdy(start), end = mdy(end))
rev_2016<- rev_2016%>% mutate(start = mdy(start), end = mdy(end))

###Filter movies not on the same year

rev_2004<- rev_2004 %>% filter(year(start) == 2004)
rev_2005<- rev_2005 %>% filter(year(start) == 2005)
rev_2006<- rev_2006 %>% filter(year(start) == 2006)
rev_2007<- rev_2007 %>% filter(year(start) == 2007)
rev_2008<- rev_2008 %>% filter(year(start) == 2008)
rev_2009<- rev_2009 %>% filter(year(start) == 2009)
rev_2010<- rev_2010 %>% filter(year(start) == 2010)
rev_2011<- rev_2011 %>% filter(year(start) == 2011)
rev_2012<- rev_2012 %>% filter(year(start) == 2012)
rev_2013<- rev_2013 %>% filter(year(start) == 2013)
rev_2014<- rev_2014 %>% filter(year(start) == 2014)
rev_2015<- rev_2015 %>% filter(year(start) == 2015)
rev_2016<- rev_2016 %>% filter(year(start) == 2016)


#Change title to name
colnames(rev_2004)[colnames(rev_2004) == "title"] <- "name"
colnames(rev_2005)[colnames(rev_2005) == "title"] <- "name"
colnames(rev_2006)[colnames(rev_2006) == "title"] <- "name"
colnames(rev_2007)[colnames(rev_2007) == "title"] <- "name"
colnames(rev_2008)[colnames(rev_2008) == "title"] <- "name"
colnames(rev_2009)[colnames(rev_2009) == "title"] <- "name"
colnames(rev_2010)[colnames(rev_2010) == "title"] <- "name"
colnames(rev_2011)[colnames(rev_2011) == "title"] <- "name"
colnames(rev_2012)[colnames(rev_2012) == "title"] <- "name"
colnames(rev_2013)[colnames(rev_2013) == "title"] <- "name"
colnames(rev_2014)[colnames(rev_2014) == "title"] <- "name"
colnames(rev_2015)[colnames(rev_2015) == "title"] <- "name"
colnames(rev_2016)[colnames(rev_2016) == "title"] <- "name"

#Remove duplicate titles

rev_2004<- rev_2004[!duplicated(rev_2004$name), ]
rev_2005<- rev_2005[!duplicated(rev_2005$name), ]
rev_2006<- rev_2006[!duplicated(rev_2006$name), ]
rev_2007<- rev_2007[!duplicated(rev_2007$name), ]
rev_2008<- rev_2008[!duplicated(rev_2008$name), ]
rev_2009<- rev_2009[!duplicated(rev_2009$name), ]
rev_2010<- rev_2010[!duplicated(rev_2010$name), ]
rev_2011<- rev_2011[!duplicated(rev_2011$name), ]
rev_2012<- rev_2012[!duplicated(rev_2012$name), ]
rev_2013<- rev_2013[!duplicated(rev_2013$name), ]
rev_2014<- rev_2014[!duplicated(rev_2014$name), ]
rev_2015<- rev_2015[!duplicated(rev_2015$name), ]
rev_2016<- rev_2016[!duplicated(rev_2016$name), ]

#Remove parenthesis year

rev_2004$name <- sub("\\s*\\(\\d+\\)$", "", rev_2004$name)
rev_2005$name <- sub("\\s*\\(\\d+\\)$", "", rev_2005$name)
rev_2006$name <- sub("\\s*\\(\\d+\\)$", "", rev_2006$name)
rev_2007$name <- sub("\\s*\\(\\d+\\)$", "", rev_2007$name)
rev_2008$name <- sub("\\s*\\(\\d+\\)$", "", rev_2008$name)
rev_2009$name <- sub("\\s*\\(\\d+\\)$", "", rev_2009$name)
rev_2010$name <- sub("\\s*\\(\\d+\\)$", "", rev_2010$name)
rev_2011$name <- sub("\\s*\\(\\d+\\)$", "", rev_2011$name)
rev_2012$name <- sub("\\s*\\(\\d+\\)$", "", rev_2012$name)
rev_2013$name <- sub("\\s*\\(\\d+\\)$", "", rev_2013$name)
rev_2014$name <- sub("\\s*\\(\\d+\\)$", "", rev_2014$name)
rev_2015$name <- sub("\\s*\\(\\d+\\)$", "", rev_2015$name)
rev_2016$name <- sub("\\s*\\(\\d+\\)$", "", rev_2016$name)

#Concatenate start and end date

rev_2004$dates <- paste(rev_2004$start, " ", rev_2004$end, sep = "")
rev_2005$dates <- paste(rev_2005$start, " ", rev_2005$end, sep = "")
rev_2006$dates <- paste(rev_2006$start, " ", rev_2006$end, sep = "")
rev_2007$dates <- paste(rev_2007$start, " ", rev_2007$end, sep = "")
rev_2008$dates <- paste(rev_2008$start, " ", rev_2008$end, sep = "")
rev_2009$dates <- paste(rev_2009$start, " ", rev_2009$end, sep = "")
rev_2010$dates <- paste(rev_2010$start, " ", rev_2010$end, sep = "")
rev_2011$dates <- paste(rev_2011$start, " ", rev_2011$end, sep = "")
rev_2012$dates <- paste(rev_2012$start, " ", rev_2012$end, sep = "")
rev_2013$dates <- paste(rev_2013$start, " ", rev_2013$end, sep = "")
rev_2014$dates <- paste(rev_2014$start, " ", rev_2014$end, sep = "")
rev_2015$dates <- paste(rev_2015$start, " ", rev_2015$end, sep = "")
rev_2016$dates <- paste(rev_2016$start, " ", rev_2016$end, sep = "")

#rev_2004$dates <- paste("'", rev_2004$start, " ", rev_2004$end, "'", sep = "")

#Save as csv

write.csv(rev_2004, "Movies_2004.csv", row.names = FALSE)
write.csv(rev_2005, "Movies_2005.csv", row.names = FALSE)
write.csv(rev_2006, "Movies_2006.csv", row.names = FALSE)
write.csv(rev_2007, "Movies_2007.csv", row.names = FALSE)
write.csv(rev_2008, "Movies_2008.csv", row.names = FALSE)
write.csv(rev_2009, "Movies_2009.csv", row.names = FALSE)
write.csv(rev_2010, "Movies_2010.csv", row.names = FALSE)
write.csv(rev_2011, "Movies_2011.csv", row.names = FALSE)
write.csv(rev_2012, "Movies_2012.csv", row.names = FALSE)
write.csv(rev_2013, "Movies_2013.csv", row.names = FALSE)
write.csv(rev_2014, "Movies_2014.csv", row.names = FALSE)
write.csv(rev_2015, "Movies_2015.csv", row.names = FALSE)
write.csv(rev_2016, "Movies_2016.csv", row.names = FALSE)


#Create dataframe for the lookup of name and dates

title_time_2004 <- data.frame()
title_time_2005 <- data.frame()
title_time_2006 <- data.frame()
title_time_2007 <- data.frame()
title_time_2008 <- data.frame()
title_time_2009 <- data.frame()
title_time_2010 <- data.frame()
title_time_2011 <- data.frame()
title_time_2012 <- data.frame()
title_time_2013 <- data.frame()
title_time_2014 <- data.frame()
title_time_2015 <- data.frame()
title_time_2016 <- data.frame()


title_time_2004<- as.data.frame(paste(rev_2004$name, "2004"))
title_time_2005<- as.data.frame(paste(rev_2005$name, "2005"))
title_time_2006<- as.data.frame(paste(rev_2006$name, "2006"))
title_time_2007<- as.data.frame(paste(rev_2007$name, "2007"))
title_time_2008<- as.data.frame(paste(rev_2008$name, "2008"))
title_time_2009<- as.data.frame(paste(rev_2009$name, "2009"))
title_time_2010<- as.data.frame(paste(rev_2010$name, "2010"))
title_time_2011<- as.data.frame(paste(rev_2011$name, "2011"))
title_time_2012<- as.data.frame(paste(rev_2012$name, "2012"))
title_time_2013<- as.data.frame(paste(rev_2013$name, "2013"))
title_time_2014<- as.data.frame(paste(rev_2014$name, "2014"))
title_time_2015<- as.data.frame(paste(rev_2015$name, "2015"))
title_time_2016<- as.data.frame(paste(rev_2016$name, "2016"))

#Bind tables

title_time_2004 <- cbind(title_time_2004, rev_2004$dates)
title_time_2005 <- cbind(title_time_2005, rev_2005$dates)
title_time_2006 <- cbind(title_time_2006, rev_2006$dates)
title_time_2007 <- cbind(title_time_2007, rev_2007$dates)
title_time_2008 <- cbind(title_time_2008, rev_2008$dates)
title_time_2009 <- cbind(title_time_2009, rev_2009$dates)
title_time_2010 <- cbind(title_time_2010, rev_2010$dates)
title_time_2011 <- cbind(title_time_2011, rev_2011$dates)
title_time_2012 <- cbind(title_time_2012, rev_2012$dates)
title_time_2013 <- cbind(title_time_2013, rev_2013$dates)
title_time_2014 <- cbind(title_time_2014, rev_2014$dates)
title_time_2015 <- cbind(title_time_2015, rev_2015$dates)
title_time_2016 <- cbind(title_time_2016, rev_2016$dates)

#Chang column name

column_names <- c("name", "time")

colnames(title_time_2004) <- column_names
colnames(title_time_2005) <- column_names
colnames(title_time_2006) <- column_names
colnames(title_time_2007) <- column_names
colnames(title_time_2008) <- column_names
colnames(title_time_2009) <- column_names
colnames(title_time_2010) <- column_names
colnames(title_time_2011) <- column_names
colnames(title_time_2012) <- column_names
colnames(title_time_2013) <- column_names
colnames(title_time_2014) <- column_names
colnames(title_time_2015) <- column_names
colnames(title_time_2016) <- column_names

write.csv(title_time_2004,"titles_dates_2004.csv", row.names = FALSE)
write.csv(title_time_2005,"titles_dates_2005.csv", row.names = FALSE)
write.csv(title_time_2006,"titles_dates_2006.csv", row.names = FALSE)
write.csv(title_time_2007,"titles_dates_2007.csv", row.names = FALSE)
write.csv(title_time_2008,"titles_dates_2008.csv", row.names = FALSE)
write.csv(title_time_2009,"titles_dates_2009.csv", row.names = FALSE)
write.csv(title_time_2010,"titles_dates_2010.csv", row.names = FALSE)
write.csv(title_time_2011,"titles_dates_2011.csv", row.names = FALSE)
write.csv(title_time_2012,"titles_dates_2012.csv", row.names = FALSE)
write.csv(title_time_2013,"titles_dates_2013.csv", row.names = FALSE)
write.csv(title_time_2014,"titles_dates_2014.csv", row.names = FALSE)
write.csv(title_time_2015,"titles_dates_2015.csv", row.names = FALSE)
write.csv(title_time_2016,"titles_dates_2016.csv", row.names = FALSE)

save(title_time_2004, file = "title_time_2004.Rda")
save(title_time_2005, file = "title_time_2005.Rda")
save(title_time_2006, file = "title_time_2006.Rda")
save(title_time_2007, file = "title_time_2007.Rda")
save(title_time_2008, file = "title_time_2008.Rda")
save(title_time_2009, file = "title_time_2009.Rda")
save(title_time_2010, file = "title_time_2010.Rda")
save(title_time_2011, file = "title_time_2011.Rda")
save(title_time_2012, file = "title_time_2012.Rda")
save(title_time_2013, file = "title_time_2013.Rda")
save(title_time_2014, file = "title_time_2014.Rda")
save(title_time_2015, file = "title_time_2015.Rda")
save(title_time_2016, file = "title_time_2016.Rda")

title_time <- rbind(title_time_2004, title_time_2005, title_time_2006, title_time_2007, 
                      title_time_2008, title_time_2009, title_time_2010, title_time_2011, title_time_2012, 
                      title_time_2013, title_time_2014, title_time_2015, title_time_2016)

save(title_time, file = "title_time.Rda")

write.csv(title_time,"titles_dates.csv", row.names = FALSE)


############################################

#load lookup list

load("title_time.Rda")

# Add double quotation marks around the entries in the "name" column
title_time$name <- paste0('"', title_time$name, '"')


# Create a function to scrape data for a given year
scrape_data_for_year <- function(year) {
  # Load the list of movies for the current year
  movies <- read.csv(paste0("Movies_", year, ".csv"))
  

  # Create a list of titles combining movie titles and the year of release
  titles <- as.data.frame(paste(movies$name, year))
  
  # Write the titles to a CSV file
  write.csv(titles, paste0("Movies_", year, "_names.csv"), row.names = FALSE)
  
  # Read the titles from the CSV file
  Keyword <- readLines(paste0("Movies_", year, "_names.csv"))
  
  # Create a data frame for keywords
  kword <- as.data.frame(Keyword)
  
  # Initialize a data frame to store trends data
  trends_data <- data.frame()
  
  for (i in Keyword) {
    x2 <- sample(5:8, 1)
    channel <- 'web'
    
    dates <- title_time$time[trimws(title_time$name) == i]
    
    trends <- tryCatch(gtrends(keyword = i, gprop = channel, time = dates, onlyInterest = TRUE, low_search_volume = FALSE), error = function(e) "E")
    
    if (is.character(trends)) {
      trends <- data.frame()
    } else {
      if (is.character(trends)) {
        print("Error i")
      } else {
        Sys.sleep(x2)
      }
    }
    
    x1 <- runif(1, min = 5, max = 50)
    
    Sys.sleep(x1)
    
    trend <- tryCatch(as.data.frame(trends$interest_over_time), error = function(e) "E")
    
    if (is.character(trend)) {
      trend <- data.frame()
    } else {
      if (is.character(trend)) {
        print("Error i")
      } else {
        Sys.sleep(x2)
      }
    }
    
    trends <- rbind.fill(trends, trend)
    
    print(paste("Page:", i))
    
    trends_data <- rbind(trends_data, trends)
  }
  
  # Write the trends data to CSV and Rda files
  write.csv(trends_data, paste0("trends_", year, ".csv"), row.names = FALSE)
  save(trends_data, file = paste0("trends_", year, ".Rda"))
  
  return(trends_data)
}

# Loop through years 2004 to 2019
for (year in 2004:2016) {
  print(paste("Scraping data for year", year))
  scrape_data_for_year(year)
  print(paste("Finished scraping data for year", year))
}