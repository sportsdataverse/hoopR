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
#> ℹ Data updated: 2026-12-15 13:09:56 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  Celt… 18-8  .692  -     112.3 102.8 8-2  
#>  2 1       CONFERE… 2                  Heat  17-8  .680  0.5   119.0 116.5 10-3 
#>  3 1       CONFERE… 3                  76ers 18-9  .667  0.5   111.3 112.3 10-5 
#>  4 1       CONFERE… 4                  Hawks 15-10 .600  2.5   114.1 112.2 6-5  
#>  5 1       CONFERE… 5                  Pist… 15-10 .600  2.5   110.7 106.3 6-6  
#>  6 1       CONFERE… 6                  Magic 13-11 .542  4.0   109.3 108.8 2-7  
#>  7 1       CONFERE… 7                  Knic… 14-12 .538  4.0   109.3 106.3 7-6  
#>  8 1       CONFERE… 8                  Rapt… 10-15 .400  7.5   112.7 111.9 5-7  
#>  9 1       CONFERE… 9                  Cava… 10-15 .400  7.5   114.9 117.9 7-7  
#> 10 1       CONFERE… 10                 Bulls 10-15 .400  7.5   114.5 119.9 5-9  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
