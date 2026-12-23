# **Get LBA Standings**

Standings of a championship after a round, one row per team.

Endpoint:
`GET https://www.legabasket.it/api/championships/get-championship-ranking`
(`id=<championship_id>&d=<round>`)

## Usage

``` r
lba_standings(championship_id, round = NULL)
```

## Arguments

- championship_id:

  (required) Championship id (championship_id in lba_championships; a
  Regular Season id carries standings).

- round:

  Standings after this round. Required in practice for a finished
  championship: without it the site sends none (NoDataError).

## Value

A `hoopR_data` tibble with one row per team in the standings. Its
columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "lba_standings")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`lba_championships()`](https://hoopR.sportsdataverse.org/reference/lba_championships.md).

## See also

[family_lba](https://hoopR.sportsdataverse.org/reference/family_lba.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(lba_standings(championship_id = 602, round = 3))
#> Error in lba_standings(championship_id = 602, round = 3) : 
#>   www.legabasket.it/api/championships/get-championship-ranking answered
#> HTTP 500: Internal Server Error
# }
```
