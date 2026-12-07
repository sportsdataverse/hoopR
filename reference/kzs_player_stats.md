# **Get KZS Player Season Stats**

A player's totals and per-game averages in each competition of one
season.

Endpoint:
`GET https://api.kzs.si/api/v1/public/players/{player_id}/stats`

## Usage

``` r
kzs_player_stats(player_id, season)
```

## Arguments

- player_id:

  (required) Player registry id (player_id in a box score or roster),
  e.g. 106285. Not the person id.

- season:

  (required) Season END year (2027 = 2026/2027); the wrapper maps it to
  KZS' opaque season id.

## Value

A `hoopR_data` tibble with one row per competition. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "kzs_player_stats")`) and in the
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
  try(kzs_player_stats(player_id = 106285, season = 2026))
#> Error in kzs_player_stats(player_id = 106285, season = 2026) : 
#>   api.kzs.si/api/v1/public/players/106285/stats answered HTTP 403:
#> <!DOCTYPE html> <!--[if lt IE 7]> <html class="no-js ie6 oldie" lang="en-US">
#> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie" lang="en-US">
#> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
