# **Load NBA players' best stretches of one to five seasons**

Loads one row per player and window of one to five straight regular
seasons from 1996-97. Each window is one regularized plus-minus fit over
all of its possessions, in points per 100 possessions, with a standard
error. A player needs at least 2,000 offensive possessions a season on
average and 1,000 in every season of the window.

Compare ratings only within one `n_seasons`: a longer window is pulled
toward zero less. The typical `rating_se` is about 2.3 for one season
and 1.4 for five, so the top places are close to ties.

## Usage

``` r
load_nba_best_stretches(..., dbConnection = NULL, tablename = NULL)
```

## Source

The `nba_best_stretches` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_best_stretches>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- ...:

  Additional arguments passed to an underlying function that writes the
  data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per player and window. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| n_seasons | integer | Length of the window in seasons, 1 to 5. Compare ratings only within one length. |
| first_season | integer | First season of the window (END year: 2025 for 2024-25). |
| last_season | integer | Last season of the window (END year). |
| decade | integer | Decade of the window's last season, e.g. 2010 for 2010 to 2019. |
| player_id | integer | stats.nba.com player identifier; joins to the nba_stats loaders. |
| player_name | character | Player's full name. |
| rating | numeric | Regularized plus-minus per 100 possessions over the whole window, o_rating plus d_rating. Zero is the league average over the window. |
| o_rating | numeric | Offensive part of rating, in points per 100 possessions. |
| d_rating | numeric | Defensive part of rating, in points per 100 possessions; positive is good defense. |
| rating_se | numeric | Standard error of rating, in points per 100 possessions. |
| off_poss | integer | Offensive possessions the player was on the floor for in the window (regular season). |
| def_poss | integer | Defensive possessions the player was on the floor for in the window (regular season). |
| min_season_poss | integer | Offensive possessions in the window's lightest season; at least 1,000 in every row. |
| rating_rank | integer | Rank of rating among every window of the same length, 1 the best. |
| window_rank | integer | Rank of rating among the players of the same window (same length and first season), 1 the best. |
| player_best | logical | `TRUE` for the player's best window of that length. |

## See also

[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
for one season at a time, and the Python twin
`sportsdataverse.nba.load_nba_best_stretches()`.

Other NBA career loader functions:
[`load_nba_players_from_college()`](https://hoopR.sportsdataverse.org/reference/load_nba_players_from_college.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_best_stretches())
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 28,648 × 16
#>    n_seasons first_season last_season decade player_id player_name        rating
#>        <int>        <int>       <int>  <int>     <int> <chr>               <dbl>
#>  1         1         2016        2016   2010    203110 Draymond Green       7.56
#>  2         1         2005        2005   2000      1495 Tim Duncan           7.14
#>  3         1         2009        2009   2000      1885 Lamar Odom           7.08
#>  4         1         2025        2025   2020   1628983 Shai Gilgeous-Ale…   7.02
#>  5         1         2017        2017   2010    201939 Stephen Curry        6.83
#>  6         1         2025        2025   2020    203507 Giannis Antetokou…   6.67
#>  7         1         2003        2003   2000       708 Kevin Garnett        6.64
#>  8         1         2009        2009   2000      2544 LeBron James         6.63
#>  9         1         2003        2003   2000      1717 Dirk Nowitzki        6.62
#> 10         1         2026        2026   2020   1628983 Shai Gilgeous-Ale…   6.58
#> # ℹ 28,638 more rows
#> # ℹ 9 more variables: o_rating <dbl>, d_rating <dbl>, rating_se <dbl>,
#> #   off_poss <int>, def_poss <int>, min_season_poss <int>, rating_rank <int>,
#> #   window_rank <int>, player_best <lgl>
# }
```
