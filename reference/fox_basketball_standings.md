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
#> ℹ Data updated: 2026-12-15 02:03:41 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  76ers 18-8  .692  -     111.7 111.5 10-5 
#>  2 1       CONFERE… 2                  Celt… 17-8  .680  0.5   111.4 102.8 7-2  
#>  3 1       CONFERE… 3                  Heat  16-8  .667  1.0   118.8 116.3 10-3 
#>  4 1       CONFERE… 4                  Hawks 15-9  .625  2.0   114.5 111.7 6-5  
#>  5 1       CONFERE… 5                  Pist… 15-9  .625  2.0   110.9 106.2 6-5  
#>  6 1       CONFERE… 6                  Magic 12-11 .522  4.5   108.3 109.1 1-7  
#>  7 1       CONFERE… 7                  Knic… 13-12 .520  4.5   109.2 106.2 7-6  
#>  8 1       CONFERE… 8                  Rapt… 10-14 .417  7.0   113.2 112.0 5-7  
#>  9 1       CONFERE… 9                  Bulls 10-14 .417  7.0   114.2 119.7 5-8  
#> 10 1       CONFERE… 10                 Cava… 10-15 .400  7.5   114.9 117.9 7-7  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
