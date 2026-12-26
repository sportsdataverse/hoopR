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

|             |           |                                      |
|-------------|-----------|--------------------------------------|
| col_name    | types     | description                          |
| season      | character | Season year of the award (4 digits). |
| award_id    | character | ESPN award identifier.               |
| name        | character | Award name.                          |
| description | character | Award description.                   |
| date        | character | Always `NA`: ESPN gives no date.     |
| type        | character | Always `NA`: ESPN gives no type.     |
| ref_url     | character | Link to the award.                   |

An athlete with no awards gives an empty tibble with the same columns.
`name` and `description` take one more request per distinct award.

A `hoopR_data` tibble with one row per award.

|             |           |                                      |
|-------------|-----------|--------------------------------------|
| col_name    | types     | description                          |
| season      | character | Season year of the award (4 digits). |
| award_id    | character | ESPN award identifier.               |
| name        | character | Award name.                          |
| description | character | Award description.                   |
| date        | character | Always `NA`: ESPN gives no date.     |
| type        | character | Always `NA`: ESPN gives no type.     |
| ref_url     | character | Link to the award.                   |

An athlete with no awards gives an empty tibble with the same columns.
`name` and `description` take one more request per distinct award.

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
#> ℹ Data updated: 2026-12-26 11:20:24 UTC
#> # A tibble: 0 × 7
#> # ℹ 7 variables: season <chr>, award_id <chr>, name <chr>, description <chr>,
#> #   date <chr>, type <chr>, ref_url <chr>
# }
# \donttest{
  espn_nba_player_awards(athlete_id = "1966")
#> ── ESPN NBA Athlete Awards from ESPN.com ──────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:25 UTC
#> # A tibble: 42 × 7
#>    season award_id name                        description   date  type  ref_url
#>    <chr>  <chr>    <chr>                       <chr>         <chr> <chr> <chr>  
#>  1 2025   45       All-NBA 2nd Team            All-NBA Seco… NA    NA    http:/…
#>  2 2024   46       All-NBA 3rd Team            All-NBA Thir… NA    NA    http:/…
#>  3 2024   377      NBA Cup MVP                 NBA Cup MVP   NA    NA    http:/…
#>  4 2024   378      NBA Cup All-Tournament Team NBA Cup All-… NA    NA    http:/…
#>  5 2023   46       All-NBA 3rd Team            All-NBA Thir… NA    NA    http:/…
#>  6 2022   46       All-NBA 3rd Team            All-NBA Thir… NA    NA    http:/…
#>  7 2021   45       All-NBA 2nd Team            All-NBA Seco… NA    NA    http:/…
#>  8 2020   43       Finals MVP                  NBA Finals M… NA    NA    http:/…
#>  9 2020   44       All-NBA 1st Team            All-NBA Firs… NA    NA    http:/…
#> 10 2019   46       All-NBA 3rd Team            All-NBA Thir… NA    NA    http:/…
#> # ℹ 32 more rows
# }
```
