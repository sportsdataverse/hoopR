# **Get CBA Play-by-Play**

Play-by-play of a finished game, every period merged, oldest first
(Chinese text; no player or team ids).

Endpoint:
`POST https://data-server.cbaleague.com/api/schedule-eventses/filterPage`
(JSON body)

## Usage

``` r
cba_pbp(schedule_id, quarter_num = NULL)
```

## Arguments

- schedule_id:

  (required) Required. CBA game id (integer), the global 9-digit
  sequence 100xxxxxx (100105799 = 2025-26 round 1). Only a finished game
  is served.

- quarter_num:

  (optional) Optional period number. Omitted = every period (the API
  serves one period per request; the runtime fetches them all and checks
  the set).

## Value

A `hoopR_data` tibble with one row per play. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cba_pbp")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`cba_seasons()`](https://hoopR.sportsdataverse.org/reference/cba_seasons.md).

## See also

[family_cba](https://hoopR.sportsdataverse.org/reference/family_cba.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  # First quarter only; omit quarter_num for the whole game.
  try(cba_pbp(schedule_id = 100105799, quarter_num = 1))
#> Error in cba_pbp(schedule_id = 100105799, quarter_num = 1) : 
#>   data-server.cbaleague.com/api/schedule-eventses/filterPage answered HTTP
#> 500 (the API refuses a body it dislikes; not retried).
# }
```
