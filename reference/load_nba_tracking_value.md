# **Load NBA player-tracking value ratings**

Loads the `nba_tracking_value` release: one row per player per season
from stats.nba.com's player-tracking tables (regular-season totals),
with rebounding, passing, drive, shot-diet, touch and rim-protection
value over a role-bucket expectation. Matches the sportsdataverse-py
`load_nba_tracking_value()` loader.

## Usage

``` r
load_nba_tracking_value(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_tracking_value` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_tracking_value>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit season-ending years (`2026` = 2025-26). Published
  coverage runs from 2014 (2013-14) to the current season, with no gaps;
  the default
  [`most_recent_nba_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_season.md)
  falls back to the newest published season with a message. Pass
  `seasons = TRUE` for every published season. (Min: 2014)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per player per season. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). Regular season totals. |
| player_id | integer | NBA stats person id. |
| team_id | integer | NBA stats team id on the player's leaguedashptstats row. |
| player_name | character | Player name as stats.nba's tracking tables give it (diacritics kept). |
| position_bucket | character | Role bucket (guard, wing or big) from the season's stats.nba player positions; every baseline below is computed within it. |
| gp | integer | Regular-season games played (stats.nba tracking tables). |
| min | numeric | Minutes played (season total); the per-36 columns divide by it. |
| reb | numeric | Rebounds (`NA` when the Rebounding tracking table does not list the player, as for every reb\_\* and \*reb_oe column). |
| reb_chances | numeric | Rebound chances, stats.nba tracking. |
| reb_baseline_rate | numeric | Rebounds per chance in the player's bucket this season (bucket rebounds / bucket chances). |
| reb_expected | numeric | reb_chances x reb_baseline_rate. |
| reb_oe | numeric | Rebounds over expected: reb - reb_expected. Positive = converts more chances than their bucket; sums to 0 within a bucket. |
| reb_oe_per_36 | numeric | reb_oe per 36 minutes played. |
| oreb_oe | numeric | Offensive rebounds over expected, the same construction on offensive chances. |
| dreb_oe | numeric | Defensive rebounds over expected, the same construction on defensive chances. |
| ast | numeric | Regular-season assists, season total (stats.nba Passing tracking measure). |
| passes | numeric | Passes made, stats.nba tracking. |
| ast_baseline_rate | numeric | Assists per pass in the player's bucket this season. |
| ast_expected | numeric | passes x ast_baseline_rate. |
| ast_oe | numeric | Assists over expected: ast - ast_expected. Positive = more assists per pass than their bucket. |
| ast_oe_per_36 | numeric | ast_oe per 36 minutes played. |
| ast_pts_created | numeric | Points created by the player's assists, as stats.nba's Passing table reports it. |
| drives | numeric | Drives, stats.nba tracking. |
| drive_pts | numeric | Points the player scored on their drives. |
| drive_baseline_rate | numeric | Points per drive in the player's bucket this season. |
| drive_expected | numeric | drives x drive_baseline_rate. |
| drive_pts_oe | numeric | Drive points over expected: drive_pts - drive_expected. Positive = more points per drive than their bucket. |
| drive_pts_oe_per_36 | numeric | drive_pts_oe per 36 minutes played. |
| drive_fta | numeric | Free-throw attempts drawn on drives. |
| rim_pressure | numeric | Z-score of drive_fta / drives within the bucket (foul drawing on drives). `NA` when drives is 0. |
| drive_ast | numeric | Assists on drives. |
| drive_tov | numeric | Turnovers on drives. |
| cs_fga | numeric | Catch-and-shoot field-goal attempts. |
| cs_pts | numeric | Points on catch-and-shoot attempts. |
| cs_pts_oe | numeric | Catch-and-shoot points over expected: cs_pts - cs_fga x the bucket's points per catch-and-shoot attempt. |
| pu_fga | numeric | Pull-up field-goal attempts. |
| pu_pts | numeric | Points on pull-up attempts. |
| pu_pts_oe | numeric | Pull-up points over expected: pu_pts - pu_fga x the bucket's points per pull-up attempt. |
| shot_diet_delta | numeric | cs_pts_oe / cs_fga minus pu_pts_oe / pu_fga, points per attempt. Positive = their edge comes from catch-and-shoot, negative = off the dribble. `NA` when either attempt count is 0. |
| touches | numeric | Touches, stats.nba tracking. |
| touch_pts | numeric | Points scored (stats.nba Possessions table). |
| touch_baseline_rate | numeric | Points per touch in the player's bucket this season. |
| touch_expected | numeric | touches x touch_baseline_rate. |
| pts_per_touch_oe | numeric | Points over expected from touches: touch_pts - touch_expected, a season total in points (not a per-touch rate, despite the name). |
| time_of_poss | numeric | Time of possession, minutes (stats.nba Possessions table, season total). |
| time_of_poss_eff | numeric | Z-score of touch_pts / time_of_poss within the bucket: scoring per unit of time on the ball. |
| d_fga | numeric | Opponent field-goal attempts at the rim defended by the player (stats.nba Defense table). |
| d_fgm | numeric | Opponent field goals made at the rim on those attempts. |
| d_fg_pct | numeric | Opponent FG% at the rim on those attempts, a fraction (stats.nba's value). |
| normal_fg_pct | numeric | The bucket's rim FG% allowed this season, a fraction (bucket d_fgm / bucket d_fga): the expected rate. |
| rim_protect_pts_saved | numeric | Points saved at the rim: (normal_fg_pct x d_fga - d_fgm) x 2. Positive = held shooters below their bucket's rate. |
| rim_protect_pts_saved_per_36 | numeric | rim_protect_pts_saved per 36 minutes played. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_tracking_value(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 582 × 52
#>    season player_id    team_id player_name     position_bucket    gp   min   reb
#>     <int>     <int>      <int> <chr>           <chr>           <int> <dbl> <dbl>
#>  1   2026      2544 1610612747 LeBron James    wing               59  1958   364
#>  2   2026    101108 1610612746 Chris Paul      guard              15   213    28
#>  3   2026    200768 1610612755 Kyle Lowry      guard               6    74     9
#>  4   2026    201142 1610612745 Kevin Durant    wing               78  2840   426
#>  5   2026    201143 1610612744 Al Horford      big                43   931   219
#>  6   2026    201144 1610612750 Mike Conley     guard              47   900    93
#>  7   2026    201145 1610612745 Jeff Green      wing               14   104    25
#>  8   2026    201566 1610612758 Russell Westbr… guard              61  1794   348
#>  9   2026    201567 1610612762 Kevin Love      big                37   613   215
#> 10   2026    201569 1610612755 Eric Gordon     guard               1    22     2
#> # ℹ 572 more rows
#> # ℹ 44 more variables: reb_chances <dbl>, reb_baseline_rate <dbl>,
#> #   reb_expected <dbl>, reb_oe <dbl>, reb_oe_per_36 <dbl>, oreb_oe <dbl>,
#> #   dreb_oe <dbl>, ast <dbl>, passes <dbl>, ast_baseline_rate <dbl>,
#> #   ast_expected <dbl>, ast_oe <dbl>, ast_oe_per_36 <dbl>,
#> #   ast_pts_created <dbl>, drives <dbl>, drive_pts <dbl>,
#> #   drive_baseline_rate <dbl>, drive_expected <dbl>, drive_pts_oe <dbl>, …
# }
```
