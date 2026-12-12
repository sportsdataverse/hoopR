# **Spotrac NBA Team Salary Cap**

**Get team salary-cap allocations from Spotrac (spotrac.com).**

Returns one row per team with cap allocations, cap space, active-player
counts and average age for a season. No API key is required.

## Usage

``` r
spotrac_team_cap(season = most_recent_nba_season())
```

## Arguments

- season:

  (*integer* required): Season, in 4-digit ending-year format (e.g.
  `2024`). Defaults to
  [`most_recent_nba_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_season.md).

## Value

A `hoopR_data` tibble with one row per team. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "spotrac_team_cap")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## See also

Other Salary & Draft Functions:
[`hoopshype_salaries()`](https://hoopR.sportsdataverse.org/reference/hoopshype_salaries.md),
[`nbadraft_mock_draft()`](https://hoopR.sportsdataverse.org/reference/nbadraft_mock_draft.md)

## Examples

``` r
# \donttest{
  try(spotrac_team_cap(season = 2024))
#> ✖ 2026-12-12 06:46:24.196179: Invalid arguments or no Spotrac cap data available for 2024!
#> ✖ Args: season = 2024
#> ✖ Error: Can't retrieve empty body.
#> data frame with 0 columns and 0 rows
# }
```
