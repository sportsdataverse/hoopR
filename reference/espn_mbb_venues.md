# **Get ESPN Women's College Basketball Venues**

**Get ESPN Women's College Basketball Venues**

**Get ESPN Women's College Basketball Venues**

**Get ESPN NBA Venues**

**Get ESPN NBA Venues**

## Usage

``` r
espn_mbb_venues(...)

espn_nba_venues(...)
```

## Arguments

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(hoopR.proxy = ...)` – see
  [`?hoopR`](https://hoopR.sportsdataverse.org/reference/hoopR-package.md)
  for details.

## Value

A `hoopR_data` tibble with one row per venue.

|  |  |  |
|----|----|----|
| col_name | types | description |
| venue_id | character | Unique venue identifier. |
| name | character | Display name. |
| full_name | character | Player's full name. |
| address_city | character | City of the venue; empty when ESPN sends the venue as a link only. |
| address_state | character | State of the venue; empty when ESPN sends the venue as a link only. |
| capacity | integer | Seats in the venue; empty when ESPN sends the venue as a link only. |
| indoor | logical | Whether the venue is indoors; empty when ESPN sends the venue as a link only. |
| grass | logical | Whether the playing surface is grass; empty when ESPN sends the venue as a link only. |
| images_url | character | Address of the first image of the venue; empty when ESPN sends none. |

A `hoopR_data` tibble with one row per venue.

|  |  |  |
|----|----|----|
| col_name | types | description |
| venue_id | character | Unique venue identifier. |
| name | character | Display name. |
| full_name | character | Player's full name. |
| address_city | character | City of the venue; empty when ESPN sends the venue as a link only. |
| address_state | character | State of the venue; empty when ESPN sends the venue as a link only. |
| capacity | integer | Seats in the venue; empty when ESPN sends the venue as a link only. |
| indoor | logical | Whether the venue is indoors; empty when ESPN sends the venue as a link only. |
| grass | logical | Whether the playing surface is grass; empty when ESPN sends the venue as a link only. |
| images_url | character | Address of the first image of the venue; empty when ESPN sends none. |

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
  espn_mbb_venues()
#> ── ESPN MENS-COLLEGE-BASKETBALL Venues from ESPN.com ──────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:21:09 UTC
#> # A tibble: 1,004 × 9
#>    venue_id name  full_name address_city address_state capacity indoor grass
#>    <chr>    <chr> <chr>     <chr>        <chr>            <int> <lgl>  <lgl>
#>  1 14       NA    NA        NA           NA                  NA NA     NA   
#>  2 20       NA    NA        NA           NA                  NA NA     NA   
#>  3 21       NA    NA        NA           NA                  NA NA     NA   
#>  4 26       NA    NA        NA           NA                  NA NA     NA   
#>  5 45       NA    NA        NA           NA                  NA NA     NA   
#>  6 64       NA    NA        NA           NA                  NA NA     NA   
#>  7 83       NA    NA        NA           NA                  NA NA     NA   
#>  8 112      NA    NA        NA           NA                  NA NA     NA   
#>  9 117      NA    NA        NA           NA                  NA NA     NA   
#> 10 135      NA    NA        NA           NA                  NA NA     NA   
#> # ℹ 994 more rows
#> # ℹ 1 more variable: images_url <chr>
# }
# \donttest{
  espn_nba_venues()
#> ── ESPN NBA Venues from ESPN.com ──────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:21:09 UTC
#> # A tibble: 648 × 9
#>    venue_id name  full_name address_city address_state capacity indoor grass
#>    <chr>    <chr> <chr>     <chr>        <chr>            <int> <lgl>  <lgl>
#>  1 14       NA    NA        NA           NA                  NA NA     NA   
#>  2 20       NA    NA        NA           NA                  NA NA     NA   
#>  3 26       NA    NA        NA           NA                  NA NA     NA   
#>  4 45       NA    NA        NA           NA                  NA NA     NA   
#>  5 64       NA    NA        NA           NA                  NA NA     NA   
#>  6 83       NA    NA        NA           NA                  NA NA     NA   
#>  7 112      NA    NA        NA           NA                  NA NA     NA   
#>  8 117      NA    NA        NA           NA                  NA NA     NA   
#>  9 135      NA    NA        NA           NA                  NA NA     NA   
#> 10 137      NA    NA        NA           NA                  NA NA     NA   
#> # ℹ 638 more rows
#> # ℹ 1 more variable: images_url <chr>
# }
```
