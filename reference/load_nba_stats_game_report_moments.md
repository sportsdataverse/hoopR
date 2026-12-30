# **Load hoopR NBA postgame report moments**

Loads the `nba_stats_game_report_moments` release: the key moments of
nba.com's "Inside the Game" postgame reports, five per game (four on a
few), each with its headline, write-up, category, player and clip links.
The reports start with 2026-27 and cover preseason, regular-season and
NBA Cup final games. The current season is refreshed nightly.

`event_num` is the play-by-play event number of the moment's play.

## Usage

``` r
load_nba_stats_game_report_moments(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_game_report_moments` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_game_report_moments>,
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

A `hoopR_data` tibble with one row per moment per game. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | stats.nba.com game id as the zero-padded 10-character text ("0022600001"); the reports cover preseason (001...), regular-season (002...) and NBA Cup final (006...) games. |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| rank | integer | Order of the moment in the report, 1-5 (a few games have only four moments). |
| guid | character | nba.com's video id (UUID) of the moment's clip; unique, except that it is an empty string on the few rows with no clip (durations 0). |
| title | character | Headline of the moment ("Saddiq Bey Finds the Mark from Three"). |
| summary | character | nba.com's generated one-sentence write-up of the play. |
| category | character | nba.com's label for the moment: Scoring (most of them), Highlight, Momentum, Clutch, Defense, Creation or Milestone. |
| event_num | integer | stats.nba.com play-by-play event number of the moment's play within the game. |
| player_id | integer | stats.nba.com person id of the moment's player. |
| play_list_url | character | HLS (.m3u8) master playlist URL of the clip on videos.nba.com. |
| large_url | character | MP4 URL of the clip's large rendition (1280x720). |
| large_hls | character | HLS (.m3u8) URL of the clip's large rendition (3500 kbps, 1280x720). |
| large_thumbnail | character | Thumbnail image (JPG) URL of the clip's large rendition. |
| large_duration | integer | Clip length in milliseconds; the same value in all three renditions. |
| medium_url | character | MP4 URL of the clip's medium rendition (960x540). |
| medium_hls | character | HLS URL of the clip's medium rendition; an empty string when there is none. |
| medium_thumbnail | character | Thumbnail image (JPG) URL of the clip's medium rendition. |
| medium_duration | integer | Clip length in milliseconds; the same value in all three renditions. |
| small_url | character | MP4 URL of the clip's small rendition (320x180). |
| small_hls | character | HLS URL of the clip's small rendition; an empty string when there is none. |
| small_thumbnail | character | Thumbnail image (JPG) URL of the clip's small rendition. |
| small_duration | integer | Clip length in milliseconds; the same value in all three renditions. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_game_report_moments()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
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
  try(load_nba_stats_game_report_moments(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 2,633 × 22
#>    game_id    season  rank guid       title summary category event_num player_id
#>    <chr>       <int> <int> <chr>      <chr> <chr>   <chr>        <int>     <int>
#>  1 0012600001   2027     1 c65a6df8-… Tre … Tre Do… Scoring        712   1643621
#>  2 0012600001   2027     2 99a28e4e-… Tre … Myron … Scoring        690   1643621
#>  3 0012600001   2027     3 21a10161-… Myro… Myron … Scoring        577   1642066
#>  4 0012600001   2027     4 3b1ce6f9-… Gian… Davion… Scoring        367    203507
#>  5 0012600001   2027     5 cf8a8667-… Jaro… With 8… Scoring        565   1643555
#>  6 0012600002   2027     1 de5e5a31-… Reev… Antoni… Clutch         701   1641810
#>  7 0012600002   2027     2 8a52e753-… Conw… Ryan C… Scoring        690   1643553
#>  8 0012600002   2027     3 4795bba3-… Gold… Vladis… Scoring        696   1642884
#>  9 0012600002   2027     4 d12a7387-… Hyla… Bones … Scoring        266   1630538
#> 10 0012600002   2027     5 e525568c-… Pull… Zyon P… Momentum       659   1642389
#> # ℹ 2,623 more rows
#> # ℹ 13 more variables: play_list_url <chr>, large_url <chr>, large_hls <chr>,
#> #   large_thumbnail <chr>, large_duration <int>, medium_url <chr>,
#> #   medium_hls <chr>, medium_thumbnail <chr>, medium_duration <int>,
#> #   small_url <chr>, small_hls <chr>, small_thumbnail <chr>,
#> #   small_duration <int>
# }
```
