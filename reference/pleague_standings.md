# **Get P. LEAGUE+ Standings**

Regular-season standings of one season: record, scoring averages, home /
away and recent form.

Endpoint: `GET https://pleagueofficial.com/standings/{season slug}`

## Usage

``` r
pleague_standings(season)
```

## Arguments

- season:

  Required. Season END year (2025 = the site's slug '2024-25'). The slug
  is `<season - 1>-<yy>` (yy: the last two digits of season). The first
  season is 2020-21 (`season=2021`); earlier slugs redirect.

## Value

A `hoopR_data` tibble with one row per team in the standings. Its
columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "pleague_standings")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`pleague_schedule()`](https://hoopR.sportsdataverse.org/reference/pleague_schedule.md).

## See also

[family_p_league](https://hoopR.sportsdataverse.org/reference/family_p_league.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(pleague_standings(season = 2025))
#> ── P. LEAGUE+ Standings from pleagueofficial.com ──────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:30:33 UTC
#> # A tibble: 4 × 20
#>   season season_slug  rank team_id team_zh team_uuid      team_logo games_played
#>    <int> <chr>       <int>   <int> <chr>   <chr>          <chr>            <int>
#> 1   2025 2024-25         1       2 領航猿  e865bb20-3d88… https://…           24
#> 2   2025 2024-25         2       1 勇士    e86394aa-3d88… https://…           24
#> 3   2025 2024-25         3       7 獵鷹    3c3a601a-358a… https://…           24
#> 4   2025 2024-25         4       5 鋼鐵人  e86cac11-3d88… https://…           24
#> # ℹ 12 more variables: wins <int>, losses <int>, win_pct <dbl>,
#> #   games_behind <dbl>, points_for_avg <dbl>, points_against_avg <dbl>,
#> #   point_diff_avg <dbl>, home_record <chr>, away_record <chr>, streak <chr>,
#> #   last_n <int>, last_n_record <chr>
# }
```
