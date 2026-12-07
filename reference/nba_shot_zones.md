# **Fetch NBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**

**Fetch NBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**

**Fetch NBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**

## Usage

``` r
nba_shot_zones(game_id, ...)
```

## Arguments

- game_id:

  A length-1 character string - the ten-character NBA Stats game
  identifier (e.g. `"0022200001"` for the first game of the 2022-23
  regular season).

- ...:

  Reserved for future keyword arguments (currently ignored).

## Value

A `hoopR_data` tibble with one row per play-by-play event.

|  |  |  |
|----|----|----|
| col_name | types | description |
| event_type | character | Play event type code. `"1"` = MadeShot, `"2"` = MissedShot, `"3"` = FreeThrow, etc. |
| shot_value | integer | Point value of the shot attempt (2 or 3); 0 for non-FGA events. |
| x_legacy | numeric | Horizontal court coordinate (legacy units). Negative = left side of the court. |
| y_legacy | numeric | Vertical court coordinate (legacy units). Values near 0 = baseline. |
| shot_distance | numeric | Distance from the basket in feet. |
| shot_zone | character | Shot-zone classification. One of `"corner_3"`, `"above_the_break_3"`, `"restricted_area"`, `"in_the_paint_non_ra"`, `"mid_range"`. `NA` on non-field-goal rows. |

The table lists the shot columns; all other columns from the V3 PBP
schema
([`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md))
are also present. Returns a 0-row frame when the game cannot be fetched
(never-raise).

**Shot zone definitions (pbpstats-core aligned):**

- `"corner_3"` - three-point attempt with `abs(x_legacy) >= 220` and
  `y_legacy <= 87.5` (baseline corner area).

- `"above_the_break_3"` - all other three-point attempts.

- `"restricted_area"` - two-point attempt at the rim: under 4 ft by the
  whole-foot `shot_distance` where it reads 3 or under or 5 or over,
  else by the exact `x_legacy`/`y_legacy` distance; with no location, a
  dunk, layup, tip-in or finger roll `sub_type` (sportsdataverse-py's
  shared rim).

- `"in_the_paint_non_ra"` - two-point attempt 4-8 ft from the basket and
  within 80 legacy units of the paint center (`abs(x_legacy) <= 80`).

- `"mid_range"` - all remaining two-point attempts.

## Details

     df <- nba_shot_zones(game_id = "0022200001")
     print(table(df$shot_zone, useNA = "ifany"))

## See also

Other NBA Lineup Functions:
[`nba_boxscoretraditionalv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md),
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md),
[`nba_possession_lineups()`](https://hoopR.sportsdataverse.org/reference/nba_possession_lineups.md),
[`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md)

## Author

Saiem Gilani

## Examples

``` r
if (FALSE) { # interactive() && !nzchar(Sys.getenv("CI"))
# \donttest{
  try({
    df <- nba_shot_zones(game_id = "0022200001")
    print(df[!is.na(df$shot_zone), c("shot_distance", "shot_zone")])
  })
# }
}
```
