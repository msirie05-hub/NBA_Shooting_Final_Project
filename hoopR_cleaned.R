#Retrieving Data from hoopR dataset, similar to NBA
library(hoopR)
library(tidyverse)

#The seasons that we want
seasons <- c(
  "2021-22",
  "2022-23",
  "2023-24",
  "2024-25",
  "2025-26"
)
#List of all 30 NBA Teams
team_ids <- 1610612737:1610612766

#Empty NBA list that will fill with observations
nba_list <- list()

#Build a data set that has all 30 NBA Teams data over last 5 years
for (s in seasons) {
  for (t in team_ids) {
    
    shots <- nba_shotchartdetail(
      team_id = t,
      player_id = 0,
      season = s,
      season_type = "Regular Season",
      context_measure = "FGA"
    )
    
    nba_list[[paste(s, t)]] <- shots$Shot_Chart_Detail
    #So that the data doesn't over run since there are a lot of observations
    Sys.sleep(3)
  }
}

#Make all data one data set
nba_raw <- bind_rows(nba_list, .id = "SEASON_TEAM")

#Make Season Column just based on years
nba_raw <- nba_raw %>%
  mutate(SEASON = substr(SEASON_TEAM, 1, 7))

#Checking Dimensions in Table
dim(nba_raw)

#Check to make sure 150 teams are represented in the NBA list
length(nba_list)

#Check NBA_raw data
head(nba_raw)

#Make it into a CSV
write_csv(nba_raw, "nba_shots_2021_2026.csv")


