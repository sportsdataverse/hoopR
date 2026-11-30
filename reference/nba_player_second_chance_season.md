# **Second-chance player season: the player box summed per season and season type**

Sums
[`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md)'s
rows per player, team, season and season type (a player traded within
the season gets a row per team); `sc_fg_pct` is recomputed from the
sums. A pure aggregation (no plays). `nba_player_second_chance_season()`
and `mbb_player_second_chance_season()` are the same function. They
return the same columns, value for value, as sportsdataverse-py's
`player_second_chance_season()`.

## Usage

``` r
nba_player_second_chance_season(player_box)

mbb_player_second_chance_season(player_box)
```

## Arguments

- player_box:

  [`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md)'s
  rows with `season` and `season_type` joined on (whole numbers; a
  fraction stops).

## Value

A tibble, one row per `season`, `season_type`, `athlete_id` and
`team_id`, in that order (or zero rows with these columns). Counts are
summed with missing values skipped; rates are `NA` when the denominator
is 0.

|                 |         |                                                    |
|-----------------|---------|----------------------------------------------------|
| col_name        | type    | description                                        |
| season          | integer | Season.                                            |
| season_type     | integer | ESPN season type (2 regular season, 3 postseason). |
| athlete_id      | integer | ESPN athlete id.                                   |
| team_id         | integer | ESPN team id.                                      |
| games           | integer | Games with a box row (distinct `game_id`).         |
| sc_fga          | integer | Season sum of `sc_fga`.                            |
| sc_fgm          | integer | Season sum of `sc_fgm`.                            |
| sc_fg3a         | integer | Season sum of `sc_fg3a`.                           |
| sc_fg3m         | integer | Season sum of `sc_fg3m`.                           |
| sc_fta          | integer | Season sum of `sc_fta`.                            |
| sc_ftm          | integer | Season sum of `sc_ftm`.                            |
| sc_fg_pts       | integer | Season sum of `sc_fg_pts`.                         |
| sc_ft_pts       | integer | Season sum of `sc_ft_pts`.                         |
| sc_pts          | integer | Season sum of `sc_pts`.                            |
| sc_ast          | integer | Season sum of `sc_ast`.                            |
| sc_fg_pct       | double  | `sc_fgm / sc_fga` over the season.                 |
| sc_pts_per_game | double  | `sc_pts / games`.                                  |

## See also

Other second-chance stats:
[`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md),
[`nba_second_chance_plays()`](https://hoopR.sportsdataverse.org/reference/nba_second_chance_plays.md),
[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md),
[`nba_team_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_season.md)

## Examples

``` r
# Downloads a season of play-by-play and player box scores.
pb <- load_nba_player_box(2025)
sc <- nba_player_second_chance_box(load_nba_pbp(2025), pb)
ids <- unique(data.frame(
  game_id = pb$game_id, athlete_id = pb$athlete_id, team_id = pb$team_id,
  season = pb$season, season_type = pb$season_type
))
games <- merge(sc, ids, by = c("game_id", "athlete_id", "team_id"))
season <- nba_player_second_chance_season(games)
head(season[order(-season$sc_pts), ])
#> # A tibble: 6 × 17
#>   season season_type athlete_id team_id games sc_fga sc_fgm sc_fg3a sc_fg3m
#>    <int>       <int>      <int>   <int> <int>  <int>  <int>   <int>   <int>
#> 1   2025           2    3136195      18    78    204    121      24       9
#> 2   2025           2    3155942      23    70    204    125      10       8
#> 3   2025           2    4017837      12    80    227    130       0       0
#> 4   2025           2    3112335       7    70    196    113      12       3
#> 5   2025           2    4871144      10    80    226    115       5       1
#> 6   2025           2    4433621       8    78    184    115       0       0
#> # ℹ 8 more variables: sc_fta <int>, sc_ftm <int>, sc_fg_pts <int>,
#> #   sc_ft_pts <int>, sc_pts <int>, sc_ast <int>, sc_fg_pct <dbl>,
#> #   sc_pts_per_game <dbl>
```
