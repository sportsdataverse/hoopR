# **Add the NCAA possessions view's remaining columns to NBA Stats possessions**

The NBA and WNBA possessions releases
([`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md))
already carry most of the canonical possession columns: the offense and
defense ids, the order range and clock, the offense's box,
`is_second_chance` and `number_in_period`.
[`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)
gives the NCAA release the same names, and this adds the rest, so one
consumer reads every league under one set of names. It is the R port of
`sportsdataverse-py`'s `nba_possessions_canonical()`, and gives the same
values on the same rows.

- `home_team_id` / `away_team_id` and `is_home_offense`.

- `start_score_off` / `start_score_def`: each side's score before the
  possession's first row (the release's running score, carried forward
  by
  [`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md)).

- `duration_seconds`: the clock from the change of possession (the
  previous possession's end, or the period's start for its first) to its
  end, as the NCAA's `last_event_time`. `start_seconds_remaining` is the
  first row's clock, which can come later.

- `is_assisted`: a basket by the offense with an assister.

- `first_shot_type`: the offense's first field-goal attempt, in the
  classes the current NCAA release gives its own `first_shot_type`
  (`Three Point Jumper`, `Two Point Jumper`, `Layup`, `Dunk`, `Hook`; an
  alley-oop is a `Dunk`, a tip-in a `Layup`; a `Heave`, as in the
  release's `fg3a`, and a jumper without a `shot_value` are not counted,
  so the next attempt is the first); `NA` when the offense has no
  counted attempt.

- When the possessions carry the release's `off_player_n` /
  `def_player_n` slots, the same ids as `off_player_n_id` /
  `def_player_n_id`.

The WNBA release has no `seconds_to_first_shot`, `is_transition` or
`is_garbage_time`; they come as `NA`. The player ids are integers here
and characters in the NCAA view, so convert them before binding leagues.
`is_second_chance` is the release's own flag, which also needs the
offensive rebound to extend the possession: it is `FALSE` on a few
possessions with `oreb > 0`, where the NCAA view's `oreb > 0` is `TRUE`.

## Usage

``` r
nba_possessions_canonical(possessions, pbp)
```

## Arguments

- possessions:

  A data frame of
  [`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  rows.

- pbp:

  A data frame of
  [`load_nba_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  rows of the same games and build, every row of each game: the order
  range joins the two, as in
  [`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md).

## Value

A data frame.

|  |  |  |
|----|----|----|
| col_name | types | description |
| seconds_to_first_shot | numeric | Seconds from the change of possession (the previous possession's end, or the period's start) to the first field-goal attempt, double; `NA` with none. The WNBA release has no such column: `NA`. |
| is_transition | logical | The possessions release's transition flag: the possession starts off a made shot, a missed shot or a live-ball turnover, is not its period's first, and gets its first field-goal attempt within 8 seconds. |
| is_garbage_time | logical | The possessions release's garbage-time flag (margin-by-time bands, sticky to the game's end). |
| home_team_id | integer | The home team's stats id, integer (from the play-by-play's `location`, as in `nba_pbp_canonical`). |
| away_team_id | integer | The away team's stats id, integer. |
| is_home_offense | logical | `TRUE` when the home team has the ball (`offense_team_id` is `home_team_id`). |
| start_score_off | integer | The offense's score before the possession's first row (the release's running score, carried forward). |
| start_score_def | integer | The defense's score before the possession's first row. |
| duration_seconds | numeric | Seconds from the change of possession (the previous possession's end, or the period's start for its first) to the possession's end, double, as the NCAA's `last_event_time`. |
| is_assisted | logical | `TRUE` when the offense makes a basket with an assister (`(X n AST)` in the description) in the possession. |
| first_shot_type | character | The offense's first field-goal attempt of the possession, in the classes the current (2025+) NCAA release gives `first_shot_type`: `Three Point Jumper`, `Two Point Jumper`, `Layup`, `Dunk` or `Hook` (from `sub_type`; every alley-oop and tip dunk is a `Dunk`, a tip-in a `Layup`; a `Heave`, the team attempt from 2025-26, is not counted, as in the release's `fg3a`, nor an attempt with no class, a jumper without a `shot_value`, 7 in all NBA seasons: the next attempt is then the first); NA when the offense has no counted attempt. |
| off_player_1_id | integer | The offense's on-floor player 1 of 5 (`off_player_1`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| off_player_2_id | integer | The offense's on-floor player 2 of 5 (`off_player_2`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| off_player_3_id | integer | The offense's on-floor player 3 of 5 (`off_player_3`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| off_player_4_id | integer | The offense's on-floor player 4 of 5 (`off_player_4`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| off_player_5_id | integer | The offense's on-floor player 5 of 5 (`off_player_5`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| def_player_1_id | integer | The defense's on-floor player 1 of 5 (`def_player_1`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| def_player_2_id | integer | The defense's on-floor player 2 of 5 (`def_player_2`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| def_player_3_id | integer | The defense's on-floor player 3 of 5 (`def_player_3`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| def_player_4_id | integer | The defense's on-floor player 4 of 5 (`def_player_4`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |
| def_player_5_id | integer | The defense's on-floor player 5 of 5 (`def_player_5`) under the NCAA canonical name, integer. Only when the possessions carry the release's `off_player_n` / `def_player_n` slots. |

The input's own columns come first, in its row order; the table lists
the columns appended after them (a column of the same name is replaced).
A possession whose range holds no play-by-play row has `NA` scores,
`is_assisted` and `first_shot_type`; one whose side neither team id
decides has `NA` `is_home_offense` and scores.

## See also

Other canonical play-by-play functions:
[`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md),
[`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md),
[`ncaa_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_canonical.md),
[`ncaa_pbp_shot_locations()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_shot_locations.md),
[`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)

## Examples

``` r
# Downloads a season of possessions and of play-by-play.
poss <- load_nba_stats_possessions(2025)
pbp <- load_nba_stats_pbp(2025)
game <- poss$game_id[1]
poss <- nba_possessions_canonical(poss[poss$game_id == game, ], pbp[pbp$game_id == game, ])
tapply(poss$points, poss$is_home_offense, mean)
#>    FALSE     TRUE 
#> 1.019802 0.810000 
```
