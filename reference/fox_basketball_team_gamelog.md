# **Get Fox Sports Basketball Team Game Log**

**Get Fox Sports Basketball Team Game Log**

**Get Fox Sports Basketball Team Game Log**

## Usage

``` r
fox_nba_team_gamelog(team_id)

fox_mbb_team_gamelog(team_id)
```

## Arguments

- team_id:

  Fox Bifrost team id.

## Value

A `hoopR_data` tibble (long): `team_id`, `season_type`, `category`,
`game_id`, `game_date`, `opponent`, `stat`, `value`.

## See also

Other Fox Basketball Functions:
[`fox_basketball_boxscore`](https://hoopR.sportsdataverse.org/reference/fox_basketball_boxscore.md),
[`fox_basketball_league_leaders`](https://hoopR.sportsdataverse.org/reference/fox_basketball_league_leaders.md),
[`fox_basketball_odds`](https://hoopR.sportsdataverse.org/reference/fox_basketball_odds.md),
[`fox_basketball_pbp`](https://hoopR.sportsdataverse.org/reference/fox_basketball_pbp.md),
[`fox_basketball_standings`](https://hoopR.sportsdataverse.org/reference/fox_basketball_standings.md),
[`fox_basketball_team_roster`](https://hoopR.sportsdataverse.org/reference/fox_basketball_team_roster.md),
[`fox_basketball_team_stats`](https://hoopR.sportsdataverse.org/reference/fox_basketball_team_stats.md),
[`fox_basketball_teams`](https://hoopR.sportsdataverse.org/reference/fox_basketball_teams.md),
[`fox_mbb_teams_all()`](https://hoopR.sportsdataverse.org/reference/fox_mbb_teams_all.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(fox_nba_team_gamelog("1"))
#> ── Fox Sports NBA gamelog ─────────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-25 04:47:16 UTC
#> # A tibble: 165 × 8
#>    team_id season_type    category game_id game_date opponent stat         value
#>    <chr>   <chr>          <chr>    <chr>   <chr>     <chr>    <chr>        <chr>
#>  1 1       REGULAR SEASON scoring  106945  12/23     POR      fgm          37   
#>  2 1       REGULAR SEASON scoring  106945  12/23     POR      fga          107  
#>  3 1       REGULAR SEASON scoring  106945  12/23     POR      fg_percent   34.6 
#>  4 1       REGULAR SEASON scoring  106945  12/23     POR      ftm          20   
#>  5 1       REGULAR SEASON scoring  106945  12/23     POR      fta          23   
#>  6 1       REGULAR SEASON scoring  106945  12/23     POR      ft_percent   87.0 
#>  7 1       REGULAR SEASON scoring  106945  12/23     POR      x3fgm        13   
#>  8 1       REGULAR SEASON scoring  106945  12/23     POR      x3fga        50   
#>  9 1       REGULAR SEASON scoring  106945  12/23     POR      x3fg_percent 26.0 
#> 10 1       REGULAR SEASON scoring  106945  12/23     POR      pts          107  
#> # ℹ 155 more rows
# }
```
