# **Get ESPN Men's College Basketball Venues**

**Get ESPN Men's College Basketball Venues**

**Get ESPN Men's College Basketball Venues**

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
| name | character | Name of the venue, the short one where ESPN has one. |
| full_name | character | Full name of the venue. |
| address_city | character | City of the venue. |
| address_state | character | State of the venue; `NA` for most venues abroad. |
| capacity | integer | Seats in the venue; `NA`, because ESPN no longer sends it. |
| indoor | logical | Whether the venue is indoors. |
| grass | logical | Whether the playing surface is grass. |
| images_url | character | Address of the first image of the venue; `NA` for most venues. |

A `hoopR_data` tibble with one row per venue.

|  |  |  |
|----|----|----|
| col_name | types | description |
| venue_id | character | Unique venue identifier. |
| name | character | Name of the venue, the short one where ESPN has one. |
| full_name | character | Full name of the venue. |
| address_city | character | City of the venue. |
| address_state | character | State of the venue; `NA` for most venues abroad. |
| capacity | integer | Seats in the venue; `NA`, because ESPN no longer sends it. |
| indoor | logical | Whether the venue is indoors. |
| grass | logical | Whether the playing surface is grass. |
| images_url | character | Address of the first image of the venue; `NA` for most venues. |

## Details

ESPN lists only links, so each venue is a request of its own, ten at a
time. The whole list takes a few seconds.

## See also

[family_espn_mbb](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md)
lists every function in this family.

[family_espn_nba](https://hoopR.sportsdataverse.org/reference/family_espn_nba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
espn_mbb_venues()
#> ── ESPN MENS-COLLEGE-BASKETBALL Venues from ESPN.com ──────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-30 07:52:32 UTC
#> # A tibble: 1,004 × 9
#>    venue_id name      full_name address_city address_state capacity indoor grass
#>    <chr>    <chr>     <chr>     <chr>        <chr>            <int> <lgl>  <lgl>
#>  1 14       Alfond A… Harold A… Orono        ME                  NA TRUE   FALSE
#>  2 20       MVP Arena MVP Arena Albany       NY                  NA TRUE   FALSE
#>  3 21       Giant Ce… Giant Ce… Hershey      PA                  NA TRUE   FALSE
#>  4 26       Norfolk … Norfolk … Norfolk      VA                  NA TRUE   FALSE
#>  5 45       Richmond… Richmond… Richmond     VA                  NA TRUE   FALSE
#>  6 64       PeoplesB… PeoplesB… Hartford     CT                  NA TRUE   FALSE
#>  7 83       Roanoke … Roanoke … Roanoke      VA                  NA TRUE   FALSE
#>  8 112      Blue Cro… Blue Cro… Rochester    NY                  NA TRUE   FALSE
#>  9 117      Mullins … Mullins … Amherst      MA                  NA TRUE   FALSE
#> 10 135      Conte Fo… Conte Fo… Chestnut Hi… MA                  NA TRUE   FALSE
#> # ℹ 994 more rows
#> # ℹ 1 more variable: images_url <chr>
espn_nba_venues()
#> ── ESPN NBA Venues from ESPN.com ──────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-30 07:52:35 UTC
#> # A tibble: 648 × 9
#>    venue_id name      full_name address_city address_state capacity indoor grass
#>    <chr>    <chr>     <chr>     <chr>        <chr>            <int> <lgl>  <lgl>
#>  1 14       Harold A… Harold A… Orono        ME                  NA FALSE  FALSE
#>  2 20       MVP Arena MVP Arena Albany       NY                  NA TRUE   FALSE
#>  3 26       Norfolk … Norfolk … Norfolk      VA                  NA FALSE  FALSE
#>  4 45       Richmond… Richmond… Richmond     VA                  NA FALSE  FALSE
#>  5 64       PeoplesB… PeoplesB… Hartford     CT                  NA TRUE   FALSE
#>  6 83       Roanoke … Roanoke … Roanoke      VA                  NA TRUE   FALSE
#>  7 112      Blue Cro… Blue Cro… Rochester    NY                  NA TRUE   FALSE
#>  8 117      Mullins … Mullins … Amherst      MA                  NA TRUE   FALSE
#>  9 135      Silvio C… Silvio C… Chestnut Hi… MA                  NA FALSE  FALSE
#> 10 137      Hart Cen… Hart Cen… Worcester    MA                  NA FALSE  FALSE
#> # ℹ 638 more rows
#> # ℹ 1 more variable: images_url <chr>
```
