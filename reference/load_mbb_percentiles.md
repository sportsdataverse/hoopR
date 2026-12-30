# **Load men's college basketball team-game percentiles**

Loads the `espn_mens_college_basketball_percentiles` release: the 1st to
99th percentile of a season's Division I men's team-games. 99 rows a
season, one per percentile (`pctile`), and one column per team-game
rate. Each column is ranked on its own, so a row is not one team's game,
and a high rung of `tov_pct` is a turnover-prone game.

## Usage

``` r
load_mbb_percentiles(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_mens_college_basketball_percentiles` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_percentiles>,
published by <https://github.com/sportsdataverse/hoopR-mbb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2005 (2004-05). Pass `seasons = TRUE` for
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
| pace | numeric | Possessions per 40 minutes. |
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
| reb | numeric | Total rebounds by a team in a game. |
| ast | numeric | Assists by a team in a game. |
| stl | numeric | Steals by a team in a game. |
| blk | numeric | Blocks by a team in a game. |
| tov | numeric | Turnovers by a team in a game. |
| season | integer | Season end-year (2026 = the 2025-26 season). |
| team_games | integer | Team-games between Division I teams the ladder ranks. ESPN's box scores cover 88% of them in 2004-05, 96% in the next two seasons and 99% or more from 2007-08. |

## See also

Other hoopR Loader Functions:
[`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md),
[`load_mbb_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_team_splits.md),
[`load_mbb_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_official_seasons.md),
[`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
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
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_mbb_percentiles(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 99 × 27
#>    pctile   pts possessions  pace off_rtg net_rtg efg_pct ts_pct fg_pct fg2_pct
#>     <dbl> <dbl>       <dbl> <dbl>   <dbl>   <dbl>   <dbl>  <dbl>  <dbl>   <dbl>
#>  1   0.01    44        57.6  57.5    64.3   -69.3   0.304  0.354  0.265   0.289
#>  2   0.02    47        58.7  58.5    69.4   -60.9   0.328  0.374  0.288   0.314
#>  3   0.03    49        59.6  59.5    72.9   -55.7   0.342  0.389  0.3     0.333
#>  4   0.04    50        60.2  60.0    75.4   -52.1   0.352  0.397  0.308   0.343
#>  5   0.05    52        60.6  60.5    76.9   -48.8   0.362  0.408  0.316   0.351
#>  6   0.06    53        61.0  60.8    78.4   -46.2   0.369  0.417  0.322   0.359
#>  7   0.07    54        61.6  61.3    79.9   -43.7   0.376  0.422  0.328   0.367
#>  8   0.08    55        61.8  61.6    81.3   -41.4   0.383  0.429  0.333   0.375
#>  9   0.09    56        62.0  61.9    82.6   -39.2   0.388  0.435  0.339   0.379
#> 10   0.1     57        62.4  62.1    83.6   -37.1   0.393  0.439  0.344   0.385
#> # ℹ 89 more rows
#> # ℹ 17 more variables: fg3_pct <dbl>, ft_pct <dbl>, fg3a_rate <dbl>,
#> #   ft_rate <dbl>, tov_pct <dbl>, orb_pct <dbl>, drb_pct <dbl>, ast_pct <dbl>,
#> #   stl_pct <dbl>, blk_pct <dbl>, reb <dbl>, ast <dbl>, stl <dbl>, blk <dbl>,
#> #   tov <dbl>, season <int>, team_games <int>
# }
```
