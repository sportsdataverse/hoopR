# **Load NBA on-off results by game**

Loads the `nba_game_on_off` release: one row per player and game, with
the team's points, possessions and ratings while the player was on the
floor, while they were off it, and the difference. Every rating has its
sample size in a `_n` column. One game is a small sample: to rate a
season, add up the points and possessions and divide once.

## Usage

``` r
load_nba_game_on_off(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_game_on_off` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_game_on_off>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 1997 (1996-97). Pass `seasons = TRUE` for
  every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per player per game. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, keyed by its END year (2026 for 2025-26). |
| game_id | character | stats.nba.com game id (e.g. 0022500101). |
| team_id | integer | stats.nba.com team id. |
| opp_team_id | integer | The opponent's team id. |
| player_id | integer | stats.nba.com player (person) id. |
| minutes_on | numeric | Game-clock minutes of the team's game with the player on the floor. |
| poss_on | integer | The team's offensive possessions with the player on the floor (a possession belongs to the five on the floor when it starts). |
| opp_poss_on | integer | The team's defensive possessions with the player on the floor. |
| pts_on | integer | The team's points with the player on the floor, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts_on | integer | The opponent's points with the player on the floor, credited as pts_on is. |
| plus_minus_on | integer | pts_on - opp_pts_on. |
| off_rtg_on | numeric | Offensive rating with the player on the floor: pts_on per 100 poss_on; NA with no possessions. |
| def_rtg_on | numeric | Defensive rating with the player on the floor: opp_pts_on per 100 opp_poss_on; NA with no possessions. |
| net_rtg_on | numeric | Net rating with the player on the floor: off_rtg_on - def_rtg_on; NA when either is NA. |
| minutes_off | numeric | Game-clock minutes of the team's game with the player off the floor (the rest of the team's game). |
| poss_off | integer | The team's offensive possessions with the player off the floor (the rest of the team's game) (a possession belongs to the five on the floor when it starts). |
| opp_poss_off | integer | The team's defensive possessions with the player off the floor (the rest of the team's game). |
| pts_off | integer | The team's points with the player off the floor (the rest of the team's game), each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts_off | integer | The opponent's points with the player off the floor (the rest of the team's game), credited as pts_off is. |
| plus_minus_off | integer | pts_off - opp_pts_off. |
| off_rtg_off | numeric | Offensive rating with the player off the floor (the rest of the team's game): pts_off per 100 poss_off; NA with no possessions. |
| def_rtg_off | numeric | Defensive rating with the player off the floor (the rest of the team's game): opp_pts_off per 100 opp_poss_off; NA with no possessions. |
| net_rtg_off | numeric | Net rating with the player off the floor (the rest of the team's game): off_rtg_off - def_rtg_off; NA when either is NA. |
| off_rtg_diff | numeric | On-off offensive rating: off_rtg_on - off_rtg_off; NA when either is NA. |
| def_rtg_diff | numeric | On-off defensive rating: def_rtg_on - def_rtg_off; NA when either is NA. |
| net_rtg_diff | numeric | On-off net rating: net_rtg_on - net_rtg_off; NA when either is NA. |
| off_rtg_on_n | integer | Sample size of off_rtg_on: poss_on. |
| def_rtg_on_n | integer | Sample size of def_rtg_on: opp_poss_on. |
| net_rtg_on_n | integer | Sample size of net_rtg_on: poss_on + opp_poss_on. |
| off_rtg_off_n | integer | Sample size of off_rtg_off: poss_off. |
| def_rtg_off_n | integer | Sample size of def_rtg_off: opp_poss_off. |
| net_rtg_off_n | integer | Sample size of net_rtg_off: poss_off + opp_poss_off. |
| off_rtg_diff_n | integer | Sample size of off_rtg_diff: the smaller of off_rtg_on_n and off_rtg_off_n. |
| def_rtg_diff_n | integer | Sample size of def_rtg_diff: the smaller of def_rtg_on_n and def_rtg_off_n. |
| net_rtg_diff_n | integer | Sample size of net_rtg_diff: the smaller of net_rtg_on_n and net_rtg_off_n. |

## See also

Other hoopR Loader Functions:
[`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md),
[`load_mbb_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_team_splits.md),
[`load_mbb_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_official_seasons.md),
[`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
[`load_mbb_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_mbb_percentiles.md),
[`load_mbb_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_mbb_rolling_windows.md),
[`load_nba_depthcharts()`](https://hoopR.sportsdataverse.org/reference/load_nba_depthcharts.md),
[`load_nba_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_player_splits.md),
[`load_nba_game_stints()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_stints.md),
[`load_nba_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_team_splits.md),
[`load_nba_game_units()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_units.md),
[`load_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/load_nba_injuries.md),
[`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md),
[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_nba_game_on_off(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 10,262 × 35
#>    season game_id   team_id opp_team_id player_id minutes_on poss_on opp_poss_on
#>     <int> <chr>       <int>       <int>     <int>      <dbl>   <int>       <int>
#>  1   2027 00226000…  1.61e9  1610612765    202331      30.6       65          64
#>  2   2027 00226000…  1.61e9  1610612765   1628369      37.8       81          80
#>  3   2027 00226000…  1.61e9  1610612765   1628401      35.9       75          75
#>  4   2027 00226000…  1.61e9  1610612765   1629011      18.1       35          37
#>  5   2027 00226000…  1.61e9  1610612765   1629674      22.1       49          48
#>  6   2027 00226000…  1.61e9  1610612765   1630202      27.5       54          57
#>  7   2027 00226000…  1.61e9  1610612765   1630568       8.36      16          16
#>  8   2027 00226000…  1.61e9  1610612765   1630573      18.2       38          37
#>  9   2027 00226000…  1.61e9  1610612765   1631248      18.2       37          35
#> 10   2027 00226000…  1.61e9  1610612765   1641775      13.5       28          27
#> # ℹ 10,252 more rows
#> # ℹ 27 more variables: pts_on <int>, opp_pts_on <int>, plus_minus_on <int>,
#> #   off_rtg_on <dbl>, def_rtg_on <dbl>, net_rtg_on <dbl>, minutes_off <dbl>,
#> #   poss_off <int>, opp_poss_off <int>, pts_off <int>, opp_pts_off <int>,
#> #   plus_minus_off <int>, off_rtg_off <dbl>, def_rtg_off <dbl>,
#> #   net_rtg_off <dbl>, off_rtg_diff <dbl>, def_rtg_diff <dbl>,
#> #   net_rtg_diff <dbl>, off_rtg_on_n <int>, def_rtg_on_n <int>, …
# }
```
