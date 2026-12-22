# **Add each play's possession offense, defense and flags to NBA Stats play-by-play**

The NCAA play-by-play carries its possession team, `is_transition` and
`is_garbage_time` on every row; the NBA and WNBA releases keep them on
[`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md).
This gives each play-by-play row the possession whose
`start_order_index`..`end_order_index` holds its `order_index`, and the
NCAA's event-level scoring tags. It is the R port of
`sportsdataverse-py`'s `nba_pbp_possession_flags()`, and gives the same
values on the same rows.

- `is_second_chance`: the offense's shot or free throw after a rebound
  by the offense earlier in the same possession. A team rebound counts,
  on the side its `location` names; a rebound after a free throw that
  leaves the ball dead (not the last of its trip, or technical or
  flagrant) does not.

- `is_from_turnover`: the offense's shot or free throw in a possession
  that follows the other side's possession ending on a turnover, in the
  same period.

A row no possession covers (period rows, and a few replay, substitution,
timeout and foul rows) gets `NA`.

## Usage

``` r
nba_pbp_possession_flags(pbp, possessions)
```

## Arguments

- pbp:

  A data frame of
  [`load_nba_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  rows, every row of each game.

- possessions:

  A data frame of
  [`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  rows of the same games and build: a pbp from one rebuild and
  possessions from another assign rows to the wrong possessions, which
  the NBA's `possession_number` catches (an error).

## Value

A data frame.

|  |  |  |
|----|----|----|
| col_name | types | description |
| offense_team_id | integer | Team id of the possession's offense (integer), from `{nba,wnba}_stats_possessions`: the possession whose `start_order_index`..`end_order_index` holds the row's `order_index`. `NA` on a row no possession covers. |
| defense_team_id | integer | Team id of the possession's defense (integer), from the same possession; `NA` where `offense_team_id` is. |
| is_transition | logical | The possession's transition flag from the possessions release: it starts off a made shot, a missed shot or a live-ball turnover, is not its period's first, and gets its first field-goal attempt within 8 seconds. The NCAA flag is a different rule: a first event within 10 seconds of the previous one, after a possession that ended on a terminal event. `NA` where `offense_team_id` is. |
| is_garbage_time | logical | The possession's garbage-time flag from the possessions release (bigballR's margin-and-clock rule, the one behind the college flag); `NA` where `offense_team_id` is. |
| is_second_chance | logical | `TRUE` on the offense's shot or free throw after a rebound by the offense earlier in the same possession (the NCAA event-level tag). A team rebound counts, on the side its `location` names; a rebound after a free throw that leaves the ball dead (not the last of its trip, or technical or flagrant) does not. The possessions release's own `is_second_chance` is possession-level. `NA` when `offense_team_id` is `NA` (no possession covers the row). |
| is_from_turnover | logical | `TRUE` on the offense's shot or free throw in a possession that follows the other side's possession ending on a turnover, in the same period (the NCAA "points off turnovers" tag). `NA` when `offense_team_id` is `NA` (no possession covers the row). |

The input's own columns come first, unchanged; the table lists the
columns appended after them (a column of the same name is replaced).

## See also

Other canonical play-by-play functions:
[`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md),
[`nba_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_possessions_canonical.md),
[`ncaa_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_canonical.md),
[`ncaa_pbp_shot_locations()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_shot_locations.md),
[`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)

## Examples

``` r
# Downloads a season of play-by-play and of possessions.
pbp <- load_nba_stats_pbp(2025)
poss <- load_nba_stats_possessions(2025)
game <- pbp$game_id[1]
pbp <- nba_pbp_possession_flags(pbp[pbp$game_id == game, ], poss[poss$game_id == game, ])
table(pbp$is_second_chance, pbp$is_transition)
#>        
#>         FALSE TRUE
#>   FALSE   440   71
#>   TRUE     31    4
```
