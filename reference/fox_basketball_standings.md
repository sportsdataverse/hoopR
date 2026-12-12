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
#> ℹ Data updated: 2026-12-12 06:39:02 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  76ers 18-7  .720  -     112.1 111.2 10-4 
#>  2 1       CONFERE… 2                  Celt… 16-8  .667  1.5   111.3 102.7 7-2  
#>  3 1       CONFERE… 3                  Heat  15-8  .652  2.0   119.4 117.1 9-3  
#>  4 1       CONFERE… 4                  Pist… 15-8  .652  2.0   111.0 105.5 6-5  
#>  5 1       CONFERE… 5                  Hawks 14-9  .609  3.0   114.2 111.6 6-5  
#>  6 1       CONFERE… 6                  Knic… 13-11 .542  4.5   109.7 106.3 7-6  
#>  7 1       CONFERE… 7                  Magic 11-11 .500  5.5   107.9 109.5 1-7  
#>  8 1       CONFERE… 8                  Rapt… 10-13 .435  7.0   113.4 111.8 5-7  
#>  9 1       CONFERE… 9                  Cava… 10-14 .417  7.5   115.2 118.0 7-6  
#> 10 1       CONFERE… 10                 Bulls 9-14  .391  8.0   114.2 120.2 4-8  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
