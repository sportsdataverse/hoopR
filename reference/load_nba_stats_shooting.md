# **Load hoopR NBA Stats shooting and shot defense**

Loads one table of the `nba_stats_shooting` release:

- `player_shot_locations`, `team_shot_locations`: makes, attempts and
  percentage in each zone of the floor.

- `player_opp_shot_locations`, `team_opp_shot_locations`: the same for
  the opponents, for a player while on the floor.

- `player_shots`, `team_shots`, `opp_shots`: two-pointers,
  three-pointers and effective percentage from tracked shots;
  `opp_shots` is what each team's opponents shot.

- `player_shot_defense`, `team_shot_defense`: shots taken with the
  player or team as the closest defender, against the same shooters'
  usual percentage.

Every file stacks regular season and playoffs, per-game averages and
totals and, for shot defense, six kinds of shot that overlap. Filter on
`season_type`, `per_mode` and `defense_category` before summing. In
`player_shot_defense` a player whose listed position changed during the
season has a row per position.

## Usage

``` r
load_nba_stats_shooting(
  seasons = most_recent_nba_stats_season(),
  table = NULL,
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_shooting` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_shooting>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season). The four shot location tables start at 1996
  (1996-97), the others at 2013 (2013-14). Pass `seasons = TRUE` for
  every published season.

- table:

  Name of the table to load, one of those above.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per player or team per season type
