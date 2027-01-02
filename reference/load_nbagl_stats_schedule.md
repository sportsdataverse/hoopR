# **Load NBA G League schedules**

Loads the `nbagl_stats_schedules` release: one row per NBA G League
regular-season, cup or playoff game with both teams' scores. The running
season also lists the games still to be played. Preseason and all-star
games are left out, and so are the finished games whose ids name no kind
of game the league documents (13 in 2021-22, one each in 2025-26 and
2026-27).

## Usage

``` r
load_nbagl_stats_schedule(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nbagl_stats_schedules` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_schedules>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season; the `season` column holds the END year, 2025).
  Published coverage starts at 2009 (2009-10). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per game. When both `dbConnection`
and `tablename` are supplied, the rows are appended to that table and
`NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | NBA Stats game id, ten characters starting with 20 (the G League). |
| season | integer | Season END year: 2026 is the 2025-26 season. |
| season_type | character | regular-season, cup (tip-off tournament and winter showcase) or playoffs. Preseason and all-star games are left out. |
| game_date | character | Game date (YYYY-MM-DD). |
| matchup | character | The two teams, home team first (e.g. 'CLC vs. SBL'). |
| home_team_id | integer | NBA Stats team id of the home team. |
| home_team_abbreviation | character | Three-letter abbreviation of the home team (e.g. "CLC"). |
| home_team_name | character | City and name of the home team; NA where the league's schedule names neither. |
| home_pts | integer | Final points scored by the home team. |
| home_wl | character | Home team's result for the game (W or L). |
| away_team_id | integer | NBA Stats team id of the away team. |
| away_team_abbreviation | character | Three-letter abbreviation of the away team (e.g. "SBL"). |
| away_team_name | character | City and name of the away team; NA where the league's schedule names neither. |
| away_pts | integer | Final points scored by the away team. |
| away_wl | character | Away team's result for the game (W or L). |

## See also

The Python twin `sportsdataverse.nbagl.load_nbagl_stats_schedules()`.

Other NBA G League loader functions:
[`load_nbagl_stats_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_lineups.md),
[`load_nbagl_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_pbp.md),
[`load_nbagl_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_possessions.md)

## Examples

``` r
# \donttest{
  try(load_nbagl_stats_schedule(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 775 × 15
#>    game_id    season season_type    game_date  matchup     home_team_id
#>    <chr>       <int> <chr>          <chr>      <chr>              <int>
#>  1 2022600001   2027 regular-season 2026-12-19 SXF vs. WCB   1612709904
#>  2 2022600002   2027 regular-season 2026-12-19 CPS vs. VAL   1612709929
#>  3 2022600003   2027 regular-season 2026-12-19 OSC vs. MNE   1612709925
#>  4 2022600004   2027 regular-season 2026-12-19 RGV vs. MCC   1612709908
#>  5 2022600005   2027 regular-season 2026-12-19 DEL vs. MHU   1612709909
#>  6 2022600006   2027 regular-season 2026-12-19 AUS vs. CVL   1612709890
#>  7 2022600007   2027 regular-season 2026-12-19 CCG vs. RCR   1612709928
#>  8 2022600008   2027 regular-season 2026-12-19 GBO vs. SDC   1612709922
#>  9 2022600009   2027 regular-season 2026-12-20 SLC vs. RAP   1612709903
#> 10 2022600010   2027 regular-season 2026-12-20 IWA vs. WES   1612709911
#> # ℹ 765 more rows
#> # ℹ 9 more variables: home_team_abbreviation <chr>, home_team_name <chr>,
#> #   home_pts <int>, home_wl <chr>, away_team_id <int>,
#> #   away_team_abbreviation <chr>, away_team_name <chr>, away_pts <int>,
#> #   away_wl <chr>
# }
```
