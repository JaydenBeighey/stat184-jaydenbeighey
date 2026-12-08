# Home-Field Advantage in the NFL

STAT 184, Section 004 (Fall 2026)

**Group members:** Jayden Beighey (working individually)

## Question

Do NFL home teams win more often than away teams, and did they win less in
2020, when there were no fans at most games?

## Data sources

| Data | Source | One row is | License or terms |
|------|--------|------------|------------------|
| NFL game schedules and results, 2002 to 2025 | nflverse, `load_schedules()` in the nflreadr R package: https://nflreadr.nflverse.com | One NFL game | CC-BY 4.0 (free to use with credit to nflverse) |
| NFL team info | nflverse, `load_teams()` in the nflreadr R package: https://nflreadr.nflverse.com | One NFL team | CC-BY 4.0 (free to use with credit to nflverse) |

The raw files are saved in `data/raw`. `R/get_data.R` is the code that
downloaded them.

## Plan

1. **Question:** do home teams win more, and was 2020 (no fans) different?
2. **Data:** NFL games and team info from nflverse.
3. **Steps:**
   - `filter()` to keep regular-season games, not at a neutral site, with no ties.
   - `mutate()` to add whether the home team won, the point margin, and a 2020 marker.
   - `left_join()` the teams data to add each home team's conference (AFC or NFC).
   - Write a function `summarise_home_wins()` and use it with `group_by()` to get
     home win % overall, by season, for 2020 vs. other seasons, and by conference.
   - Use `prop.test()` to test if the home win rate in 2020 is different from the
     other seasons.
   - Graphs: a histogram of point margin, bar charts for 2020 vs. other seasons
     and AFC vs. NFC, and a line chart of home win % by season.

## How to render the report

1. Open `nfl-home-field-advantage.Rproj` in RStudio.
2. Install the packages once in the Console if you don't have them:
   `install.packages(c("tidyverse", "knitr"))`
3. Open `report.qmd`, choose **Session > Restart R**, then click **Render**.

The report reads the saved data in `data/raw`, so it does not need the internet.
To download fresh data, run `R/get_data.R` (this also needs the `nflreadr` package).

## Files

| File | What it is |
|------|------------|
| `report.qmd` | The Quarto report (all code and writing) |
| `report.html` | Rendered report (HTML) |
| `report.docx` | Rendered report (Word) |
| `data/raw/games.csv` | Raw NFL games data |
| `data/raw/teams.csv` | Raw NFL team data |
| `R/get_data.R` | Code that downloaded the raw data |
| `ai-logs/` | AI use log |

## AI use

See the [ai-logs folder](ai-logs/).

## Other code sources

No outside code was adapted besides the documentation for the R packages used.
