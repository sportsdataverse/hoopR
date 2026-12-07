# **Get KZS Matches**

Matches of a competition (optionally inside a from/to window) with the
Genius LiveStats id.

Endpoint: `GET https://api.kzs.si/api/v1/public/matches/`

## Usage

``` r
kzs_matches(competition_id, date_from = NULL, date_to = NULL)
```

## Arguments

- competition_id:

  (required) Competition id (competition_id in kzs_competitions): one
  per competition per season, e.g. 579 (men's first league 2025/26).

- date_from:

  Earliest tip-off, an ISO instant such as 2025-10-01T00:00:00.000Z (a
  bare date is a 400). Omitted = the whole competition.

- date_to:

  Latest tip-off, an ISO instant such as 2025-10-31T23:59:59.000Z.
  Omitted = the whole competition.

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "kzs_matches")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`kzs_seasons()`](https://hoopR.sportsdataverse.org/reference/kzs_seasons.md).

## See also

[family_kzs](https://hoopR.sportsdataverse.org/reference/family_kzs.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(kzs_matches(
    competition_id = 579, date_from = "2025-10-01T00:00:00.000Z",
    date_to = "2025-10-31T23:59:59.000Z"
  ))
#> Error in kzs_matches(competition_id = 579, date_from = "2025-10-01T00:00:00.000Z",  : 
#>   api.kzs.si/api/v1/public/matches/ answered HTTP 403: <!DOCTYPE html>
#> <!--[if lt IE 7]> <html class="no-js ie6 oldie" lang="en-US"> <![endif]-->
#> <!--[if IE 7]> <html class="no-js ie7 oldie" lang="en-US"> <![endif]--> <!--[if
#> IE 8]> <html class="no-js ie8
# }
```
