# **Load hoopR NBA injuries**

Loads the `espn_nba_injuries` release: daily snapshots of ESPN's NBA
injury list, one row per injured player per snapshot date
(`as_of_date`), with the status, the injury and the expected return. A
player still on the list repeats on every date, so filter to the latest
`as_of_date` for the current list. ESPN lists the present only, so
nothing before the first snapshot (September 8, 2026) can be filled in.
The tag holds the current season only (2027 = 2026-27), as parquet. The
league's own reports, from 2018-19 on, are in
[`load_nba_stats_injury_report()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_injury_report.md).

## Usage

``` r
load_nba_injuries(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_nba_injuries` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_injuries>.

## Arguments

- seasons:

  A vector of 4-digit season-ending years (`2027` = 2026-27), like the
  other ESPN `load_nba_*()` loaders. Published coverage starts at 2027.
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

A `hoopR_data` tibble with one row per injured player per snapshot date.
When both `dbConnection` and `tablename` are supplied, the rows are
appended to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| as_of_date | Date | UTC date the snapshot was taken. ESPN reports current state only, so the file stacks one snapshot per day (a rerun replaces that day's rows). |
| league | character | League code ("nba" on every row). |
| season | integer | Season ESPN's injuries payload reports, keyed by its END year (2027 for the 2026-27 season). |
| team_id | integer | ESPN team id (joins to the ESPN roster and schedule assets). |
| team_display_name | character | Team's full display name on ESPN (e.g. Memphis Grizzlies). |
| injury_id | integer | ESPN identifier of the injury record. |
| athlete_id | integer | ESPN athlete id, recovered from the player-card link (or the headshot URL) because ESPN omits athlete.id on this endpoint. |
| athlete_display_name | character | Athlete's full name on ESPN. |
| athlete_short_name | character | Athlete's short name on ESPN (e.g. J. Williams). |
| athlete_position | character | Position abbreviation (e.g. G, F). |
| athlete_position_name | character | Position name (e.g. Guard). |
| status | character | Injury status as displayed (e.g. Out, Day-To-Day). |
| injury_date | character | Date and time ESPN gives the injury record, ISO 8601 in UTC (e.g. 2026-09-08T20:42Z); can be long before as_of_date. |
| type_id | integer | ESPN identifier of the injury status type. |
| type_name | character | ESPN constant naming the injury status (e.g. INJURY_STATUS_OUT). |
| type_abbreviation | character | Injury status abbreviation (e.g. O, DD). |
| type_description | character | Injury status in words, mostly lower case (e.g. out, day-to-day). |
| detail_type | character | Body part or kind of injury from ESPN's details object (e.g. Knee, Ankle). |
| detail_location | character | Body region of the injury (e.g. Leg, Arm). |
| detail_detail | character | Finer detail of the injury (e.g. Surgery, Sprain); NA on about a third of rows. |
| detail_side | character | Side of the body injured (Left, Right or Not Specified); NA when not given. |
| detail_return_date | character | Expected return date as ESPN lists it, a YYYY-MM-DD string. |
| detail_fantasy_status | character | Fantasy-game status label (e.g. GTD, OUT, OFS). |
| short_comment | character | Short news note on the injury. |
| long_comment | character | Longer news note on the injury. |
| source_id | integer | ESPN identifier of the injury record's source. |
| source_description | character | Where ESPN's injury record came from (e.g. basic/manual). |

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
[`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md),
[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_nba_injuries(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 10,278 × 27
#>    as_of_date league season team_id team_display_name    injury_id athlete_id
#>    <date>     <chr>   <int>   <int> <chr>                    <int>      <int>
#>  1 2026-09-08 nba      2027       1 Atlanta Hawks           532101    4431941
#>  2 2026-09-08 nba      2027       1 Atlanta Hawks           532102    4585618
#>  3 2026-09-08 nba      2027       1 Atlanta Hawks           -56292    4712863
#>  4 2026-09-08 nba      2027       2 Boston Celtics          532217    4065648
#>  5 2026-09-08 nba      2027       3 New Orleans Pelicans    -54220    4576086
#>  6 2026-09-08 nba      2027       4 Chicago Bulls           531295    4066650
#>  7 2026-09-08 nba      2027       4 Chicago Bulls           -54164    4684275
#>  8 2026-09-08 nba      2027       4 Chicago Bulls           532043    4848625
#>  9 2026-09-08 nba      2027       4 Chicago Bulls           531013    4871145
#> 10 2026-09-08 nba      2027       6 Dallas Mavericks        532222       6442
#> # ℹ 10,268 more rows
#> # ℹ 20 more variables: athlete_display_name <chr>, athlete_short_name <chr>,
#> #   athlete_position <chr>, athlete_position_name <chr>, status <chr>,
#> #   injury_date <chr>, type_id <int>, type_name <chr>, type_abbreviation <chr>,
#> #   type_description <chr>, detail_type <chr>, detail_location <chr>,
#> #   detail_detail <chr>, detail_side <chr>, detail_return_date <chr>,
#> #   detail_fantasy_status <chr>, short_comment <chr>, long_comment <chr>, …
# }
```
