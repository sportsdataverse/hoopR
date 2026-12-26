# **Get Basketligaen Standings**

Standings of an ssgt (gameday widget).

Endpoint:
`GET https://www.basketligaen.dk/api/gameday/team-standings/{ssgt_uuid}`

## Usage

``` r
sportality_standings(ssgt_uuid)
```

## Arguments

- ssgt_uuid:

  (required) ssgt uuid: one season + series + game type, e.g. xs07bd3fmp
  = 2026/2027 regular season. Directory: `/statistics-v2/layout-info`
  `originalSeasonSeriesGameTypeTeams[].ssgtUuid`.

## Value

A `hoopR_data` tibble with one row per team in the standings. Its
columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "sportality_standings")`) and in the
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
  try(sportality_standings(ssgt_uuid = "xs07bd3fmp"))
#> ── Basketligaen Standings from basketligaen.dk ────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 06:15:17 UTC
#> # A tibble: 12 × 13
#>    team_id team_uuid  team_code team_name     rank    gp     w     l    tp `for`
#>      <int> <chr>      <chr>     <chr>        <int> <int> <int> <int> <int> <int>
#>  1   22255 iutrlqp3ef TFN       Team FOG Næ…     1    14    13     1    26  1370
#>  2   22256 kgmhwo9l5d SVE       Svendborg R…     2    13    11     2    22  1228
#>  3   22248 ktcu9aaala BAK       Bakken Bears     3    11    10     1    20  1157
#>  4   22249 hip2m60a45 HIC       Horsens IC       4    14    10     4    20  1229
#>  5   22250 gvvuxe9ysw RAN       Randers Cim…     5    13     9     4    18  1245
#>  6  153747 rfo82vr830 HOL       Holbæk-Sten…     6    14     6     8    12  1078
#>  7  156486 ka7lusvmtn BCC       BC Copenhag…     7    13     6     7    12  1066
#>  8  114932 ozojzoejir VBH       Værløse Blu…     8    14     4    10     8  1073
#>  9  199228 nuzzapynfd GLX       Gladsaxe Ba…     9    14     3    11     6  1112
#> 10  140898 kgejfzwwbd BMS       BMS Herlev      10    15     3    12     6  1146
#> 11  130088 swr1d65lew BAC       Bears Acade…    11    14     3    11     6  1118
#> 12  187013 wv1lcxg0u2 BKV       BK Vejen        12    13     3    10     6   980
#> # ℹ 3 more variables: ga <int>, plus_minus <int>, strk <int>
# }
```
