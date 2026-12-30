# **Load NBA player stints by game**

Loads the `nba_game_stints` release: one row per stint, a stretch of one
period with the player on the floor. It has the clock at both ends, the
points and possessions of each side, and the player's own box score in
the stint. A player who stays on through a period break starts a new
stint. The league's own substitution times, without possessions, are in
[`load_nba_stats_game_rotations()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_rotations.md).

## Usage

``` r
load_nba_game_stints(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_game_stints` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_game_stints>,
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

A `hoopR_data` tibble with one row per stint of a player. When both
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
| stint_number | integer | The stint's place among the player's stints in the game, from 1 in game order. A stint is a run of consecutive actions of one period with them on the floor. |
| period | integer | Period of the stint (a stint never spans a period end). |
| clock_in | numeric | Period clock (seconds left) when the stint began: the clock at the action before their first. |
| clock_out | numeric | Period clock (seconds left) when the stint ended: the clock at their last action. |
| seconds | numeric | Game-clock seconds of the stint: the clock that ran into each of its actions. |
| minutes | numeric | Game-clock minutes of the stint (seconds / 60). |
| poss | integer | Offensive possessions that started during the stint (each counted on the lineup at the action that starts it). |
| opp_poss | integer | Defensive possessions that started during the stint, counted as poss is. |
| pts | integer | The team's points during the stint, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts | integer | The opponent's points during the stint, credited as pts is. |
| plus_minus | integer | The stint's +/-: pts - opp_pts. |
| points | integer | Points the player scored: 2 or 3 per made field goal and 1 per made free throw, their own, on the stint's actions. |
| fgm | integer | Field goals made, their own, on the stint's actions. |
| fga | integer | Field goals attempted, their own, on the stint's actions. |
| fg3m | integer | Three-pointers made, their own, on the stint's actions. |
| fg3a | integer | Three-pointers attempted, their own, on the stint's actions. |
| ftm | integer | Free throws made, their own, on the stint's actions. |
| fta | integer | Free throws attempted, their own, on the stint's actions. |
| oreb | integer | Offensive rebounds (a team rebound is no player's), their own, on the stint's actions. |
| dreb | integer | Defensive rebounds (a team rebound is no player's), their own, on the stint's actions. |
| reb | integer | Total rebounds in the stint: oreb + dreb. |
| ast | integer | Assists: made field goals the play-by-play credits them as the passer on, their own, on the stint's actions. |
| stl | integer | Steals, their own, on the stint's actions. |
| blk | integer | Blocked shots, their own, on the stint's actions. |
| tov | integer | Turnovers (a team turnover is no player's), their own, on the stint's actions. |
| pf | integer | Personal fouls (technicals are not counted), their own, on the stint's actions. |

## See also

Other hoopR Loader Functions:
[`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md),
[`load_mbb_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_team_splits.md),
[`load_mbb_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_official_seasons.md),
[`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
[`load_mbb_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_mbb_percentiles.md),
[`load_mbb_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_mbb_rolling_windows.md),
[`load_nba_depthcharts()`](https://hoopR.sportsdataverse.org/reference/load_nba_depthcharts.md),
[`load_nba_game_on_off()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_on_off.md),
[`load_nba_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_player_splits.md),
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
  try(load_nba_game_stints(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 45,406 × 31
#>    season game_id     team_id opp_team_id player_id stint_number period clock_in
#>     <int> <chr>         <int>       <int>     <int>        <int>  <int>    <dbl>
#>  1   2027 0022600001   1.61e9  1610612765    202331            1      1      720
#>  2   2027 0022600001   1.61e9  1610612765    202331            2      2      531
#>  3   2027 0022600001   1.61e9  1610612765    202331            3      3      720
#>  4   2027 0022600001   1.61e9  1610612765    202331            4      4      720
#>  5   2027 0022600001   1.61e9  1610612765    202331            5      4      427
#>  6   2027 0022600001   1.61e9  1610612765   1628369            1      1      720
#>  7   2027 0022600001   1.61e9  1610612765   1628369            2      2      375
#>  8   2027 0022600001   1.61e9  1610612765   1628369            3      3      720
#>  9   2027 0022600001   1.61e9  1610612765   1628369            4      4      454
#> 10   2027 0022600001   1.61e9  1610612765   1628401            1      1      720
#> # ℹ 45,396 more rows
#> # ℹ 23 more variables: clock_out <dbl>, seconds <dbl>, minutes <dbl>,
#> #   poss <int>, opp_poss <int>, pts <int>, opp_pts <int>, plus_minus <int>,
#> #   points <int>, fgm <int>, fga <int>, fg3m <int>, fg3a <int>, ftm <int>,
#> #   fta <int>, oreb <int>, dreb <int>, reb <int>, ast <int>, stl <int>,
#> #   blk <int>, tov <int>, pf <int>
# }
```
