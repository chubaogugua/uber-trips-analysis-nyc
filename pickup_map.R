
# Set the working directory
setwd("C:\\Users\\Hp\\Desktop\\WORKSTATION - TEMP\\UBER DATA ANALYSIS AND DATA VISUALIZATION\\UBER DATA")

# Install the package needed
install.packages("ggthemes")

# Load the libraries to use

library(tidyverse)
library(ggplot2)
library(dplyr)
library(lubridate)
library(ggthemes)
library(scales)


# Load in the data

apr <- read.csv("uber-raw-data-apr14.csv")
may <- read.csv("uber-raw-data-may14.csv")
jun <- read.csv("uber-raw-data-jun14.csv")
jul <- read.csv("uber-raw-data-jul14.csv")
aug <- read.csv("uber-raw-data-aug14.csv")
sep <- read.csv("uber-raw-data-sep14.csv")


# Append the data in a single file
uber <- rbind(apr,may,jun,jul,aug,sep)

# Shuffle the rows, so no base is drawn on top of all the others
set.seed(42)
uber <- uber[sample(nrow(uber)), ]

# Check the details of the data
glimpse(uber)

min_lat <- 40.5774
max_lat <- 40.9176
min_long <- -74.15
max_long <- -73.7004

map <- ggplot(uber, aes(x=Lon, y=Lat, color = Base))+
  geom_point(size=0.1)+
  scale_x_continuous(limits = c(min_long,max_long))+
  scale_y_continuous(limits = c(min_lat,max_lat))+
  guides(color = guide_legend(override.aes = list(size = 4)))+
  theme_map()+
  ggtitle("Uber Trips by Base")

# Show the map
map
