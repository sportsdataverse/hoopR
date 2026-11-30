# **Second-chance player box: each shooter's field goals and free throws, each passer's assists**

One row per game, player and team with the player's second-chance
counts: the shooter (`athlete_id_1`) gets the field goals and free
throws, the passer (`athlete_id_2` on an assisted make) the assist, and
`sc_pts` is `sc_fg_pts + sc_ft_pts`. The players' counts add up to
[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md)'s
wherever the plays name a shooter and passer of the offense.
`nba_player_second_chance_box()` reads NBA games and
`mbb_player_second_chance_box()` men's college games. They return the
same columns, value for value, as sportsdataverse-py's
`player_second_chance_box()`.

## Usage

``` r
nba_player_second_chance_box(pbp, player_box = NULL)

mbb_player_second_chance_box(pbp, player_box = NULL)
```

## Arguments

- pbp:

  The plays of one or many games plus `athlete_id_1` and `athlete_id_2`;
  see
  [`nba_second_chance_plays()`](https://hoopR.sportsdataverse.org/reference/nba_second_chance_plays.md).

- player_box:

  `NULL` (the default), or the games' player box, as returned by
  [`load_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  or
  [`load_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (needs `game_id`, `team_id` and `athlete_id`). When given, every boxed
  player of a counted game gets a row (zeros without a second-chance
  play) and a play crediting a player to the other team is left out (a
  box with no rows gives no rows); without one, every player on a
  counted play gets a row.

## Value

A tibble, one row per game, player and team, sorted by `game_id`,
`team_id` and `athlete_id` (or zero rows with these columns). Plays
without a `game_id` are left out, with a warning.

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | ESPN game id. |
| athlete_id | integer | ESPN athlete id. |
| team_id | integer | ESPN team id of the player's team. |
| sc_fga | integer | Second-chance field-goal attempts the player took. |
| sc_fgm | integer | Second-chance field goals the player made. |
| sc_fg3a | integer | Second-chance three-point attempts the player took. |
| sc_fg3m | integer | Second-chance threes the player made. |
| sc_fta | integer | Second-chance free-throw attempts the player took. |
| sc_ftm | integer | Second-chance free throws the player made. |
| sc_fg_pts | integer | `2 * sc_fgm + sc_fg3m`. |
| sc_ft_pts | integer | `sc_ftm`. |
| sc_pts | integer | `sc_fg_pts + sc_ft_pts`. |
| sc_ast | integer | Assists on second-chance field goals, credited to the passer. |
| sc_fg_pct | double | `sc_fgm / sc_fga` (`NA` without an attempt). |

## See also

Other second-chance stats:
[`nba_player_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_season.md),
[`nba_second_chance_plays()`](https://hoopR.sportsdataverse.org/reference/nba_second_chance_plays.md),
[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md),
[`nba_team_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_season.md)

## Examples

``` r
# Downloads a season of play-by-play and player box scores.
gid <- 401705034
pbp <- load_nba_pbp(2025)
pb <- load_nba_player_box(2025)
sc <- nba_player_second_chance_box(pbp[pbp$game_id == gid, ], pb[pb$game_id == gid, ])
sc[order(-sc$sc_pts), ]
#> # A tibble: 27 × 14
#>      game_id athlete_id team_id sc_fga sc_fgm sc_fg3a sc_fg3m sc_fta sc_ftm
#>        <int>      <int>   <int>  <int>  <int>   <int>   <int>  <int>  <int>
#>  1 401705034    4066648      13      1      1       0       0      2      2
#>  2 401705034    4431736      22      2      2       0       0      0      0
#>  3 401705034       1966      13      1      1       1       1      0      0
#>  4 401705034    4897943      13      1      1       0       0      1      1
#>  5 401705034    4431778      13      3      1       0       0      0      0
#>  6 401705034    4683021      22      2      1       0       0      0      0
#>  7 401705034    4914336      22      1      1       0       0      0      0
#>  8 401705034    5105565      22      0      0       0       0      2      2
#>  9 401705034    4594326      22      0      0       0       0      2      1
#> 10 401705034    2578185      13      1      0       0       0      0      0
#> # ℹ 17 more rows
#> # ℹ 5 more variables: sc_fg_pts <int>, sc_ft_pts <int>, sc_pts <int>,
#> #   sc_ast <int>, sc_fg_pct <dbl>
gid <- 401721104
pbp <- load_mbb_pbp(2025)
pb <- load_mbb_player_box(2025)
mbb_player_second_chance_box(pbp[pbp$game_id == gid, ], pb[pb$game_id == gid, ])
#> # A tibble: 34 × 14
#>      game_id athlete_id team_id sc_fga sc_fgm sc_fg3a sc_fg3m sc_fta sc_ftm
#>        <int>      <int>   <int>  <int>  <int>   <int>   <int>  <int>  <int>
#>  1 401721104    4703644    2115      0      0       0       0      0      0
#>  2 401721104    4896530    2115      0      0       0       0      0      0
#>  3 401721104    4896531    2115      0      0       0       0      0      0
#>  4 401721104    4896534    2115      2      2       0       0      0      0
#>  5 401721104    4896536    2115      2      1       0       0      0      0
#>  6 401721104    4898239    2115      0      0       0       0      0      0
#>  7 401721104    5177169    2115      0      0       0       0      0      0
#>  8 401721104    5177229    2115      0      0       0       0      0      0
#>  9 401721104    5177231    2115      0      0       0       0      0      0
#> 10 401721104    5182547    2115      0      0       0       0      0      0
#> # ℹ 24 more rows
#> # ℹ 5 more variables: sc_fg_pts <int>, sc_ft_pts <int>, sc_pts <int>,
#> #   sc_ast <int>, sc_fg_pct <dbl>
```
