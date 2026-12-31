# **Load men's college basketball shooting form over rolling shot windows**

Loads the `espn_mens_college_basketball_rolling_windows` release: every
Division I shooter's make rate over his last `window_n` (50 and 200)
field-goal attempts (`metric = "fg_pct"`) and three-point attempts
(`"fg3_pct"`), computed from
[`load_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).
Windows count attempts, not games, and cross season boundaries: `cur` is
the latest window, `prev` the window before it, `season_start` the
window entering the season and `career_baseline` every attempt before
`cur`'s window. Keep `qualified` rows before ranking or comparing
players. `entity_id` is the ESPN athlete id and `team_id` the ESPN team
id, both integer: they join `athlete_id` and `team_id` in
[`load_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).

## Usage

``` r
load_mbb_rolling_windows(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_mens_college_basketball_rolling_windows` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_rolling_windows>,
published by <https://github.com/sportsdataverse/hoopR-mbb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2006 (2005-06). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per player per metric per window
size.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season the windows run through, as the year it ends in (2026 = 2025-26). |
| entity_type | character | Always "player". |
| entity_id | integer | ESPN athlete id of the shooter. It follows the player across seasons and schools. |
| entity_name | character | Shooter's name from the play-by-play; NA on the few rows where ESPN left it out (under 2% of shots a season). |
| team_id | integer | ESPN team id of the shooter's latest counted attempt through the season. |
| metric | character | What the row measures: "fg_pct" or "fg3_pct". |
| window_unit | character | What the window counts: "fga" (every field-goal attempt) or "fg3a" (three-point attempts), regular season and postseason. |
| window_n | integer | Window size in attempts (50 or 200), not games. |
| cur | numeric | Make rate over the player's last n attempts through the season (the current window). |
| prev | numeric | Make rate over the window_n attempts just before the current window; NA unless that whole window exists. |
| season_start | numeric | Make rate over the last window_n attempts before the season began; NA unless the player had taken that many by then. |
| career_baseline | numeric | Make rate over every recorded attempt (2005-06 on) before the current window; NA unless there are at least window_n of them. |
| delta_prev | numeric | cur - prev; NA when either side is NA. |
| delta_season | numeric | cur - season_start; NA when either side is NA. |
| delta_career | numeric | cur - career_baseline; NA when either side is NA. |
| delta_prev_rank | integer | Rank of delta_prev among the season's qualified rows of the same window, 1 = biggest riser; ties share the lowest rank. |
| n | integer | Attempts the current window holds, window_n, or fewer for a player who has not taken that many. |
| qualified | logical | TRUE when n equals window_n. Filter on it before ranking players. |
| last_event_date | Date | Date of the player's latest counted attempt through the season. |
| as_of_date | Date | Date of the latest counted attempt in the league that season, the date the windows are current through. |
| id_source | character | Whose player ids entity_id holds: always "espn". |

## See also

Other hoopR Loader Functions:
[`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md),
[`load_mbb_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_team_splits.md),
[`load_mbb_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_official_seasons.md),
[`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
[`load_mbb_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_mbb_percentiles.md),
[`load_nba_depthcharts()`](https://hoopR.sportsdataverse.org/reference/load_nba_depthcharts.md),
[`load_nba_game_on_off()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_on_off.md),
[`load_nba_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_player_splits.md),
[`load_nba_game_stints()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_stints.md),
[`load_nba_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_team_splits.md),
[`load_nba_game_units()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_units.md),
[`load_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/load_nba_injuries.md),
[`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md),
[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_mbb_rolling_windows(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 19,564 × 21
#>    season entity_type entity_id entity_name  team_id metric window_unit window_n
#>     <int> <chr>           <int> <chr>          <int> <chr>  <chr>          <int>
#>  1   2027 player        4398147 John Carter…    2166 fg3_p… fg3a              50
#>  2   2027 player        4432182 Cam'Ron Fle…    2272 fg3_p… fg3a              50
#>  3   2027 player        4432198 Dominick Ha…     279 fg3_p… fg3a              50
#>  4   2027 player        4432398 Noah Taitz      2815 fg3_p… fg3a              50
#>  5   2027 player        4432524 Quaran McPh…    2433 fg3_p… fg3a              50
#>  6   2027 player        4432638 Daeshun Ruf…    2296 fg3_p… fg3a              50
#>  7   2027 player        4432739 Dylan Ander…    2464 fg3_p… fg3a              50
#>  8   2027 player        4432741 Dior Johnson    2116 fg3_p… fg3a              50
#>  9   2027 player        4433038 Liam McChes…    2363 fg3_p… fg3a              50
#> 10   2027 player        4433257 Quincy Allen    2545 fg3_p… fg3a              50
#> # ℹ 19,554 more rows
#> # ℹ 13 more variables: cur <dbl>, prev <dbl>, season_start <dbl>,
#> #   career_baseline <dbl>, delta_prev <dbl>, delta_season <dbl>,
#> #   delta_career <dbl>, delta_prev_rank <int>, n <int>, qualified <lgl>,
#> #   last_event_date <date>, as_of_date <date>, id_source <chr>
# }
```
