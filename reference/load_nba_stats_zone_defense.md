# **Load hoopR NBA zone defense**

Loads the `nba_stats_zone_defense` release: how often each team played
or faced a zone, and points per possession, shot mix, turnovers and
rebounding with and without one, from the `zonedefenseteamleaders`
endpoint of nba.com's "Inside the Game". `type` says which side a row
measures: `defense` is the team playing zone, `offense` is the team
facing one. The current season is refreshed nightly.

Ranks are within a season type and `type`, and 1 is always the highest
value, including for turnover rates and points per possession.

## Usage

``` r
load_nba_stats_zone_defense(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_zone_defense` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_zone_defense>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2026`
  for the 2026-27 season). Published coverage starts at 2025 (2025-26).
  Pass `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per team per season type per `type`.
When both `dbConnection` and `tablename` are supplied, the rows are
appended to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| season_type | character | Season type of the row, `regular-season` or `playoffs`. |
| type | character | Which side the row measures: defense = the team playing zone on its defensive possessions; offense = the team on offense against opponents' zones. Each team has one row per type per season type. |
| team_id | integer | stats.nba.com team id (e.g. 1610612737 = Atlanta Hawks). |
| team_city | character | Team city or region ("Atlanta", "LA"). |
| team_name | character | Team nickname ("Hawks"). |
| team_abbreviation | character | Three-letter team abbreviation ("ATL"). |
| gp | integer | Games the team played in the season type. |
| poss | integer | Total possessions in the sample: the team's defensive possessions when `type` is defense, its offensive possessions when offense. |
| poss_zone | integer | Possessions with a zone defense on the floor: the team's own zone when `type` is defense, opponents' zones when offense. |
| pct_poss_zone | numeric | `poss_zone` / `poss` as a decimal. |
| poss_zone_pts | integer | Points scored on the zone possessions. |
| pts_per_poss_zone | numeric | Points per zone possession, `poss_zone_pts` / `poss_zone`. |
| pct_fga_2pt_zone | numeric | Two-point field-goal attempts as a share of zone possessions, as a decimal; with the three-point share and the turnover share it sums to less than 1. |
| pct_fga_3pt_zone | numeric | Three-point field-goal attempts as a share of zone possessions, as a decimal. |
| pct_tov_zone | numeric | Turnovers per zone possession, as a decimal. |
| dreb_pct_zone | numeric | Defensive rebound percentage on zone possessions, as a decimal (1 - `oreb_pct_zone`; both are 0 when `poss_zone` is 0). |
| oreb_pct_zone | numeric | Offensive rebound percentage on zone possessions, as a decimal. |
| fg_pct_zone | numeric | Field-goal percentage on zone possessions, as a decimal. |
| fg3_pct_zone | numeric | Three-point percentage on zone possessions, as a decimal. |
| pct_poss_no_zone | numeric | Share of possessions with no zone on the floor, as a decimal (1 - `pct_poss_zone`). |
| pts_per_poss_no_zone | numeric | Points per no-zone (man-to-man or other) possession. |
| pct_fga_2pt_no_zone | numeric | Two-point field-goal attempts as a share of no-zone (man-to-man or other) possessions, as a decimal; with the three-point share and the turnover share it sums to less than 1. |
| pct_fga_3pt_no_zone | numeric | Three-point field-goal attempts as a share of no-zone (man-to-man or other) possessions, as a decimal. |
| pct_tov_no_zone | numeric | Turnovers per no-zone (man-to-man or other) possession, as a decimal. |
| dreb_pct_no_zone | numeric | Defensive rebound percentage on no-zone (man-to-man or other) possessions, as a decimal (1 - `oreb_pct_no_zone`). |
| oreb_pct_no_zone | numeric | Offensive rebound percentage on no-zone (man-to-man or other) possessions, as a decimal. |
| fg_pct_no_zone | numeric | Field-goal percentage on no-zone (man-to-man or other) possessions, as a decimal. |
| fg3_pct_no_zone | numeric | Three-point percentage on no-zone (man-to-man or other) possessions, as a decimal. |
| gp_rank | integer | Rank of `gp` among the rows of the same season type and `type` (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| pct_poss_zone_rank | integer | Rank of `pct_poss_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pts_per_poss_zone_rank | integer | Rank of `pts_per_poss_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_fga_2pt_zone_rank | integer | Rank of `pct_fga_2pt_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_fga_3pt_zone_rank | integer | Rank of `pct_fga_3pt_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_tov_zone_rank | integer | Rank of `pct_tov_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| dreb_pct_zone_rank | integer | Rank of `dreb_pct_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| oreb_pct_zone_rank | integer | Rank of `oreb_pct_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| fg_pct_zone_rank | integer | Rank of `fg_pct_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| fg3_pct_zone_rank | integer | Rank of `fg3_pct_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_poss_no_zone_rank | integer | Rank of `pct_poss_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pts_per_poss_no_zone_rank | integer | Rank of `pts_per_poss_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_fga_2pt_no_zone_rank | integer | Rank of `pct_fga_2pt_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_fga_3pt_no_zone_rank | integer | Rank of `pct_fga_3pt_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| pct_tov_no_zone_rank | integer | Rank of `pct_tov_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| dreb_pct_no_zone_rank | integer | Rank of `dreb_pct_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| oreb_pct_no_zone_rank | integer | Rank of `oreb_pct_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| fg_pct_no_zone_rank | integer | Rank of `fg_pct_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| fg3_pct_no_zone_rank | integer | Rank of `fg3_pct_no_zone` among the rows of the same season type and `type` (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_zone_defense()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
[`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
[`load_nba_stats_game_report_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_shots.md),
[`load_nba_stats_game_report_spotlights()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_spotlights.md),
[`load_nba_stats_game_rotations()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_rotations.md),
[`load_nba_stats_handle_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_handle_scores.md),
[`load_nba_stats_hustle`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md),
[`load_nba_stats_injury_report()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_injury_report.md),
[`load_nba_stats_l2m()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_l2m.md),
[`load_nba_stats_leaguedash()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_leaguedash.md),
[`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md),
[`load_nba_stats_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_metric_curves.md),
[`load_nba_stats_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_referee_assignments.md),
[`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md),
[`load_nba_stats_shooting()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shooting.md),
[`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md),
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_zone_defense(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 60 × 48
#>    season season_type  type  team_id team_city team_name team_abbreviation    gp
#>     <int> <chr>        <chr>   <int> <chr>     <chr>     <chr>             <int>
#>  1   2027 regular-sea… defe…  1.61e9 Atlanta   Hawks     ATL                  31
#>  2   2027 regular-sea… defe…  1.61e9 Boston    Celtics   BOS                  32
#>  3   2027 regular-sea… defe…  1.61e9 Brooklyn  Nets      BKN                  32
#>  4   2027 regular-sea… defe…  1.61e9 Charlotte Hornets   CHA                  31
#>  5   2027 regular-sea… defe…  1.61e9 Chicago   Bulls     CHI                  31
#>  6   2027 regular-sea… defe…  1.61e9 Cleveland Cavaliers CLE                  33
#>  7   2027 regular-sea… defe…  1.61e9 Dallas    Mavericks DAL                  30
#>  8   2027 regular-sea… defe…  1.61e9 Denver    Nuggets   DEN                  31
#>  9   2027 regular-sea… defe…  1.61e9 Detroit   Pistons   DET                  32
#> 10   2027 regular-sea… defe…  1.61e9 Golden S… Warriors  GSW                  33
#> # ℹ 50 more rows
#> # ℹ 40 more variables: poss <int>, poss_zone <int>, pct_poss_zone <dbl>,
#> #   poss_zone_pts <int>, pts_per_poss_zone <dbl>, pct_fga_2pt_zone <dbl>,
#> #   pct_fga_3pt_zone <dbl>, pct_tov_zone <dbl>, dreb_pct_zone <dbl>,
#> #   oreb_pct_zone <dbl>, fg_pct_zone <dbl>, fg3_pct_zone <dbl>,
#> #   pct_poss_no_zone <dbl>, pts_per_poss_no_zone <dbl>,
#> #   pct_fga_2pt_no_zone <dbl>, pct_fga_3pt_no_zone <dbl>, …
# }
```
