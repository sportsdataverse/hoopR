# **Load NBA G League play-by-play**

Loads the `nbagl_stats_pbp` release: one row per event of every finished
NBA G League game, in order, with the ten players on the floor. Nearly
every overtime since 2022-23, and the fourth quarter of 31 cup games in
2022-23, has no clock at the league itself: `seconds_remaining` is `NA`
there.

## Usage

``` r
load_nbagl_stats_pbp(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nbagl_stats_pbp` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_pbp>,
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

A `hoopR_data` tibble with one row per play. When both `dbConnection`
and `tablename` are supplied, the rows are appended to that table and
`NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| order_index | integer | Stable within-game ordering index for events after pbpstats-style reordering of the raw feed. |
| action_number | integer | The league's own number of the action; paired events (block and miss, steal and turnover) share one. |
| clock | character | Time left in the period as the league writes it (e.g. 'PT03M36.00S'). |
| period | integer | Period of the game (1 to 4; 5 and up are overtimes). |
| team_id | integer | NBA Stats team id of the team the event belongs to; 0 when it belongs to none. |
| team_tricode | character | Three-letter code of that team (e.g. 'CLC'); empty when there is none. |
| person_id | integer | NBA Stats player id of the event's player; the team's id, or 0, on a team event. |
| player_name | character | Family name of the event's player. |
| player_name_i | character | First initial and family name of the event's player (e.g. 'J. Thor'). |
| x_legacy | integer | Shot location across the court, in tenths of a foot from the basket. |
| y_legacy | integer | Shot location along the court, in tenths of a foot from the basket. |
| shot_distance | integer | Shot distance from the basket, in feet. |
| shot_result | character | Result of a field-goal attempt ('Made' or 'Missed'); empty on other events. |
| is_field_goal | integer | 1 if the event is a field-goal attempt, 0 otherwise. |
| score_home | character | Home team's score after the event, as text. |
| score_away | character | Away team's score after the event, as text. |
| points_total | integer | Both teams' points added together after a score; 0 on events that score nothing. |
| location | character | Side of the event's team: h (home), v (visitor) or empty. |
| description | character | The event in the league's own words. |
| action_type | character | The league's event type (e.g. 'Made Shot', 'Substitution'). |
| sub_type | character | The league's finer type (e.g. 'Driving Dunk Shot'). 'Free Throw 2PT' and 'Free Throw 3PT' are one free throw worth two or three points. |
| video_available | integer | 1 if the league lists video for the event, 0 otherwise. |
| shot_value | integer | Points the field-goal attempt is worth (2 or 3); 0 on other events. |
| action_id | integer | The league's running id of the event within the game. |
| game_id | character | NBA Stats game id, ten characters starting with 20 (the G League). |
| seconds_remaining | numeric | Seconds left in the period; NA in a period without a clock. |
| event_type | character | Event type in snake case (made_shot, missed_shot, free_throw, rebound, turnover, foul, substitution, timeout and so on). |
| is_made_shot | logical | Whether the event is a made field goal. |
| is_missed_shot | logical | Whether the event is a missed field goal. |
| is_free_throw | logical | Whether the event is a free throw attempt. |
| is_rebound | logical | Whether the event is a rebound. |
| is_turnover | logical | Whether the event is a turnover. |
| is_foul | logical | Whether the event is a foul. |
| is_substitution | logical | Whether the event is a substitution. |
| is_jump_ball | logical | Whether the event is a jump ball. |
| is_timeout | logical | Whether the event is a timeout. |
| is_period | logical | Whether the event is a period start or end marker. |
| order_repair | character | The event-order repair that moved this row, when one did: sub_before_last_ft, putback_reb_before_make, reb_after_its_miss, replay_at_typed_position, period_row_at_typed_position, ft_in_typed_order, ft_in_trip_order or own_sub_after_own_events; NA on a row left in its period, clock and action_id order. |
| is_steal | logical | TRUE on a v3 steal row (an empty action_type, X STEAL (n STL)); the turnover just before it is is_live_ball_turnover. FALSE otherwise. |
| is_block | logical | TRUE on a v3 block row (an empty action_type, X BLOCK (n BLK)); the miss just before it is is_blocked. FALSE otherwise. |
| shot_family | character | Family of the field-goal attempt from sub_type, first match wins: heave, dunk, tip, hook, layup (a finger roll too), else jump_shot; the ESPN vocabulary. NA off field goals. |
| is_driving | logical | TRUE when the field-goal attempt's sub_type says driving (Driving Layup Shot); FALSE otherwise, and off field goals. |
| is_pullup | logical | TRUE when the field-goal attempt's sub_type says pull-up (Pullup Jump Shot); FALSE otherwise, and off field goals. |
| is_step_back | logical | TRUE when the field-goal attempt's sub_type says step-back (Step Back Jump Shot); FALSE otherwise, and off field goals. |
| is_floater | logical | TRUE when the field-goal attempt's sub_type says floater (Floating Jump Shot); FALSE otherwise, and off field goals. |
| is_turnaround | logical | TRUE when the field-goal attempt's sub_type says turnaround (Turnaround Jump Shot); FALSE otherwise, and off field goals. |
| is_fadeaway | logical | TRUE when the field-goal attempt's sub_type says fadeaway (Fade Away Jump Shot); FALSE otherwise, and off field goals. |
| is_running | logical | TRUE when the field-goal attempt's sub_type says running (Running Layup Shot); FALSE otherwise, and off field goals. |
| is_cutting | logical | TRUE when the field-goal attempt's sub_type says cutting (Cutting Dunk Shot); FALSE otherwise, and off field goals. |
| is_alley_oop | logical | TRUE when the field-goal attempt's sub_type says alley-oop (Alley Oop Dunk Shot); FALSE otherwise, and off field goals. |
| is_putback_type | logical | TRUE when the field-goal attempt's sub_type says putback (Putback Layup Shot; the shot's type, not is_putback's timing); FALSE otherwise, and off field goals. |
| is_tip | logical | TRUE when the field-goal attempt's sub_type says tip (tip, tip-in, tipped) (Tip Dunk Shot); FALSE otherwise, and off field goals. |
| is_bank | logical | TRUE when the field-goal attempt's sub_type says bank (Driving Floating Bank Jump Shot); FALSE otherwise, and off field goals. |
| is_reverse | logical | TRUE when the field-goal attempt's sub_type says reverse (Reverse Layup Shot); FALSE otherwise, and off field goals. |
| is_finger_roll | logical | TRUE when the field-goal attempt's sub_type says finger roll (Finger Roll Layup Shot); FALSE otherwise, and off field goals. |
| is_assisted | logical | TRUE on a made field goal whose description credits an assist ((X n AST)); FALSE otherwise. |
| is_blocked | logical | TRUE on a missed field goal whose next row in the event order is a block row; FALSE otherwise. |
| ft_number | integer | Which free throw of the trip this attempt is (the 1 of Free Throw 1 of 2; 1 on the G League's one-shot Free Throw 2PT); NA on technical and other free throws without an n of m, and off free throws. |
| ft_attempts | integer | Free throws in the trip (the 2 of Free Throw 1 of 2; 1 on the G League's one-shot Free Throw 2PT); NA where ft_number is. |
| ft_kind | character | Kind of free throw from sub_type: technical, flagrant or regular; NA off free throws and on a free throw with no sub_type. |
| foul_class | character | Foul class from sub_type, first match wins, the ESPN and NCAA vocabulary: double_technical, defensive_three_seconds, flagrant_2, flagrant_1, transition_take, take, shooting_block, blocking, technical, shooting, charge, offensive, loose_ball, away_from_play, clear_path, double_personal, inbound or personal. NA on non-foul rows and on a foul whose sub_type is blank or names no class. |
| is_shooting_foul | logical | TRUE on a shooting foul (foul_class shooting or shooting_block); FALSE otherwise, a foul with no class included. |
| is_offensive_foul | logical | TRUE on an offensive foul or charge; FALSE otherwise, a foul with no class included. |
| is_flagrant | logical | TRUE on a flagrant 1 or 2 foul; FALSE otherwise, a foul with no class included. |
| is_technical | logical | TRUE on a technical foul (technical, double technical or defensive three seconds); FALSE otherwise, a foul with no class included. |
| is_take_foul | logical | TRUE on a take or transition-take foul; FALSE otherwise, a foul with no class included. |
| is_looseball_foul | logical | TRUE on a loose-ball foul; FALSE otherwise, a foul with no class included. |
| turnover_type_std | character | Canonical turnover type from sub_type, the ESPN vocabulary (bad_pass, lost_ball, traveling, shot_clock, offensive_foul, also for a bare Foul, out_of_bounds_bad_pass, out_of_bounds_lost_ball, out_of_bounds_step, backcourt, three_seconds, five_seconds, eight_seconds, ten_seconds, palming, double_dribble, discontinued_dribble, kicked_ball, inbound, lane_violation, jump_ball_violation, illegal_assist, illegal_screen, basket_from_below, too_many_players, excess_timeout, offensive_goaltending or out_of_bounds); unspecified when it names none; NA off turnovers. |
| is_live_ball_turnover | logical | TRUE on a turnover whose next row in the event order is a steal row; FALSE otherwise. |
| is_team_turnover | logical | TRUE on a turnover charged to the team: a person_id set and either equal to team_id or with team_id 0 (the team's id is in person_id); FALSE otherwise. |
| violation_type | character | Violation kind on a Violation row from sub_type: kicked_ball, delay_of_game, defensive_goaltending, lane, double_lane or jump_ball; NA on other rows and on a kind not mapped. |
| timeout_type | character | Timeout kind: full (Regular), short, official (Official and Official TV) or challenge. NA on other rows and on a kind not mapped (the WNBA's Reset, blank). |
| challenge_outcome | character | Ruling of an Instant Replay row from sub_type: overturned (Overturn, the G League's Changed), stands or supported; NA off replay rows and on one that names no ruling. |
| is_ref_review | logical | TRUE on an Instant Replay row that is not a coach's challenge (the referees' own review); FALSE otherwise. |
| challenge_timeout_retained | logical | FALSE except on a coach's challenge, where it is NA: v3 does not say whether the challenger kept its timeout. |
| is_offensive_rebound | logical | TRUE on a rebound by the team of the last missed shot or free throw in the event order, team rebounds included; FALSE otherwise. Independent of is_deadball_rebound: the dead-ball board after a shooter's non-final miss is their team's, so offensive too. |
| is_deadball_rebound | logical | TRUE on a rebound after a missed free throw that is not the trip's last (its ft_number below ft_attempts); FALSE otherwise. |
| is_team_play | logical | TRUE on a rebound, turnover, field goal or free throw credited to the team: a person_id set and either equal to team_id or with team_id 0; FALSE otherwise. |
| player_fouls | integer | On a foul row, the fouler's personal fouls so far, this one included, from the description's (P4.T3) (the 4); NA on other rows and on a foul whose description carries no counter. |
| team_fouls_period | integer | On a foul row, the fouling team's fouls in the period from the description's (P4.T3) (the 3); NA on other rows, on a foul in the penalty ((P2.PN), no count) and on one that ships (P2) only. |
| in_penalty | logical | On a foul row with a team counter, TRUE when it reads PN ((P2.PN): the fouling team is in the penalty) and FALSE when it reads a count ((P4.T3)); NA on other rows and on a foul with no team counter ((P2) only, or none). |
| official_name | character | Name of the official stats.nba.com lists on the row, first initial and last name (e.g. J.Goble), read from the end of the description; NA when none is named. |
| assist_player_name | character | On a made field goal, the assister's name from the description's (Miller 3 AST); NA elsewhere and on an unassisted make. |
| timeouts_remaining_full | integer | On a timeout row, the team's full timeouts left from the description's (Full 6 Short 0) / (Reg.5 Short 0) (the 6 / 5); NA elsewhere and when the description carries no counter. |
| timeouts_remaining_short | integer | On a timeout row, the team's short timeouts left from the description's (Full 6 Short 0) (the 0); NA elsewhere and when the description carries no counter. |
| jump_ball_recoverer_name | character | On a jump-ball row, the player who gained the tip, from the description's Tip to X; NA elsewhere and when none is named. |
| possession_number | integer | Number of the possession the event belongs to, within the game. |
| off_player_1 | integer | NBA Stats player id of offensive on-court player 1 of 5 during the event. |
| off_player_2 | integer | NBA Stats player id of offensive on-court player 2 of 5 during the event. |
| off_player_3 | integer | NBA Stats player id of offensive on-court player 3 of 5 during the event. |
| off_player_4 | integer | NBA Stats player id of offensive on-court player 4 of 5 during the event. |
| off_player_5 | integer | NBA Stats player id of offensive on-court player 5 of 5 during the event. |
| def_player_1 | integer | NBA Stats player id of defensive on-court player 1 of 5 during the event. |
| def_player_2 | integer | NBA Stats player id of defensive on-court player 2 of 5 during the event. |
| def_player_3 | integer | NBA Stats player id of defensive on-court player 3 of 5 during the event. |
| def_player_4 | integer | NBA Stats player id of defensive on-court player 4 of 5 during the event. |
| def_player_5 | integer | NBA Stats player id of defensive on-court player 5 of 5 during the event. |
| possession_start_type | character | How the row's possession began: period_start for a period's first possession; otherwise the last hand-over since the previous possession began: after_made_fg, after_made_ft (not a technical or flagrant free throw, after which the ball stays), after_live_ball_turnover, after_dead_ball_turnover, after_jump_ball, or after_def_rebound for a miss that a player rebounded; after_other_dead_ball when a team rebound won the miss (out of bounds, an inbound) or no hand-over came. A held ball that opens the possession on a team rebound, or with no hand-over, makes it after_jump_ball. NA on a row outside every possession (period rows and the opening jump ball). |
| is_ato | logical | TRUE on every row of a possession that begins after a team timeout (not an official one) called between the hand-over and the possession's first field-goal attempt, free throw or turnover; FALSE otherwise. NA on a row outside every possession (period rows and the opening jump ball). |
| seconds_into_possession | numeric | Game-clock seconds since the possession began: since the hand-over, the start of the period for period_start, or the rebound or held ball when the possession's first row is one; never negative. NA on a row outside every possession (period rows and the opening jump ball). |
| is_putback | logical | TRUE on an unassisted field-goal attempt whose previous attempt, rebound, free throw or timeout is a live (not dead-ball) offensive rebound in the same possession at most 3 seconds earlier; FALSE otherwise. |
| is_and_one | logical | TRUE on a made field goal with a foul by the other team at its clock whose team then shoots the next free throw alone and regular (1 of 1) within 5 seconds, or listed that lone free throw just before the make at the same clock; FALSE when that free throw is a technical or flagrant one, and on other rows. |
| ft_trip_id | integer | On free-throw rows, the trip, numbered 1, 2, ... in the game by its first row: one team's free throws, each within 5 seconds of the last, split by kind and length, so a technical taken inside a trip is its own trip. NA off free throws. |
| ft_trip_kind | character | The trip's kind, on its free-throw rows: technical or flagrant (the free throw says so), and_one, away_from_play, shooting (the other team's foul at that clock is a shooting foul) or bonus (a classed non-shooting foul); NA off free throws and when no foul tells the kind. |
| is_end_period_heave | logical | TRUE on a field-goal attempt with 4 seconds or less left in the period that is typed a heave or comes from 40 feet or more; FALSE on other attempts and off field goals; NA on an attempt with no period clock. |
| is_clutch | logical | TRUE in the last 5:00 of the fourth quarter or of an overtime, with the score within 5 points before the play; FALSE otherwise. |
| is_foul_to_give | logical | TRUE on a non-shooting defensive foul (personal, take, loose ball, blocking or inbound; never a transition take or clear-path foul) that leaves the fouling team short of the penalty, with 24 seconds or less left in the period; FALSE otherwise. NA on a row with no clock. |
| is_intentional_foul | logical | TRUE on a non-shooting defensive foul by the trailing team, down 1 to 10 points before the play, in the last 60 seconds of the fourth quarter or of an overtime: the foul to stop the clock, not a call by the officials. FALSE otherwise. NA on a row with no clock. |
| season | integer | Season END year: 2026 is the 2025-26 season. |

## See also

The Python twin `sportsdataverse.nbagl.load_nbagl_stats_pbp()`.

Other NBA G League loader functions:
[`load_nbagl_stats_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_lineups.md),
[`load_nbagl_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_possessions.md),
[`load_nbagl_stats_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_schedule.md)

