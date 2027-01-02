# **Load men's college basketball team splits by game**

Loads the `espn_mens_college_basketball_game_team_splits` release, built
from ESPN's play-by-play: transition and half court, second chances,
points off turnovers, shot zones and scoring runs of each team in each
men's college basketball game. A game ESPN has no plays for has no row.

## Usage

``` r
load_mbb_game_team_splits(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_mens_college_basketball_game_team_splits` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_game_team_splits>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2011 (2010-11). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per team per game.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | integer | ESPN game id, the join key to the play-by-play and box-score frames. |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| team_id | integer | ESPN team id, the join key to the team box score. |
| points | integer | Every point the team scored, from the play-by-play's running score (the score so far in a live game). |
| possessions | integer | Counted possessions: runs of one offense in the play-by-play (a field-goal attempt, a non-technical free throw, a turnover or a rebound names the offense); about 3% below the box estimate in the pros. |
| ppp | numeric | Points per possession, points / possessions (ORtg / 100); NA with no possessions. |
| non_possession_points | integer | Points scored while the opponent had the ball (technical free throws), so the split families add up to points minus this. |
| avg_possession_seconds | numeric | Mean game clock from the change of possession to the possession's last event. |
| transition_poss | integer | Count of transition possessions: a live start (after a made shot, a defensive rebound or a steal; not a period's first) with the first field-goal attempt within 8 seconds (pros) or 10 (college) of the change of possession and no timeout between. |
| transition_pts | integer | Points scored on the transition possessions. |
| transition_ppp | numeric | Points per transition possession; NA with none. |
| half_court_poss | integer | Count of half-court possessions: every possession that is not transition. |
| half_court_pts | integer | Points scored on the half-court possessions. |
| half_court_ppp | numeric | Points per half-court possession; NA with none. |
| second_chance_poss | integer | Count of second-chance possessions: those with an offensive rebound (not the dead-ball one between two free throws of a trip, after a technical free throw, or with no time left). |
| second_chance_pts | integer | Points scored on the second-chance possessions. |
| second_chance_ppp | numeric | Points per second-chance possession; NA with none. |
| first_chance_poss | integer | Count of first-chance possessions: those with no offensive rebound. |
| first_chance_pts | integer | Points scored on the first-chance possessions. |
| first_chance_ppp | numeric | Points per first-chance possession; NA with none. |
| tov | integer | Turnovers counted from the plays (team turnovers included). |
| live_tov | integer | Live-ball turnovers: those with a steal credited (the steal in the turnover text, or college's own Steal play next to it). |
| dead_tov | integer | Dead-ball turnovers: tov - live_tov. |
| tov_pct | numeric | Turnovers per counted possession; NA with no possessions. |
| pts_off_live_tov | integer | Points the team scored on possessions that started from the opponent's live-ball turnovers. |
| pts_off_dead_tov | integer | Points the team scored on possessions that started from the opponent's dead-ball turnovers. |
| fga | integer | Field-goal attempts on the plays. |
| fgm | integer | Field goals made on the plays. |
| rim_fga | integer | Attempts: twos under 4 feet from the rim (play coordinates). |
| rim_fgm | integer | Makes: twos under 4 feet from the rim (play coordinates). |
| rim_fg_pct | numeric | Field-goal percentage: twos under 4 feet from the rim (play coordinates); NA with no attempts. |
| mid_fga | integer | Attempts: located twos 4 feet or more from the rim. |
| mid_fgm | integer | Makes: located twos 4 feet or more from the rim. |
| mid_fg_pct | numeric | Field-goal percentage: located twos 4 feet or more from the rim; NA with no attempts. |
| fg2_unlocated_fga | integer | Attempts: twos without a play location. |
| fg2_unlocated_fgm | integer | Makes: twos without a play location. |
| fg2_unlocated_fg_pct | numeric | Field-goal percentage: twos without a play location; NA with no attempts. |
| fg3_fga | integer | Attempts: threes. |
| fg3_fgm | integer | Makes: threes (three-point field goals made). |
| fg3_fg_pct | numeric | Field-goal percentage: threes; NA with no attempts. |
| corner3_fga | integer | Attempts: located threes at or below 8.75 feet above the rim line (y_legacy 87.5). |
| corner3_fgm | integer | Makes: located threes at or below 8.75 feet above the rim line (y_legacy 87.5). |
| corner3_fg_pct | numeric | Field-goal percentage: located threes at or below 8.75 feet above the rim line (y_legacy 87.5); NA with no attempts. |
| above_break3_fga | integer | Attempts: located threes above the break. |
| above_break3_fgm | integer | Makes: located threes above the break. |
| above_break3_fg_pct | numeric | Field-goal percentage: located threes above the break; NA with no attempts. |
| fg3_unlocated_fga | integer | Attempts: threes without a play location. |
| fg3_unlocated_fgm | integer | Makes: threes without a play location. |
| fg3_unlocated_fg_pct | numeric | Field-goal percentage: threes without a play location; NA with no attempts. |
| layup_dunk_fga | integer | Attempts: shots whose play type names a layup or a dunk. |
| layup_dunk_fgm | integer | Makes: shots whose play type names a layup or a dunk. |
| layup_dunk_fg_pct | numeric | Field-goal percentage: shots whose play type names a layup or a dunk; NA with no attempts. |
| rim_rate | numeric | Share of field-goal attempts at the rim, rim_fga / fga. |
| fg3a_rate | numeric | Share of field-goal attempts from three, fg3_fga / fga. |
| avg_fg2_distance | numeric | Mean distance in feet of the located two-point attempts. |
| assisted_fgm | integer | Made field goals whose play text credits an assist. |
| assisted_share | numeric | Share of made field goals that were assisted, assisted_fgm / fgm. |
| fta | integer | Free-throw attempts on the plays (technicals included). |
| ftm | integer | Free throws made on the plays. |
| ft_rate | numeric | Free-throw rate, fta / fga. |
| bench_points | integer | Points by players the box does not mark as starters; NA without a starter flag. |
| largest_lead | integer | The team's biggest lead in points (0 if never ahead). |
| max_run | integer | The team's biggest unanswered scoring run in points. |
| sc_poss | integer | Possessions with an offensive rebound (equals team_game_splits' second_chance_poss). |
| sc_fga | integer | Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out). |
| sc_fgm | integer | Second-chance field goals made. |
| sc_fg3a | integer | Second-chance three-point attempts. |
| sc_fg3m | integer | Second-chance threes made. |
| sc_fta | integer | Second-chance free-throw attempts (the offense's technical free throws in the window included). |
| sc_ftm | integer | Second-chance free throws made. |
| sc_fg_pts | integer | Second-chance field-goal points: 2 \* sc_fgm + sc_fg3m. |
| sc_ft_pts | integer | Second-chance free-throw points: sc_ftm. |
| sc_pts | integer | Second-chance points from the running score: the rise of the offense's highest score so far on each play after its first offensive rebound, to the end of the possession. The basketball game story's second_chance_points. |
| sc_ast | integer | Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made. |
| sc_pts_unattributed | integer | sc_pts - sc_fg_pts - sc_ft_pts: 0 unless the feed's running score and its plays disagree (a stale or corrected score row). |
| sc_fg_pct | numeric | sc_fgm / sc_fga; NA without an attempt. |
| sc_fg3_pct | numeric | sc_fg3m / sc_fg3a; NA without an attempt. |
| sc_ft_pct | numeric | sc_ftm / sc_fta; NA without an attempt. |
| sc_ppp | numeric | Second-chance points per second-chance possession, sc_pts / sc_poss; NA without one. |
| opp_sc_poss | integer | The opponent's sc_poss. |
| opp_sc_fga | integer | The opponent's sc_fga. |
| opp_sc_fgm | integer | The opponent's sc_fgm. |
| opp_sc_fg3a | integer | The opponent's sc_fg3a. |
| opp_sc_fg3m | integer | The opponent's sc_fg3m. |
| opp_sc_fta | integer | The opponent's sc_fta. |
| opp_sc_ftm | integer | The opponent's sc_ftm. |
| opp_sc_fg_pts | integer | The opponent's sc_fg_pts. |
| opp_sc_ft_pts | integer | The opponent's sc_ft_pts. |
| opp_sc_pts | integer | The opponent's sc_pts. |
| opp_sc_ast | integer | The opponent's sc_ast. |
| opp_sc_fg_pct | numeric | The opponent's sc_fg_pct. |
| opp_sc_ppp | numeric | The opponent's sc_ppp. |

## See also

Other hoopR Loader Functions:
[`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md),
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
[`load_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/load_nba_injuries.md),
[`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md),
[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_mbb_game_team_splits(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 5,924 × 92
#>      game_id season team_id points possessions   ppp non_possession_points
#>        <int>  <int>   <int>  <int>       <int> <dbl>                 <int>
#>  1 401902275   2027     322     60          77 0.779                     0
#>  2 401902275   2027    2086     96          78 1.23                      0
#>  3 401902276   2027     161     65          65 1                         0
#>  4 401902276   2027    2086     99          65 1.52                      0
#>  5 401902277   2027      68    100          81 1.23                      0
#>  6 401902277   2027    2086     81          82 0.988                     0
#>  7 401902278   2027     221     76          71 1.07                      0
#>  8 401902278   2027    2086     64          71 0.901                     0
#>  9 401902279   2027    2086     89          68 1.31                      0
#> 10 401902279   2027    2717     64          68 0.941                     0
#> # ℹ 5,914 more rows
#> # ℹ 85 more variables: avg_possession_seconds <dbl>, transition_poss <int>,
#> #   transition_pts <int>, transition_ppp <dbl>, half_court_poss <int>,
#> #   half_court_pts <int>, half_court_ppp <dbl>, second_chance_poss <int>,
#> #   second_chance_pts <int>, second_chance_ppp <dbl>, first_chance_poss <int>,
#> #   first_chance_pts <int>, first_chance_ppp <dbl>, tov <int>, live_tov <int>,
#> #   dead_tov <int>, tov_pct <dbl>, pts_off_live_tov <int>, …
# }
```
