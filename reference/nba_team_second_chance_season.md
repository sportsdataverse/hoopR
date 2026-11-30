# **Second-chance team season: the team box summed per season and season type**

Sums
[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md)'s
rows per team, season and season type; the rates are recomputed from the
sums, never averaged. A pure aggregation (no plays), so it also takes
per-game rows built elsewhere. `nba_team_second_chance_season()` and
`mbb_team_second_chance_season()` are the same function. They return the
same columns, value for value, as sportsdataverse-py's
`team_second_chance_season()`.

## Usage

``` r
nba_team_second_chance_season(team_box)

mbb_team_second_chance_season(team_box)
```

## Arguments

- team_box:

  [`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md)'s
  rows with `season` and `season_type` (ESPN's: 2 regular season, 3
  postseason; any other kept as its own rows; a fraction stops) joined
  on, and `points` (the team's points) when `sc_pts_share` is wanted.

## Value

A tibble, one row per `season`, `season_type` and `team_id`, in that
order (or zero rows with these columns). Counts are summed with missing
values skipped; rates are `NA` when the denominator is 0.

|  |  |  |
|----|----|----|
| col_name | type | description |
| season | integer | Season. |
| season_type | integer | ESPN season type (2 regular season, 3 postseason). |
| team_id | integer | ESPN team id. |
| games | integer | Games counted (distinct `game_id`). |
| sc_poss | integer | Season sum of `sc_poss`. |
| sc_fga | integer | Season sum of `sc_fga`. |
| sc_fgm | integer | Season sum of `sc_fgm`. |
| sc_fg3a | integer | Season sum of `sc_fg3a`. |
| sc_fg3m | integer | Season sum of `sc_fg3m`. |
| sc_fta | integer | Season sum of `sc_fta`. |
| sc_ftm | integer | Season sum of `sc_ftm`. |
| sc_fg_pts | integer | Season sum of `sc_fg_pts`. |
| sc_ft_pts | integer | Season sum of `sc_ft_pts`. |
| sc_pts | integer | Season sum of `sc_pts`. |
| sc_ast | integer | Season sum of `sc_ast`. |
| sc_pts_unattributed | integer | Season sum of `sc_pts_unattributed`. |
| sc_fg_pct | double | `sc_fgm / sc_fga` over the season. |
| sc_fg3_pct | double | `sc_fg3m / sc_fg3a` over the season. |
| sc_ft_pct | double | `sc_ftm / sc_fta` over the season. |
| sc_ppp | double | `sc_pts / sc_poss` over the season. |
| opp_sc_poss | integer | Season sum of `opp_sc_poss`. |
| opp_sc_fga | integer | Season sum of `opp_sc_fga`. |
| opp_sc_fgm | integer | Season sum of `opp_sc_fgm`. |
| opp_sc_fg3a | integer | Season sum of `opp_sc_fg3a`. |
| opp_sc_fg3m | integer | Season sum of `opp_sc_fg3m`. |
| opp_sc_fta | integer | Season sum of `opp_sc_fta`. |
| opp_sc_ftm | integer | Season sum of `opp_sc_ftm`. |
| opp_sc_fg_pts | integer | Season sum of `opp_sc_fg_pts`. |
| opp_sc_ft_pts | integer | Season sum of `opp_sc_ft_pts`. |
| opp_sc_pts | integer | Season sum of `opp_sc_pts`. |
| opp_sc_ast | integer | Season sum of `opp_sc_ast`. |
| opp_sc_fg_pct | double | `opp_sc_fgm / opp_sc_fga` over the season. |
| opp_sc_ppp | double | `opp_sc_pts / opp_sc_poss` over the season. |
| sc_pts_per_game | double | `sc_pts / games`. |
| sc_pts_share | double | `sc_pts / points` (`NA` when the input carries no `points` or a game lacks it). |

## See also

Other second-chance stats:
[`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md),
[`nba_player_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_season.md),
[`nba_second_chance_plays()`](https://hoopR.sportsdataverse.org/reference/nba_second_chance_plays.md),
[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md)

## Examples

``` r
# Downloads a season of play-by-play and team box scores.
tb <- load_nba_team_box(2025)
tb <- data.frame(
  game_id = tb$game_id, team_id = tb$team_id, season = tb$season,
  season_type = tb$season_type, points = tb$team_score
)
sc <- nba_team_second_chance_box(load_nba_pbp(2025))
games <- merge(sc, tb, by = c("game_id", "team_id"))
nba_team_second_chance_season(games)
#> # A tibble: 58 × 35
#>    season season_type team_id games sc_poss sc_fga sc_fgm sc_fg3a sc_fg3m sc_fta
#>     <int>       <int>   <int> <int>   <int>  <int>  <int>   <int>   <int>  <int>
#>  1   2025           2       1    82    1038    946    462     263      99    233
#>  2   2025           2       2    82     979    939    442     423     156    171
#>  3   2025           2       3    82    1046    970    487     268     108    267
#>  4   2025           2       4    82     880    852    410     311     120    166
#>  5   2025           2       5    82     973    903    444     342     117    193
#>  6   2025           2       6    82     920    818    446     282     116    178
#>  7   2025           2       7    82     965    904    473     178      63    237
#>  8   2025           2       8    82    1013    967    485     289     108    186
#>  9   2025           2       9    82    1077   1018    470     378     151    247
#> 10   2025           2      10    82    1279   1212    585     333     113    295
#> # ℹ 48 more rows
#> # ℹ 25 more variables: sc_ftm <int>, sc_fg_pts <int>, sc_ft_pts <int>,
#> #   sc_pts <int>, sc_ast <int>, sc_pts_unattributed <int>, sc_fg_pct <dbl>,
#> #   sc_fg3_pct <dbl>, sc_ft_pct <dbl>, sc_ppp <dbl>, opp_sc_poss <int>,
#> #   opp_sc_fga <int>, opp_sc_fgm <int>, opp_sc_fg3a <int>, opp_sc_fg3m <int>,
#> #   opp_sc_fta <int>, opp_sc_ftm <int>, opp_sc_fg_pts <int>,
#> #   opp_sc_ft_pts <int>, opp_sc_pts <int>, opp_sc_ast <int>, …
```
