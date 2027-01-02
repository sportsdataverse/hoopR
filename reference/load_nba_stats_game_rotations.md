# **Load hoopR NBA Stats game rotations**

Loads the `nba_stats_game_rotations` release: the `gamerotation` stints
of every game of a season, one row each time a player came in and went
out, with the points they scored and the team's margin. Times are tenths
of a second of game time since the tip. The league's feed lacks stints
in about one team game in 220: `rotation_complete` is `FALSE` there, so
filter on it before adding up minutes.

## Usage

``` r
load_nba_stats_game_rotations(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_game_rotations` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_game_rotations>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season; the `season` column holds the END year, 2025).
  Published coverage starts at 2015 (2015-16). Pass `seasons = TRUE` for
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
| game_id | character | NBA Stats game id (10 characters, e.g. 0022500001). |
| team_id | integer | NBA Stats team id. |
| team_city | character | City in the team's name. |
| team_name | character | Nickname of the team. |
| person_id | integer | NBA Stats player id; joins player_id in the other NBA Stats datasets. |
| player_first | character | Player's first name. |
| player_last | character | Player's last name. |
| in_time_real | integer | Game clock when the player came in, in tenths of a second of game time since the tip: a quarter is 7,200, regulation ends at 28,800 and each overtime adds 3,000. |
| out_time_real | integer | Game clock when the player went out, on the same scale as in_time_real; the stint lasts (out_time_real - in_time_real) / 600 minutes. |
| player_pts | integer | Points the player scored in the stint. |
| pt_diff | integer | Team's scoring margin during the stint: its points less the opponent's. |
| usg_pct | numeric | Player's usage share in the stint, as a fraction (0.3 is 30%). |
| season | integer | Season, keyed by its END year (2026 for 2025-26). |
| season_type_id | character | NBA Stats season type code: "2" regular season, "4" playoffs, "5" play-in, "6" NBA Cup final. |
| side | character | "home" or "away". |
| rotation_complete | logical | Whether the team's stints cover the whole game with five players on the floor. FALSE for about one team game in 220, where the league's feed lacks stints: filter on it before adding up minutes. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_game_rotations()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
[`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
[`load_nba_stats_game_report_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_shots.md),
[`load_nba_stats_game_report_spotlights()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_spotlights.md),
[`load_nba_stats_handle_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_handle_scores.md),
[`load_nba_stats_hustle`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md),
[`load_nba_stats_injury_report()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_injury_report.md),
[`load_nba_stats_l2m()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_l2m.md),
[`load_nba_stats_leaguedash()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_leaguedash.md),
[`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md),
[`load_nba_stats_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_metric_curves.md),
[`load_nba_stats_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_referee_assignments.md),
[`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md),
[`load_nba_stats_shooting()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shooting.md),
[`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md),
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md),
[`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_game_rotations(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 39,200 × 16
#>    game_id       team_id team_city team_name person_id player_first player_last
#>    <chr>           <int> <chr>     <chr>         <int> <chr>        <chr>      
#>  1 0022600001 1610612738 Boston    Celtics      202331 Paul         George     
#>  2 0022600001 1610612738 Boston    Celtics      202331 Paul         George     
#>  3 0022600001 1610612738 Boston    Celtics      202331 Paul         George     
#>  4 0022600001 1610612738 Boston    Celtics      202331 Paul         George     
#>  5 0022600001 1610612738 Boston    Celtics     1628369 Jayson       Tatum      
#>  6 0022600001 1610612738 Boston    Celtics     1628369 Jayson       Tatum      
#>  7 0022600001 1610612738 Boston    Celtics     1628369 Jayson       Tatum      
#>  8 0022600001 1610612738 Boston    Celtics     1628401 Derrick      White      
#>  9 0022600001 1610612738 Boston    Celtics     1628401 Derrick      White      
#> 10 0022600001 1610612738 Boston    Celtics     1628401 Derrick      White      
#> # ℹ 39,190 more rows
#> # ℹ 9 more variables: in_time_real <int>, out_time_real <int>,
#> #   player_pts <int>, pt_diff <int>, usg_pct <dbl>, season <int>,
#> #   season_type_id <chr>, side <chr>, rotation_complete <lgl>
# }
```
