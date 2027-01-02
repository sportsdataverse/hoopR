# **Load hoopR NBA Last Two Minute reports**

Loads the `nba_stats_l2m` release: one row per play the league reviewed
in a Last Two Minute report, with its grade in `decision` (`CC` correct
call, `CNC` correct non-call, `IC` incorrect call, `INC` incorrect
non-call), its explanation, the clock, and the players involved with
their NBA Stats ids. Regular season, playoffs and play-in; earlier
reports are PDFs and are not included.
[`nba_l2m()`](https://hoopR.sportsdataverse.org/reference/nba_l2m.md)
reads one report from the league's site.

## Usage

``` r
load_nba_stats_l2m(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_l2m` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_l2m>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season). Published coverage starts at 2018 (2018-19).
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

A `hoopR_data` tibble with one row per reviewed play. When both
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
| home_score | integer | Home team's final score, as the report gives it. |
| away_score | integer | Away team's final score, as the report gives it. |
| play_num | integer | Place of the play in the game's report, from 1. |
| period | integer | Period number (1-4; 5 and up are overtimes). |
| period_name | character | Period as the report prints it, e.g. Q4, or Q5 for the first overtime. |
| pc_time | character | Game clock at the play, as printed (01:58.7). |
| seconds_remaining | numeric | Seconds left in the period at the play. |
| call_type | character | What was reviewed, as printed (Foul: Loose Ball). |
| call | character | FOUL, TURNOVER, VIOLATION, STOPPAGE or INSTANT REPLAY: the part of call_type before the colon. |
| type | character | The kind of foul, turnover or violation (SHOOTING, LOOSE BALL): the part of call_type after the colon. |
| committing | character | Who committed the foul or violation, or would have: a player, a team or a coach. |
| committing_player_id | integer | NBA Stats player id of `committing`, matched by full name to the game's box score; NA for a team or a coach, and for a name the box score spells another way. |
| disadvantaged | character | Who was fouled or hurt by the play, or would have been: a player or a team. |
| disadvantaged_player_id | integer | NBA Stats player id of `disadvantaged`, matched the same way. |
| decision | character | The league's grade: CC (correct call), CNC (correct non-call), IC (incorrect call) or INC (incorrect non-call); NA where it gave none. |
| decision_raw | character | The grade as printed; NA when blank. |
| comment | character | The league's explanation of its grade. |
| difficulty | character | How visible the play was, as printed (Observable, Undetectable). |
| video_event_id | character | The league's id for the clip of the play. |
| pos_id | integer | Id of the possession in the report's own numbering. |
| pos_start | character | Game clock when that possession began. |
| pos_end | character | Game clock when that possession ended. |
| pos_team_id | integer | NBA Stats team id of the team in possession. |
| l2m_comments | character | The league's note on the whole report, repeated on each of its rows; NA for most games. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_l2m()`.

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
  try(load_nba_stats_l2m(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 3,311 × 32
#>    season season_type_id game_id    game_date  home_team_id away_team_id
#>     <int> <chr>          <chr>      <date>            <int>        <int>
#>  1   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  2   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  3   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  4   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  5   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  6   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  7   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  8   2027 2              0022600085 2026-10-21   1610612753   1610612737
#>  9   2027 2              0022600085 2026-10-21   1610612753   1610612737
#> 10   2027 2              0022600085 2026-10-21   1610612753   1610612737
#> # ℹ 3,301 more rows
#> # ℹ 26 more variables: home_team_abbr <chr>, away_team_abbr <chr>,
#> #   home_score <int>, away_score <int>, play_num <int>, period <int>,
#> #   period_name <chr>, pc_time <chr>, seconds_remaining <dbl>, call_type <chr>,
#> #   call <chr>, type <chr>, committing <chr>, committing_player_id <int>,
#> #   disadvantaged <chr>, disadvantaged_player_id <int>, decision <chr>,
#> #   decision_raw <chr>, comment <chr>, difficulty <chr>, …
# }
```
