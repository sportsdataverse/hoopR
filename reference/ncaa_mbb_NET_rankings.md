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
#> ℹ Data updated: 2026-12-12 04:20:36 UTC
#> # A tibble: 365 × 13
#>     rank school  record conference road  neutral home  non_div_i previous quad_1
#>    <int> <chr>   <chr>  <chr>      <chr> <chr>   <chr> <chr>        <int> <chr> 
#>  1     1 Illino… 9-1    Big Ten    2-1   1-0     6-0   0-0              1 3-1   
#>  2     2 Houston 11-0   Big 12     0-0   5-0     6-0   0-0              2 3-0   
#>  3     3 Vander… 10-0   SEC        3-0   0-0     7-0   0-0              3 3-0   
#>  4     4 Kansas  9-1    Big 12     1-0   3-1     5-0   0-0              4 3-1   
#>  5     5 Texas   10-0   SEC        1-0   3-0     6-0   0-0              6 3-0   
#>  6     6 Utah S… 9-1    Pac-12     1-1   2-0     6-0   0-0              5 3-1   
#>  7     7 Indiana 11-0   Big Ten    1-0   2-0     8-0   0-0              7 1-0   
#>  8     8 West V… 8-2    Big 12     1-0   2-2     5-0   0-0              8 2-2   
#>  9     9 St. Jo… 10-1   Big East   0-0   2-1     8-0   0-0              9 2-1   
#> 10    10 Florida 8-2    SEC        1-0   3-1     4-1   0-0             10 4-2   
#> # ℹ 355 more rows
#> # ℹ 3 more variables: quad_2 <chr>, quad_3 <chr>, quad_4 <chr>
# }
```
