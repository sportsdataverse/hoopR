# **Get BBL / DBBL Recent Games**

Recent, live and upcoming games, one row per game with its past /
present / future bucket.

Endpoint: `GET https://api.basketball-bundesliga.de/games/recent` (DBBL:
the same route on `https://api-1.dbbl.scb.world`).

## Usage

``` r
scb_games_recent(league = "bbl", slot_size = NULL)
```

## Arguments

- league:

  (default `"bbl"`) League: `bbl` (men, easyCredit Basketball
  Bundesliga, api.basketball-bundesliga.de) or `dbbl` (women, Toyota
  Damen-Basketball-Bundesliga, api-1.dbbl.scb.world). The two share one
  API; game ids overlap, so a game is (league, game_id).

- slot_size:

  (default `NULL`) Games per bucket (past, present, future); the API's
  default is 9.

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "scb_games_recent")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`scb_seasons()`](https://hoopR.sportsdataverse.org/reference/scb_seasons.md).

## See also

[family_scb](https://hoopR.sportsdataverse.org/reference/family_scb.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(scb_games_recent())
#> Error in scb_games_recent() : 
#>   www.easycredit-bbl.de/: fetch failed after 3 attempts: Failed to perform
#> HTTP request. Caused by error in `curl::curl_fetch_memory()`: ! Timeout was
#> reached [www.easycredit-bbl.de]: Connection timed out after 60001 milliseconds
#> Caused by error in `httr2::req_perform()`:
#> ! Failed to perform HTTP request.
#> Caused by error in `curl::curl_fetch_memory()`:
#> ! Timeout was reached [www.easycredit-bbl.de]:
#> Connection timed out after 60001 milliseconds
# }
```