per per mode (and per defense category in the shot defense tables). When
both `dbConnection` and `tablename` are supplied, the rows are appended
to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| player_id | integer | stats.nba.com player identifier; joins to every other nba_stats loader. Player tables only. |
| player_name | character | Player's full name as stats.nba.com lists it. Player tables only. |
| player_last_team_id | integer | stats.nba.com id of the player's last team of the season (player_shots and player_shot_defense). |
| player_last_team_abbreviation | character | Abbreviation of the player's last team of the season (player_shots and player_shot_defense). |
| player_position | character | Listed position, e.g. 'G' or 'F-C' (player_shot_defense). A player whose listed position changed during the season has a row for each. |
| team_id | integer | stats.nba.com team identifier. Team tables and the player shot location tables. |
| team_name | character | Team's full name, e.g. 'Boston Celtics'. Team tables only. |
| team_abbreviation | character | Team abbreviation, e.g. 'BOS'. Not in the team shot location tables. |
| age | numeric | Player's age in years as stats.nba.com lists it for the season. Player tables only. |
| nickname | character | Player's first name or nickname as stats.nba.com lists it (player shot location tables). |
| gp | integer | Games played in the split. Tracked shot and shot defense tables. |
| g | integer | Games stats.nba.com counts for the split (its G column). Tracked shot and shot defense tables. |
| fga_frequency | numeric | Share (0-1) of all field-goal attempts that the row covers; 1 because these tables cover every shot. |
| fgm | numeric | Field goals made in the row's per_mode. In opp_shots, made by the team's opponents. |
| fga | numeric | Field goals attempted in the row's per_mode. In opp_shots, attempted by the team's opponents. |
| fg_pct | numeric | Field-goal percentage (0-1). |
| efg_pct | numeric | Effective field-goal percentage (0-1), weighting made threes by 1.5. |
| fg2_a_frequency | numeric | Share (0-1) of field-goal attempts that were two-pointers. |
| fg2_m | numeric | Two-point field goals made. |
| fg2_a | numeric | Two-point field goals attempted. |
| fg2_pct | numeric | Two-point field-goal percentage (0-1). |
| fg3_a_frequency | numeric | Share (0-1) of field-goal attempts that were three-pointers. |
| fg3_m | numeric | Three-point field goals made. |
| fg3_a | numeric | Three-point field goals attempted. |
| fg3_pct | numeric | Three-point field-goal percentage (0-1). |
| freq | numeric | Share (0-1) of the shots defended that fall in the row's defense_category (shot defense tables). |
| d_fgm | numeric | Field goals made while the player or team was the closest defender (shot defense tables). |
| d_fga | numeric | Field goals attempted while the player or team was the closest defender (shot defense tables). |
| d_fg_pct | numeric | Field-goal percentage (0-1) allowed as the closest defender (shot defense tables). |
| normal_fg_pct | numeric | Usual field-goal percentage (0-1) of the same shooters on this kind of shot (shot defense tables). |
| pct_plusminus | numeric | d_fg_pct minus normal_fg_pct: negative means shooters did worse than usual (shot defense tables). |
| restricted_area_fgm | numeric | Field goals made in the restricted area (shot location tables). |
| restricted_area_fga | numeric | Field goals attempted in the restricted area (shot location tables). |
| restricted_area_fg_pct | numeric | Field-goal percentage (0-1) in the restricted area (shot location tables). |
| in_the_paint_non_ra_fgm | numeric | Field goals made in the paint outside the restricted area (shot location tables). |
| in_the_paint_non_ra_fga | numeric | Field goals attempted in the paint outside the restricted area (shot location tables). |
| in_the_paint_non_ra_fg_pct | numeric | Field-goal percentage (0-1) in the paint outside the restricted area (shot location tables). |
| mid_range_fgm | numeric | Field goals made from mid-range (shot location tables). |
| mid_range_fga | numeric | Field goals attempted from mid-range (shot location tables). |
| mid_range_fg_pct | numeric | Field-goal percentage (0-1) from mid-range (shot location tables). |
| left_corner_3_fgm | numeric | Field goals made from three in the left corner (shot location tables). |
| left_corner_3_fga | numeric | Field goals attempted from three in the left corner (shot location tables). |
| left_corner_3_fg_pct | numeric | Field-goal percentage (0-1) from three in the left corner (shot location tables). |
| right_corner_3_fgm | numeric | Field goals made from three in the right corner (shot location tables). |
| right_corner_3_fga | numeric | Field goals attempted from three in the right corner (shot location tables). |
| right_corner_3_fg_pct | numeric | Field-goal percentage (0-1) from three in the right corner (shot location tables). |
| above_the_break_3_fgm | numeric | Field goals made from three above the break (shot location tables). |
| above_the_break_3_fga | numeric | Field goals attempted from three above the break (shot location tables). |
| above_the_break_3_fg_pct | numeric | Field-goal percentage (0-1) from three above the break (shot location tables). |
| backcourt_fgm | numeric | Field goals made from the backcourt (shot location tables). |
| backcourt_fga | numeric | Field goals attempted from the backcourt (shot location tables). |
| backcourt_fg_pct | numeric | Field-goal percentage (0-1) from the backcourt (shot location tables). |
| corner_3_fgm | numeric | Field goals made from three in either corner (left plus right) (shot location tables). |
| corner_3_fga | numeric | Field goals attempted from three in either corner (left plus right) (shot location tables). |
| corner_3_fg_pct | numeric | Field-goal percentage (0-1) from three in either corner (left plus right) (shot location tables). |
| restricted_area_opp_fgm | numeric | Opponent field goals made in the restricted area (opponent shot location tables). |
| restricted_area_opp_fga | numeric | Opponent field goals attempted in the restricted area (opponent shot location tables). |
| restricted_area_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) in the restricted area (opponent shot location tables). |
| in_the_paint_non_ra_opp_fgm | numeric | Opponent field goals made in the paint outside the restricted area (opponent shot location tables). |
| in_the_paint_non_ra_opp_fga | numeric | Opponent field goals attempted in the paint outside the restricted area (opponent shot location tables). |
| in_the_paint_non_ra_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) in the paint outside the restricted area (opponent shot location tables). |
| mid_range_opp_fgm | numeric | Opponent field goals made from mid-range (opponent shot location tables). |
| mid_range_opp_fga | numeric | Opponent field goals attempted from mid-range (opponent shot location tables). |
| mid_range_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) from mid-range (opponent shot location tables). |
| left_corner_3_opp_fgm | numeric | Opponent field goals made from three in the left corner (opponent shot location tables). |
| left_corner_3_opp_fga | numeric | Opponent field goals attempted from three in the left corner (opponent shot location tables). |
| left_corner_3_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) from three in the left corner (opponent shot location tables). |
| right_corner_3_opp_fgm | numeric | Opponent field goals made from three in the right corner (opponent shot location tables). |
| right_corner_3_opp_fga | numeric | Opponent field goals attempted from three in the right corner (opponent shot location tables). |
| right_corner_3_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) from three in the right corner (opponent shot location tables). |
| above_the_break_3_opp_fgm | numeric | Opponent field goals made from three above the break (opponent shot location tables). |
| above_the_break_3_opp_fga | numeric | Opponent field goals attempted from three above the break (opponent shot location tables). |
| above_the_break_3_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) from three above the break (opponent shot location tables). |
| backcourt_opp_fgm | numeric | Opponent field goals made from the backcourt (opponent shot location tables). |
| backcourt_opp_fga | numeric | Opponent field goals attempted from the backcourt (opponent shot location tables). |
| backcourt_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) from the backcourt (opponent shot location tables). |
| corner_3_opp_fgm | numeric | Opponent field goals made from three in either corner (left plus right) (opponent shot location tables). |
| corner_3_opp_fga | numeric | Opponent field goals attempted from three in either corner (left plus right) (opponent shot location tables). |
| corner_3_opp_fg_pct | numeric | Opponent field-goal percentage (0-1) from three in either corner (left plus right) (opponent shot location tables). |
| season | integer | Season END year (2025 for 2024-25), the year in the file name. |
| season_type | character | 'regular-season' or 'playoffs'. Filter on it before summing: a file holds both. |
| per_mode | character | 'pergame' (per-game averages) or 'totals' (season totals). Filter on it before summing: a file holds both. |
| defense_category | character | Kind of shot defended: 'overall', '2-pointers', '3-pointers', 'less-than-6ft', 'less-than-10ft' or 'greater-than-15ft'. They overlap, so read one at a time (shot defense tables). |

