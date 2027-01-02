# **Load hoopR NBA shot quality**

Loads the `nba_stats_shot_quality` release: one row per qualified
shooter per season type with nba.com's average shot quality (the
expected field-goal percentage of his shots) overall, on makes and on
misses, for two- and three-pointers, his shooting above it, and the
ranks of each, from the `shotqualityleaders` endpoint of nba.com's
"Inside the Game". The current season is refreshed nightly.

The endpoint lists only players above its own volume bar, so a missing
player was below the bar, not untracked.

## Usage

``` r
load_nba_stats_shot_quality(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_shot_quality` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_shot_quality>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2026`
  for the 2026-27 season). Published coverage starts at 2025 (2025-26).
  Pass `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per qualified shooter per season
type. When both `dbConnection` and `tablename` are supplied, the rows
are appended to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| season_type | character | Season type of the row, `regular-season` or `playoffs`. |
| player_id | integer | stats.nba.com person id of the shooter; joins `player_id` / `person_id` in the other `load_nba_stats_*()` loaders. |
| first_name | character | Player's first name, as the nba.com feed spells it. |
| last_name | character | Player's last name, as the nba.com feed spells it. |
| player_name | character | Player's display name. |
| jersey_num | character | Player's jersey number as text. |
| position | character | Player's listed position ("G", "F-C"). |
| team_id | integer | stats.nba.com team id of the player's team (e.g. 1610612737 = Atlanta Hawks). |
| team_city | character | City or region of the player's team. |
| team_name | character | Nickname of the player's team. |
| team_abbreviation | character | Three-letter abbreviation of the player's team ("ATL"). |
| avg_shot_quality | numeric | Mean shot quality (nba.com's modeled make probability of each shot, 0-1) over the player's field-goal attempts: the expected FG%. |
| avg_made_shot_quality | numeric | Mean shot quality (nba.com's modeled make probability, 0-1) of the player's made field goals. |
| avg_missed_shot_quality | numeric | Mean shot quality (nba.com's modeled make probability, 0-1) of the player's missed field goals. |
| min_shot_quality_on_make | numeric | Lowest shot quality (modeled make probability, 0-1) among the player's made field goals: the hardest make. |
| avg_shot_quality_2pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's two-point attempts. |
| avg_made_shot_quality_2pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's made two-point field goals. |
| avg_missed_shot_quality_2pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's missed two-point field goals. |
| avg_shot_quality_3pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's three-point attempts. 0 for a player with no three-point attempts. |
| avg_made_shot_quality_3pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's made three-point field goals. |
| avg_missed_shot_quality_3pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's missed three-point field goals. |
| fg2m | integer | Two-point field goals made in the season type. |
| fg2m_rank | integer | Rank of `fg2m` among the season type's rows (1 = the most). In the 2025-26 playoff rows nba.com filled it with the `fg2a` rank; rank `fg2m` yourself there. |
| fg2a | integer | Two-point field goals attempted in the season type. |
| fg2a_rank | integer | Rank of `fg2a` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fg3m | integer | Three-point field goals made in the season type. |
| fg3m_rank | integer | Rank of `fg3m` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fg3a | integer | Three-point field goals attempted in the season type (0 for a few players). |
| fg3a_rank | integer | Rank of `fg3a` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fgm | integer | Field goals made in the season type (`fg2m` + `fg3m`). |
| fgm_rank | integer | Rank of `fgm` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fga | integer | Field goals attempted in the season type (`fg2a` + `fg3a`); the endpoint lists only players above a server-side volume bar. |
| fga_rank | integer | Rank of `fga` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fg_pct | numeric | Field-goal percentage, `fgm` / `fga`, as a decimal (0-1). |
| fg_pct_above_expected | numeric | `fg_pct` minus `avg_shot_quality` (to within 0.001): positive = the player made more than the shots' difficulty predicts. |
| fg3_pct | numeric | Three-point percentage, `fg3m` / `fg3a`, as a decimal (0-1); 0 when `fg3a` is 0. |
| fg3_pct_above_expected | numeric | `fg3_pct` minus `avg_shot_quality_3pt` (to within 0.001): three-point shooting above the threes' expected rate. |
| avg_defensive_hand_height | numeric | nba.com's AVGDEFENSIVEHANDHEIGHT, passed through: mean height of the closest defender's hand at the player's shots; unit not published (consistent with inches). |
| avg_defender_ball_distance | numeric | nba.com's AVGDEFENDERBALLDISTANCE, passed through: mean distance from the closest defender to the ball at the player's shots; unit not published. |
| avg_shooter_speed | numeric | nba.com's AVGSHOOTERSPEED, passed through: the shooter's mean speed at the shot; unit not published. |
| avg_rotation_degrees | numeric | Mean shooter body rotation at the shot, in degrees. nba.com does not fill it (0 on every row published so far), so `avg_rotation_degrees_rank` is 1 for everyone. |
| avg_defender_pressure_score | numeric | Mean defender pressure score on the player's attempts, nba.com's own composite (unpublished formula). |
| avg_shot_quality_rank | integer | Rank of `avg_shot_quality` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_made_shot_quality_rank | integer | Rank of `avg_made_shot_quality` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_missed_shot_quality_rank | integer | Rank of `avg_missed_shot_quality` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| min_shot_quality_on_make_rank | integer | Rank of `min_shot_quality_on_make` among the season type's rows (1 = the lowest value; tied values share a rank), as nba.com ranks it. |
| avg_shot_quality_2pt_rank | integer | Rank of `avg_shot_quality_2pt` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_made_shot_quality_2pt_rank | integer | Rank of `avg_made_shot_quality_2pt` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_missed_shot_quality_2pt_rank | integer | Rank of `avg_missed_shot_quality_2pt` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_shot_quality_3pt_rank | integer | Rank of `avg_shot_quality_3pt` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_made_shot_quality_3pt_rank | integer | Rank of `avg_made_shot_quality_3pt` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_missed_shot_quality_3pt_rank | integer | Rank of `avg_missed_shot_quality_3pt` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| fg_pct_rank | integer | Rank of `fg_pct` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fg_pct_above_expected_rank | integer | Rank of `fg_pct_above_expected` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| fg3_pct_rank | integer | Rank of `fg3_pct` among the season type's rows (1 = the highest value; tied values share a rank), as nba.com ranks it. |
| fg3_pct_above_expected_rank | integer | Rank of `fg3_pct_above_expected` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. Players with no three-point attempts (value 0) come last. |
| avg_defensive_hand_height_rank | integer | Rank of `avg_defensive_hand_height` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_defender_ball_distance_rank | integer | Rank of `avg_defender_ball_distance` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_shooter_speed_rank | integer | Rank of `avg_shooter_speed` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |
| avg_rotation_degrees_rank | integer | Rank of `avg_rotation_degrees` among the season type's rows; 1 on every row while that column is all 0. |
| avg_defender_pressure_score_rank | integer | Rank of `avg_defender_pressure_score` among the season type's rows (1 = the highest value), as nba.com ranks it before rounding: equal published values can have different ranks. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_shot_quality()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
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
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md),
[`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_shot_quality(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 130 × 62
#>    season season_type    player_id first_name last_name  player_name  jersey_num
#>     <int> <chr>              <int> <chr>      <chr>      <chr>        <chr>     
#>  1   2027 regular-season   1629008 Michael    Porter Jr. Michael Por… 5         
#>  2   2027 regular-season   1629029 Luka       Dončić     Luka Dončić  77        
#>  3   2027 regular-season   1627826 Ivica      Zubac      Ivica Zubac  40        
#>  4   2027 regular-season   1628369 Jayson     Tatum      Jayson Tatum 0         
#>  5   2027 regular-season    201142 Kevin      Durant     Kevin Durant 7         
#>  6   2027 regular-season   1641705 Victor     Wembanyama Victor Wemb… 1         
#>  7   2027 regular-season    203076 Anthony    Davis      Anthony Dav… 23        
#>  8   2027 regular-season   1626164 Devin      Booker     Devin Booker 15        
#>  9   2027 regular-season   1630567 Scottie    Barnes     Scottie Bar… 4         
#> 10   2027 regular-season    203999 Nikola     Jokić      Nikola Jokić 15        
#> # ℹ 120 more rows
#> # ℹ 55 more variables: position <chr>, team_id <int>, team_city <chr>,
#> #   team_name <chr>, team_abbreviation <chr>, avg_shot_quality <dbl>,
#> #   avg_made_shot_quality <dbl>, avg_missed_shot_quality <dbl>,
#> #   min_shot_quality_on_make <dbl>, avg_shot_quality_2pt <dbl>,
#> #   avg_made_shot_quality_2pt <dbl>, avg_missed_shot_quality_2pt <dbl>,
#> #   avg_shot_quality_3pt <dbl>, avg_made_shot_quality_3pt <dbl>, …
# }
```
