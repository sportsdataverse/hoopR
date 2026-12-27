# **Get ESPN Men's College Basketball Coaches**

**Get ESPN Men's College Basketball Coaches**

**Get ESPN Men's College Basketball Coaches**

**Get ESPN NBA Coaches**

**Get ESPN NBA Coaches**

## Usage

``` r
espn_mbb_coaches(season = most_recent_mbb_season(), ...)

espn_nba_coaches(season = most_recent_nba_season(), ...)
```

## Arguments

- season:

  Season year (numeric, e.g. 2025). Defaults to the most recent MBB
  season.

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(hoopR.proxy = ...)` – see
  [`?hoopR`](https://hoopR.sportsdataverse.org/reference/hoopR-package.md)
  for details.

## Value

A `hoopR_data` tibble with one row per coach.

|  |  |  |
|----|----|----|
| col_name | types | description |
| coach_id | character | ESPN id of the coach. |
| first_name | character | First name of the coach. |
| last_name | character | Last name of the coach. |
| full_name | character | First and last name of the coach. |
| experience | integer | Years of experience as a head coach; `NA` for most college and WNBA coaches. |
| team_id | character | ESPN id of the team the coach led in `season`; `NA` when the coach led none. |

A `hoopR_data` tibble with one row per coach.

|  |  |  |
|----|----|----|
| col_name | types | description |
| coach_id | character | ESPN id of the coach. |
| first_name | character | First name of the coach. |
| last_name | character | Last name of the coach. |
| full_name | character | First and last name of the coach. |
| experience | integer | Years of experience as a head coach; `NA` for most college and WNBA coaches. |
| team_id | character | ESPN id of the team the coach led in `season`; `NA` when the coach led none. |

## Details

ESPN lists today's head coaches whatever the `season`; `team_id` and
`experience` are those of the season asked for. Each coach is a request
of its own, ten at a time.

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
  espn_mbb_coaches(season = 2025)
#> ── ESPN MENS-COLLEGE-BASKETBALL Coaches from ESPN.com ─────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-27 03:24:57 UTC
#> # A tibble: 371 × 6
#>    coach_id first_name last_name full_name     experience team_id
#>    <chr>    <chr>      <chr>     <chr>              <int> <chr>  
#>  1 32116    Steven     Pearl     Steven Pearl          NA NA     
#>  2 71345    Andy       Kennedy   Andy Kennedy          NA 5      
#>  3 6256     Richie     Riley     Richie Riley          NA 6      
#>  4 71288    John       Calipari  John Calipari         NA 8      
#>  5 71389    Randy      Bennett   Randy Bennett         12 2608   
#>  6 4811732  Tommy      Lloyd     Tommy Lloyd           NA 12     
#>  7 5215295  Mike       DeGeorge  Mike DeGeorge         NA 13     
#>  8 71647    Mike       Bibby     Mike Bibby            NA 16     
#>  9 4207405  Brian      Dutcher   Brian Dutcher          0 21     
#> 10 71359    Tim        Miles     Tim Miles             18 23     
#> # ℹ 361 more rows
# }
# \donttest{
  espn_nba_coaches(season = 2025)
#> ── ESPN NBA Coaches from ESPN.com ─────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-27 03:24:58 UTC
#> # A tibble: 30 × 6
#>    coach_id first_name last_name   full_name        experience team_id
#>    <chr>    <chr>      <chr>       <chr>                 <int> <chr>  
#>  1 52120    Quin       Snyder      Quin Snyder              12 1      
#>  2 2232684  Joe        Mazzulla    Joe Mazzulla              4 2      
#>  3 2529241  Jamahl     Mosley      Jamahl Mosley             5 19     
#>  4 3233     Tiago      Splitter    Tiago Splitter            1 NA     
#>  5 6809     Kenny      Atkinson    Kenny Atkinson            6 5      
#>  6 4391222  Dusty      May         Dusty May                 0 NA     
#>  7 3067059  David      Adelman     David Adelman             2 7      
#>  8 2613478  J.B.       Bickerstaff J.B. Bickerstaff         10 8      
#>  9 425      Steve      Kerr        Steve Kerr               12 9      
#> 10 866      Ime        Udoka       Ime Udoka                 4 10     
#> # ℹ 20 more rows
# }
```