## Examples

``` r
# \donttest{
  # Interactive only: a large file per season.
  try(load_nbagl_stats_pbp(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 140,822 × 109
#>    order_index action_number clock       period   team_id team_tricode person_id
#>          <int>         <int> <chr>        <int>     <int> <chr>            <int>
#>  1           0             2 PT12M00.00S      1    0      ""                   0
#>  2           1             4 PT12M00.00S      1    1.61e9 "SXF"          1642884
#>  3           2             7 PT11M44.00S      1    1.61e9 "WCB"          1643591
#>  4           3             8 PT11M42.00S      1    1.61e9 "SXF"          1643016
#>  5           4             9 PT11M23.00S      1    1.61e9 "SXF"          1642884
#>  6           5            11 PT11M09.00S      1    1.61e9 "WCB"          1641809
#>  7           6            12 PT11M07.00S      1    1.61e9 "SXF"          1643016
#>  8           7            13 PT10M52.00S      1    1.61e9 "SXF"          1642884
#>  9           8            14 PT10M49.00S      1    1.61e9 "SXF"          1642884
#> 10           9            15 PT10M47.00S      1    1.61e9 "SXF"          1642884
#> # ℹ 140,812 more rows
#> # ℹ 102 more variables: player_name <chr>, player_name_i <chr>, x_legacy <int>,
#> #   y_legacy <int>, shot_distance <int>, shot_result <chr>,
#> #   is_field_goal <int>, score_home <chr>, score_away <chr>,
#> #   points_total <int>, location <chr>, description <chr>, action_type <chr>,
#> #   sub_type <chr>, video_available <int>, shot_value <int>, action_id <int>,
#> #   game_id <chr>, seconds_remaining <dbl>, event_type <chr>, …
# }
```
