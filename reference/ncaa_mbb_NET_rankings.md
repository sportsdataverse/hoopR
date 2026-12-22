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
#> ℹ Data updated: 2026-12-22 03:03:56 UTC
#> # A tibble: 365 × 13
#>     rank school  record conference road  neutral home  non_div_i previous quad_1
#>    <int> <chr>   <chr>  <chr>      <chr> <chr>   <chr> <chr>        <int> <chr> 
#>  1     1 Illino… 11-1   Big Ten    2-1   2-0     7-0   0-0              1 3-1   
#>  2     2 Houston 12-1   Big 12     0-0   6-1     6-0   0-0              2 3-1   
#>  3     3 Vander… 12-0   SEC        3-0   0-0     9-0   0-0              3 3-0   
#>  4     4 LSU     11-0   SEC        1-0   3-0     7-0   0-0              4 3-0   
#>  5     5 Utah S… 11-1   Pac-12     1-1   3-0     7-0   0-0              5 3-1   
#>  6     6 Texas   12-0   SEC        1-0   4-0     7-0   0-0              6 3-0   
#>  7     7 Indiana 13-0   Big Ten    1-0   2-0     10-0  0-0              8 2-0   
#>  8     8 West V… 11-2   Big 12     1-0   3-2     7-0   0-0              7 2-2   
#>  9     9 UCLA    11-1   Big Ten    1-0   3-1     7-0   0-0              9 2-0   
#> 10    10 Arizona 10-2   Big 12     1-1   4-1     5-0   0-0             11 3-2   
#> # ℹ 355 more rows
#> # ℹ 3 more variables: quad_2 <chr>, quad_3 <chr>, quad_4 <chr>
# }
```
