# **Get ESPN Women's College Basketball Event Win Probabilities**

**Get ESPN Women's College Basketball Event Win Probabilities**

**Get ESPN Women's College Basketball Event Win Probabilities**

**Get ESPN NBA Event Win Probabilities**

**Get ESPN NBA Event Win Probabilities**

## Usage

``` r
espn_mbb_game_probabilities(event_id, limit = 200, ...)

espn_nba_game_probabilities(event_id, limit = 200, ...)
```

## Arguments

- event_id:

  ESPN event/game identifier (character or numeric).

- limit:

  integer. Maximum number of probability rows to return. Defaults to
  `200`. Pagination is handled internally.

- ...:

  Additional arguments; currently unused.

## Value

A `hoopR_data` tibble with one row per play-level win-probability entry.

|  |  |  |
|----|----|----|
| col_name | types | description |
| event_id | character | Unique event / game identifier (ESPN). |
| sequence_number | character | Sequence number representing a shot-possession (V3 PBP). |
| play_id | character | Unique play identifier within a game. |
| period | integer | Period of the game (1-4 quarters; 5+ for OT). |
| clock | character | Game clock value. |
| home_win_percentage | numeric | Home win percentage (0-1 decimal). |
| away_win_percentage | numeric | Away win percentage (0-1 decimal). |
| tie_percentage | numeric | Tie percentage (0-1 decimal). |
| secs_to_end_of_period | numeric | Seconds left in the period; empty when ESPN does not send it. |
| secs_to_end_of_game | numeric | Seconds left in the game; empty when ESPN does not send it. |

A `hoopR_data` tibble with one row per play-level win-probability entry.

|  |  |  |
|----|----|----|
| col_name | types | description |
| event_id | character | Unique event / game identifier (ESPN). |
| sequence_number | character | Sequence number representing a shot-possession (V3 PBP). |
| play_id | character | Unique play identifier within a game. |
| period | integer | Period of the game (1-4 quarters; 5+ for OT). |
| clock | character | Game clock value. |
| home_win_percentage | numeric | Home win percentage (0-1 decimal). |
| away_win_percentage | numeric | Away win percentage (0-1 decimal). |
| tie_percentage | numeric | Tie percentage (0-1 decimal). |
| secs_to_end_of_period | numeric | Seconds left in the period; empty when ESPN does not send it. |
| secs_to_end_of_game | numeric | Seconds left in the game; empty when ESPN does not send it. |

## See also

[family_espn_mbb](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md)
lists every function in this family.

[family_espn_nba](https://hoopR.sportsdataverse.org/reference/family_espn_nba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_mbb_game_probabilities(event_id = "401256760", limit = 50)
#> ── ESPN MENS-COLLEGE-BASKETBALL Event Probabilities (event_id=401256760) from ES
#> ℹ Data updated: 2026-12-26 06:05:15 UTC
#> # A tibble: 50 × 10
#>    event_id  sequence_number play_id            period clock home_win_percentage
#>    <chr>     <chr>           <chr>               <int> <chr>               <dbl>
#>  1 401256760 101805901       401256760101805901     NA NA                  0.413
#>  2 401256760 101806301       401256760101806301     NA NA                  0.431
#>  3 401256760 101806302       401256760101806302     NA NA                  0.458
#>  4 401256760 101808801       401256760101808801     NA NA                  0.482
#>  5 401256760 101809001       401256760101809001     NA NA                  0.489
#>  6 401256760 101814501       401256760101814501     NA NA                  0.467
#>  7 401256760 101814502       401256760101814502     NA NA                  0.459
#>  8 401256760 101817001       401256760101817001     NA NA                  0.409
#>  9 401256760 101818201       401256760101818201     NA NA                  0.387
#> 10 401256760 101818202       401256760101818202     NA NA                  0.387
#> # ℹ 40 more rows
#> # ℹ 4 more variables: away_win_percentage <dbl>, tie_percentage <dbl>,
#> #   secs_to_end_of_period <dbl>, secs_to_end_of_game <dbl>
# }
# \donttest{
  espn_nba_game_probabilities(event_id = "401283399", limit = 50)
#> ── ESPN NBA Event Probabilities (event_id=401283399) from ESPN.com ─────────────
#> ℹ Data updated: 2026-12-26 06:05:16 UTC
#> # A tibble: 50 × 10
#>    event_id  sequence_number play_id     period clock home_win_percentage
#>    <chr>     <chr>           <chr>        <int> <chr>               <dbl>
#>  1 401283399 4               4012833994      NA NA                  0.615
#>  2 401283399 7               4012833997      NA NA                  0.6  
#>  3 401283399 8               4012833998      NA NA                  0.595
#>  4 401283399 9               4012833999      NA NA                  0.594
#>  5 401283399 11              40128339911     NA NA                  0.61 
#>  6 401283399 12              40128339912     NA NA                  0.615
#>  7 401283399 13              40128339913     NA NA                  0.599
#>  8 401283399 14              40128339914     NA NA                  0.593
#>  9 401283399 15              40128339915     NA NA                  0.54 
#> 10 401283399 16              40128339916     NA NA                  0.577
#> # ℹ 40 more rows
#> # ℹ 4 more variables: away_win_percentage <dbl>, tie_percentage <dbl>,
#> #   secs_to_end_of_period <dbl>, secs_to_end_of_game <dbl>
# }
```
