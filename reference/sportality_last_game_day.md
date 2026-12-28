# **Get Basketligaen Last Game Day**

Games of the last played match day of an ssgt.

Endpoint: `GET https://www.basketligaen.dk/api/sports-v2/last-game-day`

## Usage

``` r
sportality_last_game_day(season = NULL, game_type = "regular")
```

## Arguments

- season:

  (default `NULL`) Season END year (2026 = 2025/26), mapped to its ssgt
  through layout-info. NULL = the active ssgt (these match-day views
  follow the current season).

- game_type:

  (default `"regular"`) Game type: regular (the league season) or finals
  (the playoffs, Slutspil).

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "sportality_last_game_day")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`sportality_schedule()`](https://hoopR.sportsdataverse.org/reference/sportality_schedule.md).

## See also

[family_basketligaen](https://hoopR.sportsdataverse.org/reference/family_basketligaen.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(sportality_last_game_day())
#> ── Basketligaen Last Game Day from basketligaen.dk ────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-28 17:57:06 UTC
#> # A tibble: 2 × 39
#>   game_uuid  start_date_time  state overtime shootout ssgt_uuid home_team_status
#>   <chr>      <chr>            <chr> <lgl>    <chr>    <chr>     <chr>           
#> 1 t5q88zu58y 2026-12-27T13:3… post… FALSE    NA       xs07bd3f… WIN             
#> 2 kwaor9y152 2026-12-27T18:0… post… TRUE     NA       xs07bd3f… LOSE            
#> # ℹ 32 more variables: home_team_uuid <chr>, home_team_owner_instance_id <chr>,
#> #   home_team_code <chr>, home_team_names_code <chr>,
#> #   home_team_names_short <chr>, home_team_names_long <chr>,
#> #   home_team_names_full <chr>, home_team_names_code_site <chr>,
#> #   home_team_names_short_site <chr>, home_team_names_full_site <chr>,
#> #   home_team_names_long_site <chr>, home_team_score <int>,
#> #   home_team_icon <chr>, away_team_status <chr>, away_team_uuid <chr>, …
# }
```
