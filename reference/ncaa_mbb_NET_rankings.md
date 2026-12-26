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
#> ℹ Data updated: 2026-12-26 13:06:20 UTC
#> # A tibble: 365 × 13
#>     rank school  record conference road  neutral home  non_div_i previous quad_1
#>    <int> <chr>   <chr>  <chr>      <chr> <chr>   <chr> <chr>        <int> <chr> 
#>  1     1 Illino… 11-1   Big Ten    2-1   2-0     7-0   0-0              1 3-1   
#>  2     2 Houston 12-1   Big 12     0-0   6-1     6-0   0-0              2 3-1   
#>  3     3 Vander… 13-0   SEC        3-0   0-0     10-0  0-0              3 3-0   
#>  4     4 Texas   13-0   SEC        1-0   4-0     8-0   0-0              4 3-0   
#>  5     5 LSU     12-0   SEC        1-0   3-0     8-0   0-0              5 3-0   
#>  6     6 Arizona 11-2   Big 12     1-1   4-1     6-0   0-0              7 3-2   
#>  7     7 Indiana 14-0   Big Ten    1-0   2-0     11-0  0-0              6 2-0   
#>  8     8 UCLA    12-1   Big Ten    1-0   3-1     8-0   0-0              8 2-0   
#>  9     9 Duke    11-2   ACC        1-0   4-1     6-1   0-0              9 3-2   
#> 10    10 Kansas  11-2   Big 12     1-1   4-1     6-0   0-0             10 3-2   
#> # ℹ 355 more rows
#> # ℹ 3 more variables: quad_2 <chr>, quad_3 <chr>, quad_4 <chr>
# }
```
