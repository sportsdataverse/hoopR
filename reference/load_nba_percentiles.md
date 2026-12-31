# **Load the NBA team-game percentiles**

Loads the `espn_nba_percentiles` release: the 1st to 99th percentile of
a season's NBA team-games (regular season and playoffs; the play-in, the
All-Star games and the Cup final are left out). 99 rows a season, one
per percentile (`pctile`), and one column per team-game rate. Each
column is ranked on its own, so a row is not one team's game, and a high
rung of `tov_pct` is a turnover-prone game.

## Usage

``` r
load_nba_percentiles(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_nba_percentiles` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_percentiles>,
published by <https://github.com/sportsdataverse/hoopR-nba-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 1994 (1993-94). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per percentile per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| pctile | numeric | Rung of the ladder, 0.01 to 0.99. Every other cell is the value at that quantile of the season's team-games. |
| pts | numeric | Points scored by a team in a game. |
| possessions | numeric | Estimated possessions in the game. |
| pace | numeric | Possessions per 48 minutes. |
| off_rtg | numeric | Points scored per 100 possessions. |
| net_rtg | numeric | Points scored minus points allowed, per 100 possessions. |
| efg_pct | numeric | Effective field-goal percentage as a fraction, (FGM + 0.5 \* 3PM) / FGA. |
| ts_pct | numeric | True-shooting percentage as a fraction, points / (2 \* (FGA + 0.44 \* FTA)). |
| fg_pct | numeric | Field-goal percentage as a fraction. |
| fg2_pct | numeric | Two-point field-goal percentage as a fraction. |
| fg3_pct | numeric | Three-point field-goal percentage as a fraction. |
| ft_pct | numeric | Free-throw percentage as a fraction. |
| fg3a_rate | numeric | Share of field-goal attempts that were threes. |
| ft_rate | numeric | Free-throw attempts per field-goal attempt. |
| tov_pct | numeric | Share of plays ending in a turnover. A high rung is a turnover-prone game, not a good one. |
| orb_pct | numeric | Share of available offensive rebounds the team took. |
| drb_pct | numeric | Share of available defensive rebounds the team took. |
| ast_pct | numeric | Assists per made field goal. |
| stl_pct | numeric | Steals per opponent possession. |
| blk_pct | numeric | Blocks per opponent two-point attempt. |
| reb | numeric | Offensive plus defensive rebounds by a team in a game. Team rebounds are left out: ESPN counts them in some seasons only. |
| ast | numeric | Assists by a team in a game. |
| stl | numeric | Steals by a team in a game. |
| blk | numeric | Blocks by a team in a game. |
| tov | numeric | Turnovers by a team in a game. |
| season | integer | Season end-year (2026 = the 2025-26 season). |
| team_games | integer | Regular-season and playoff team-games the ladder ranks. |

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
[`load_nba_game_stints()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_stints.md),
[`load_nba_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_team_splits.md),
[`load_nba_game_units()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_units.md),
[`load_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/load_nba_injuries.md),
[`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md),
[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_nba_percentiles(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 99 × 27
#>    pctile   pts possessions  pace off_rtg net_rtg efg_pct ts_pct fg_pct fg2_pct
#>     <dbl> <dbl>       <dbl> <dbl>   <dbl>   <dbl>   <dbl>  <dbl>  <dbl>   <dbl>
#>  1   0.01    85        91.1  91.1    83.7   -38.1   0.393  0.435  0.337   0.372
#>  2   0.02    87        91.6  91.6    89.2   -33.2   0.411  0.458  0.351   0.384
#>  3   0.03    90        92.1  92.1    91.1   -29.5   0.419  0.469  0.363   0.395
#>  4   0.04    91        92.6  92.6    92.1   -27.4   0.430  0.477  0.370   0.407
#>  5   0.05    93        93.5  93.4    93.2   -25.4   0.438  0.482  0.377   0.416
#>  6   0.06    94        93.9  93.8    94.3   -23.5   0.441  0.488  0.381   0.423
#>  7   0.07    95        94.1  94.1    95.4   -22.0   0.445  0.493  0.384   0.429
#>  8   0.08    96        94.4  94.3    96.3   -21.3   0.451  0.495  0.388   0.435
#>  9   0.09    96        94.7  94.7    96.7   -20.4   0.456  0.499  0.389   0.441
#> 10   0.1     97        94.9  94.9    97.3   -19.2   0.458  0.501  0.393   0.444
#> # ℹ 89 more rows
#> # ℹ 17 more variables: fg3_pct <dbl>, ft_pct <dbl>, fg3a_rate <dbl>,
#> #   ft_rate <dbl>, tov_pct <dbl>, orb_pct <dbl>, drb_pct <dbl>, ast_pct <dbl>,
#> #   stl_pct <dbl>, blk_pct <dbl>, reb <dbl>, ast <dbl>, stl <dbl>, blk <dbl>,
#> #   tov <dbl>, season <int>, team_games <int>
# }
```
