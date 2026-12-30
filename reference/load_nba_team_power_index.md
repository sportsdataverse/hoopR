# **Load NBA team power index**

Loads the `espn_nba_team_power_index` release: ESPN's Basketball Power
Index (BPI), one row per team and read date, with the rating and its
offensive and defensive parts, the projected record, playoff, conference
and title chances, and draft-slot projections. `team_id` is the ESPN
team id, the one
[`load_nba_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
and
[`load_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
use.

Seasons through 2026 were read once. From 2027 the file gains a row per
team each day (`as_of_date`), so keep the latest `as_of_date` for one
row per team. `last_updated` is when ESPN computed the table. ESPN
computed 2017 to 2020 together in October 2020, and those ratings follow
regular-season results much more closely than later ones do, so don't
read the two groups as one series.

The files are Parquet, so this function needs the `arrow` package.

## Usage

``` r
load_nba_team_power_index(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_nba_team_power_index` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_team_power_index>,
published by <https://github.com/sportsdataverse/cfbfastR-cfb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2017 (2016-17) and has no 2021, which
  ESPN lists for three teams only. Pass `seasons = TRUE` for every
  published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per team per read date. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| as_of_date | Date | UTC date the table was read from ESPN. The current season has one read a day; a season finished before daily reads began has one. Use `last_updated` for the age of the ratings. |
| league | character | League of the table, always `nba` here. |
| season | integer | Season, named by the year it ends (2024 is 2023-24). |
| last_updated | POSIXct | UTC time ESPN stamps on the table. It can predate the rest of the row: NBA 2022 says December 2022 beside a full-season record. |
| team_id | integer | ESPN team identifier, the same id as the league's ESPN schedule and roster loaders. |
| team_uid | character | ESPN composite unique identifier for the team, combining the sport, league and team ids. |
| team_abbreviation | character | ESPN's team abbreviation. |
| team_display_name | character | Full team name including location. |
| team_short_display_name | character | Shortened team name ESPN uses where space is tight. |
| team_nickname | character | Always `NA`: ESPN sends no nickname for NBA teams in this table. |
| bpi | numeric | Basketball Power Index: expected point margin against an average opponent on a neutral court. |
| bpirank | numeric | Rank by `bpi` among the 30 teams, 1 the strongest. `NA` for 2017 to 2020, when ESPN's number is not a rank. |
| bpioffense | numeric | Offensive part of `bpi`, in points; the two parts add up to `bpi`. |
| bpidefense | numeric | Defensive part of `bpi`, in points, where a higher value is a better defense. |
| playoffbpi | numeric | Average BPI over the playoffs, counting past, scheduled and possible later playoff games. `NA` before 2022. |
| offtalent | numeric | Player-based part of offensive BPI, from ESPN's RPM. Filled for 2022 only. |
| deftalent | numeric | Player-based part of defensive BPI, from ESPN's RPM. Filled for 2022 only. |
| numwins | numeric | Wins in the team's record, playoffs included from 2022 on. |
| numlosses | numeric | Losses in the team's record, playoffs included from 2022 on. |
| projectedw | numeric | Projected overall wins: results to date plus BPI projections of the games left. |
| projectedl | numeric | Projected overall losses: results to date plus BPI projections of the games left. |
| probwindiv | numeric | Chance to win the division, as a percentage. |
| probmakeplayoffs | numeric | Chance to make the playoffs, as a percentage. |
| top6seed | numeric | Chance of a top 6 playoff seed, as a percentage. `NA` before 2022. |
| playinchance | numeric | Chance of being in a Play-In game, as a percentage. `NA` before 2022. |
| playoffseed | numeric | Projected playoff seed. `NA` before 2022. |
| projdraftslot | numeric | Projected draft slot of the team's own pick. |
| probno1draftpick | numeric | Chance of the first overall draft pick after all pick trades and swaps, as a percentage. |
| playoffbpi_playoffs | numeric | `playoffbpi` as ESPN repeats it in its playoffs block. |
| playoffoff | numeric | Offensive part of the playoff BPI, in points. `NA` before 2022. |
| playoffdef | numeric | Defensive part of the playoff BPI, in points, where a higher value is a better defense. `NA` before 2022. |
| probmakeplayoffs_playoffs | numeric | `probmakeplayoffs` as ESPN repeats it in its playoffs block. |
| probmakeconfsemi | numeric | Chance to reach the conference semifinals, as a percentage. |
| probmakeconfchamp | numeric | Chance to reach the conference finals, as a percentage. |
| probmaketitlegame | numeric | Chance to reach the NBA Finals, as a percentage. |
| probwintitle | numeric | Chance to win the NBA Finals, as a percentage. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Examples

``` r
# \donttest{
  try(load_nba_team_power_index(seasons = most_recent_nba_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 270 × 36
#>    as_of_date league season last_updated        team_id team_uid      
#>    <date>     <chr>   <int> <dttm>                <int> <chr>         
#>  1 2026-12-22 nba      2027 2026-12-22 02:57:00       1 s:40~l:46~t:1 
#>  2 2026-12-22 nba      2027 2026-12-22 02:57:00       2 s:40~l:46~t:2 
#>  3 2026-12-22 nba      2027 2026-12-22 02:57:00       3 s:40~l:46~t:3 
#>  4 2026-12-22 nba      2027 2026-12-22 02:57:00       4 s:40~l:46~t:4 
#>  5 2026-12-22 nba      2027 2026-12-22 02:57:00       5 s:40~l:46~t:5 
#>  6 2026-12-22 nba      2027 2026-12-22 02:57:00       6 s:40~l:46~t:6 
#>  7 2026-12-22 nba      2027 2026-12-22 02:57:00       7 s:40~l:46~t:7 
#>  8 2026-12-22 nba      2027 2026-12-22 02:57:00       8 s:40~l:46~t:8 
#>  9 2026-12-22 nba      2027 2026-12-22 02:57:00       9 s:40~l:46~t:9 
#> 10 2026-12-22 nba      2027 2026-12-22 02:57:00      10 s:40~l:46~t:10
#> # ℹ 260 more rows
#> # ℹ 30 more variables: team_abbreviation <chr>, team_display_name <chr>,
#> #   team_short_display_name <chr>, team_nickname <chr>, bpi <dbl>,
#> #   bpirank <dbl>, bpioffense <dbl>, bpidefense <dbl>, playoffbpi <dbl>,
#> #   offtalent <dbl>, deftalent <dbl>, numwins <dbl>, numlosses <dbl>,
#> #   projectedw <dbl>, projectedl <dbl>, probwindiv <dbl>,
#> #   probmakeplayoffs <dbl>, top6seed <dbl>, playinchance <dbl>, …
# }
```
