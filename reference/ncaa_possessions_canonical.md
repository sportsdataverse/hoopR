# **Add the NBA possessions release's columns to NCAA men's possessions**

The NBA release
([`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md))
carries each possession's offense and defense, its order range and
clock, its box and Boolean flags; the NCAA one
([`load_ncaa_mbb_possessions()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md))
has the possession team by name, 0/1 flags and no box. This gives the
NCAA rows the NBA names, from the possessions release and its
play-by-play. It is the R port of `sportsdataverse-py`'s
`ncaa_possessions_canonical()`, and gives the same values on the same
rows.

- The ids as ESPN team ids (`NA` for a non-Division I team, which has
  none) and the players by role.

- From the play-by-play: the order range and clock, each side's score
  before the possession, and the offense's box. `points` is the
  offense's own (`2 * fg2m + 3 * fg3m + ftm`); the release's `pts` also
  counts the few defense points its play-by-play files under the
  possession.

- `is_second_chance` is `oreb > 0`. A team rebound the shooting team
  takes after its own missed shot is logged `Deadball Rebound`; it
  counts, except at the period's buzzer or after a free throw. The
  defense's after the offense's missed field goal counts in `dreb`, and
  so does a defensive rebound filed under the rebounder's next
  possession, in the possession before (when that is the other team's,
  just before in the same period, with a miss and no defensive rebound
  of its own). An offensive rebound filed under the other team's next
  possession counts in `oreb` of the possession before, under the same
  conditions, when the last live miss (not a free throw with another to
  come) was the rebounder's and that possession has a live miss left to
  rebound; when the next possession has no shot, free throw or turnover
  of its own (a foul or substitution does not count) and the one after
  it is the rebounder's (same period, numbered next), it counts in that
  one, where the second chance is played. With no free-throw numbers
  (before 2016) every miss is live.

- `duration_seconds` and `seconds_to_first_shot` count from the change
  of possession; `start_seconds_remaining` is the first play-by-play
  row's clock, which can be later.

## Usage

``` r
ncaa_possessions_canonical(possessions, pbp)
```

## Arguments

