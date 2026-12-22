# **CBD Pregame Features**

**Get pregame features, one row per team per game, from the
CollegeBasketballData API.**

Returns up to 500 rows per page; pass the `next_cursor` attribute of one
page as `cursor` to get the next. The endpoint needs a Patreon Tier 2
key, and Tier 3 for earlier seasons.

## Usage

``` r
cbbd_games_pregame_features(
  season = most_recent_mbb_season(),
  game_id = NULL,
  team_id = NULL,
  date = NULL,
  cursor = NULL
)
```

## Arguments

- season:

  (*integer* required): Season, 4-digit ending-year (e.g. `2025`).
  Defaults to
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md).

- game_id:

  (*integer* optional): CollegeBasketballData game id filter.

- team_id:

  (*integer* optional): CollegeBasketballData team id filter.

- date:

  (*character* optional): Eastern date filter (`YYYY-MM-DD`).

- cursor:

  (*character* optional): The `next_cursor` attribute of the previous
  page.

## Value

A `hoopR_data` tibble with one row per team-game. Its columns are listed
in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_games_pregame_features")`) and in
the searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

The page's `season`, `availability`, `reason` and `next_cursor` are
attributes of the tibble (`attr(x, "next_cursor")` is `NULL` on the last
page).

On a request error (a missing API key, an HTTP error) the error is
reported and an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html) is returned,
which has no `next_cursor` either. A page that was read is a
`hoopR_data` tibble, so check `inherits(x, "hoopR_data")` before taking
a missing cursor for the last page.

## See also

Other CBD Games Functions:
[`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
[`cbbd_games_preview()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_preview.md),
[`cbbd_games_schedule()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_schedule.md),
[`cbbd_records()`](https://hoopR.sportsdataverse.org/reference/cbbd_records.md)

## Examples

``` r
# \donttest{
  try(cbbd_games_pregame_features(season = 2025, team_id = 72))
#> ✖ 2026-12-22 02:57:19.390182: Invalid arguments or no pregame features available!
#> ✖ Args: season = 2025, game_id = NULL, team_id = 72, date = NULL, cursor = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
