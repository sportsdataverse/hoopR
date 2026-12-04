# **Get Fox Sports Basketball Standings**

**Get Fox Sports Basketball Standings**

**Get Fox Sports Basketball Standings**

## Usage

``` r
fox_nba_standings(team_id)

fox_mbb_standings(team_id)
```

## Arguments

- team_id:

  Fox Bifrost team id (standings of that team's conference/division).

## Value

A `hoopR_data` tibble of standings rows (`team_id`, `section`, the
standings columns, `entity_id`).

## See also

Other Fox Basketball Functions:
[`fox_basketball_boxscore`](https://hoopR.sportsdataverse.org/reference/fox_basketball_boxscore.md),
[`fox_basketball_league_leaders`](https://hoopR.sportsdataverse.org/reference/fox_basketball_league_leaders.md),
[`fox_basketball_odds`](https://hoopR.sportsdataverse.org/reference/fox_basketball_odds.md),
[`fox_basketball_pbp`](https://hoopR.sportsdataverse.org/reference/fox_basketball_pbp.md),
[`fox_basketball_team_gamelog`](https://hoopR.sportsdataverse.org/reference/fox_basketball_team_gamelog.md),
[`fox_basketball_team_roster`](https://hoopR.sportsdataverse.org/reference/fox_basketball_team_roster.md),
[`fox_basketball_team_stats`](https://hoopR.sportsdataverse.org/reference/fox_basketball_team_stats.md),
[`fox_basketball_teams`](https://hoopR.sportsdataverse.org/reference/fox_basketball_teams.md),
[`fox_mbb_teams_all()`](https://hoopR.sportsdataverse.org/reference/fox_mbb_teams_all.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(fox_nba_standings("1"))
#> ── Fox Sports NBA standings ───────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-04 05:11:44 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  76ers 18-5  .783  -     113.6 111.5 10-3 
#>  2 1       CONFERE… 2                  Pist… 14-7  .667  3.0   111.5 105.6 6-4  
#>  3 1       CONFERE… 3                  Heat  14-7  .667  3.0   118.9 117.5 8-3  
#>  4 1       CONFERE… 4                  Celt… 14-8  .636  3.5   111.1 103.0 7-2  
#>  5 1       CONFERE… 5                  Hawks 13-8  .619  4.0   115.3 112.2 5-4  
#>  6 1       CONFERE… 6                  Knic… 12-10 .545  5.5   109.4 106.1 7-5  
#>  7 1       CONFERE… 7                  Magic 10-10 .500  6.5   107.7 109.9 1-6  
#>  8 1       CONFERE… 8                  Cava… 10-12 .455  7.5   116.9 117.1 7-5  
#>  9 1       CONFERE… 9                  Bulls 8-13  .381  9.0   115.7 121.2 4-7  
#> 10 1       CONFERE… 10                 Rapt… 8-13  .381  9.0   112.4 111.5 4-7  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
