# **Get Basketligaen Sites (Clubs) of an ssgt**

Clubs (sites) taking part in an ssgt.

Endpoint:
`GET https://www.basketligaen.dk/api/sports-v2/all-sites/{ssgt_uuid}`

## Usage

``` r
sportality_sites(ssgt_uuid)
```

## Arguments

- ssgt_uuid:

  (required) ssgt uuid: one season + series + game type, e.g. xs07bd3fmp
  = 2026/2027 regular season. Directory: `/statistics-v2/layout-info`
  `originalSeasonSeriesGameTypeTeams[].ssgtUuid`.

## Value

A `hoopR_data` tibble with one row per club. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "sportality_sites")`) and in the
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
  try(sportality_sites(ssgt_uuid = "xs07bd3fmp"))
#> ── Basketligaen Sites (Clubs) of an ssgt from basketligaen.dk ─── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 10:26:22 UTC
#> # A tibble: 12 × 5
#>    id       instance_id public_url                                name     icon 
#>    <chr>    <chr>       <chr>                                     <chr>    <chr>
#>  1 bac1_bac bac1_bac    http://www.bakkenbears.com/bears-academy/ Bears A… http…
#>  2 bak1_bak bak1_bak    http://www.bakkenbears.com                Bakken … http…
#>  3 bcc1_bcc bcc1_bcc    http://bccopenhagen.com                   BC Cope… http…
#>  4 bkv1_bkv bkv1_bkv    http://vejenbasket.dk                     BK Vejen http…
#>  5 bms1_bms bms1_bms    http://bmsherlev.dk                       BMS Her… http…
#>  6 glx1_glx glx1_glx    http://www.gladsaxebasket.dk              Gladsax… http…
#>  7 hic1_hic hic1_hic    http://horsensic.dk                       Horsens… http…
#>  8 hol2_hol hol2_hol    http://holbaekbasket.dk                   Holbæk-… http…
#>  9 ran1_ran ran1_ran    http://www.randerscimbria.dk              Randers… http…
#> 10 sve1_sve sve1_sve    http://www.rabbits.dk                     Svendbo… http…
#> 11 tfn1_tfn tfn1_tfn    http://teamfog.dk/forside/                Team FO… http…
#> 12 vbh1_vbh vbh1_vbh    http://www.vbbk.dk                        Værløse… http…
# }
```
