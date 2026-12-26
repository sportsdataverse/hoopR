# **CBD Game Preview**

**Get one game's details and pregame analysis from the
CollegeBasketballData API.**

The endpoint needs a Patreon Tier 2 key. When upstream sends no analysis
for the game (`detail_reason` in `game` says why, for example `final`),
every component but `game` and `issues` is a tibble with no columns.

## Usage

``` r
cbbd_games_preview(game_id)
```

## Arguments

- game_id:

  (*integer* required): CollegeBasketballData game id. See
  [`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md)
  or
  [`cbbd_games_schedule()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_schedule.md)
  for valid values.

## Value

A named list of `hoopR_data` tibbles: `game`, `analysis`, `teams`,
`recent_results`, `meetings`, `shooting`, `leaders`, `broadcasts`,
`issues`. Their column names and types are in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md),
e.g. `subset(return_columns, fn == "cbbd_games_preview")`, and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

`game` and `analysis` (cutoff, provisional flag, market line and series
summary) have one row; `teams` has one row per side. `teams`,
`recent_results`, `shooting` and `leaders` carry a `side` column (`home`
or `away`); `meetings` holds the previous head-to-head games. When
upstream sends `null` for a whole group (a game with no market line,
say), its columns (`market_*`) are `NA`.

On a request error (a missing API key, an HTTP error) the error is
reported and an empty [`list()`](https://rdrr.io/r/base/list.html) is
returned.

## See also

Other CBD Games Functions:
[`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
[`cbbd_games_pregame_features()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_pregame_features.md),
[`cbbd_games_schedule()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_schedule.md),
[`cbbd_records()`](https://hoopR.sportsdataverse.org/reference/cbbd_records.md)

## Examples

``` r
# \donttest{
  try(cbbd_games_preview(game_id = 5881))
#> ✖ 2026-12-26 10:14:13.831726: Invalid arguments or no game preview available!
#> ✖ Args: game_id = 5881
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> list()
# }
```
