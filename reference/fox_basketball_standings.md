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
#> ℹ Data updated: 2027-01-02 05:14:55 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  Celt… 26-8  .765  -     115.0 104.3 14-2 
#>  2 1       CONFERE… 2                  76ers 23-12 .657  3.5   111.7 111.5 11-6 
#>  3 1       CONFERE… 3                  Hawks 20-13 .606  5.5   113.8 112.0 10-7 
#>  4 1       CONFERE… 4                  Pist… 21-13 .618  5.0   111.5 107.5 10-7 
#>  5 1       CONFERE… 5                  Heat  20-14 .588  6.0   116.8 117.4 13-5 
#>  6 1       CONFERE… 6                  Magic 18-16 .529  8.0   108.9 108.1 5-9  
#>  7 1       CONFERE… 7                  Knic… 17-17 .500  9.0   108.8 107.3 8-8  
#>  8 1       CONFERE… 8                  Cava… 16-18 .471  10.0  116.3 117.2 11-8 
#>  9 1       CONFERE… 9                  Pace… 15-19 .441  11.0  113.6 113.9 7-8  
#> 10 1       CONFERE… 10                 Horn… 14-19 .424  11.5  105.3 108.3 9-10 
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
