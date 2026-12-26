# **CBD Team Matchup**

**Get the historical matchups between two teams from the
CollegeBasketballData API.**

## Usage

``` r
cbbd_teams_matchup(
  team1 = NULL,
  team2 = NULL,
  min_season = NULL,
  max_season = NULL,
  team1_id = NULL,
  team2_id = NULL
)
```

## Arguments

- team1:

  (*character* optional): The first team name. Provide exactly one of
  `team1` or `team1_id`.

- team2:

  (*character* optional): The second team name. Provide exactly one of
  `team2` or `team2_id`.

- min_season:

  (*integer* optional): Includes games in or after this season.

- max_season:

  (*integer* optional): Includes games in or before this season.

- team1_id:

  (*integer* optional): The first team's CollegeBasketballData id.

- team2_id:

  (*integer* optional): The second team's CollegeBasketballData id.

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_teams_matchup")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

The matchup summary rides along as attributes of the tibble: `team1`,
`team2`, `team1_id`, `team2_id`, `min_season`, `max_season`,
`team1_wins`, `team2_wins`, `unresolved`, `unknown_eligibility_games`
and `score_conflict_games` (e.g. `attr(x, "team1_wins")`). An attribute
is absent if the API sends `null` for it. Most dplyr verbs keep the
attributes unchanged, so after a
[`filter()`](https://rdrr.io/r/stats/filter.html) they still describe
the full matchup, not the remaining rows; `summarise()` drops them.

On a request error (a missing API key, an HTTP error) the error is
reported and an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html) is returned.
When the two teams have no games in range, the result is a `hoopR_data`
tibble with no columns that still carries the summary attributes.

## See also

Other CBD Teams Functions:
[`cbbd_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams.md),
[`cbbd_teams_ats()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_ats.md),
[`cbbd_teams_directory()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_directory.md),
[`cbbd_teams_season_overview()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_season_overview.md)

## Examples

``` r
# \donttest{
  try(cbbd_teams_matchup(team1 = "Duke", team2 = "North Carolina"))
#> ✖ 2026-12-26 06:04:22.654804: Invalid arguments or no team matchup data available!
#> ✖ Args: team1 = "Duke", team2 = "North Carolina", min_season = NULL, max_season = NULL, team1_id = NULL, team2_id = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
