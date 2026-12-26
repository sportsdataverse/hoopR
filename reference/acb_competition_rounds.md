# **Get ACB Competition Rounds**

The rounds of every competition edition: the round ids to crawl.

One row per edition and round: the global `round_id` (the key of the
round routes), `round_number` within the phase and the sub-phase.

Endpoint: `GET https://api2.acb.com/api/matchdata/Menu/competition-data`

## Usage

``` r
acb_competition_rounds(competition_ids = NULL)
```

## Arguments

- competition_ids:

  (default `NULL`) Competition id: 1 Liga Endesa, 2 Copa del Rey, 3
  Supercopa Endesa, 10 Minicopa Endesa (youth), or a vector of ids for
  several (it repeats `competitionIds` in the query). Omitted = the Liga
  (1): without an id the API answers an empty list.

## Value

A `hoopR_data` tibble with one row per edition and round. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "acb_competition_rounds")`) and in the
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
  try(acb_competition_rounds())
#> ── ACB Competition Rounds from api2.acb.com ───────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 20:05:21 UTC
#> # A tibble: 1,987 × 7
#>    competition_id edition_id season round_id round_number subphase_id
#>             <int>      <int>  <int>    <int>        <int>       <int>
#>  1              1         48   1984      914            1          NA
#>  2              1         48   1984      915            2          NA
#>  3              1         48   1984      916            3          NA
#>  4              1         48   1984      917            4          NA
#>  5              1         48   1984      918            5          NA
#>  6              1         48   1984      919            6          NA
#>  7              1         48   1984      920            7          NA
#>  8              1         48   1984      921            8          NA
#>  9              1         48   1984      922            9          NA
#> 10              1         48   1984      923           10          NA
#> # ℹ 1,977 more rows
#> # ℹ 1 more variable: subphase_number <int>
# }
```
