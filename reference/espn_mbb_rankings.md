# **Get men's college basketball AP and Coaches Poll rankings from ESPN**

**Get men's college basketball AP and Coaches Poll rankings from ESPN**

## Usage

``` r
espn_mbb_rankings()
```

## Value

A `hoopR_data` tibble with one row per ranked team.

|  |  |  |
|----|----|----|
| col_name | types | description |
| id | integer | Id. |
| name | character | Display name. |
| short_name | character | Short display name. |
| type | character | Record type / category. |
| headline | character | News headline. |
| short_headline | character | Short news headline. |
| current | integer | Current. |
| previous | integer | Previous. |
| points | numeric | Points scored. |
| first_place_votes | integer | First place votes. |
| trend | character | Trend. |
| date | character | Date in YYYY-MM-DD format. |
| last_updated | character | Last updated. |
| record_summary | character | Win-loss record summary string. |
| team_id | integer | Unique team identifier. |
| team_uid | character | ESPN universal team identifier (UID format 's:40~l:...~t:...'). |
| team_location | character | Team city or location string. |
| team_name | character | Full team display name (e.g. 'Duke Blue Devils'). |
| team_nickname | character | Team nickname. |
| team_abbreviation | character | Short team abbreviation (e.g. 'DUKE'). |
| team_color | character | Team primary color (hex without leading '#'). |
| team_logo | character | Team logo image URL. |
| occurrence_number | integer | Occurrence number. |
| occurrence_type | character | Occurrence type. |
| occurrence_last | logical | Occurrence last. |
| occurrence_value | character | Occurrence value. |
| occurrence_display_value | character | Occurrence display value. |
| season_year | integer | Season year string ('YYYY-YY' format). |
| season_start_date | character | Date in YYYY-MM-DD format. |
| season_end_date | character | Date in YYYY-MM-DD format. |
| season_display_name | character | Season display label. |
| season_type_type | integer | Season type type. |
| season_type_name | character | Season type name. |
| season_type_abbreviation | character | Season type abbreviation. |
| season_futures_ref | character | Season futures ref. |
| first_occurrence_type | character | First occurrence type. |
| first_occurrence_value | character | First occurrence value. |

## See also

[family_espn_mbb](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# Get current AP and Coaches Poll rankings
# \donttest{
try(espn_mbb_rankings())
#> ── ESPN MBB Rankings Information from ESPN.com ────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-29 19:52:22 UTC
#> # A tibble: 39 × 38
#>       id name   short_name type  headline short_headline current previous points
#>    <int> <chr>  <chr>      <chr> <chr>    <chr>            <int>    <int>  <dbl>
#>  1     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        1        1    794
#>  2     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        2        2    771
#>  3     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        3        3    710
#>  4     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        4        4    658
#>  5     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        5        5    634
#>  6     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        6        6    623
#>  7     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        7        7    605
#>  8     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        8        8    567
#>  9     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9        9        9    563
#> 10     2 Coach… Coaches P… usa   2027 NC… 2027 : Week 9       10       10    516
#> # ℹ 29 more rows
#> # ℹ 29 more variables: first_place_votes <int>, trend <chr>, date <chr>,
#> #   last_updated <chr>, record_summary <chr>, team_id <int>, team_uid <chr>,
#> #   team_location <chr>, team_name <chr>, team_nickname <chr>,
#> #   team_abbreviation <chr>, team_color <chr>, team_logos <list>,
#> #   team_logo <chr>, occurrence_number <int>, occurrence_type <chr>,
#> #   occurrence_last <lgl>, occurrence_value <chr>, …
# }
```
