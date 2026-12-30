# **Load opponent-adjusted men's college basketball shooting and rebounding rates**

Loads the `mbb_adjusted_breakdowns` release: four rates of every men's
Division I team, adjusted for the opponents it played. They are
effective field-goal percentage (`efg_off`) and effective field-goal
percentage allowed (`efg_def`), offensive rebound percentage allowed
(`orb_def`), and the share of opponents' shots that were threes
(`three_share_def`). One row per team per season.

Each rate has five columns: `_raw` (before any adjustment), `_adj`
(adjusted), `_shrunk` (adjusted, then pulled toward the average team
according to the number of games), `_n` (games) and `_rank`. Compare
teams on `_shrunk`, which `_rank` ranks.

The rates describe a finished season. They are not a forecast. A team
needs ten rated games, and the season in progress has no file.

## Usage

``` r
load_mbb_adjusted_breakdowns(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `mbb_adjusted_breakdowns` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_adjusted_breakdowns>,
published by <https://github.com/sportsdataverse/sportsdataverse-data>.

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

A `hoopR_data` tibble with one row per team-season. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (2026 = 2025-26). |
| team_id | integer | The team's ESPN id, a whole number (150 is Duke). |
| team | character | ESPN display name (NA where the schedule has none). |
| efg_off_raw | numeric | Mean effective field-goal percentage per game, in percent, before any adjustment. |
| efg_off_adj | numeric | Opponent-adjusted effective field-goal percentage, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| efg_off_shrunk | numeric | The display value: efg_off_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| efg_off_n | integer | Rated games behind the efg_off columns. |
| efg_off_rank | integer | Rank on efg_off_shrunk within the season, highest first. |
| efg_def_raw | numeric | Mean effective field-goal percentage allowed per game, in percent, before any adjustment. |
| efg_def_adj | numeric | Opponent-adjusted effective field-goal percentage allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| efg_def_shrunk | numeric | The display value: efg_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| efg_def_n | integer | Rated games behind the efg_def columns. |
| efg_def_rank | integer | Rank on efg_def_shrunk within the season, lowest first. |
| orb_def_raw | numeric | Mean offensive rebound percentage allowed per game, in percent, before any adjustment. |
| orb_def_adj | numeric | Opponent-adjusted offensive rebound percentage allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| orb_def_shrunk | numeric | The display value: orb_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| orb_def_n | integer | Rated games behind the orb_def columns. |
| orb_def_rank | integer | Rank on orb_def_shrunk within the season, lowest first. |
| three_share_def_raw | numeric | Mean three-point share of the field-goal attempts allowed per game, in percent, before any adjustment. |
| three_share_def_adj | numeric | Opponent-adjusted three-point share of the field-goal attempts allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| three_share_def_shrunk | numeric | The display value: three_share_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| three_share_def_n | integer | Rated games behind the three_share_def columns. |
| three_share_def_rank | integer | Rank on three_share_def_shrunk within the season, lowest first. |

## See also

[`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
for each team's overall offense and defense.

Other Model Dataset loader functions:
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Examples

``` r
# \donttest{
  try(load_mbb_adjusted_breakdowns(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 366 × 23
#>    season team_id team          efg_off_raw efg_off_adj efg_off_shrunk efg_off_n
#>     <int>   <int> <chr>               <dbl>       <dbl>          <dbl>     <int>
#>  1   2026       2 Auburn Tigers        53.3        55.9           55.1        38
#>  2   2026       5 UAB Blazers          48.5        48.0           48.7        31
#>  3   2026       6 South Alabam…        52.6        51.2           51.3        31
#>  4   2026       8 Arkansas Raz…        56.5        58.8           57.5        37
#>  5   2026       9 Arizona Stat…        51.3        53.5           53.1        33
#>  6   2026      12 Arizona Wild…        54.8        57.0           56.0        39
#>  7   2026      13 Cal Poly Mus…        51.6        52.2           52.0        31
#>  8   2026      16 Sacramento S…        47.3        47.8           48.6        28
#>  9   2026      21 San Diego St…        52.9        53.7           53.2        32
#> 10   2026      23 San José Sta…        49.9        50.5           50.7        32
#> # ℹ 356 more rows
#> # ℹ 16 more variables: efg_off_rank <int>, efg_def_raw <dbl>,
#> #   efg_def_adj <dbl>, efg_def_shrunk <dbl>, efg_def_n <int>,
#> #   efg_def_rank <int>, orb_def_raw <dbl>, orb_def_adj <dbl>,
#> #   orb_def_shrunk <dbl>, orb_def_n <int>, orb_def_rank <int>,
#> #   three_share_def_raw <dbl>, three_share_def_adj <dbl>,
#> #   three_share_def_shrunk <dbl>, three_share_def_n <int>, …
# }
```
