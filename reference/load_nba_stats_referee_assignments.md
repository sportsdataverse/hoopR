# **Load hoopR NBA referee assignments**

Loads the `nba_stats_referee_assignments` release: the crew the league
announced for each game, one row per official per game. A late change
can differ from
[`load_nba_stats_officials()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
which has the officials of the box score; match the two by `official_id`
first and then by name. The 12 games of April 3, 2019 are missing at the
source.
[`nba_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/nba_referee_assignments.md)
reads one day from the league's site.

## Usage

``` r
load_nba_stats_referee_assignments(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_referee_assignments` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_referee_assignments>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season). Published coverage starts at 2015 (from
  December 2, 2015). Pass `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per official per game. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its ENDING year (2026 = the 2025-26 season), the published asset's stamp. |
| season_type_id | character | Season-type digit: the 3rd character of game_id. 2 = regular season, 4 = playoffs, 5 = play-in, 6 = NBA Cup final. |
| game_id | character | 10-digit zero-padded NBA Stats game id. |
| game_date | Date | Date the game was played (US Eastern). |
| home_team_id | integer | NBA Stats team id of the home team. |
| away_team_id | integer | NBA Stats team id of the away team. |
| home_team_abbr | character | Home team's three-letter code. |
| away_team_abbr | character | Away team's three-letter code. |
| crew_position | integer | Place in the league's crew list, 1 to 4. The first is the crew chief by custom and the fourth the alternate; the source does not name the roles. |
| official_id | integer | NBA Stats id of the official. A few officials carry another id in [`load_nba_stats_officials()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md). |
| official_name | character | The official's full name. |
| jersey_num | character | The official's jersey number; NA in 2015-16. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_referee_assignments()`.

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
[`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md),
[`load_nba_stats_shooting()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shooting.md),
[`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md),
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md),
[`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_referee_assignments(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 1,474 × 12
#>    season season_type_id game_id    game_date  home_team_id away_team_id
#>     <int> <chr>          <chr>      <date>            <int>        <int>
#>  1   2027 2              0022600001 2026-10-20   1610612765   1610612738
#>  2   2027 2              0022600001 2026-10-20   1610612765   1610612738
#>  3   2027 2              0022600001 2026-10-20   1610612765   1610612738
#>  4   2027 2              0022600002 2026-10-20   1610612752   1610612755
#>  5   2027 2              0022600002 2026-10-20   1610612752   1610612755
#>  6   2027 2              0022600002 2026-10-20   1610612752   1610612755
#>  7   2027 2              0022600003 2026-10-20   1610612759   1610612760
#>  8   2027 2              0022600003 2026-10-20   1610612759   1610612760
#>  9   2027 2              0022600003 2026-10-20   1610612759   1610612760
#> 10   2027 2              0022600004 2026-10-21   1610612748   1610612750
#> # ℹ 1,464 more rows
#> # ℹ 6 more variables: home_team_abbr <chr>, away_team_abbr <chr>,
#> #   crew_position <int>, official_id <int>, official_name <chr>,
#> #   jersey_num <chr>
# }
```
