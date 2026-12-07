# **Get KZS Period Scores**

Points by match part (quarters and overtimes) from the match header.

Endpoint: `GET https://api.kzs.si/api/v1/public/matches/{match_id}`

## Usage

``` r
kzs_period_scores(match_id)
```

## Arguments

- match_id:

  (required) Match id (match_id in kzs_matches), e.g. 101839. Global
  across seasons.

## Value

A `hoopR_data` tibble with one row per team and period. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "kzs_period_scores")`) and in the
searchable [return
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
  try(kzs_period_scores(match_id = 101839))
#> Error in kzs_period_scores(match_id = 101839) : 
#>   api.kzs.si/api/v1/public/matches/101839 answered HTTP 403: <!DOCTYPE
#> html> <!--[if lt IE 7]> <html class="no-js ie6 oldie" lang="en-US">
#> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie" lang="en-US">
#> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
