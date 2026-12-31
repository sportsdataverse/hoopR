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
#> ℹ Data updated: 2026-12-31 13:43:59 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  Celt… 25-8  .758  -     114.8 104.2 14-2 
#>  2 1       CONFERE… 2                  76ers 22-12 .647  3.5   111.7 111.8 11-6 
#>  3 1       CONFERE… 3                  Heat  20-13 .606  5.0   117.0 117.5 13-5 
#>  4 1       CONFERE… 4                  Pist… 20-13 .606  5.0   111.3 107.6 9-7  
#>  5 1       CONFERE… 5                  Hawks 19-13 .594  5.5   113.4 112.1 9-7  
#>  6 1       CONFERE… 6                  Magic 17-15 .531  7.5   108.2 107.7 5-9  
#>  7 1       CONFERE… 7                  Knic… 17-16 .515  8.0   109.0 106.9 8-8  
#>  8 1       CONFERE… 8                  Cava… 15-18 .455  10.0  115.7 117.0 10-8 
#>  9 1       CONFERE… 9                  Pace… 15-18 .455  10.0  113.7 113.3 7-7  
#> 10 1       CONFERE… 10                 Horn… 14-18 .438  10.5  105.7 108.1 9-9  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
