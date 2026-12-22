# **CBD Team Records**

**Get team records and splits from the CollegeBasketballData API.**

Provide at least a `season` or a `team` / `team_id`.

## Usage

``` r
cbbd_records(
  season = most_recent_mbb_season(),
  team = NULL,
  conference = NULL,
  team_id = NULL
)
```

## Arguments

- season:

  (*integer* optional): Season, 4-digit ending-year (e.g. `2025`).
  Defaults to
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md).
  Pass `season = NULL` with a `team` or `team_id` to return every season
  the team played.

- team:

  (*character* optional): Team name filter. Omit when using `team_id`.

- conference:

  (*character* optional): Conference abbreviation filter.

- team_id:

  (*integer* optional): CollegeBasketballData team id filter.

## Value

A `hoopR_data` tibble with one row per team season. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_records")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

On a request error (a missing API key, an HTTP error) the error is
reported and an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html) is returned.
When the API has no rows, the result is a `hoopR_data` tibble with no
columns.

## See also

Other CBD Games Functions:
[`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
[`cbbd_games_pregame_features()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_pregame_features.md),
[`cbbd_games_preview()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_preview.md),
[`cbbd_games_schedule()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_schedule.md)

## Examples

``` r
# \donttest{
  try(cbbd_records(season = 2025, team = "Duke"))
#> ✖ 2026-12-22 08:30:06.212065: Invalid arguments or no team records data available!
#> ✖ Args: season = 2025, team = "Duke", conference = NULL, team_id = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
