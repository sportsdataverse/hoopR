# **Get KZS Standings**

Standings of a competition, one row per team in each phase (and group).

Endpoint: `GET https://api.kzs.si/api/v1/public/matches/standings`

## Usage

``` r
kzs_standings(competition_id)
```

## Arguments

- competition_id:

  (required) Competition id (competition_id in kzs_competitions): one
  per competition per season, e.g. 579 (men's first league 2025/26).

## Value

A `hoopR_data` tibble with one row per team in each phase. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "kzs_standings")`) and in the searchable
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
  try(kzs_standings(competition_id = 579))
#> Error in kzs_standings(competition_id = 579) : 
#>   api.kzs.si/api/v1/public/matches/standings answered HTTP 403: <!DOCTYPE
#> html> <!--[if lt IE 7]> <html class="no-js ie6 oldie" lang="en-US">
#> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie" lang="en-US">
#> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
