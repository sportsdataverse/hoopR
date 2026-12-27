# **Get ESPN Men's College Basketball Seasons**

**Get ESPN Men's College Basketball Seasons**

**Get ESPN Men's College Basketball Seasons**

**Get ESPN NBA Seasons**

**Get ESPN NBA Seasons**

## Usage

``` r
espn_mbb_seasons(...)

espn_nba_seasons(...)
```

## Arguments

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(hoopR.proxy = ...)` – see
  [`?hoopR`](https://hoopR.sportsdataverse.org/reference/hoopR-package.md)
  for details.

## Value

A `hoopR_data` tibble with one row per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, by the year it ends. |
| start_date | character | Start of the season, a time in UTC such as `2024-09-24T07:00Z`. |
| end_date | character | End of the season, a time in UTC such as `2025-06-27T06:59Z`. |
| display_name | character | Name of the season, such as `2024-25`. |
| season_type_count | integer | Number of parts the season has, such as preseason and regular season. |

A `hoopR_data` tibble with one row per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, by the year it ends. |
| start_date | character | Start of the season, a time in UTC such as `2024-09-24T07:00Z`. |
| end_date | character | End of the season, a time in UTC such as `2025-06-27T06:59Z`. |
| display_name | character | Name of the season, such as `2024-25`. |
| season_type_count | integer | Number of parts the season has, such as preseason and regular season. |

## Details

ESPN lists only links, so each season is a request of its own, ten at a
time.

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
  espn_mbb_seasons()
#> ── ESPN MENS-COLLEGE-BASKETBALL Seasons from ESPN.com ─────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-27 03:25:35 UTC
#> # A tibble: 89 × 5
#>    season start_date        end_date          display_name season_type_count
#>     <int> <chr>             <chr>             <chr>                    <int>
#>  1   2027 2026-07-13T07:00Z 2027-04-07T06:59Z 2026-27                      4
#>  2   2026 2025-07-01T07:00Z 2026-04-08T06:59Z 2025-26                      4
#>  3   2025 2024-07-13T07:00Z 2025-04-09T06:59Z 2024-25                      4
#>  4   2024 2023-07-13T07:00Z 2024-04-10T06:59Z 2023-24                      4
#>  5   2023 2022-07-13T07:00Z 2023-04-05T06:59Z 2022-23                      4
#>  6   2022 2021-07-01T07:00Z 2022-04-06T06:59Z 2021-22                      4
#>  7   2021 2020-07-01T07:00Z 2021-04-07T06:59Z 2020-21                      4
#>  8   2020 2019-07-01T07:00Z 2020-04-07T06:59Z 2019-20                      4
#>  9   2019 2018-07-01T07:00Z 2019-04-11T06:59Z 2018-19                      4
#> 10   2018 2017-07-01T07:00Z 2018-04-12T06:59Z 2017-18                      4
#> # ℹ 79 more rows
# }
# \donttest{
  espn_nba_seasons()
#> ── ESPN NBA Seasons from ESPN.com ─────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-27 03:25:35 UTC
#> # A tibble: 81 × 5
#>    season start_date        end_date          display_name season_type_count
#>     <int> <chr>             <chr>             <chr>                    <int>
#>  1   2027 2026-09-30T07:00Z 2027-06-26T06:59Z 2026-27                      5
#>  2   2026 2025-10-01T07:00Z 2026-06-27T06:59Z 2025-26                      5
#>  3   2025 2024-09-24T07:00Z 2025-06-27T06:59Z 2024-25                      5
#>  4   2024 2023-10-05T07:00Z 2024-06-21T06:59Z 2023-24                      5
#>  5   2023 2022-08-30T07:00Z 2023-06-24T06:59Z 2022-23                      5
#>  6   2022 2021-09-22T07:00Z 2022-06-20T06:59Z 2021-22                      5
#>  7   2021 2020-12-02T08:00Z 2021-07-23T06:59Z 2020-21                      5
#>  8   2020 2019-09-28T07:00Z 2020-10-22T06:59Z 2019-20                      5
#>  9   2019 2018-09-13T07:00Z 2019-06-24T06:59Z 2018-19                      4
#> 10   2018 2017-09-30T07:00Z 2018-07-01T06:59Z 2017-18                      4
#> # ℹ 71 more rows
# }
```