Each table has its own columns, a part of those listed. `season` is the
END year (`2025` for 2024-25).

## See also

[`load_nba_stats_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
for every shot with its location, and the Python twin
`sportsdataverse.nba.load_nba_stats_shooting()`.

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
[`load_nba_stats_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_referee_assignments.md),
[`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md),
[`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md),
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md),
[`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_shooting(seasons = 2024, table = "team_shot_locations"))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 92 × 29
#>       team_id team_name             restricted_area_fgm restricted_area_fga
#>         <int> <chr>                               <dbl>               <dbl>
#>  1 1610612737 Atlanta Hawks                        18.1                27.7
#>  2 1610612738 Boston Celtics                       14.5                20.6
#>  3 1610612751 Brooklyn Nets                        15.3                24.5
#>  4 1610612766 Charlotte Hornets                    15.3                24.4
#>  5 1610612741 Chicago Bulls                        17.6                28  
#>  6 1610612739 Cleveland Cavaliers                  17.1                25.2
#>  7 1610612742 Dallas Mavericks                     16.7                24.1
#>  8 1610612743 Denver Nuggets                       20.6                30.1
#>  9 1610612765 Detroit Pistons                      17.5                26.5
#> 10 1610612744 Golden State Warriors                14.8                22.3
#> # ℹ 82 more rows
#> # ℹ 25 more variables: restricted_area_fg_pct <dbl>,
#> #   in_the_paint_non_ra_fgm <dbl>, in_the_paint_non_ra_fga <dbl>,
#> #   in_the_paint_non_ra_fg_pct <dbl>, mid_range_fgm <dbl>, mid_range_fga <dbl>,
#> #   mid_range_fg_pct <dbl>, left_corner_3_fgm <dbl>, left_corner_3_fga <dbl>,
#> #   left_corner_3_fg_pct <dbl>, right_corner_3_fgm <dbl>,
#> #   right_corner_3_fga <dbl>, right_corner_3_fg_pct <dbl>, …
# }
```
