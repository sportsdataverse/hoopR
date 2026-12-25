# **Get BBL / DBBL Games**

Games of a season (the whole season in one page): teams, score by
period, officials, venue and top scorer.

Endpoint: `GET https://api.basketball-bundesliga.de/games` (DBBL: the
same route on `https://api-1.dbbl.scb.world`).

## Usage

``` r
scb_games(
  league = "bbl",
  season = NULL,
  competition = NULL,
  game_type = NULL,
  team_id = NULL,
  page_size = 500
)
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
  season in progress.

- competition:

  (default `NULL`) Competition filter: BBL, BBL_CUP (Pokal), ALLSTAR,
  CHAMPIONS_CUP on the BBL host; DBBL, DBBL_CUP on the DBBL host.
  Omitted = all. The other host's competition answers an empty page.

- game_type:

  (default `NULL`) Finished, scheduled or all games. Omitted = all.

- team_id:

  (default `NULL`) Only the games of this team, home or guest (the club
  id equals the season-team id).

- page_size:

  (default `500`) Rows per page. The wrapper reads page 1 and refuses a
  result that needs more pages, so keep it large enough for the whole
  result (500 covers a season).

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "scb_games")`) and in the searchable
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
  try(scb_games())
#> Error in scb_games() : 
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
