# **Load hoopR NBA postgame report spotlights**

Loads the `nba_stats_game_report_spotlights` release: the player
spotlights of nba.com's "Inside the Game" postgame reports, one row per
game, module and side. `module` is `gravity`, `leverage` or `defensive`,
and only that module's columns are filled. The reports start with
2026-27 and include preseason games. The current season is refreshed
nightly.

`leverage_overall` is on two scales: most rows are a tenth of the figure
nba.com's write-up quotes, and some early preseason rows carry the
quoted figure. Some games, nearly all of them preseason, lack the rows
of one or more modules.

## Usage

``` r
load_nba_stats_game_report_spotlights(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_game_report_spotlights` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_game_report_spotlights>,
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

A `hoopR_data` tibble with one row per game per spotlight module per
side. When both `dbConnection` and `tablename` are supplied, the rows
are appended to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | stats.nba.com game id as the zero-padded 10-character text ("0022600001"); the reports cover preseason (001...), regular-season (002...) and NBA Cup final (006...) games. |
| season | integer | Season as its END year (2027 = the 2026-27 season); the loader's `seasons` argument is the START year, so `seasons = 2026` returns 2027. |
| module | character | Spotlight module of the row: gravity, leverage or defensive. Only that module's columns are filled; the others are `NA`. |
| side | character | Side of the game of the spotlighted player's team: home or away. |
| team_id | integer | stats.nba.com team id of the spotlighted player's team (the defender's team on defensive rows; 50015 = London Lions in a 2026 preseason game). |
| player_id | integer | stats.nba.com person id of the spotlighted player; the defender on defensive rows. |
| player_first_name | character | Spotlighted player's first name. |
| player_last_name | character | Spotlighted player's last name. |
| player_jersey | character | Spotlighted player's jersey number as text; `NA` on defensive rows and on some leverage rows. |
| player_position | character | Spotlighted player's listed position ("PG", "F-C"); `NA` on defensive rows and on some gravity and leverage rows. |
| summary | character | nba.com's generated write-up of the spotlight; `NA` on some leverage rows. |
| gravity_overall | numeric | Gravity rows: the player's average Gravity in the game, the defensive attention drawn beyond what nba.com's model expects. |
| gravity_on_ball_perimeter | numeric | Gravity rows: Gravity drawn with the ball on the perimeter (more than 20 feet out); can be negative. |
| gravity_off_ball_perimeter | numeric | Gravity rows: Gravity drawn without the ball on the perimeter (more than 20 feet out). |
| gravity_on_ball_interior | numeric | Gravity rows: Gravity drawn with the ball in the interior (inside 20 feet); can be negative. |
| gravity_off_ball_interior | numeric | Gravity rows: Gravity drawn without the ball in the interior (inside 20 feet); can be negative. |
| gravity_frames_total | integer | Gravity rows: tracking frames behind the player's gravity heat maps. |
| gravity_frames_on_ball | integer | Gravity rows: of `gravity_frames_total`, the frames with the player holding the ball. |
| gravity_heat_maps | character | Gravity rows: the report's heat maps as a JSON string (grid, shape, extent, vmax and encoding per map) as the page ships them. |
| leverage_overall | numeric | Leverage rows: the player's Total Leverage in the game (nba.com's model, unpublished formula). Most rows are a tenth of the figure the write-up quotes; some early 2026 preseason rows are on the quoted scale, so do not average across the two. |
| leverage_shooting | numeric | Leverage rows: leverage credited to shooting. The five components need not sum to `leverage_overall`. |
| leverage_creation | numeric | Leverage rows: leverage credited to creation (self-created shots, assists and potential assists). |
| leverage_on_ball_defense | numeric | Leverage rows: leverage credited to on-ball defense; can be negative. |
| leverage_rebounding | numeric | Leverage rows: leverage credited to rebounding. |
| leverage_turnovers | numeric | Leverage rows: leverage credited to turnovers; 0 or negative (turnovers cost value). |
| matchup_player_id | integer | Defensive rows: stats.nba.com person id of the opponent the spotlighted defender guarded. |
| matchup_player_first_name | character | Defensive rows: guarded opponent's first name. |
| matchup_player_last_name | character | Defensive rows: guarded opponent's last name. |
| matchup_team_id | integer | Defensive rows: stats.nba.com team id of the guarded opponent's team; always the other team. |
| matchup_time | character | Defensive rows: tracked time the defender spent on that opponent, "M:SS". |
| total_defense_time | character | Defensive rows: the defender's total tracked defensive time in the game, "M:SS". |
| matchup_player_points | integer | Defensive rows: points the guarded opponent scored on field goals in the matchup. |
| matchup_team_points | integer | Defensive rows: points the opponent's team scored on field goals while the defender guarded that player. |
| matchup_fgm | integer | Defensive rows: guarded opponent's field goals made in the matchup. |
| matchup_fga | integer | Defensive rows: guarded opponent's field-goal attempts in the matchup. |
| matchup_fg_pct | numeric | Defensive rows: `matchup_fgm` / `matchup_fga` as a decimal (0-1). |
| matchup_fg3m | integer | Defensive rows: guarded opponent's three-pointers made in the matchup. |
| matchup_fg3a | integer | Defensive rows: guarded opponent's three-point attempts in the matchup. |
| matchup_fg3_pct | numeric | Defensive rows: `matchup_fg3m` / `matchup_fg3a` as a decimal (0-1). |
| matchup_assists | integer | Defensive rows: guarded opponent's assists in the matchup. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin
`sportsdataverse.nba.load_nba_stats_game_report_spotlights()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
[`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
[`load_nba_stats_game_report_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_shots.md),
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
  try(load_nba_stats_game_report_spotlights(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 3,063 × 40
#>    game_id    season module    side     team_id player_id player_first_name
#>    <chr>       <int> <chr>     <chr>      <int>     <int> <chr>            
#>  1 0012600001   2027 leverage  home  1610612748   1642066 Myron            
#>  2 0012600001   2027 leverage  away  1610612740   1641723 Kobe             
#>  3 0012600002   2027 leverage  home  1610612748   1643553 Ryan             
#>  4 0012600002   2027 leverage  away  1610612750   1630538 Bones            
#>  5 0012600003   2027 gravity   home  1610612748    203507 Giannis          
#>  6 0012600003   2027 gravity   away  1610612751   1631169 Josh             
#>  7 0012600003   2027 leverage  home  1610612748    203507 Giannis          
#>  8 0012600003   2027 leverage  away  1610612751   1629008 Michael          
#>  9 0012600003   2027 defensive home  1610612748    203952 Andrew           
#> 10 0012600003   2027 defensive away  1610612751   1629008 Michael          
#> # ℹ 3,053 more rows
#> # ℹ 33 more variables: player_last_name <chr>, player_jersey <chr>,
#> #   player_position <chr>, summary <chr>, gravity_overall <dbl>,
#> #   gravity_on_ball_perimeter <dbl>, gravity_off_ball_perimeter <dbl>,
#> #   gravity_on_ball_interior <dbl>, gravity_off_ball_interior <dbl>,
#> #   gravity_frames_total <int>, gravity_frames_on_ball <int>,
#> #   gravity_heat_maps <chr>, leverage_overall <dbl>, leverage_shooting <dbl>, …
# }
```
