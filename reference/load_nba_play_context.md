# **Load NBA play-context (transition / halfcourt) splits**

Load the four tables of the `nba_play_context` release, each one parquet
per season:

- `load_nba_play_context_team()`: one row per offense per season, with
  transition and halfcourt scoring splits.

- `load_nba_play_context_lineup()`: one row per five-player offensive
  lineup per season, with the same splits.

- `load_nba_play_context_player()`: one row per player per offense per
  season, with the offense's splits with the player on and off the
  floor.

- `load_nba_play_context_shots()`: one row per shot with its play
  context (transition or halfcourt, putback, second chance, assisted).

Regular season only. Before 2017-18 the play-by-play feed writes 0-0 on
non-scoring rows; the garbage-time margin rule reads that as a blank and
keeps the running score. They match the sportsdataverse-py loaders of
the same names.

## Usage

``` r
load_nba_play_context_team(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_nba_play_context_lineup(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_nba_play_context_player(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_nba_play_context_shots(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_play_context` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_play_context>,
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

A `hoopR_data` tibble with one row per offense per season
(`load_nba_play_context_team()`). When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). Regular season only. |
| offense_team_id | integer | NBA stats id of the offense. |
| poss | integer | Offensive possessions (garbage time, by CTG's score-margin rule only, and end-of-quarter heaves dropped). Every possession, lineup known or not. |
| points | integer | Points scored on those possessions. |
| transition_poss | integer | Transition possessions: the first shot, free-throw trip or turnover comes within 6.0 seconds of the possession start (not after a timeout, not a period's first possession). |
| transition_points | integer | Points on transition possessions. |
| halfcourt_poss | integer | Non-transition possessions (poss - transition_poss). |
| pts_per_100 | numeric | Points per 100 possessions. |
| transition_freq | numeric | Share (0-1) of possessions that were transition. |
| transition_pts_per_100 | numeric | Points per 100 transition possessions; `NA` when there are none. |
| non_transition_pts_per_100 | numeric | Points per 100 non-transition possessions (same value as halfcourt_pts_per_100). |
| freq_off_steal | numeric | Share (0-1) of all possessions that were transition starting from a steal. |
| freq_off_live_rebound | numeric | Share (0-1) of all possessions that were transition starting from a live defensive rebound. |
| transition_pts_added_per_100 | numeric | CTG's Pts+/Poss: (transition_pts_per_100 - the league's non-transition points per 100) x transition_freq, points per 100 possessions. Positive = transition adds scoring. One season-wide league baseline for every table. |
| halfcourt_pts_per_100 | numeric | Points per 100 non-transition possessions (same value as non_transition_pts_per_100). |

A `hoopR_data` tibble with one row per offensive lineup per season
(`load_nba_play_context_lineup()`). When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). Regular season only. |
| offense_team_id | integer | NBA stats id of the offense. |
| lineup_id | character | The five offensive player ids sorted ascending and hyphen-joined; one key per five-man group. |
| off_player_1 | integer | Player id 1 of the lineup in ascending id order (the order in lineup_id, not a position). |
| off_player_2 | integer | Player id 2 of the lineup in ascending id order (the order in lineup_id, not a position). |
| off_player_3 | integer | Player id 3 of the lineup in ascending id order (the order in lineup_id, not a position). |
| off_player_4 | integer | Player id 4 of the lineup in ascending id order (the order in lineup_id, not a position). |
| off_player_5 | integer | Player id 5 of the lineup in ascending id order (the order in lineup_id, not a position). |
| poss | integer | Offensive possessions (garbage time, by CTG's score-margin rule only, and end-of-quarter heaves dropped). Only lineups with 50 or more are listed. |
| points | integer | Points scored on those possessions. |
| pts_per_100 | numeric | Points per 100 possessions. |
| transition_poss | integer | Transition possessions: the first shot, free-throw trip or turnover comes within 6.0 seconds of the possession start (not after a timeout, not a period's first possession). |
| transition_points | integer | Points on transition possessions. |
| transition_freq | numeric | Share (0-1) of possessions that were transition. |
| transition_pts_per_100 | numeric | Points per 100 transition possessions; `NA` when there are none. |
| non_transition_pts_per_100 | numeric | Points per 100 non-transition possessions (same value as halfcourt_pts_per_100). |
| transition_pts_added_per_100 | numeric | CTG's Pts+/Poss: (transition_pts_per_100 - the league's non-transition points per 100) x transition_freq, points per 100 possessions. Positive = transition adds scoring. One season-wide league baseline for every table. |
| halfcourt_poss | integer | Non-transition possessions (poss - transition_poss). |
| halfcourt_pts_per_100 | numeric | Points per 100 non-transition possessions (same value as non_transition_pts_per_100). |
| freq_off_steal | numeric | Share (0-1) of all possessions that were transition starting from a steal. |
| freq_off_live_rebound | numeric | Share (0-1) of all possessions that were transition starting from a live defensive rebound. |

A `hoopR_data` tibble with one row per player per offense per season
(`load_nba_play_context_player()`). When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). Regular season only; possessions with all five offensive players known. |
| player_id | integer | NBA stats person id. |
| offense_team_id | integer | NBA stats id of the team they played offense for (a traded player has a row per team). |
| on_poss | integer | Team offensive possessions with the player on the floor (CTG counting). |
| off_poss | integer | Team offensive possessions with the player off the floor (team total minus on). |
| on_points | integer | Team points with the player on the floor. |
| off_points | integer | Team points with the player off the floor (team total minus on). |
| on_pts_per_100 | numeric | Team points per 100 possessions with the player on the floor. |
| off_pts_per_100 | numeric | Team points per 100 possessions with the player off the floor (team total minus on). |
| diff_pts_per_100 | numeric | on_pts_per_100 minus off_pts_per_100. Positive = the offense scores more with the player on. A raw split, no luck or opponent adjustment. |
| on_transition_freq | numeric | Share (0-1) of team possessions that were transition, with the player on the floor. |
| off_transition_freq | numeric | Share (0-1) of team possessions that were transition, with the player off the floor (team total minus on). |
| diff_transition_freq | numeric | on_transition_freq minus off_transition_freq. Positive = the team runs more with the player on. |
| on_transition_pts_per_100 | numeric | Team points per 100 transition possessions with the player on the floor; `NA` when there were none. |
| off_transition_pts_per_100 | numeric | Team points per 100 transition possessions with the player off the floor (team total minus on). |
| diff_transition_pts_per_100 | numeric | on_transition_pts_per_100 minus off_transition_pts_per_100; `NA` when the on side has no transition possessions. |
| on_halfcourt_pts_per_100 | numeric | Team points per 100 non-transition possessions with the player on the floor. |
| off_halfcourt_pts_per_100 | numeric | Team points per 100 non-transition possessions with the player off the floor (team total minus on). |
| diff_halfcourt_pts_per_100 | numeric | on_halfcourt_pts_per_100 minus off_halfcourt_pts_per_100. |
| on_transition_pts_added_per_100 | numeric | CTG's Pts+/Poss with the player on the floor: (transition points per 100 - the league's non-transition points per 100) x transition frequency; `NA` when there were no transition possessions. |
| off_transition_pts_added_per_100 | numeric | CTG's Pts+/Poss with the player off the floor (team total minus on). |

