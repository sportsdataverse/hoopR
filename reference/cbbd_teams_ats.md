# **CBD Team ATS Records**

**Get against-the-spread records for a season from the
CollegeBasketballData API.**

## Usage

``` r
cbbd_teams_ats(
  season = most_recent_mbb_season(),
  team = NULL,
  conference = NULL,
  team_id = NULL
)
```

## Arguments

- season:

  (*integer* required): Season, in 4-digit format ending-year (e.g.
  `2025` for the 2024-25 season). Defaults to
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md).

- team:

  (*character* optional): Team name filter (e.g. `Duke`). Omit when
  using `team_id`.

- conference:

  (*character* optional): Conference abbreviation filter (e.g. `ACC`).

- team_id:

  (*integer* optional): CollegeBasketballData team id filter.

## Value

A `hoopR_data` tibble with one row per team. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_teams_ats")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

On a request error (a missing API key, an HTTP error) the error is
reported and an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html) is returned.
When the API has no rows, the result is a `hoopR_data` tibble with no
columns.

## See also

Other CBD Teams Functions:
[`cbbd_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams.md),
[`cbbd_teams_directory()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_directory.md),
[`cbbd_teams_matchup()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_matchup.md),
[`cbbd_teams_season_overview()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_season_overview.md)

## Examples

``` r
# \donttest{
  try(cbbd_teams_ats(season = 2025, conference = "ACC"))
#> ✖ 2026-12-22 08:30:07.155176: Invalid arguments or no team ATS data available!
#> ✖ Args: season = 2025, team = NULL, conference = "ACC", team_id = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
