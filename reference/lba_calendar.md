# **Get LBA Calendar**

Games of one round of a championship: teams, score, venue, referees and
broadcasters.

Endpoint:
`GET https://www.legabasket.it/api/championships/get-championships-calendar-by-id`
(`id=<championship_id>&d=<round>`)

## Usage

``` r
lba_calendar(championship_id, round = NULL)
```

## Arguments

- championship_id:

  (required) Championship id (championship_id in lba_championships): one
  season AND one phase.

- round:

  Round number (day_serial, 1, 2, ...). Omitted = the current round (the
  last played for a finished championship).

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "lba_calendar")`) and in the searchable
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
  try(lba_calendar(championship_id = 602, round = 1))
#> Error in lba_calendar(championship_id = 602, round = 1) : 
#>   www.legabasket.it/api/championships/get-championships-calendar-by-id
#> answered HTTP 500: Internal Server Error
# }
```
