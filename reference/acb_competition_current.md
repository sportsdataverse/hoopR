# **Get ACB Competition Current**

The API's current pointers: competition, edition, week, round and match.

One row: the ids the site opens by default, and the current match with
its teams.

Endpoint: `GET https://api2.acb.com/api/matchdata/Menu/competition-data`

## Usage

``` r
acb_competition_current(competition_ids = NULL)
```

## Arguments

- competition_ids:

  (default `NULL`) Competition id: 1 Liga Endesa, 2 Copa del Rey, 3
  Supercopa Endesa, 10 Minicopa Endesa (youth), or a vector of ids for
  several (it repeats `competitionIds` in the query). Omitted = the Liga
  (1): without an id the API answers an empty list.

## Value

A `hoopR_data` tibble with one row per game of the current round. Its
columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "acb_competition_current")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`acb_match_header()`](https://hoopR.sportsdataverse.org/reference/acb_match_header.md).

## See also

[family_acb](https://hoopR.sportsdataverse.org/reference/family_acb.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(acb_competition_current())
#> ── ACB Competition Current from api2.acb.com ──────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 20:05:19 UTC
#> # A tibble: 1 × 17
#>   competition_id edition_id season week_id round_id match_grouping match_id
#>            <int>      <int>  <int>   <int>    <int> <chr>             <int>
#> 1              1         91   2027    3000     6028 round            105492
#> # ℹ 10 more variables: status <chr>, start <dttm>, home_team_id <int>,
#> #   home_club_id <int>, home_team <chr>, home_team_abbr <chr>,
#> #   away_team_id <int>, away_club_id <int>, away_team <chr>,
#> #   away_team_abbr <chr>
# }
```
