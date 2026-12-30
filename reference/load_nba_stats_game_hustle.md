# **Load hoopR NBA Stats hustle box scores**

Loads the `nba_stats_game_hustle` release: the hustle box score of every
game of a season, with contested shots, deflections, charges drawn,
screen assists, loose balls and box outs. Box outs and the split of
loose balls by end start in 2017-18 and are `NA` before. Season totals
are in
[`load_nba_stats_hustle_player()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md)
and
[`load_nba_stats_hustle_team()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md).

## Usage

``` r
load_nba_stats_game_hustle(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_game_hustle` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_game_hustle>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season; the `season` column holds the END year, 2025).
  Published coverage starts at 2015 (2015-16, the playoffs only). Pass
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

A `hoopR_data` tibble with one row per player per game. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | NBA Stats game id (10 characters, e.g. 0022500001). |
| team_id | integer | NBA Stats team id. |
| team_abbreviation | character | Team abbreviation. |
| team_city | character | City in the team's name. |
| player_id | integer | NBA Stats player id. |
| player_name | character | Player's full name. |
| start_position | character | Starting position (G, F or C); an empty string for a player who came off the bench. |
| comment | character | NBA Stats' note on a player; an empty string on every row so far. |
| minutes | character | Minutes played as a "MM:SS" string. |
| pts | integer | Points the player scored. |
| contested_shots | integer | Opponent shots the player contested: contested_shots_2_pt + contested_shots_3_pt. |
| contested_shots_2_pt | integer | Opponent two-point shots the player contested. |
| contested_shots_3_pt | integer | Opponent three-point shots the player contested. |
| deflections | integer | Times the player got a hand on the ball on defense on a play that was not a shot attempt. |
| charges_drawn | integer | Offensive fouls drawn by taking a charge. |
| screen_assists | integer | Screens that led directly to a teammate's made basket. |
| screen_ast_pts | integer | Points teammates scored on the player's screen assists. |
| off_loose_balls_recovered | integer | Loose balls recovered on offense; NA before 2017-18, when it was not tracked. |
| def_loose_balls_recovered | integer | Loose balls recovered on defense; NA before 2017-18, when it was not tracked. |
| loose_balls_recovered | integer | Loose balls recovered, both ends. |
| off_boxouts | integer | Box outs on the offensive glass; NA before 2017-18, when it was not tracked. |
| def_boxouts | integer | Box outs on the defensive glass; NA before 2017-18, when it was not tracked. |
| box_out_player_team_rebs | integer | Box outs after which the player's team got the rebound; NA before 2017-18, when it was not tracked. |
| box_out_player_rebs | integer | Box outs after which the player got the rebound; NA before 2017-18, when it was not tracked. |
| box_outs | integer | Box outs, both ends; NA before 2017-18, when it was not tracked. |
| season | integer | Season, keyed by its END year (2026 for 2025-26). |
| season_type_id | character | NBA Stats season type code: "2" regular season, "4" playoffs, "5" play-in, "6" NBA Cup final. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_game_hustle()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
[`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
[`load_nba_stats_game_report_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_shots.md),
[`load_nba_stats_game_report_spotlights()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_spotlights.md),
[`load_nba_stats_game_rotations()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_rotations.md),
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
  try(load_nba_stats_game_hustle(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 10,189 × 27
#>    game_id       team_id team_abbreviation team_city player_id player_name      
#>    <chr>           <int> <chr>             <chr>         <int> <chr>            
#>  1 0022600001 1610612738 BOS               Boston      1628369 Jayson Tatum     
#>  2 0022600001 1610612738 BOS               Boston       202331 Paul George      
#>  3 0022600001 1610612738 BOS               Boston      1629011 Mitchell Robinson
#>  4 0022600001 1610612738 BOS               Boston      1628401 Derrick White    
#>  5 0022600001 1610612738 BOS               Boston      1641775 Jordan Walsh     
#>  6 0022600001 1610612738 BOS               Boston      1629674 Neemias Queta    
#>  7 0022600001 1610612738 BOS               Boston      1630573 Sam Hauser       
#>  8 0022600001 1610612738 BOS               Boston      1630202 Payton Pritchard 
#>  9 0022600001 1610612738 BOS               Boston      1631248 Baylor Scheierman
#> 10 0022600001 1610612738 BOS               Boston      1630568 Luka Garza       
#> # ℹ 10,179 more rows
#> # ℹ 21 more variables: start_position <chr>, comment <chr>, minutes <chr>,
#> #   pts <int>, contested_shots <int>, contested_shots_2_pt <int>,
#> #   contested_shots_3_pt <int>, deflections <int>, charges_drawn <int>,
#> #   screen_assists <int>, screen_ast_pts <int>,
#> #   off_loose_balls_recovered <int>, def_loose_balls_recovered <int>,
#> #   loose_balls_recovered <int>, off_boxouts <int>, def_boxouts <int>, …
# }
```
