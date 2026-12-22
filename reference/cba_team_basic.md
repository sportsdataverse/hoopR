# **Get CBA Team Basic**

A team's per-game averages or totals, one row per season of the team.

Endpoint: `POST https://data-server.cbaleague.com/api/teams/basic-data`
(JSON body)

## Usage

``` r
cba_team_basic(
  team_id,
  match_type_id = 1,
  statistical_dimension = 1,
  self_or_other = 1
)
```

## Arguments

- team_id:

  (required) Required. CBA team id (clubs, stable across seasons and
  renames).

- match_type_id:

  (default `1`) Match type id: 1 regular season (default), 2 playoffs, 3
  preseason, 4 all-star, 9 relegation play-off (cba_match_types).

- statistical_dimension:

  (default `1`) How counting columns are formatted: 1 per game
  (default), 2 season total, 3 and 4 per 100 possessions.

- self_or_other:

  (default `1`) Whose statistics: 1 the team's own (default), 2 its
  opponents'.

## Value

A `hoopR_data` tibble with one row per season of the team. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cba_team_basic")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`cba_seasons()`](https://hoopR.sportsdataverse.org/reference/cba_seasons.md).

## See also

[family_cba](https://hoopR.sportsdataverse.org/reference/family_cba.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(cba_team_basic(team_id = 29128))
#> Error in cba_team_basic(team_id = 29128) : 
#>   data-server.cbaleague.com/api/teams/basic-data answered HTTP 500 (the
#> API refuses a body it dislikes; not retried).
# }
```
