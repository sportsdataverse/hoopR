# **Add the canonical cross-league columns to NBA Stats play-by-play**

Adds the names the NCAA play-by-play uses to
[`load_nba_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
rows, so one consumer reads both leagues. This is the R port of
`sportsdataverse-py`'s `nba_pbp_canonical()`, and gives the same values
on the same rows (`tests/testthat/test-nba_pbp_canonical.R` compares
them).

- The team ids of each side, from the team each `location` most often
  marks.

- `home_score` / `away_score`, the posted score carried forward in
  `order_index` order. A 0-0 row is not read, and a period row only
  where it does not lower the score the plays carry.

- `sub_type` parsed into the NCAA names: free-throw numbers, the foul
  class and its flags, the turnover type, team turnovers, the timeout
  type and the coach's challenge outcome.

- The assister's name from the description (`"(Brunson 5 AST)"`) and id:
  the one teammate in the game the name points to.

- `is_paint`, a two-point attempt in the lane (`|x_legacy| <= 80`,
  `y_legacy <= 137`).

- When the pbp has the release's `off_player_n` / `def_player_n` slots,
  the on-floor ten in both orientations: `off_player_n_id` /
  `def_player_n_id` and `home_n_player_id` / `away_n_player_id`. The
  offense's side is the team that the first of its five with rows of his
  own in the game acts for there, or the side opposite the first such
  defender.

## Usage

``` r
nba_pbp_canonical(pbp)
```

## Arguments

- pbp:

  A data frame of
  [`load_nba_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  rows, whole games.

## Value

A data frame.

|  |  |  |
|----|----|----|
| col_name | types | description |
| home_team_id | integer | Home team id: the team the game's `location` `h` rows most often carry. |
| away_team_id | integer | Away team id: the team the game's `location` `v` rows most often carry. |
| home_score | integer | Home team's running score (integer): the last posted `score_home` in `order_index` order, 0 before the first score. A `"0"`/`"0"` row (most non-scoring rows through 2017) is not read; a period row is read unless it lowers the score. |
| away_score | integer | Away team's running score (integer), carried forward like `home_score`. |
| ft_number | integer | Which free throw of the trip this attempt is (the 1 of `Free Throw 1 of 2`); `NA` on technical and other free throws without a count, and on every other row. |
| ft_attempts | integer | Free throws in the trip (the 2 of `Free Throw 1 of 2`); `NA` where `ft_number` is. |
| foul_class | character | Foul class under the NCAA names: `personal`, `offensive`, `technical` or `adminTechnical`, from `sub_type`; an unmapped foul is `personal`. `NA` on non-foul rows and on a foul with a blank `sub_type`. |
| is_shooting_foul | logical | `TRUE` on a foul whose `sub_type` starts with `Shooting`. |
| is_looseball_foul | logical | `TRUE` on a `Loose Ball` foul. |
| is_flagrant | logical | `TRUE` on a flagrant foul (`Flagrant Type 1` / `Flagrant Type 2`). |
| turnover_type | character | Turnover kind under the NCAA words (`badpass`, `lostball`, `travel`, `offensive`, `shotclock`, `outofbounds`, ...), from `sub_type` including the pre-2018 names; `other` for a kind the NCAA has no word for. `NA` on non-turnover rows and on a turnover with a blank `sub_type`. |
| is_team_turnover | logical | `TRUE` on a turnover charged to the team: no `player_name` and `team_id` 0 (the team's id is in `person_id`). |
| timeout_type | character | Timeout kind: `full`, `short`, `official` (`Official` and `Official TV`) or `challenge`. `NA` on other rows and on a kind not mapped (the WNBA's `Reset`, blank). |
| challenge_outcome | character | Coach's challenge result, `accepted` (overturned) or `rejected`, on the Instant Replay row; `NA` otherwise. |
| assist_player_name | character | The assister as the description writes him (`Brunson` in `(Brunson 5 AST)`); `NA` on unassisted rows. |
| assist_player_id | integer | The assister's `person_id` (integer): the shooter's teammate in the game whose name, accents, commas and case folded, is the assist name. `NA` when no teammate or two teammates carry it. |
| is_paint | logical | `TRUE` on a two-point attempt in the lane: 16 ft wide (`|x_legacy| <= 80`) out to the free-throw line (`y_legacy <= 137`), what the NCAA scorer's "points in the paint" tag marks. The release writes rim shots, and a few twos with no location, at (0, 0); those count. |
| off_player_1_id | integer | Offense on-floor player 1 of 5: `off_player_1` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| off_player_2_id | integer | Offense on-floor player 2 of 5: `off_player_2` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| off_player_3_id | integer | Offense on-floor player 3 of 5: `off_player_3` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| off_player_4_id | integer | Offense on-floor player 4 of 5: `off_player_4` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| off_player_5_id | integer | Offense on-floor player 5 of 5: `off_player_5` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| def_player_1_id | integer | Defense on-floor player 1 of 5: `def_player_1` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| def_player_2_id | integer | Defense on-floor player 2 of 5: `def_player_2` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| def_player_3_id | integer | Defense on-floor player 3 of 5: `def_player_3` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| def_player_4_id | integer | Defense on-floor player 4 of 5: `def_player_4` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| def_player_5_id | integer | Defense on-floor player 5 of 5: `def_player_5` under the NCAA canonical name (integer; `NA` where the release has no lineup). Only when the pbp has the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| home_1_player_id | integer | Home on-floor player 1 of 5, the NCAA release's name: the offense's slot 1 when the home side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| home_2_player_id | integer | Home on-floor player 2 of 5, the NCAA release's name: the offense's slot 2 when the home side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| home_3_player_id | integer | Home on-floor player 3 of 5, the NCAA release's name: the offense's slot 3 when the home side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| home_4_player_id | integer | Home on-floor player 4 of 5, the NCAA release's name: the offense's slot 4 when the home side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| home_5_player_id | integer | Home on-floor player 5 of 5, the NCAA release's name: the offense's slot 5 when the home side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| away_1_player_id | integer | Away on-floor player 1 of 5, the NCAA release's name: the offense's slot 1 when the away side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| away_2_player_id | integer | Away on-floor player 2 of 5, the NCAA release's name: the offense's slot 2 when the away side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| away_3_player_id | integer | Away on-floor player 3 of 5, the NCAA release's name: the offense's slot 3 when the away side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| away_4_player_id | integer | Away on-floor player 4 of 5, the NCAA release's name: the offense's slot 4 when the away side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |
| away_5_player_id | integer | Away on-floor player 5 of 5, the NCAA release's name: the offense's slot 5 when the away side has the ball, the defense's otherwise; `NA` where the offense's team is unknown. The offense's side is the team that the first of its five with rows of his own in the game acts for, or the side opposite the first such defender. Only when the pbp carries the NBA release's `off_player_n` / `def_player_n` slots (the WNBA release has none). |

The input's own columns come first, unchanged; the table lists the
columns appended after them (a column of the same name is replaced). The
last 20 come only with the off/def slots.

## See also

Other canonical play-by-play functions:
[`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md),
[`nba_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_possessions_canonical.md),
[`ncaa_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_canonical.md),
[`ncaa_pbp_shot_locations()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_shot_locations.md),
[`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)

## Examples

``` r
# Downloads a season of play-by-play.
pbp <- load_nba_stats_pbp(2025)
pbp <- nba_pbp_canonical(pbp[pbp$game_id == pbp$game_id[1], ])
table(pbp$turnover_type)
#> 
#>                 3sec              badpass            dribbling 
#>                    1                   13                    1 
#>             lostball            offensive offensivegoaltending 
#>                    9                    8                    1 
#>                other               travel 
#>                    2                    3 
```
