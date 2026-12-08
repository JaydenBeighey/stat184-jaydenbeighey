# Downloads the raw data from nflverse and saves it in data/raw.
# Run this once in the Console. The report reads the saved files,
# so it does not need to download anything.

library(tidyverse)
library(nflreadr)

games_raw <- load_schedules(2002:2025)
teams_raw <- load_teams()

write_csv(games_raw, "data/raw/games.csv")
write_csv(teams_raw, "data/raw/teams.csv")
