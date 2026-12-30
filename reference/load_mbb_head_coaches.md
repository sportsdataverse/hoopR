# **Load men's college basketball head coaches**

Loads the `mbb_head_coaches` release: the head coach or coaches of every
men's Division I team, 2010 (2009-10) to 2026, with the games each one
coached. One row per coach and spell, so a team that changed coaches
during the season has a row for each. The release is one file with every
season; filter on `season`, the year the season ends (2026 = 2025-26).

`basis` says how the games were assigned. For the few team seasons that
two people shared or no source divides (`co_head`, `unresolved`), a row
is the coach's official season record: it has no dates, and the rows can
add up to more games than the team played.

## Usage

``` r
load_mbb_head_coaches(..., dbConnection = NULL, tablename = NULL)
```

## Source

The `mbb_head_coaches` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_head_coaches>,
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

A `hoopR_data` tibble with one row per coach, team and spell. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (2026 = 2025-26). |
| team_id | integer | The team's ESPN id, a whole number (150 is Duke). |
| team | character | The team's name as ESPN displays it ("Duke Blue Devils"). |
| coach_id | character | The coach's stats.ncaa.org person id, as text, or the coach's name when stats.ncaa.org has no page for them. |
| coach_name | character | The coach's name. |
| stint_order | integer | 1 for the season's first coach, 2 for the next, and so on. |
| is_interim | logical | TRUE where a source calls the coach an interim, FALSE for a coach who also had the job the season before or after, NA when not known. |
| basis | character | How the games were assigned: season_only (one coach all season), dated_change (a source dates the change), record_split (the coaches' own records fit the results), or co_head / unresolved (the row is the coach's official season record). |
| start_date | Date | Date of the coach's first game of the spell; NA for co_head and unresolved rows. |
| end_date | Date | Date of the coach's last game of the spell; NA for co_head and unresolved rows. |
| games | integer | Games the coach is credited with in the spell. |
| wins | integer | Wins in those games. |
| losses | integer | Losses in those games. |
| first_game_id | integer | ESPN id of the spell's first game; NA for co_head and unresolved rows. |
| last_game_id | integer | ESPN id of the spell's last game; NA for co_head and unresolved rows. |

## License and credit

The table is shared under [CC BY-SA
4.0](https://creativecommons.org/licenses/by-sa/4.0/), not under hoopR's
own license. Some change dates, interims and names come from
[Wikipedia](https://en.wikipedia.org/wiki/Main_Page), whose text has
that license. Credit Wikipedia and SportsDataverse, and share anything
built from the table under the same license.

## See also

Other MBB coach loader functions:
[`load_mbb_assistant_coaches()`](https://hoopR.sportsdataverse.org/reference/load_mbb_assistant_coaches.md)

## Examples

``` r
# \donttest{
  try(load_mbb_head_coaches())
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 6,121 × 15
#>    season team_id team          coach_id coach_name stint_order is_interim basis
#>     <int>   <int> <chr>         <chr>    <chr>            <int> <lgl>      <chr>
#>  1   2010       2 Auburn Tigers 1613     Jeff Lebo            1 NA         seas…
#>  2   2010       5 UAB Blazers   2665     Mike Davis           1 FALSE      seas…
#>  3   2010       6 South Alabam… 3288     Ronnie Ar…           1 FALSE      seas…
#>  4   2010       8 Arkansas Raz… 3997     John Pelp…           1 FALSE      seas…
#>  5   2010       9 Arizona Stat… 1429     Herb Send…           1 FALSE      seas…
#>  6   2010      12 Arizona Wild… 22376    Sean Mill…           1 FALSE      seas…
#>  7   2010      13 Cal Poly Mus… 13166    Joe Calle…           1 FALSE      seas…
#>  8   2010      16 Sacramento S… 33914    Brian Katz           1 FALSE      seas…
#>  9   2010      21 San Diego St… 3480     Steve Fis…           1 FALSE      seas…
#> 10   2010      23 San José Sta… 24607    George Ne…           1 FALSE      seas…
#> # ℹ 6,111 more rows
#> # ℹ 7 more variables: start_date <date>, end_date <date>, games <int>,
#> #   wins <int>, losses <int>, first_game_id <int>, last_game_id <int>
# }
```
