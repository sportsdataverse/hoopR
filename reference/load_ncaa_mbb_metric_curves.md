# **Load men's college basketball field-goal percentage by shot distance**

Loads the `ncaa_mbb_metric_curves` release: field-goal percentage by
shot distance for the league, every team and every player of a season,
computed from
[`load_ncaa_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
(the stats.ncaa.org shot charts). One row per entity per distance bucket
(`x_lo` inclusive, `x_hi` exclusive, in feet); an empty bucket has no
row. A team row's `entity_id` and a player row's `team_id` are ESPN team
ids. A player row's `entity_id` is the stats.ncaa.org player id, which
is new every season: `ncaa_player_id` in
[`load_mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
maps it to ESPN. `down` and `epa_per_att` are always `NA` (the football
columns of the cross-league contract).

## Usage

``` r
load_ncaa_mbb_metric_curves(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `ncaa_mbb_metric_curves` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_metric_curves>,
published by <https://github.com/sportsdataverse/hoopR-mbb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2019 (2018-19). Pass `seasons = TRUE` for
  every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per entity per distance bucket.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season of the shot charts, as the year it ends in (2026 = 2025-26). |
| entity_type | character | Which aggregate the row is: "league", "team" or "player". |
| entity_id | integer | ESPN team id on a team row, the stats.ncaa.org player id on a player row (a new one every season); NA on the league row. |
| entity_name | character | NCAA team name on a team row, the shooter's name on a player row, NA on the league row. |
| team_id | integer | ESPN team id of the player's team; NA on league and team rows (a team row's id is entity_id). |
| id_source | character | Whose player ids entity_id holds: always "ncaa" (stats.ncaa.org). |
| metric | character | Always "fg_pct_by_shot_distance". |
| down | integer | NA on every row; only the football curves of the shared contract use it. |
| x_lo | numeric | Lower edge of the shot-distance bucket in feet, inclusive. |
| x_hi | numeric | Upper edge of the shot-distance bucket in feet, exclusive. |
| attempts | integer | Field-goal attempts in the bucket. An empty bucket has no row. |
| successes | integer | Made field goals in the bucket. |
| rate | numeric | Field-goal percentage in the bucket as a fraction, successes / attempts, with no smoothing. |
| epa_per_att | numeric | NA on every row; only the football curves of the shared contract use it. |

## See also

Other NCAA MBB loader functions:
[`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md),
[`load_ncaa_mbb_linescore()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_linescore.md),
[`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)

## Examples

``` r
# \donttest{
  try(load_ncaa_mbb_metric_curves(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 86,012 × 14
#>    season entity_type entity_id entity_name team_id id_source metric  down  x_lo
#>     <int> <chr>           <int> <chr>         <int> <chr>     <chr>  <int> <dbl>
#>  1   2027 league             NA NA               NA ncaa      fg_pc…    NA     0
#>  2   2027 league             NA NA               NA ncaa      fg_pc…    NA     1
#>  3   2027 league             NA NA               NA ncaa      fg_pc…    NA     2
#>  4   2027 league             NA NA               NA ncaa      fg_pc…    NA     3
#>  5   2027 league             NA NA               NA ncaa      fg_pc…    NA     4
#>  6   2027 league             NA NA               NA ncaa      fg_pc…    NA     5
#>  7   2027 league             NA NA               NA ncaa      fg_pc…    NA     6
#>  8   2027 league             NA NA               NA ncaa      fg_pc…    NA     7
#>  9   2027 league             NA NA               NA ncaa      fg_pc…    NA     8
#> 10   2027 league             NA NA               NA ncaa      fg_pc…    NA     9
#> # ℹ 86,002 more rows
#> # ℹ 5 more variables: x_hi <dbl>, attempts <int>, successes <int>, rate <dbl>,
#> #   epa_per_att <dbl>
# }
```
