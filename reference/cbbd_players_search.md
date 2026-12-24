# **CBD Player Search**

**Search players by name, with roster history, from the
CollegeBasketballData API.**

Returns up to 100 players. A player's `id` is the `athlete_id` of the
game and season statistics functions.

## Usage

``` r
cbbd_players_search(search_term, season = NULL, team = NULL, position = NULL)
```

## Arguments

- search_term:

  (*character* required): A full or partial name with at least three
  letters or digits.

- season:

  (*integer* optional): Only players on a roster in this season.

- team:

  (*character* optional): Team name filter.

- position:

  (*character* optional): Position abbreviation filter.

## Value

A `hoopR_data` tibble with one row per player. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "cbbd_players_search")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Examples

``` r
# \donttest{
  try(cbbd_players_search(search_term = "Flagg"))
#> ✖ 2026-12-24 03:22:43.216977: Invalid arguments or no matching players available!
#> ✖ Args: search_term = "Flagg", season = NULL, team = NULL, position = NULL
#> ✖ Error: api.collegebasketballdata.com requires an API key.        See ?register_cbbd for details.
#> data frame with 0 columns and 0 rows
# }
```
