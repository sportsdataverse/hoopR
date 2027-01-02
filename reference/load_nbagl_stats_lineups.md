# **Load NBA G League lineups by play**

Loads the `nbagl_stats_lineups` release: the ten players on the floor
for each row of
[`load_nbagl_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_pbp.md),
by home and away team. Join the two on `game_id` and `order_index`.

## Usage

``` r
load_nbagl_stats_lineups(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nbagl_stats_lineups` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_lineups>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season; the `season` column holds the END year, 2025).
  Published coverage starts at 2009 (2009-10). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per play. When both `dbConnection`
and `tablename` are supplied, the rows are appended to that table and
`NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | NBA Stats game id, ten characters starting with 20 (the G League). |
| action_number | integer | The league's own number of the action; it repeats on paired events, so join on order_index. |
| order_index | integer | The row's event order within the game. One row per row of load_nbagl_stats_pbp(), joined on (game_id, order_index). |
| period | integer | Period of the game (1 to 4; 5 and up are overtimes). |
| home_player_1 | integer | NBA Stats player id of the home on-court player 1 of 5 for the row. |
| home_player_2 | integer | NBA Stats player id of the home on-court player 2 of 5 for the row. |
| home_player_3 | integer | NBA Stats player id of the home on-court player 3 of 5 for the row. |
| home_player_4 | integer | NBA Stats player id of the home on-court player 4 of 5 for the row. |
| home_player_5 | integer | NBA Stats player id of the home on-court player 5 of 5 for the row. |
| away_player_1 | integer | NBA Stats player id of the away on-court player 1 of 5 for the row. |
| away_player_2 | integer | NBA Stats player id of the away on-court player 2 of 5 for the row. |
| away_player_3 | integer | NBA Stats player id of the away on-court player 3 of 5 for the row. |
| away_player_4 | integer | NBA Stats player id of the away on-court player 4 of 5 for the row. |
| away_player_5 | integer | NBA Stats player id of the away on-court player 5 of 5 for the row. |
| season | integer | Season END year: 2026 is the 2025-26 season. |

## See also

The Python twin `sportsdataverse.nbagl.load_nbagl_stats_lineups()`.

Other NBA G League loader functions:
[`load_nbagl_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_pbp.md),
[`load_nbagl_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_possessions.md),
[`load_nbagl_stats_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_schedule.md)

## Examples

``` r
# \donttest{
  try(load_nbagl_stats_lineups(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 140,822 × 15
#>    game_id    action_number order_index period home_player_1 home_player_2
#>    <chr>              <int>       <int>  <int>         <int>         <int>
#>  1 2022600001             2           0      1       1642352       1642884
#>  2 2022600001             4           1      1       1642352       1642884
#>  3 2022600001             7           2      1       1642352       1642884
#>  4 2022600001             8           3      1       1642352       1642884
#>  5 2022600001             9           4      1       1642352       1642884
#>  6 2022600001            11           5      1       1642352       1642884
#>  7 2022600001            12           6      1       1642352       1642884
#>  8 2022600001            13           7      1       1642352       1642884
#>  9 2022600001            14           8      1       1642352       1642884
#> 10 2022600001            15           9      1       1642352       1642884
#> # ℹ 140,812 more rows
#> # ℹ 9 more variables: home_player_3 <int>, home_player_4 <int>,
#> #   home_player_5 <int>, away_player_1 <int>, away_player_2 <int>,
#> #   away_player_3 <int>, away_player_4 <int>, away_player_5 <int>, season <int>
# }
```
