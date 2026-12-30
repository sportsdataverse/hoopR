# **Load hoopR NBA postgame report shots**

Loads the `nba_stats_game_report_shots` release: every field-goal
attempt of nba.com's "Inside the Game" postgame reports with the
shooter, the closest defender, tracking attributes of the shot and
contest, and nba.com's expected field-goal percentage. The reports start
with 2026-27 and include preseason games. The current season is
refreshed nightly.

A few shots appear twice as identical rows
([`unique()`](https://rdrr.io/r/base/unique.html) drops them). Preseason
games against clubs outside the NBA carry those clubs' own team and
player ids.

## Usage

``` r
load_nba_stats_game_report_shots(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_game_report_shots` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_game_report_shots>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2026`
  for the 2026-27 season). Published coverage starts at 2026 (2026-27).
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

A `hoopR_data` tibble with one row per field-goal attempt. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | stats.nba.com game id as the zero-padded 10-character text ("0022600001"); the reports cover preseason (001...), regular-season (002...) and NBA Cup final (006...) games. |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| period | integer | Period of the shot (1-4; 5 and up are overtimes). |
| game_clock | character | Game clock (time left in the period) at the shot, "M:SS". |
| shot_clock | numeric | Shot clock at the shot, in seconds (0-24). |
| shot_type | character | Point value of the attempt: 2pt or 3pt. |
| home_score | integer | Home team's score after the shot (a made shot is counted). |
| away_score | integer | Away team's score after the shot (a made shot is counted). |
| shot_made | logical | `TRUE` when the shot went in (`shot_result` is MADE). |
| featured | logical | nba.com's featured flag on the shot; `TRUE` on every row published so far. |
| shooter_player_id | integer | stats.nba.com person id of the shooter; non-NBA ids appear for non-NBA clubs' players in preseason. |
| shooter_first_name | character | Shooter's first name. |
| shooter_last_name | character | Shooter's last name. |
| shooter_name_i | character | Shooter's first initial and last name ("S. Gilgeous-Alexander"). |
| shooter_team_id | integer | stats.nba.com team id of the shooter's team (50015 = London Lions in a 2026 preseason game). |
| shooter_team_city | character | City or region of the shooter's team ("Oklahoma City", "LA"). |
| shooter_team_name | character | Nickname of the shooter's team ("Thunder"). |
| shooter_team_abbreviation | character | Three-letter abbreviation of the shooter's team ("OKC"). |
| defender_player_id | integer | stats.nba.com person id of the closest defender at the release; always on the other team. |
| defender_first_name | character | Closest defender's first name. |
| defender_last_name | character | Closest defender's last name. |
| defender_name_i | character | Closest defender's first initial and last name. |
| defender_team_id | integer | stats.nba.com team id of the closest defender's team. |
| defender_team_city | character | City or region of the closest defender's team. |
| defender_team_name | character | Nickname of the closest defender's team. |
| defender_team_abbreviation | character | Three-letter abbreviation of the closest defender's team. |
| contest_distance | numeric | nba.com's attributes.contestDistance, passed through: distance from the closest defender to the shooter at the release; unit not published. |
| contest_height | numeric | nba.com's attributes.contestHeight, passed through: height of the closest defender's contest at the release; unit not published. |
| shot_vertical | numeric | nba.com's attributes.shotVertical, passed through: the shooter's vertical rise on the shot; unit not published. |
| shooter_speed | numeric | nba.com's attributes.shooterSpeed, passed through: the shooter's speed going into the shot; unit not published. |
| shot_distance | numeric | nba.com's attributes.shotDistance, passed through: tracked distance of the shot from the basket (consistent with feet). It does not always agree with `shot_type`: some threes measure under 22 and some twos over 24. |
| release_time | numeric | nba.com's attributes.releaseTime, passed through (consistent with seconds); 0 on a large share of the shots. |
| shot_result | character | Outcome of the shot as nba.com ships it: MADE or MISS. |
| exp_fg_pct | numeric | nba.com's expected field-goal percentage for the shot (0-1), from its shot quality model; compare with `shot_made`. |
| ngss_event_id | integer | nba.com tracking (NGSS) event id of the shot within the game; a few `(game_id, ngss_event_id)` pairs repeat, most of them as identical rows. |
| x | numeric | Court x of the shot as the report ships it, in the report's own units. |
| y | numeric | Court y of the shot as the report ships it, in the report's own units. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_game_report_shots()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
[`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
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
  try(load_nba_stats_game_report_shots(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 86,580 × 37
#>    game_id   season period game_clock shot_clock shot_type home_score away_score
#>    <chr>      <int>  <int> <chr>           <dbl> <chr>          <int>      <int>
#>  1 00126000…   2027      1 11:48            14   3pt                0          0
#>  2 00126000…   2027      1 11:33            11   3pt                0          0
#>  3 00126000…   2027      1 11:21            15   2pt                2          0
#>  4 00126000…   2027      1 10:59             6   2pt                2          0
#>  5 00126000…   2027      1 10:54            20   2pt                5          0
#>  6 00126000…   2027      1 10:27            12   2pt                5          1
#>  7 00126000…   2027      1 10:09             6   3pt                5          1
#>  8 00126000…   2027      1 10:05            13   2pt                5          1
#>  9 00126000…   2027      1 9:59             19   3pt                8          1
#> 10 00126000…   2027      1 9:31              1.1 3pt                8          4
#> # ℹ 86,570 more rows
#> # ℹ 29 more variables: shot_made <lgl>, featured <lgl>,
#> #   shooter_player_id <int>, shooter_first_name <chr>, shooter_last_name <chr>,
#> #   shooter_name_i <chr>, shooter_team_id <int>, shooter_team_city <chr>,
#> #   shooter_team_name <chr>, shooter_team_abbreviation <chr>,
#> #   defender_player_id <int>, defender_first_name <chr>,
#> #   defender_last_name <chr>, defender_name_i <chr>, defender_team_id <int>, …
# }
```
