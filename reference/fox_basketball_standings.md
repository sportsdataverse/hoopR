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
#> ℹ Data updated: 2026-11-30 10:54:21 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  76ers 16-5  .762  -     113.8 112.6 8-3  
#>  2 1       CONFERE… 2                  Hawks 13-6  .684  2.0   115.9 111.8 5-3  
#>  3 1       CONFERE… 3                  Pist… 12-7  .632  3.0   112.2 106.8 4-4  
#>  4 1       CONFERE… 4                  Heat  12-7  .632  3.0   119.3 118.2 6-3  
#>  5 1       CONFERE… 5                  Celt… 12-8  .600  3.5   110.7 103.2 6-2  
#>  6 1       CONFERE… 6                  Knic… 12-8  .600  3.5   109.3 104.8 7-5  
#>  7 1       CONFERE… 7                  Magic 9-10  .474  6.0   107.9 110.6 1-6  
#>  8 1       CONFERE… 8                  Cava… 9-11  .450  6.5   117.4 117.3 7-4  
#>  9 1       CONFERE… 9                  Rapt… 8-11  .421  7.0   112.5 110.7 4-7  
#> 10 1       CONFERE… 10                 Bulls 7-12  .368  8.0   115.9 121.7 3-6  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
