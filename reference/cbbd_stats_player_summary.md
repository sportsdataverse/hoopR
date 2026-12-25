# **CBD Player Season Summary**

**Get season totals and shooting breakdowns by player and team from the
CollegeBasketballData API.**

Returns up to 500 rows per page; pass the `next_cursor` attribute of one
page as `cursor` to get the next. The endpoint needs a Patreon Tier 2
key.

Upstream does not serve every season: it answers HTTP 422, "Player
summaries are unavailable for this season", for the others, and the
function reports that and returns an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html). On 2026-12-22
it gave that answer for 2024 through 2027, so the columns below follow
the API specification and have not been checked against a response.

## Usage

``` r
cbbd_stats_player_summary(
  season = most_recent_mbb_season(),
  athlete_id = NULL,
  team = NULL,
  conference = NULL,
  position = NULL,
  min_minutes = NULL,
  min_attempts = NULL,
  cursor = NULL
)
```

## Arguments

- season:

  (*integer* required): Season, 4-digit ending-year (e.g. `2025`).
  Defaults to
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md).

- athlete_id:

  (*integer* optional): CollegeBasketballData athlete id filter. See
  [`cbbd_players_search()`](https://hoopR.sportsdataverse.org/reference/cbbd_players_search.md).

- team:

  (*character* optional): Team name filter.

- conference:

  (*character* optional): Conference abbreviation filter.

- position:

  (*character* optional): Position abbreviation filter.

- min_minutes:

  (*integer* optional): Only players with at least this many minutes for
  the team.

- min_attempts:

  (*integer* optional): Only players with at least this many box-score
  field goal attempts.

- cursor:

  (*character* optional): The `next_cursor` attribute of the previous
  page.

## Value

A `hoopR_data` tibble with one row per player-team-season. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_stats_player_summary")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

The page's `season` and `next_cursor` are attributes of the tibble
(`attr(x, "next_cursor")` is `NULL` on the last page).

On a request error (a missing API key, an HTTP error) the error is
reported and an empty
[`data.frame()`](https://rdrr.io/r/base/data.frame.html) is returned,
which has no `next_cursor` either. A page that was read is a
`hoopR_data` tibble, so check `inherits(x, "hoopR_data")` before taking
a missing cursor for the last page.

## See also

Other CBD Stats Functions:
[`cbbd_stats_team_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md)

## Examples

``` r
# \donttest{
  try(cbbd_stats_player_summary(season = 2025, team = "Duke"))
#> ✖ 2026-12-25 10:45:51.118595: Invalid arguments or no player season summary available!
#> ✖ Args: season = 2025, athlete_id = NULL, team = "Duke", conference = NULL, position = NULL, min_minutes = NULL, min_attempts = NULL, cursor = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
