# Home-Field Advantage in the NFL

STAT 184, Section 004 (Fall 2026) group project by Jayden Beighey (working individually).

## Questions
1. Do NFL home teams win more often than away teams?
2. Did home teams win less in 2020, when there were no fans at most games?

## Files
- `NFL_Home_Field_Advantage.Rmd`: the R Markdown source (all code and writing)
- `NFL_Home_Field_Advantage.html`: the knitted report

## How to run it
Open `NFL_Home_Field_Advantage.Rmd` in RStudio and click **Knit**. You need the `tidyverse` and `nflreadr` packages:

```r
install.packages(c("tidyverse", "nflreadr"))
```

## Data
Game schedules/results and team info from the nflverse `nflreadr` R package (https://nflreadr.nflverse.com). The data loads directly in R, with no account or key needed.

## Main findings
- From 2002 to 2025, home teams won 56.2% of regular-season games.
- In 2020 (no fans), home teams won 50.4%, the lowest of any season.
- A two-proportion test comparing 2020 to the other seasons gave p = 0.067, which is not quite significant at the 0.05 level.
