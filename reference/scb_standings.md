# **Get BBL / DBBL Standings**

League table of a season: record, home / away split, streaks and
tie-break detail (2005-06 on).

Endpoint: `GET https://api.basketball-bundesliga.de/standings` (DBBL:
the same route on `https://api-1.dbbl.scb.world`).

## Usage

``` r
scb_standings(league = "bbl", season = NULL, competition = NULL)
```

## Arguments

- league:

  (default `"bbl"`) League: `bbl` (men, easyCredit Basketball
  Bundesliga, api.basketball-bundesliga.de) or `dbbl` (women, Toyota
  Damen-Basketball-Bundesliga, api-1.dbbl.scb.world). The two share one
  API; game ids overlap, so a game is (league, game_id).

- season:

  (default `NULL`) Season END year (2026 = 2025-26, the sdv key). Sent
  to the API as its START-year seasonId (season - 1). Omitted = the
  season in progress. Seasons before about 2000 answer an empty table.

- competition:

  (default `NULL`) Competition: BBL, BBL_CUP, ALLSTAR, CHAMPIONS_CUP
  (BBL host) or DBBL, DBBL_CUP (DBBL host). BBL_CUP answers an empty
  table.

## Value

A `hoopR_data` tibble with one row per team in the standings. Its
columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "scb_standings")`) and in the searchable
[return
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
  try(scb_standings())
#> Error in scb_standings() : 
#>   www.easycredit-bbl.de/: fetch failed after 3 attempts: Failed to perform
#> HTTP request. Caused by error in `curl::curl_fetch_memory()`: ! Timeout was
#> reached [www.easycredit-bbl.de]: Connection timed out after 60000 milliseconds
#> Caused by error in `httr2::req_perform()`:
#> ! Failed to perform HTTP request.
#> Caused by error in `curl::curl_fetch_memory()`:
#> ! Timeout was reached [www.easycredit-bbl.de]:
#> Connection timed out after 60000 milliseconds
# }
```
