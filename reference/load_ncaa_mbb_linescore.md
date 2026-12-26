# **Load NCAA men's college basketball line scores, team stats and officials**

`load_ncaa_mbb_linescore()` loads the `ncaa_mbb_linescore` release: the
points each team scored in each period, from the stats.ncaa.org box
score of each men's college basketball game. `final`, `game_date`,
`venue` and `attendance` repeat on every row of a game, so take one row
per game and team before adding up `final`, and one per game before
adding up `attendance`. Seasons start at 2027 (2026-27), the first one
published, and hold only the games whose page has been captured.

`load_ncaa_mbb_team_stats()` loads the `ncaa_mbb_team_stats` release:
both teams' statistics for the whole game and by period, from the
stats.ncaa.org team stats page of each men's college basketball game.
Values are text, as printed. The period `total` is the whole game, so
filter `period` before adding up. Games parsed before December 26, 2026
carry the overtime label (`1stOT`) in `stat` and `total` in `period`:
drop rows whose `stat` ends in `OT` until the file is rebuilt. Seasons
start at 2027 (2026-27), the first one published, and hold only the
games whose page has been captured.

`load_ncaa_mbb_officials()` loads the `ncaa_mbb_officials` release: the
officials who worked each men's college basketball game, from its
stats.ncaa.org officials page.
[`load_mbb_officials()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
reads ESPN's list, which goes back further and has ESPN's own official
ids. Seasons start at 2027 (2026-27), the first one published, and hold
only the games whose page has been captured.

## Usage

``` r
load_ncaa_mbb_linescore(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_team_stats(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_officials(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `ncaa_mbb_linescore` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_linescore>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_team_stats` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_team_stats>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_officials` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_officials>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2027 = 2026-27).
  Published coverage starts at 2027. Pass `seasons = TRUE` for every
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

A `hoopR_data` tibble with one row per game, team and period. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| contest_id | character | stats.ncaa.org contest (game) id (e.g., 6607169). |
| team | character | Team name, as stats.ncaa.org writes it. |
| home_away | character | "home" or "away"; at a neutral site, the side the stats.ncaa.org page lists. |
| period | character | Period of play, as text: 1 and 2 are the halves, then 1OT, 2OT and so on. |
| points | integer | Points the team scored in the period; NA when the page leaves it blank. |
| final | integer | Team's final score, repeated on each of its rows. |
| game_date | character | Date and start time as the page prints them, as text ("MM/DD/YYYY HH:MM AM"). |
| venue | character | Arena and city, as the page prints them. |
| attendance | integer | Attendance as the page prints it; 0 where the page prints 0. |
| team_ncaa_team_id | character | stats.ncaa.org team id, new every season; NA for a team outside Division I. |
| team_espn_team_id | integer | ESPN team id; NA when the team has no match. |
| espn_game_id | integer | ESPN game id matched to the contest; NA when no ESPN game was matched. |
| season | integer | Season, as the year it ends in (2027 is 2026-27). |

A `hoopR_data` tibble with one row per game, statistic and period. When
both `dbConnection` and `tablename` are supplied, the rows are appended
to that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| contest_id | character | stats.ncaa.org contest (game) id (e.g., 6607169). |
| stat | character | Name of the statistic as the page prints it; two pages can name the same one differently ("Fouls" and "PF", "FB pts" and "Fastbreak Pts"). |
| period | character | Period the values cover: "total" for the whole game, "1st Half" and "2nd Half", then "1stOT", "2ndOT" and so on. |
| away_team | character | Away team's name. |
| away_value | character | Away team's value as printed, as text: a count, a percentage ("52.83") or minutes ("200:00"). |
| home_team | character | Home team's name. |
| home_value | character | Home team's value as printed, as text; see away_value. |
| away_team_ncaa_team_id | character | stats.ncaa.org team id of the away team, new every season; NA for a team outside Division I. |
| away_team_espn_team_id | integer | ESPN team id of the away team; NA when the team has no match. |
| home_team_ncaa_team_id | character | stats.ncaa.org team id of the home team, new every season; NA for a team outside Division I. |
| home_team_espn_team_id | integer | ESPN team id of the home team; NA when the team has no match. |
| espn_game_id | integer | ESPN game id matched to the contest; NA when no ESPN game was matched. |
| season | integer | Season, as the year it ends in (2027 is 2026-27). |

A `hoopR_data` tibble with one row per game and official. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| contest_id | character | stats.ncaa.org contest (game) id (e.g., 6607169). |
| role | character | The official's role in the crew; NA on every row of the first season, because the page gives none. |
| official | character | Official's name, as the page prints it. |
| espn_game_id | integer | ESPN game id matched to the contest; NA when no ESPN game was matched. |
| season | integer | Season, as the year it ends in (2027 is 2026-27). |

## See also

Other NCAA MBB loader functions:
[`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md),
[`load_ncaa_mbb_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_metric_curves.md),
[`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)

## Examples

``` r
# \donttest{
  try(load_ncaa_mbb_linescore(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 11,326 × 13
#>    contest_id team      home_away period points final game_date venue attendance
#>    <chr>      <chr>     <chr>     <chr>   <int> <int> <chr>     <chr>      <int>
#>  1 6607169    Omaha     away      1          45    84 12/05/20… Robe…        496
#>  2 6607169    Omaha     away      2          39    84 12/05/20… Robe…        496
#>  3 6607169    Lindenwo… home      1          34    71 12/05/20… Robe…        496
#>  4 6607169    Lindenwo… home      2          37    71 12/05/20… Robe…        496
#>  5 6607172    NIU       away      1          29    61 12/12/20… Robe…        604
#>  6 6607172    NIU       away      2          32    61 12/12/20… Robe…        604
#>  7 6607172    Lindenwo… home      1          31    67 12/12/20… Robe…        604
#>  8 6607172    Lindenwo… home      2          36    67 12/12/20… Robe…        604
#>  9 6607173    East-Wes… away      1          24    44 11/07/20… Robe…        714
#> 10 6607173    East-Wes… away      2          20    44 11/07/20… Robe…        714
#> # ℹ 11,316 more rows
#> # ℹ 4 more variables: team_ncaa_team_id <chr>, team_espn_team_id <int>,
#> #   espn_game_id <int>, season <int>
# }
# \donttest{
  try(load_ncaa_mbb_team_stats(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 230,637 × 13
#>    contest_id stat  period   away_team away_value home_team  home_value
#>    <chr>      <chr> <chr>    <chr>     <chr>      <chr>      <chr>     
#>  1 6607169    MP    total    Omaha     200:00     Lindenwood 200:00    
#>  2 6607169    MP    1st Half Omaha     100:00     Lindenwood 100:00    
#>  3 6607169    MP    2nd Half Omaha     100:00     Lindenwood 100:00    
#>  4 6607169    FGM   total    Omaha     28         Lindenwood 25        
#>  5 6607169    FGM   1st Half Omaha     15         Lindenwood 12        
#>  6 6607169    FGM   2nd Half Omaha     13         Lindenwood 13        
#>  7 6607169    FGA   total    Omaha     53         Lindenwood 66        
#>  8 6607169    FGA   1st Half Omaha     30         Lindenwood 31        
#>  9 6607169    FGA   2nd Half Omaha     23         Lindenwood 35        
#> 10 6607169    FG%   total    Omaha     52.83      Lindenwood 37.88     
#> # ℹ 230,627 more rows
#> # ℹ 6 more variables: away_team_ncaa_team_id <chr>,
#> #   away_team_espn_team_id <int>, home_team_ncaa_team_id <chr>,
#> #   home_team_espn_team_id <int>, espn_game_id <int>, season <int>
# }
# \donttest{
  try(load_ncaa_mbb_officials(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 8,128 × 5
#>    contest_id role  official         espn_game_id season
#>    <chr>      <chr> <chr>                   <int>  <int>
#>  1 6607169    NA    Nate Gamet          401929041   2027
#>  2 6607169    NA    Eric Lowe           401929041   2027
#>  3 6607169    NA    Bryan Washer        401929041   2027
#>  4 6607172    NA    Bob  Franklin       401920918   2027
#>  5 6607172    NA    Sean West           401920918   2027
#>  6 6607172    NA    Ron Gengenbacher    401920918   2027
#>  7 6607173    NA    Chance Wallesen     401929039   2027
#>  8 6607173    NA    Bob Franklin        401929039   2027
#>  9 6607173    NA    Shane Staggs        401929039   2027
#> 10 6607175    NA    John Hendricks      401929043   2027
#> # ℹ 8,118 more rows
# }
```