A `hoopR_data` tibble with one row per shot
(`load_nba_play_context_shots()`). When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). Regular season only. |
| game_id | character | NBA stats game id (10-character string). |
| possession_number | integer | Possession number within the game. |
| order_index | integer | Order of the shot's action within the game's play-by-play. |
| period | integer | Period of the shot (5 and up are overtimes). |
| team_id | integer | NBA stats id of the shooting team. |
| person_id | integer | NBA stats person id of the shooter. |
| shot_value | integer | Points the shot is worth if made (2 or 3). |
| shot_made | logical | `TRUE` if the shot went in. |
| ctg_shot_zone | character | CTG zone: at_rim (under 4 ft), short_mid (4-14 ft), long_mid (14 ft to the arc), corner_3 or arc_3. |
| is_assisted | logical | `TRUE` for a made shot the play-by-play credits with an assist. |
| is_putback | logical | Unassisted two by the player who got the offensive rebound, within 2 seconds of it. |
| is_second_chance_shot | logical | The shooting team rebounded earlier in the same possession. About 2.6% of 2026 putbacks read `FALSE`, where the rebound falls outside the possession window. |
| shot_context | character | transition, putback or halfcourt. Transition wins over putback (CTG's rule). Every shot is kept, garbage time included. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_play_context_team(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 30 × 15
#>    season offense_team_id  poss points transition_poss transition_points
#>     <int>           <int> <int>  <int>           <int>             <int>
#>  1   2026      1610612737  7424   8736            1529              2032
#>  2   2026      1610612738  6947   8478            1036              1323
#>  3   2026      1610612739  7440   8937            1361              1768
#>  4   2026      1610612740  7538   8635            1519              1911
#>  5   2026      1610612741  7580   8616            1555              1933
#>  6   2026      1610612742  7685   8638            1533              1992
#>  7   2026      1610612743  7458   9270            1327              1798
#>  8   2026      1610612744  7421   8552            1243              1456
#>  9   2026      1610612745  7228   8662            1215              1574
#> 10   2026      1610612746  7065   8378            1155              1530
#> # ℹ 20 more rows
#> # ℹ 9 more variables: halfcourt_poss <int>, pts_per_100 <dbl>,
#> #   transition_freq <dbl>, transition_pts_per_100 <dbl>,
#> #   non_transition_pts_per_100 <dbl>, freq_off_steal <dbl>,
#> #   freq_off_live_rebound <dbl>, transition_pts_added_per_100 <dbl>,
#> #   halfcourt_pts_per_100 <dbl>
  try(load_nba_play_context_shots(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 219,159 × 14
#>    season game_id    possession_number order_index period    team_id person_id
#>     <int> <chr>                  <int>       <int>  <int>      <int>     <int>
#>  1   2026 0022500001                 1           2      1 1610612745   1630578
#>  2   2026 0022500001                 2           4      1 1610612760   1631096
#>  3   2026 0022500001                 3           7      1 1610612745   1641708
#>  4   2026 0022500001                 3           9      1 1610612745   1631095
#>  5   2026 0022500001                 4          10      1 1610612760   1631096
#>  6   2026 0022500001                 5          12      1 1610612745   1630578
#>  7   2026 0022500001                 7          17      1 1610612745    201142
#>  8   2026 0022500001                 8          18      1 1610612760   1631096
#>  9   2026 0022500001                 9          19      1 1610612745   1631095
#> 10   2026 0022500001                10          20      1 1610612760   1641717
#> # ℹ 219,149 more rows
#> # ℹ 7 more variables: shot_value <int>, shot_made <lgl>, ctg_shot_zone <chr>,
#> #   is_assisted <lgl>, is_putback <lgl>, is_second_chance_shot <lgl>,
#> #   shot_context <chr>
# }
```
