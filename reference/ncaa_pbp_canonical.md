# **Add the canonical cross-league columns to NCAA men's play-by-play**

Adds, without touching an existing column, the names the NBA
play-by-play already uses, so one consumer reads both leagues. This is
the R port of `sportsdataverse-py`'s `ncaa_pbp_canonical()`, and gives
the same values on the same rows.

The offense is the possession team (`poss_team`), so a defensive rebound
belongs to the possession it ends; a row with no `poss_team` has no
offense, defense or player slots. A shot is a row with a `made` /
`missed` result that is not a free throw. `is_foul` marks the fouler's
row (`Commits Foul`), not the fouled player's `Draw Foul` row, so a foul
counts once. The release already carries the play-description tags
(`is_fastbreak`, `is_paint`, `assist_player`, ...), so they are left as
they are.

## Usage

``` r
ncaa_pbp_canonical(pbp)
```

## Arguments

- pbp:

  A data frame of
  [`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  rows: whole contests in the release's row order (`order_index` numbers
  the rows as given).

## Value

A data frame.

|  |  |  |
|----|----|----|
| col_name | types | description |
| order_index | integer | The row's place in its contest, 1 for the first, in the release's row order (game order). |
| possession_number | integer | The possession's number in the contest (`poss_num`). |
| seconds_remaining | numeric | Seconds left in the period, from `clock`. |
| home_team_id | integer | The home team's ESPN id; NA for a non-Division I team, which has none. |
| away_team_id | integer | The away team's ESPN id; NA for a non-Division I team. |
| offense_team_id | integer | The ESPN id of the team with the ball (`poss_team`); NA for a non-Division I team or a row with no possession team. |
| defense_team_id | integer | The ESPN id of the team without the ball. |
| is_home_offense | logical | TRUE when the home team has the ball; NA with no possession team. |
| off_player_1_id | character | The offense's on-floor player 1 of 5 (a stats.ncaa.org player id). |
| off_player_2_id | character | The offense's on-floor player 2 of 5. |
| off_player_3_id | character | The offense's on-floor player 3 of 5. |
| off_player_4_id | character | The offense's on-floor player 4 of 5. |
| off_player_5_id | character | The offense's on-floor player 5 of 5. |
| def_player_1_id | character | The defense's on-floor player 1 of 5 (a stats.ncaa.org player id). |
| def_player_2_id | character | The defense's on-floor player 2 of 5. |
| def_player_3_id | character | The defense's on-floor player 3 of 5. |
| def_player_4_id | character | The defense's on-floor player 4 of 5. |
| def_player_5_id | character | The defense's on-floor player 5 of 5. |
| is_field_goal | logical | A made or missed shot that is not a free throw. |
| is_made_shot | logical | A made field goal. |
| is_missed_shot | logical | A missed field goal. |
| is_free_throw | logical | A free throw. |
| is_rebound | logical | An offensive, defensive or deadball rebound. |
| is_turnover | logical | A turnover. |
| is_foul | logical | The fouler's row (`Commits Foul`). |
| is_substitution | logical | A player entering or leaving the game. |
| is_jump_ball | logical | A jump ball (any `Jumpball` event). |
| is_timeout | logical | A timeout. |

The input's own columns come first, unchanged; the table lists the
columns appended after them (a column of the same name is replaced in
place).

## See also

Other canonical play-by-play functions:
[`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md),
[`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md),
[`nba_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_possessions_canonical.md),
[`ncaa_pbp_shot_locations()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_shot_locations.md),
[`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)

## Examples

``` r
# Downloads a season of play-by-play.
pbp <- load_ncaa_mbb_pbp(2026)
pbp <- ncaa_pbp_canonical(pbp[pbp$contest_id == pbp$contest_id[1], ])
table(pbp$is_field_goal, pbp$is_home_offense)
#>        
#>         FALSE TRUE
#>   FALSE   169  238
#>   TRUE     50   53
```