- possessions:

  A data frame of
  [`load_ncaa_mbb_possessions()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  rows.

- pbp:

  A data frame of
  [`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  rows of the same contests and build, whole contests in the release's
  row order.

## Value

A data frame.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | The contest id (`contest_id`), under the NBA name. |
| possession_number | integer | The possession's number in the contest (`poss_num`), under the NBA name. |
| number_in_period | integer | The possession's place in its period, 1 for the first. |
| home_team_id | integer | The home team's ESPN id, integer; `NA` for a non-Division I team, which has none. |
| away_team_id | integer | The away team's ESPN id, integer; `NA` for a non-Division I team, which has none. |
| offense_team_id | integer | The ESPN id of the team with the ball (`poss_team`), integer; `NA` for a non-Division I team. |
| defense_team_id | integer | The ESPN id of the team without the ball, integer; `NA` for a non-Division I team. |
| is_home_offense | logical | `TRUE` when the home team has the ball (`poss_team` is `home`). |
| off_player_1_id | character | The offense's on-floor player 1 of 5, a stats.ncaa.org player id (character, as in `{home,away}_1_player_id`); `NA` where the release has none. |
| off_player_2_id | character | The offense's on-floor player 2 of 5, a stats.ncaa.org player id (character, as in `{home,away}_2_player_id`); `NA` where the release has none. |
| off_player_3_id | character | The offense's on-floor player 3 of 5, a stats.ncaa.org player id (character, as in `{home,away}_3_player_id`); `NA` where the release has none. |
| off_player_4_id | character | The offense's on-floor player 4 of 5, a stats.ncaa.org player id (character, as in `{home,away}_4_player_id`); `NA` where the release has none. |
| off_player_5_id | character | The offense's on-floor player 5 of 5, a stats.ncaa.org player id (character, as in `{home,away}_5_player_id`); `NA` where the release has none. |
| def_player_1_id | character | The defense's on-floor player 1 of 5, a stats.ncaa.org player id (character, as in `{home,away}_1_player_id`); `NA` where the release has none. |
| def_player_2_id | character | The defense's on-floor player 2 of 5, a stats.ncaa.org player id (character, as in `{home,away}_2_player_id`); `NA` where the release has none. |
| def_player_3_id | character | The defense's on-floor player 3 of 5, a stats.ncaa.org player id (character, as in `{home,away}_3_player_id`); `NA` where the release has none. |
| def_player_4_id | character | The defense's on-floor player 4 of 5, a stats.ncaa.org player id (character, as in `{home,away}_4_player_id`); `NA` where the release has none. |
| def_player_5_id | character | The defense's on-floor player 5 of 5, a stats.ncaa.org player id (character, as in `{home,away}_5_player_id`); `NA` where the release has none. |
| start_order_index | integer | `order_index` (`ncaa_pbp_canonical`) of the possession's first play-by-play row. |
| end_order_index | integer | `order_index` (`ncaa_pbp_canonical`) of the possession's last play-by-play row. |
| start_seconds_remaining | numeric | Seconds left in the period at the possession's first play-by-play row (which can come after the change of possession: use `duration_seconds` for the length). |
| end_seconds_remaining | numeric | Seconds left in the period at the possession's last play-by-play row. |
| duration_seconds | numeric | The possession's length in seconds from the change of possession (the release's `last_event_time`), double. |
| seconds_to_first_shot | numeric | Seconds from the possession's start to its first field-goal attempt (`first_shot_time`), double; `NA` with no field-goal attempt. |
| start_score_off | integer | The offense's score before the possession's first row. |
| start_score_def | integer | The defense's score before the possession's first row. |
| points | integer | The offense's own points in the possession: `2 * fg2m + 3 * fg3m + ftm`. The release's `pts` also counts the few defense points its play-by-play files under the possession. |
| fg2a | integer | The offense's two-point attempts in the possession. |
| fg2m | integer | The offense's made two-pointers in the possession. |
| fg3a | integer | The offense's three-point attempts in the possession. |
| fg3m | integer | The offense's made three-pointers in the possession. |
| fta | integer | The offense's free-throw attempts in the possession. |
| ftm | integer | The offense's made free throws in the possession. |
| oreb | integer | The offense's offensive rebounds in the possession. A team rebound the shooting team takes after its own missed shot (logged Deadball Rebound) counts, looking past a block, foul, steal, substitution or timeout in between; not one at the period's buzzer or after a free throw. An Offensive Rebound row (not a Deadball Rebound) filed under the other team's next possession in the same period counts in the rebounder's possession just before it, when that one has a miss and no defensive rebound of its own and the last live miss (not a free throw with another to come; with no free-throw numbers, as before 2016, every miss is live) was the rebounder's, at most one per live miss it has left unrebounded; when the next possession has no shot, free throw or turnover of its own (a foul or substitution there does not count) and the one after it is the rebounder's (same period, numbered next), it counts in that one instead. |
| dreb | integer | The defense's defensive rebounds in the possession, with its team rebounds (`Deadball Rebound`) after the offense's missed field goal, as the offense's own count in `oreb`; a defensive rebound the play-by-play files under the rebounder's own next possession counts here when this possession is the other team's, just before it in the same period, with a miss and no defensive rebound of its own. |
| tov | integer | The offense's turnovers in the possession. |
| is_second_chance | logical | `TRUE` when the possession has an offensive rebound (`oreb > 0`), so a filed-next Offensive Rebound row flags the possession its `oreb` goes to under the conditions there: the rebounder's possession after a next possession with no shot, free throw or turnover of its own, where the second chance is played. The NBA possessions release's own flag also requires the rebound to extend the possession. |
| is_transition | logical | The release's transition flag as a logical: the possession's first event comes within 10 seconds of the previous one, after a possession that ended on a terminal event (8 seconds and a field-goal attempt for the NBA). |
| is_garbage_time | logical | The release's garbage-time flag as a logical. |
| is_assisted | logical | `TRUE` when an assisted shot falls in the possession (the release counts them, 0 to 2). |

The input's own columns come first, unchanged (the 0/1 flags move to the
end as logicals); the table lists the columns appended after them.

## See also

Other canonical play-by-play functions:
[`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md),
[`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md),
[`nba_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_possessions_canonical.md),
[`ncaa_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_canonical.md),
[`ncaa_pbp_shot_locations()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_shot_locations.md)

## Examples

``` r
# Downloads a season of possessions and of play-by-play.
poss <- load_ncaa_mbb_possessions(2026)
pbp <- load_ncaa_mbb_pbp(2026)
game <- poss$contest_id[1]
poss <- ncaa_possessions_canonical(poss[poss$contest_id == game, ], pbp[pbp$contest_id == game, ])
mean(poss$points)
#> [1] 1.218045
```
