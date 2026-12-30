# **Load NBA shot-make (xFG) scores per field-goal attempt**

Loads the `nba_shot_value` release's attempt table: one row per
field-goal attempt, scored by the shot-make model (`xfg`, `xpoints`).
Every season type is included (`season_type_id`); the recentering shift
is fit on the regular season.
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md)
reads the per-shooter season table built from it.

The shot-make booster was trained on the 2022-23 to 2024-25 regular
seasons and its walk-forward check starts in 2018-19, so `xfg` before
then is not validated (recentering still matches each season's make
rate). It reads the play-by-play shot label, so it credits part of the
shooter's skill to the shot. Matches the sportsdataverse-py
`load_nba_shot_xfg()` loader.

## Usage

``` r
load_nba_shot_xfg(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_shot_value` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_shot_value>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit season-ending years (`2026` = 2025-26). Published
  coverage runs from 1997 (1996-97) to the current season, with no gaps;
  the default
  [`most_recent_nba_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_season.md)
  falls back to the newest published season with a message. Pass
  `seasons = TRUE` for every published season. (Min: 1997)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per field-goal attempt. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | NBA stats game id (10-character string, e.g. 0022500001). |
| season | integer | NBA season, ending year (2026 = 2025-26). |
| season_type_id | character | Third digit of the game id: '2' regular season, '4' playoffs, '5' play-in, '6' NBA Cup final. |
| period | integer | Period of the shot (5 and up are overtimes). |
| clock | character | Game clock remaining in the period at the shot, ISO 8601 duration (e.g. PT11M36.00S). |
| team_id | integer | NBA stats id of the shooting team. |
| person_id | integer | NBA stats person id of the shooter (load_nba_shot_value calls it player_id). |
| shot_value | integer | Points the shot is worth if made (2 or 3). |
| shot_distance | integer | Shot distance in feet as the play-by-play records it (whole feet). The model does not read it; it uses the distance from x_legacy / y_legacy. |
| x_legacy | integer | Shot location, tenths of a foot left or right of the hoop. |
| y_legacy | integer | Shot location, tenths of a foot from the hoop toward half court. |
| action_type | character | Play-by-play action (Made Shot or Missed Shot). |
| sub_type | character | Play-by-play shot type (e.g. Jump Shot, Driving Layup Shot), written by the scorer after the play. |
| shot_result | character | Made or Missed. |
| xfg_booster | numeric | Raw make chance (0-1) from the bundled shot-make booster (location, value and shot type; trained on the 2022-23 to 2024-25 regular seasons), before recentering. |
| xfg | numeric | Make chance (0-1): xfg_booster after one logit shift per season so the regular-season mean equals that season's observed regular-season make rate. Every season type gets the same shift. |
| xpoints | numeric | Expected points of the attempt: xfg x shot_value. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_shot_xfg(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 234,876 × 17
#>    game_id    season season_type_id period clock    team_id person_id shot_value
#>    <chr>       <int> <chr>           <int> <chr>      <int>     <int>      <int>
#>  1 0022500001   2026 2                   1 PT11M36…  1.61e9   1630578          3
#>  2 0022500001   2026 2                   1 PT11M26…  1.61e9   1631096          2
#>  3 0022500001   2026 2                   1 PT11M08…  1.61e9   1641708          3
#>  4 0022500001   2026 2                   1 PT11M02…  1.61e9   1631095          2
#>  5 0022500001   2026 2                   1 PT10M50…  1.61e9   1631096          2
#>  6 0022500001   2026 2                   1 PT10M24…  1.61e9   1630578          2
#>  7 0022500001   2026 2                   1 PT10M07…  1.61e9    201142          2
#>  8 0022500001   2026 2                   1 PT09M52…  1.61e9   1631096          2
#>  9 0022500001   2026 2                   1 PT09M35…  1.61e9   1631095          3
#> 10 0022500001   2026 2                   1 PT09M21…  1.61e9   1641717          3
#> # ℹ 234,866 more rows
#> # ℹ 9 more variables: shot_distance <int>, x_legacy <int>, y_legacy <int>,
#> #   action_type <chr>, sub_type <chr>, shot_result <chr>, xfg_booster <dbl>,
#> #   xfg <dbl>, xpoints <dbl>
# }
```
