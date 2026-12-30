# **Load the NBA shots with the ten players on the court**

Loads the `nba_shot_lineups` release: every NBA field-goal attempt of
the league's shot chart with the five players of each side on the court.
`matched` is `FALSE` where no possession of the shooting team holds the
shot's clock, and the players are `NA` there. `game_id` and the player
and team ids are the league's own, not ESPN's.

## Usage

``` r
load_nba_shot_lineups(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_shot_lineups` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_shot_lineups>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  The `load_nba_stats_*()` loaders name the same season by its **START**
  year. Published coverage starts at 1997 (1996-97). Pass
  `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per field-goal attempt.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| game_id | character | The league's own game id (ten digits, as text), the join key to the stats shots and possessions. |
| period | integer | Period of the game; 5 and up are overtimes. |
| clock_seconds | numeric | Seconds left in the period when the shot was taken. |
| team_id | integer | League id of the shooting team. |
| opp_team_id | integer | League id of the defending team. |
| shooter_id | integer | League person id of the shooter. |
| shot_value | integer | 2 or 3, the points the shot is worth. |
| made | logical | TRUE when the shot went in. |
| x_legacy | integer | Shot location, tenths of a foot left or right of the hoop. |
| y_legacy | integer | Shot location, tenths of a foot from the hoop toward midcourt. |
| off_player_1 | integer | League person id of the shooting team's player 1 of 5 on the court, in no order of position. |
| off_player_2 | integer | League person id of the shooting team's player 2 of 5 on the court, in no order of position. |
| off_player_3 | integer | League person id of the shooting team's player 3 of 5 on the court, in no order of position. |
| off_player_4 | integer | League person id of the shooting team's player 4 of 5 on the court, in no order of position. |
| off_player_5 | integer | League person id of the shooting team's player 5 of 5 on the court, in no order of position. |
| def_player_1 | integer | League person id of the defending team's player 1 of 5 on the court, in no order of position. |
| def_player_2 | integer | League person id of the defending team's player 2 of 5 on the court, in no order of position. |
| def_player_3 | integer | League person id of the defending team's player 3 of 5 on the court, in no order of position. |
| def_player_4 | integer | League person id of the defending team's player 4 of 5 on the court, in no order of position. |
| def_player_5 | integer | League person id of the defending team's player 5 of 5 on the court, in no order of position. |
| matched | logical | TRUE when a possession of the shooting team holds the shot's clock. |
| full_lineup | logical | TRUE when all ten players are known. |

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
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md)

## Examples

``` r
# \donttest{
  try(load_nba_shot_lineups(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 85,776 × 23
#>    season game_id period clock_seconds team_id opp_team_id shooter_id shot_value
#>     <int> <chr>    <int>         <dbl>   <int>       <int>      <int>      <int>
#>  1   2027 002260…      1           692  1.61e9  1610612738    1628381          3
#>  2   2027 002260…      1           672  1.61e9  1610612738    1629130          3
#>  3   2027 002260…      1           669  1.61e9  1610612738    1628381          2
#>  4   2027 002260…      1           636  1.61e9  1610612738    1631105          2
#>  5   2027 002260…      1           619  1.61e9  1610612765    1628369          2
#>  6   2027 002260…      1           607  1.61e9  1610612738    1631105          2
#>  7   2027 002260…      1           586  1.61e9  1610612765    1628401          3
#>  8   2027 002260…      1           581  1.61e9  1610612765     202331          3
#>  9   2027 002260…      1           565  1.61e9  1610612738    1629130          3
#> 10   2027 002260…      1           532  1.61e9  1610612738    1631105          2
#> # ℹ 85,766 more rows
#> # ℹ 15 more variables: made <lgl>, x_legacy <int>, y_legacy <int>,
#> #   off_player_1 <int>, off_player_2 <int>, off_player_3 <int>,
#> #   off_player_4 <int>, off_player_5 <int>, def_player_1 <int>,
#> #   def_player_2 <int>, def_player_3 <int>, def_player_4 <int>,
#> #   def_player_5 <int>, matched <lgl>, full_lineup <lgl>
# }
```
