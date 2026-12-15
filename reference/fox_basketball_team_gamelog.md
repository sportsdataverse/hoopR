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
#> ℹ Data updated: 2026-12-15 02:03:42 UTC
#> # A tibble: 165 × 8
#>    team_id season_type    category game_id game_date opponent stat         value
#>    <chr>   <chr>          <chr>    <chr>   <chr>     <chr>    <chr>        <chr>
#>  1 1       REGULAR SEASON scoring  106865  12/13     @BKN     fgm          38   
#>  2 1       REGULAR SEASON scoring  106865  12/13     @BKN     fga          82   
#>  3 1       REGULAR SEASON scoring  106865  12/13     @BKN     fg_percent   46.3 
#>  4 1       REGULAR SEASON scoring  106865  12/13     @BKN     ftm          18   
#>  5 1       REGULAR SEASON scoring  106865  12/13     @BKN     fta          21   
#>  6 1       REGULAR SEASON scoring  106865  12/13     @BKN     ft_percent   85.7 
#>  7 1       REGULAR SEASON scoring  106865  12/13     @BKN     x3fgm        21   
#>  8 1       REGULAR SEASON scoring  106865  12/13     @BKN     x3fga        46   
#>  9 1       REGULAR SEASON scoring  106865  12/13     @BKN     x3fg_percent 45.7 
#> 10 1       REGULAR SEASON scoring  106865  12/13     @BKN     pts          115  
#> # ℹ 155 more rows
# }
```
