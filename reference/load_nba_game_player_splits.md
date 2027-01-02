# **Load the NBA player splits by game**

Loads the `espn_nba_game_player_splits` release, built from ESPN's
play-by-play: each player's shots by zone, how many were assisted,
second-chance and transition scoring, and rates per 100 possessions in
each NBA game. A game without plays or without a box score has no row.

## Usage

``` r
load_nba_game_player_splits(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_nba_game_player_splits` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_game_player_splits>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2007 (2006-07). 2016 is left out: ESPN's
  plays miss too many baskets in that season. Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per player per game.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | integer | ESPN game id, the join key to the play-by-play and box-score frames. |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| athlete_id | integer | ESPN athlete id, the join key to the player box score. |
| team_id | integer | ESPN team id, the join key to the team box score. |
| minutes | numeric | Minutes from the player box (NA without a box). |
| est_possessions | numeric | Estimated possessions on the floor: the team's counted possessions times the player's share of the team's minutes (minutes / (team minutes / 5)); not an on-court count. |
| points | integer | Points from the player's made shots and free throws on the plays. |
| fga | integer | Field-goal attempts. |
| fgm | integer | Field goals made. |
| assisted_fgm | integer | Made field goals whose play text credits an assist. |
| assisted_share | numeric | Share of the player's makes that were assisted. |
| rim_fga | integer | Attempts at the rim (twos under 4 feet). |
| rim_fgm | integer | Makes at the rim. |
| rim_assisted_fgm | integer | Assisted makes at the rim. |
| rim_assisted_share | numeric | Share of makes at the rim that were assisted; NA with none. |
| fg3a | integer | Three-point attempts. |
| fg3m | integer | Threes made (three-point field goals). |
| fg3_assisted_fgm | integer | Assisted threes. |
| fg3_assisted_share | numeric | Share of made threes that were assisted; NA with none. |
| assists | integer | Made field goals crediting the player as the passer. |
| rebounds | integer | Rebounds credited to the player on the plays (team rebounds excluded). |
| tov | integer | Turnovers credited to the player. |
| live_tov | integer | The player's turnovers with a steal credited. |
| pts_per100 | numeric | Points per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| ast_per100 | numeric | Assists per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| reb_per100 | numeric | Rebounds per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| tov_per100 | numeric | Turnovers per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| sc_fga | integer | Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out). |
| sc_fgm | integer | Second-chance field goals made. |
| sc_fg3a | integer | Second-chance three-point attempts. |
| sc_fg3m | integer | Second-chance threes made. |
| sc_fta | integer | Second-chance free-throw attempts (the offense's technical free throws in the window included). |
| sc_ftm | integer | Second-chance free throws made. |
| sc_fg_pts | integer | Second-chance field-goal points: 2 \* sc_fgm + sc_fg3m. |
| sc_ft_pts | integer | Second-chance free-throw points: sc_ftm. |
| sc_pts | integer | The player's second-chance points: sc_fg_pts + sc_ft_pts. |
| sc_ast | integer | Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made. |
| sc_fg_pct | numeric | sc_fgm / sc_fga; NA without an attempt. |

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
  try(load_nba_game_player_splits(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 13,206 × 38
#>     game_id season athlete_id team_id minutes est_possessions points   fga   fgm
#>       <int>  <int>      <int>   <int>   <dbl>           <dbl>  <int> <int> <int>
#>  1   4.02e8   2027       3195       2      NA            NA        0     0     0
#>  2   4.02e8   2027       4251       2      31            63.9     38    21    12
#>  3   4.02e8   2027    3078576       2      36            74.2     17    13     7
#>  4   4.02e8   2027    4065648       2      38            78.4     13    23     6
#>  5   4.02e8   2027    4065804       2      18            37.1     11     7     4
#>  6   4.02e8   2027    4066354       2      28            57.8     17     9     4
#>  7   4.02e8   2027    4277951       2       8            16.5      2     3     1
#>  8   4.02e8   2027    4351852       2      18            37.1      4     2     2
#>  9   4.02e8   2027    4397251       2      NA            NA        0     0     0
#> 10   4.02e8   2027    4397424       2      22            45.4      3     3     1
#> # ℹ 13,196 more rows
#> # ℹ 29 more variables: assisted_fgm <int>, assisted_share <dbl>, rim_fga <int>,
#> #   rim_fgm <int>, rim_assisted_fgm <int>, rim_assisted_share <dbl>,
#> #   fg3a <int>, fg3m <int>, fg3_assisted_fgm <int>, fg3_assisted_share <dbl>,
#> #   assists <int>, rebounds <int>, tov <int>, live_tov <int>, pts_per100 <dbl>,
#> #   ast_per100 <dbl>, reb_per100 <dbl>, tov_per100 <dbl>, sc_fga <int>,
#> #   sc_fgm <int>, sc_fg3a <int>, sc_fg3m <int>, sc_fta <int>, sc_ftm <int>, …
# }
```
