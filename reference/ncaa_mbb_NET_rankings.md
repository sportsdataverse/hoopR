# **Get men's college basketball NET rankings for the current date from the NCAA website**

**Get men's college basketball NET rankings for the current date from
the NCAA website**

## Usage

``` r
ncaa_mbb_NET_rankings()
```

## Value

Returns a tibble

## Author

Saiem Gilani

## Examples

``` r
# Get current NCAA NET rankings
# \donttest{
try(ncaa_mbb_NET_rankings())
#> ── NCAA MBB NET Rankings Information from NCAA.com ────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-15 13:14:53 UTC
#> # A tibble: 365 × 13
#>     rank school  record conference road  neutral home  non_div_i previous quad_1
#>    <int> <chr>   <chr>  <chr>      <chr> <chr>   <chr> <chr>        <int> <chr> 
#>  1     1 Illino… 10-1   Big Ten    2-1   1-0     7-0   0-0              1 3-1   
#>  2     2 Vander… 11-0   SEC        3-0   0-0     8-0   0-0              3 2-0   
#>  3     3 Houston 11-1   Big 12     0-0   5-1     6-0   0-0              2 3-1   
#>  4     4 Utah S… 10-1   Pac-12     1-1   2-0     7-0   0-0              4 3-1   
#>  5     5 Texas   11-0   SEC        1-0   4-0     6-0   0-0              5 4-0   
#>  6     6 West V… 9-2    Big 12     1-0   2-2     6-0   0-0              8 2-2   
#>  7     7 Kansas  9-2    Big 12     1-1   3-1     5-0   0-0              6 3-2   
#>  8     8 Arizona 9-2    Big 12     1-1   3-1     5-0   0-0              7 3-2   
#>  9     9 LSU     11-0   SEC        1-0   3-0     7-0   0-0             21 3-0   
#> 10    10 Duke    8-2    ACC        1-0   3-1     4-1   0-0              9 2-2   
#> # ℹ 355 more rows
#> # ℹ 3 more variables: quad_2 <chr>, quad_3 <chr>, quad_4 <chr>
# }
```
