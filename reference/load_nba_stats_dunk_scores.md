# **Load hoopR NBA dunk scores**

Loads the `nba_stats_dunk_scores` release: one row per dunk with
nba.com's dunk score, its four subscores, the ball and player tracking
behind them, the alley-oop passer or the shooter whose miss was tipped
in, and how hard the dunk was contested, from the `dunkscoreleaders`
endpoint of nba.com's "Inside the Game". Every dunk is listed, not a
leaderboard. The current season is refreshed nightly.

`event_num` does not identify a row: a few `(game_id, event_num)` pairs
carry two different dunks by the same player, and a few dunks appear
twice as identical rows
([`unique()`](https://rdrr.io/r/base/unique.html) drops those). Physical
measurements with no published unit are passed through as nba.com sends
them.

## Usage

``` r
load_nba_stats_dunk_scores(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_dunk_scores` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_dunk_scores>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2026`
  for the 2026-27 season). Published coverage starts at 2024 (2024-25).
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

A `hoopR_data` tibble with one row per dunk. When both `dbConnection`
and `tablename` are supplied, the rows are appended to that table and
`NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| season_type | character | Season type of the row, `regular-season` or `playoffs`. |
| game_id | character | stats.nba.com game id as the zero-padded 10-character text ("0022600001"); its third character is the season type (2 = regular season). |
| game_date | Date | Game date (calendar date, US Eastern), parsed from nba.com's M/D/YYYY string to a Date. |
| matchup | character | Game matchup, usually as "AWAY @ HOME" ("ORL @ CLE"), the same text on both teams' dunks. |
| period | integer | Period of the dunk (1-4; 5 and up are overtimes). |
| game_clock_time | character | Game clock (time left in the period) at the dunk: "M:SS", or "SS.s" inside the last minute ("30.4"). |
| event_num | integer | stats.nba.com play-by-play event number of the dunk within the game. Not unique: a few `(game_id, event_num)` pairs carry two different dunks by the same player. |
| player_id | integer | stats.nba.com person id of the dunker; joins `player_id` / `person_id` in the other `load_nba_stats_*()` loaders. |
| player_name | character | Dunker's display name ("P.J. Washington"). |
| first_name | character | Dunker's first name as nba.com ships it. |
| last_name | character | Dunker's last name as nba.com ships it. |
| team_id | integer | stats.nba.com team id of the dunker's team (e.g. 1610612737 = Atlanta Hawks). |
| team_name | character | Nickname of the dunker's team ("Hawks"). |
| team_city | character | City or region of the dunker's team ("Atlanta", "LA"). |
| team_abbreviation | character | Three-letter abbreviation of the dunker's team ("ATL"). |
| dunk_score | numeric | nba.com's dunk score (unpublished formula), built from the jump, power, style and defensive-contest subscores; not capped at 100. |
| jump_subscore | numeric | Jump component of `dunk_score`, on nba.com's 0-100 scale. |
| power_subscore | numeric | Power component of `dunk_score`, on nba.com's 0-100 scale. |
| style_subscore | numeric | Style component of `dunk_score`, on nba.com's 0-100 scale. |
| defensive_contest_subscore | numeric | Defensive-contest component of `dunk_score`, 0-100; 0 on a dunk with no contest. |
| max_ball_height | numeric | nba.com's maxBallHeight, passed through: highest point the ball reached on the dunk; unit not published (consistent with feet above a 10-ft rim). |
| ball_speed_through_rim | numeric | nba.com's ballSpeedThroughRim, passed through: speed of the ball through the rim; unit not published. |
| player_vertical | numeric | nba.com's playerVertical, passed through: the dunker's vertical leap; unit not published (consistent with inches). |
| hang_time | numeric | nba.com's hangTime, passed through: time the dunker was in the air (consistent with seconds). |
| takeoff_distance | numeric | nba.com's takeoffDistance, passed through: the dunker's distance from the basket at takeoff; unit not published (consistent with feet). |
| reverse_dunk | logical | `TRUE` when nba.com flags the dunk as a reverse. |
| dunk360 | logical | `TRUE` when nba.com flags a 360 dunk (rare: a few a season). |
| through_the_legs | logical | `TRUE` when nba.com flags a through-the-legs dunk (rare: a few a season). |
| alley_oop | logical | `TRUE` when the dunk finished an alley-oop pass; `passer_id` is set on exactly these rows. |
| tip_in | logical | `TRUE` when the dunk put back a missed shot; `shooter_id` is set on exactly these rows. |
| self_oop | logical | `TRUE` when the dunker threw the lob to himself (rare: a few a season). |
| player_rotation | numeric | nba.com's playerRotation, passed through: the dunker's body rotation in the air, in degrees. |
| player_lateral_speed | numeric | nba.com's playerLateralSpeed, passed through: the dunker's sideways speed; unit not published. |
| ball_distance_traveled | numeric | nba.com's ballDistanceTraveled, passed through: distance the ball moved during the dunk motion; unit not published. |
| ball_reach_back | numeric | nba.com's ballReachBack, passed through: how far the dunker drew the ball back; unit not published; 0 on most dunks. |
| total_ball_acceleration | numeric | nba.com's totalBallAcceleration, passed through: the ball's acceleration through the dunk; unit not published. |
| dunking_hand | character | Hand that dunked: left, right or both. |
| jumping_foot | character | Takeoff foot: left, right or both. |
| pass_length | numeric | nba.com's passLength, passed through: length of the alley-oop pass (consistent with feet); 0 on every dunk without a passer. |
| catching_hand | character | Hand that caught the pass or tip: left, right or both on alley-oop and tip-in dunks; an empty string on every other dunk. |
| catch_distance | numeric | nba.com's catchDistance, passed through: the dunker's distance at the catch (consistent with feet); 0 unless `alley_oop` or `tip_in`. |
| lateral_catch_distance | numeric | nba.com's lateralCatchDistance, passed through: the sideways part of `catch_distance` (never larger than it); 0 unless `alley_oop` or `tip_in`. |
| passer_id | integer | stats.nba.com person id of the alley-oop passer; `NA` on every other dunk (nba.com sends 0). |
| passer_name | character | Alley-oop passer's display name; `NA` when `passer_id` is `NA`. |
| passer_first_name | character | Alley-oop passer's first name; `NA` when `passer_id` is `NA`. |
| passer_last_name | character | Alley-oop passer's last name; `NA` when `passer_id` is `NA`. |
| pass_release_point | character | Where the alley-oop pass left the passer's hand, as one "x,y,z" string ("354.306,-119.176,100.444"); unit not published; an empty string (not `NA`) on most dunks without a passer. |
| shooter_id | integer | stats.nba.com person id of the player whose missed shot the dunk tipped in; `NA` unless `tip_in` (nba.com sends 0). |
| shooter_name | character | Display name of the player whose miss was tipped in; `NA` when `shooter_id` is `NA`. |
| shooter_first_name | character | First name of the player whose miss was tipped in; `NA` when `shooter_id` is `NA`. |
| shooter_last_name | character | Last name of the player whose miss was tipped in; `NA` when `shooter_id` is `NA`. |
| shot_release_point | character | Where the tipped shot left the shooter's hand, as one "x,y,z" string; unit not published; an empty string (not `NA`) unless `tip_in`. |
| shot_length | numeric | nba.com's shotLength, passed through: distance of the missed shot that was tipped in (consistent with feet); 0 unless `tip_in`. |
| defensive_contest_level | numeric | nba.com's defensiveContestLevel, passed through: how hard the dunk was contested; it tracks `defensive_contest_subscore` closely. |
| possible_attempted_charge | logical | `TRUE` when nba.com flags that a defender may have tried to draw a charge. |
| video_available | logical | `TRUE` when nba.com has a video clip of the dunk. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_dunk_scores()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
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
[`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md),
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md),
[`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_dunk_scores(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 4,405 × 57
#>    season season_type    game_id    game_date  matchup   period game_clock_time
#>     <int> <chr>          <chr>      <date>     <chr>      <int> <chr>          
#>  1   2027 regular-season 0022600151 2026-10-31 CLE @ MIL      4 2:02           
#>  2   2027 regular-season 0022600108 2026-10-24 WAS @ CHI      1 6:00           
#>  3   2027 regular-season 0022600415 2026-12-21 PHX @ MIN      1 7:59           
#>  4   2027 regular-season 0022600122 2026-10-26 DAL @ MIA      3 9:50           
#>  5   2027 regular-season 0022600205 2026-11-09 WAS @ DET      3 6:14           
#>  6   2027 regular-season 0022600126 2026-10-26 MEM @ UTA      4 5:33           
#>  7   2027 regular-season 0022600251 2026-11-16 GSW @ NOP      4 8:55           
#>  8   2027 regular-season 0022600445 2026-12-26 MEM @ LAC      2 5:58           
#>  9   2027 regular-season 0022600333 2026-12-02 BKN @ OKC      2 1:09           
#> 10   2027 regular-season 0022600398 2026-12-19 CHI @ DAL      1 1:42           
#> # ℹ 4,395 more rows
#> # ℹ 50 more variables: event_num <int>, player_id <int>, player_name <chr>,
#> #   first_name <chr>, last_name <chr>, team_id <int>, team_name <chr>,
#> #   team_city <chr>, team_abbreviation <chr>, dunk_score <dbl>,
#> #   jump_subscore <dbl>, power_subscore <dbl>, style_subscore <dbl>,
#> #   defensive_contest_subscore <dbl>, max_ball_height <dbl>,
#> #   ball_speed_through_rim <dbl>, player_vertical <dbl>, hang_time <dbl>, …
# }
```
