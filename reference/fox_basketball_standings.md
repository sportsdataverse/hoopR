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
#> ℹ Data updated: 2026-12-22 10:57:59 UTC
#> # A tibble: 90 × 23
#>    team_id section  eastern_conference v2    w_l   pct   gb    pf    pa    home 
#>    <chr>   <chr>    <chr>              <chr> <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 1       CONFERE… 1                  Celt… 21-8  .724  -     113.8 104.5 11-2 
#>  2 1       CONFERE… 2                  Heat  20-9  .690  1.0   118.8 115.9 13-3 
#>  3 1       CONFERE… 3                  76ers 19-10 .655  2.0   110.7 112.0 11-5 
#>  4 1       CONFERE… 4                  Hawks 17-11 .607  3.5   113.7 111.8 7-6  
#>  5 1       CONFERE… 5                  Pist… 16-12 .571  4.5   111.0 107.3 7-7  
#>  6 1       CONFERE… 6                  Magic 15-13 .536  5.5   109.4 108.5 3-8  
#>  7 1       CONFERE… 7                  Knic… 15-14 .517  6.0   109.0 106.6 7-6  
#>  8 1       CONFERE… 8                  Rapt… 12-16 .429  8.5   111.9 111.5 7-8  
#>  9 1       CONFERE… 9                  Bulls 12-17 .414  9.0   114.9 119.2 6-9  
#> 10 1       CONFERE… 10                 Pace… 12-17 .414  9.0   113.9 113.8 6-7  
#> # ℹ 80 more rows
#> # ℹ 13 more variables: away <chr>, conf <chr>, div <chr>, l10 <chr>,
#> #   strk <chr>, entity_id <chr>, western_conference <chr>, atlantic <chr>,
#> #   central <chr>, southeast <chr>, northwest <chr>, pacific <chr>,
#> #   southwest <chr>
# }
```
