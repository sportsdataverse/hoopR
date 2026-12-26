# **Get ESPN Women's College Basketball Injuries**

**Get ESPN Women's College Basketball Injuries**

**Get ESPN Women's College Basketball Injuries**

**Get ESPN NBA Injuries**

**Get ESPN NBA Injuries**

## Usage

``` r
espn_mbb_injuries(season = most_recent_mbb_season(), ...)

espn_nba_injuries(season = most_recent_nba_season(), ...)
```

## Arguments

- season:

  Numeric or character season year (e.g. `2025`). ESPN serves today's
  report whatever season is asked for, so the `season` column is that
  report's own season; this value is used only if ESPN names none.
  Defaults to
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md).

- ...:

  Currently unused; reserved for future argument threading.

## Value

A named list of `hoopR_data` tibbles: `Injuries`.

**Injuries**

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | character | Unique team identifier. |
| athlete_id | character | Unique athlete identifier (ESPN). |
| athlete_name | character | Athlete display name (ESPN). |
| position | character | Listed roster position (G, F, C, etc.). |
| status | character | Status label. |
| date | character | Date in YYYY-MM-DD format. |
| type | character | Record type / category. |
| side | character | Side of the body, such as Left or Right. |
| returns_at | character | Date ESPN expects the player back, as "YYYY-MM-DD". |
| short_comment | character | One-sentence note on the injury. |
| long_comment | character | Long-form play / event comment. |
| season | integer | Season identifier (4-digit year or 'YYYY-YY' string). |

ESPN's MBB injury data is typically sparse. An empty tibble (zero rows)
when no injuries are reported.

A named list of `hoopR_data` tibbles: `Injuries`.

**Injuries**

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | character | Unique team identifier. |
| athlete_id | character | Unique athlete identifier (ESPN). |
| athlete_name | character | Athlete display name (ESPN). |
| position | character | Listed roster position (G, F, C, etc.). |
| status | character | Status label. |
| date | character | Date in YYYY-MM-DD format. |
| type | character | Record type / category. |
| side | character | Side of the body, such as Left or Right. |
| returns_at | character | Date ESPN expects the player back, as "YYYY-MM-DD". |
| short_comment | character | One-sentence note on the injury. |
| long_comment | character | Long-form play / event comment. |
| season | integer | Season identifier (4-digit year or 'YYYY-YY' string). |

An empty tibble (zero rows) when no injuries are reported.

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
  espn_mbb_injuries()
# }
# \donttest{
  espn_nba_injuries()
#> ── ESPN NBA Injury Information from ESPN.com ──────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 00:26:48 UTC
#> # A tibble: 111 × 12
#>    team_id athlete_id athlete_name  position status date  type  side  returns_at
#>    <chr>   <chr>      <chr>         <chr>    <chr>  <chr> <chr> <chr> <chr>     
#>  1 1       4397183    Aaron Wiggins G        Out    2026… Achi… Left  2027-01-10
#>  2 1       4712863    Mouhamed Gue… F        Out    2026… Foot  Left  2027-01-07
#>  3 1       2490149    CJ McCollum   G        Out    2026… Calf  Left  2026-12-29
#>  4 1       4701230    Jalen Johnson F        Out    2026… Ankle Left  2026-12-29
#>  5 1       4873201    Asa Newell    F        Out    2026… Toe   Left  2027-03-17
#>  6 1       5105571    Henri Veesaar C        Out    2026… Knee  Right 2027-07-01
#>  7 2       4702745    Amari Willia… F        Out    2026… Teeth NA    2026-12-28
#>  8 17      5279130    Nolan Traore  G        Out    2026… Hams… Right 2027-01-27
#>  9 30      4395651    Coby White    G        Out    2026… Groin Left  2026-12-27
#> 10 30      4433249    Moussa Diaba… F        Out    2026… Conc… NA    2026-12-27
#> # ℹ 101 more rows
#> # ℹ 3 more variables: short_comment <chr>, long_comment <chr>, season <int>
# }
```
