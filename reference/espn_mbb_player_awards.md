# **Get ESPN Women's College Basketball Athlete Awards**

**Get ESPN Women's College Basketball Athlete Awards**

**Get ESPN Women's College Basketball Athlete Awards**

**Get ESPN NBA Athlete Awards**

**Get ESPN NBA Athlete Awards**

## Usage

``` r
espn_mbb_player_awards(athlete_id, ...)

espn_nba_player_awards(athlete_id, ...)
```

## Arguments

- athlete_id:

  ESPN athlete identifier (character or numeric).

- ...:

  Additional arguments; currently unused.

## Value

A `hoopR_data` tibble with one row per award.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| award_id | character |  |
| name | character | Display name. |
| description | character | Long-form description text. |
| date | character | Date in YYYY-MM-DD format. |
| type | character | Record type / category. |

This endpoint is sparse; many athletes have no award data, in which case
an empty tibble with canonical columns is returned.

A `hoopR_data` tibble with one row per award.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| award_id | character |  |
| name | character | Display name. |
| description | character | Long-form description text. |
| date | character | Date in YYYY-MM-DD format. |
| type | character | Record type / category. |

This endpoint is sparse; many athletes have no award data, in which case
an empty tibble with canonical columns is returned.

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
  espn_mbb_player_awards(athlete_id = "4593919")
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Awards from ESPN.com ──── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-23 18:14:07 UTC
#> # A tibble: 0 × 6
#> # ℹ 6 variables: season <chr>, award_id <chr>, name <chr>, description <chr>,
#> #   date <chr>, type <chr>
# }
# \donttest{
  espn_nba_player_awards(athlete_id = "1966")
#> ── ESPN NBA Athlete Awards from ESPN.com ──────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-23 18:14:07 UTC
#> # A tibble: 25 × 7
#>    season award_id name  description date  type  ref_url                        
#>    <chr>  <chr>    <chr> <chr>       <chr> <chr> <chr>                          
#>  1 2025   45       NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  2 2024   46       NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  3 2024   377      NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  4 2024   378      NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  5 2023   46       NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  6 2022   46       NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  7 2021   45       NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  8 2020   43       NA    NA          NA    NA    http://sports.core.api.espn.co…
#>  9 2020   44       NA    NA          NA    NA    http://sports.core.api.espn.co…
#> 10 2019   46       NA    NA          NA    NA    http://sports.core.api.espn.co…
#> # ℹ 15 more rows
# }
```
