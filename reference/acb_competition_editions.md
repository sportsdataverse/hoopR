# **Get ACB Competition Editions**

Every competition edition (season) the API knows, one row per edition.

One row per competition and edition: `edition_id` (START year - 1935),
`season_start_year` and `season` (END year), plus how many rounds and
weeks the edition lists. `competition_name` is the API's name for the
competition (the Liga is `Liga Nacional` here).

Endpoint: `GET https://api2.acb.com/api/matchdata/Menu/competition-data`

## Usage

``` r
acb_competition_editions(competition_ids = NULL)
```

## Arguments

- competition_ids:

  (default `NULL`) Competition id: 1 Liga Endesa, 2 Copa del Rey, 3
  Supercopa Endesa, 10 Minicopa Endesa (youth), or a vector of ids for
  several (it repeats `competitionIds` in the query). Omitted = the Liga
  (1): without an id the API answers an empty list.

## Value

A `hoopR_data` tibble with one row per edition. Its columns are listed
in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "acb_competition_editions")`) and in the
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
  try(acb_competition_editions())
#> ── ACB Competition Editions from api2.acb.com ─────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 20:05:20 UTC
#> # A tibble: 44 × 7
#>    competition_id competition_name edition_id season_start_year season n_rounds
#>             <int> <chr>                 <int>             <int>  <int>    <int>
#>  1              1 Liga Nacional            48              1983   1984       40
#>  2              1 Liga Nacional            49              1984   1985       40
#>  3              1 Liga Nacional            50              1985   1986       40
#>  4              1 Liga Nacional            51              1986   1987       42
#>  5              1 Liga Nacional            52              1987   1988       45
#>  6              1 Liga Nacional            53              1988   1989       53
#>  7              1 Liga Nacional            54              1989   1990       47
#>  8              1 Liga Nacional            55              1990   1991       49
#>  9              1 Liga Nacional            56              1991   1992       51
#> 10              1 Liga Nacional            57              1992   1993       48
#> # ℹ 34 more rows
#> # ℹ 1 more variable: n_weeks <int>
# }
```
