# **Load hoopR NBA handle scores**

Loads the `nba_stats_handle_scores` release: one row per ball handler's
possession segment that nba.com scored 60 or higher, with the score,
dribble moves, distance, speed, defender distance and links to the clip
(`video_*`), from the `handlescore` endpoint of nba.com's "Inside the
Game". The current season is refreshed nightly.

Only handles scoring 60 or more are published, so the rows are
highlights: averages over them do not describe a player's usual handle.

## Usage

``` r
load_nba_stats_handle_scores(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_handle_scores` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_handle_scores>,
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

A `hoopR_data` tibble with one row per ball handler's possession
segment. When both `dbConnection` and `tablename` are supplied, the rows
are appended to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| season_type | character | Season type of the row, `regular-season` or `playoffs`. |
| game_id | character | stats.nba.com game id as the zero-padded 10-character text ("0022600001"); its third character is the season type (2 = regular season). |
| game_date | Date | Game date (calendar date, US Eastern), parsed from nba.com's M/D/YYYY string to a Date. |
| home_team_id | integer | stats.nba.com team id of the home team. |
| home_team_city | character | City or region of the home team. |
| home_team_name | character | Nickname of the home team. |
| home_team_abbreviation | character | Three-letter abbreviation of the home team ("SAC"). |
| away_team_id | integer | stats.nba.com team id of the away team. |
| away_team_city | character | City or region of the away team. |
| away_team_name | character | Nickname of the away team. |
| away_team_abbreviation | character | Three-letter abbreviation of the away team ("DET"). |
| period | integer | Period of the handle (1-4; 5 and up are overtimes). |
| possession | integer | nba.com's possession identifier within the game (an id, not a count). |
| start_game_clock | character | Game clock when the handle starts: "M:SS", or "SS.s" inside the last minute. |
| end_game_clock | character | Game clock when the handle ends: "M:SS", or "SS.s" inside the last minute. |
| player_id | integer | stats.nba.com person id of the ball handler; joins `player_id` / `person_id` in the other `load_nba_stats_*()` loaders. |
| player_name | character | Ball handler's display name. |
| team_id | integer | stats.nba.com team id of the ball handler's team; always the home or the away team. |
| team_city | character | City or region of the ball handler's team. |
| team_name | character | Nickname of the ball handler's team. |
| team_abbreviation | character | Three-letter abbreviation of the ball handler's team ("OKC"). |
| handle_score | numeric | nba.com's handle score for the handle (unpublished formula); 60 or more on every row. |
| dribbles | integer | Dribbles in the handle. |
| through_legs_count | integer | Between-the-legs dribbles in the handle. |
| behind_back_count | integer | Behind-the-back dribbles in the handle. |
| hand_switch_count | integer | Times the ball switched hands during the handle. |
| total_maneuvers | integer | Dribble moves nba.com counts as maneuvers in the handle; its own count, not always through-legs + behind-back + spins. |
| spin_count | integer | Spin moves in the handle. |
| total_distance | numeric | nba.com's TOTAL_DISTANCE, passed through: distance the ball handler traveled during the handle (consistent with feet). |
| max_speed | numeric | nba.com's MAX_SPEED, passed through: the ball handler's top speed in the handle; unit not published; a few tracking outliers are far above the rest. |
| start_distance_to_basket | numeric | Ball handler's distance from the basket when the handle starts (consistent with feet on a 94-ft court). |
| end_distance_to_basket | numeric | Ball handler's distance from the basket when the handle ends (consistent with feet). |
| net_distance_change | numeric | `end_distance_to_basket` minus `start_distance_to_basket`; negative = the handler moved toward the basket. |
| avg_primary_defender_distance | numeric | Mean distance of the primary defender during the handle (consistent with feet). |
| defender_on_ground | logical | `TRUE` when nba.com flags that a defender ended up on the floor during the handle. |
| video_guid | character | nba.com clip id (UUID) of the handle; unique, except that it is an empty string on the few rows with no clip. |
| video_small_url | character | MP4 URL of the clip's small rendition (320x180) on videos.nba.com. |
| video_med_url | character | MP4 URL of the clip's medium rendition. |
| video_large_url | character | MP4 URL of the clip's large rendition. |
| video_duration | integer | Clip length in milliseconds. |
| video_small_thumb | character | Thumbnail image (JPG) URL of the clip's small rendition. |
| video_med_thumb | character | Thumbnail image (JPG) URL of the clip's medium rendition. |
| video_large_thumb | character | Thumbnail image (JPG) URL of the clip's large rendition. |
| video_vtt | character | WebVTT caption file URL of the clip. |
| video_scc | character | SCC caption file URL of the clip; an empty string when there is none. |
| video_srt | character | SRT caption file URL of the clip. |
| video_small_hls_url | character | HLS (.m3u8) URL of the clip's small rendition. |
| video_med_hls_url | character | HLS (.m3u8) URL of the clip's medium rendition. |
| video_large_hls_url | character | HLS (.m3u8) URL of the clip's large rendition. |
| video_playlist | character | HLS (.m3u8) master playlist URL of the clip. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_handle_scores()`.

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
  try(load_nba_stats_handle_scores(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 972 × 51
#>    season season_type    game_id    game_date  home_team_id home_team_city
#>     <int> <chr>          <chr>      <date>            <int> <chr>         
#>  1   2027 regular-season 0022600001 2026-10-20   1610612765 Detroit       
#>  2   2027 regular-season 0022600002 2026-10-20   1610612752 New York      
#>  3   2027 regular-season 0022600003 2026-10-20   1610612759 San Antonio   
#>  4   2027 regular-season 0022600003 2026-10-20   1610612759 San Antonio   
#>  5   2027 regular-season 0022600003 2026-10-20   1610612759 San Antonio   
#>  6   2027 regular-season 0022600003 2026-10-20   1610612759 San Antonio   
#>  7   2027 regular-season 0022600003 2026-10-20   1610612759 San Antonio   
#>  8   2027 regular-season 0022600004 2026-10-21   1610612748 Miami         
#>  9   2027 regular-season 0022600004 2026-10-21   1610612748 Miami         
#> 10   2027 regular-season 0022600004 2026-10-21   1610612748 Miami         
#> # ℹ 962 more rows
#> # ℹ 45 more variables: home_team_name <chr>, home_team_abbreviation <chr>,
#> #   away_team_id <int>, away_team_city <chr>, away_team_name <chr>,
#> #   away_team_abbreviation <chr>, period <int>, possession <int>,
#> #   start_game_clock <chr>, end_game_clock <chr>, player_id <int>,
#> #   player_name <chr>, team_id <int>, team_city <chr>, team_name <chr>,
#> #   team_abbreviation <chr>, handle_score <dbl>, dribbles <int>, …
# }
```
