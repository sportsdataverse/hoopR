# **Load NBA G League possessions**

Loads the `nbagl_stats_possessions` release: one row per possession of
every finished NBA G League game, with the ten players on the floor, the
shots, rebounds and turnovers in it, and how it started. Since 2019-20
most trips to the line are one free throw worth one, two or three
points: `fta` and `ftm` count that shot once, so take the points from
`points`.

## Usage

``` r
load_nbagl_stats_possessions(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nbagl_stats_possessions` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_possessions>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season; the `season` column holds the END year, 2025).
  Published coverage starts at 2009 (2009-10). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per possession. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | NBA Stats game id, ten characters starting with 20 (the G League). |
| period | integer | Period of the game (1 to 4; 5 and up are overtimes). |
| possession_number | integer | Number of the possession within the game. |
| offense_team_id | integer | NBA Stats team id of the team with the ball. |
| defense_team_id | integer | NBA Stats team id of the defending team for the possession. |
| start_order_index | integer | order_index of the play-by-play event that starts the possession. |
| end_order_index | integer | order_index of the play-by-play event that ends the possession. |
| start_seconds_remaining | numeric | Seconds remaining in the period when the possession started. |
| end_seconds_remaining | numeric | Seconds remaining in the period when the possession ended. |
| points | integer | Points the offense scored in the possession (its score step), plus any score it made while on defense since its previous possession (a technical free throw, say), credited here with its shots. |
| is_second_chance | logical | Whether the row is a second-chance continuation following an offensive rebound. |
| number_in_period | integer | Sequential possession number for the offense within the period. |
| possession_start_type | character | How the possession began (e.g. off a made shot, defensive rebound, turnover, or period start). |
| count_as_possession | logical | Whether the row counts as a true possession for per-possession rate stats. |
| fg2a | integer | Two-point field goal attempts during the possession. |
| fg2m | integer | Two-point field goals made during the possession. |
| fg3a | integer | Three-point field goal attempts during the possession. |
| fg3m | integer | Three-point field goals made during the possession. |
| fta | integer | Free throws taken during the possession. One worth two or three points counts once, so don't read points from it. |
| ftm | integer | Free throws made during the possession. One worth two or three points counts once, so don't read points from it. |
| oreb | integer | Offensive rebounds during the possession. |
| dreb | integer | Defensive rebounds during the possession. |
| tov | integer | Turnovers during the possession. |
| off_player_1 | integer | NBA Stats player id of offensive on-court player 1 of 5 for the possession. |
| off_player_2 | integer | NBA Stats player id of offensive on-court player 2 of 5 for the possession. |
| off_player_3 | integer | NBA Stats player id of offensive on-court player 3 of 5 for the possession. |
| off_player_4 | integer | NBA Stats player id of offensive on-court player 4 of 5 for the possession. |
| off_player_5 | integer | NBA Stats player id of offensive on-court player 5 of 5 for the possession. |
| def_player_1 | integer | NBA Stats player id of defensive on-court player 1 of 5 for the possession. |
| def_player_2 | integer | NBA Stats player id of defensive on-court player 2 of 5 for the possession. |
| def_player_3 | integer | NBA Stats player id of defensive on-court player 3 of 5 for the possession. |
| def_player_4 | integer | NBA Stats player id of defensive on-court player 4 of 5 for the possession. |
| def_player_5 | integer | NBA Stats player id of defensive on-court player 5 of 5 for the possession. |
| lineup_source | character | Where the ten players come from: rotation (the league's rotation file) or pbp (starters and substitutions, for a game without a usable rotation file). |
| season | integer | Season END year: 2026 is the 2025-26 season. |
| seconds_to_first_shot | numeric | Seconds from the change of possession (change_clock) to the possession's first field-goal attempt; NA when it has none. |
| is_transition | logical | TRUE when the possession starts off a made shot, a missed shot or a live-ball turnover, is not its period's first, and gets its first field-goal attempt within 8 seconds. |
| is_garbage_time | logical | TRUE from the possession where the game goes out of reach to its end: a lead of 25 or more with 10:00 or less left in regulation, 20 with 5:00, or 15 with 2:00 or in overtime, and at most 3 of the 10 starters on the floor. |
| change_clock | numeric | Seconds left in the period at the change of possession (the previous possession's last event; a period's first possession uses its own first event), the moment seconds_to_first_shot counts from. Set on every possession. |
| first_shot_clock | numeric | Seconds left in the period at the possession's first field-goal attempt (change_clock minus seconds_to_first_shot); NA when it has no field-goal attempt. |
| two_for_one | character | The 2-for-1 choice, NA outside the window, a change_clock above 33 and up to 46 seconds. went when the first shot leaves at least 27 seconds, held when not and the possession ends with 24 or fewer left (the opponent can hold for the last shot), other otherwise (an early turnover or foul trip, or an end between 24 and 27). |
| extra_possession | logical | In the two_for_one window, whether the offense has the ball again after the defense has had it, in the same period, on a possession whose change clock is above 0 (a last-second heave counts; keeping the ball does not); NA outside it. |
| sequence_points | integer | In the two_for_one window, the offense's points on this possession and its later ones in the period; NA outside it. |
| sequence_points_allowed | integer | In the two_for_one window, the defense's points on its possessions after this one in the period; NA outside it. |
| sequence_net | integer | sequence_points minus sequence_points_allowed; NA outside the window. |
| margin_at_change | integer | The offense's score minus the defense's at the change of possession, from the play-by-play running score. Set on every possession, except NA for a game whose home side the score cannot tell. |

## See also

The Python twin `sportsdataverse.nbagl.load_nbagl_stats_possessions()`.

Other NBA G League loader functions:
[`load_nbagl_stats_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_lineups.md),
[`load_nbagl_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_pbp.md),
[`load_nbagl_stats_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_schedule.md)

## Examples

``` r
# \donttest{
  try(load_nbagl_stats_possessions(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 56,586 × 46
#>    game_id    period possession_number offense_team_id defense_team_id
#>    <chr>       <int>             <int>           <int>           <int>
#>  1 2022600001      1                 1      1612709923      1612709904
#>  2 2022600001      1                 2      1612709904      1612709923
#>  3 2022600001      1                 3      1612709923      1612709904
#>  4 2022600001      1                 4      1612709904      1612709923
#>  5 2022600001      1                 5      1612709923      1612709904
#>  6 2022600001      1                 6      1612709904      1612709923
#>  7 2022600001      1                 7      1612709923      1612709904
#>  8 2022600001      1                 8      1612709904      1612709923
#>  9 2022600001      1                 9      1612709923      1612709904
#> 10 2022600001      1                10      1612709904      1612709923
#> # ℹ 56,576 more rows
#> # ℹ 41 more variables: start_order_index <int>, end_order_index <int>,
#> #   start_seconds_remaining <dbl>, end_seconds_remaining <dbl>, points <int>,
#> #   is_second_chance <lgl>, number_in_period <int>,
#> #   possession_start_type <chr>, count_as_possession <lgl>, fg2a <int>,
#> #   fg2m <int>, fg3a <int>, fg3m <int>, fta <int>, ftm <int>, oreb <int>,
#> #   dreb <int>, tov <int>, off_player_1 <int>, off_player_2 <int>, …
# }
```
