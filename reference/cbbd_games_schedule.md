# **CBD Game Schedule**

**Get the games scheduled on one date from the CollegeBasketballData
API.**

With no `date`, upstream returns today, or the next day with games.
Returns up to 500 games per page; pass the `next_cursor` attribute of
one page as `cursor` to get the next.

## Usage

``` r
cbbd_games_schedule(date = NULL, cursor = NULL)
```

## Arguments

- date:

  (*character* optional): Eastern date (`YYYY-MM-DD`).

- cursor:

  (*character* optional): The `next_cursor` attribute of the previous
  page.

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_games_schedule")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

The response's `selection` (`today`,
[`next`](https://rdrr.io/r/base/Control.html), `explicit` or `none`),
`date`, `next_date`, `assembled_at`, `coverage` (a named list) and
`next_cursor` are attributes of the tibble (`attr(x, "next_cursor")` is
`NULL` on the last page).

On a request error (a missing API key, an HTTP error) the error is
reported and an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html) is returned,
which has no `next_cursor` either. A page that was read is a
`hoopR_data` tibble, so check `inherits(x, "hoopR_data")` before taking
a missing cursor for the last page.

## See also

Other CBD Games Functions:
[`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
[`cbbd_games_pregame_features()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_pregame_features.md),
[`cbbd_games_preview()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_preview.md),
[`cbbd_records()`](https://hoopR.sportsdataverse.org/reference/cbbd_records.md)

## Examples

``` r
# \donttest{
  try(cbbd_games_schedule(date = "2025-03-20"))
#> ✖ 2026-12-26 04:57:30.858234: Invalid arguments or no game schedule available!
#> ✖ Args: date = "2025-03-20", cursor = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
