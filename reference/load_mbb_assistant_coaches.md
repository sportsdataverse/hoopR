# **Load men's college basketball assistant coaches**

Loads the `mbb_assistant_coaches` release: the assistant coaches of
men's Division I teams, 2013 (2012-13) to 2026, as Wikipedia's articles
on each team's season list them. One row per coach, team and season. The
release is one file with every season; filter on `season`, the year the
season ends (2026 = 2025-26).

Names are as the article prints them and there is no person id, so one
coach can appear under two spellings. A coach who left during the season
may or may not be listed, and a team without an article has no rows.
`source_url` links to the exact revision each row was read from.

## Usage

``` r
load_mbb_assistant_coaches(..., dbConnection = NULL, tablename = NULL)
```

## Source

The `mbb_assistant_coaches` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_assistant_coaches>,
published by <https://github.com/sportsdataverse/sportsdataverse-data>.

## Arguments

- ...:

  Additional arguments passed to an underlying function that writes the
  data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per coach, team and season. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (2026 = 2025-26). |
| team_id | integer | The team's ESPN id, a whole number (150 is Duke). |
| team | character | The team's name as ESPN displays it ("Duke Blue Devils"). |
| coach_order | integer | Position in the article's list, from 1. |
| coach_name | character | The coach's name, as the article prints it. |
| title | character | `associate head coach` where the article marks one, otherwise `assistant coach`. |
| note | character | What the article says in brackets after the name, such as `5th season`; NA when nothing. |
| coach_article | character | Title of the coach's own Wikipedia article, when the name links to one; NA otherwise. |
| source_article | character | Title of the Wikipedia season article the row was read from. |
| source_url | character | Link to the exact revision of that article. |
| license | character | License of the row: CC BY-SA 4.0. |

## License and credit

The table comes from
[Wikipedia](https://en.wikipedia.org/wiki/Main_Page) and is shared under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), not
under hoopR's own license. Credit Wikipedia and SportsDataverse, and
share anything built from the table under the same license.

## See also

Other MBB coach loader functions:
[`load_mbb_head_coaches()`](https://hoopR.sportsdataverse.org/reference/load_mbb_head_coaches.md)

## Examples

``` r
# \donttest{
  try(load_mbb_assistant_coaches())
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 15,765 × 11
#>    season team_id team          coach_order coach_name title note  coach_article
#>     <int>   <int> <chr>               <int> <chr>      <chr> <chr> <chr>        
#>  1   2013       2 Auburn Tigers           1 Ryan Mill… asso… NA    Ryan Miller …
#>  2   2013       2 Auburn Tigers           2 Tony Madl… assi… NA    Tony Madlock 
#>  3   2013       2 Auburn Tigers           3 Randall D… assi… NA    NA           
#>  4   2013       2 Auburn Tigers           4 Milt Wagn… assi… NA    Milt Wagner  
#>  5   2013       5 UAB Blazers             1 Robert Eh… assi… NA    Robert Ehsan 
#>  6   2013       5 UAB Blazers             2 Richie Ri… assi… NA    Richie Riley 
#>  7   2013       5 UAB Blazers             3 Jeff Wulb… assi… NA    Jeff Wulbrun 
#>  8   2013       6 South Alabam…           1 Jeff Price assi… Inte… Jeff Price   
#>  9   2013       6 South Alabam…           2 Michael F… assi… NA    NA           
#> 10   2013       6 South Alabam…           3 Dominique… assi… NA    NA           
#> # ℹ 15,755 more rows
#> # ℹ 3 more variables: source_article <chr>, source_url <chr>, license <chr>
# }
```
