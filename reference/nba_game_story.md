# **How the winner won it: a basketball game story in points**

Turns the play-by-play and box scores of one or many games into six tidy
frames that explain the result: the winner's edges in points, the play
that swung the game, the score by period, each side's longest unanswered
run and each side's leading scorer. `nba_game_story()` reads NBA games
and `mbb_game_story()` men's college games. They return the same frames,
column for column, as sportsdataverse-py's `nba_game_story()` (the play
id is character here), and a parity test replays that function's output
on real games.

**Accounting** edges split the margin exactly into the four factors.
Each side's parts are priced with the game's own two team rows pooled
(not the league), and with one possession count for both sides: the mean
of the two box estimates `FGA - OREB + TOV + w * FTA` (`w` 0.44 in the
NBA, 0.475 in college). With `RC` = own OREB + the other side's DREB,
`c = g_ppp / (1 - g_tov)` and every `g_` the game's pooled rate:

- `shooting` =
  `2*FGM + 3PM - 2*g_efg*FGA + c*g_orb*(RC - g_rc_per_fga*FGA)`

- `turnovers` = `(g_tov*P - TOV) * c`

- `rebounding` = `(OREB - g_orb*RC) * c`

- `free_throws` = `pts - g_ppp*P` less the other three.

A side's four parts add up to `pts - g_ppp*P`, so the winner's less the
loser's is the margin. A game where either side lacks one of those
counts gets no accounting edges (never a partial sum). `TOV` is
`total_turnovers` (team turnovers included), else `turnovers`.

**Split** edges are the box's points: `three_pt_points` (3 x 3PM),
`points_off_turnovers`, `fast_break_points` and `points_in_paint`
(winner less loser). A box without a count's column drops that edge.

The moment is the play with the largest absolute `wp_delta` (earliest on
ties). Without one, it is the winner's first score after the last play
it was level or behind after, so the winner leads on every play from
there to the end (a score correction is not a score). sportsdataverse-py
scores plays without `wp_delta` with its own in-game win-probability
model; hoopR does not ship that model, so pass `wp_delta` in `pbp` for
the largest swing. The top performer is the side's leading scorer (ties:
assists plus rebounds, then the smaller id).

The periods are rebuilt from the running score, so `periods_agree` is
`FALSE` when the plays end on another score than the box's final.

## Usage

``` r
nba_game_story(pbp, team_box, player_box, regulation_periods = NULL)

mbb_game_story(pbp, team_box, player_box, regulation_periods = NULL)
```

## Arguments

- pbp:

  The plays of one or many games, as returned by
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  or
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (a `data.frame`, tibble or `data.table`). Needs `game_id`, `id`,
  `game_play_number`, `period_number`, `clock_display_value`, `team_id`,
  `text`, `home_score` and `away_score`; `wp_delta` (the home win
  probability after the play less before it) and `season` are used where
  present. Each game's plays are read in `order_index` order (the
  corrected play order the releases carry) where every play of the game
  has a distinct one, else in `game_play_number` order.

- team_box:

  The games' team box scores, as returned by
  [`load_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  or
  [`load_mbb_team_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).
  Needs `game_id`, `team_id`, `team_home_away` and `team_score`; a game
  needs both rows. The counts (`field_goals_made`,
  `field_goals_attempted`, `three_point_field_goals_made`,
  `free_throws_attempted`, `offensive_rebounds`, `defensive_rebounds`,
  `total_turnovers` or `turnovers`), the splits (`turnover_points`,
  `fast_break_points`, `points_in_paint`) and `season` are used where
  present.

- player_box:

  The games' player box scores, as returned by
  [`load_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  or
  [`load_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).
  Needs `game_id`, `team_id`, `athlete_id`, `athlete_display_name`,
  `points`, `assists` and `rebounds`; players with `did_not_play` `TRUE`
  are left out.

- regulation_periods:

  `NULL` (the default) for the league's rule, 4 quarters in the NBA and
  2 halves in men's college basketball; or one count, 2 or 4, for every
  game.

## Value

A named list of six tibbles, each sorted by `game_id`. A game without
exactly one home and one away team row is dropped; a game without plays
has no `periods`, `runs` or `moment` rows. Rows of any input without a
`game_id` are dropped with a warning. Ids are R integers except the play
id, which is character (college play ids pass 2^53), as in
[`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).

`summary`: one row per game.

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | The game's ESPN game id. |
| home_team_id | integer | Home team's ESPN team id. |
| away_team_id | integer | Away team's ESPN team id. |
| home_score | integer | Home team's final score from the team box. |
| away_score | integer | Away team's final score from the team box. |
| winner_team_id | integer | Winning team's id; `NA` on a tie. |
| loser_team_id | integer | Losing team's id; `NA` on a tie. |
| margin | integer | Winner's final score less the loser's. |
| decided | logical | `TRUE` when the game has a winner. |
| periods_agree | logical | `TRUE` when the period sums (from the running score) equal the box's final; `FALSE` flags plays that end on another score. |
| n_periods | integer | Periods played, overtimes included. |
| overtime | logical | `TRUE` when the game went past regulation. |

`edges`: one row per game and edge, ranked.

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | The game's ESPN game id. |
| winner_team_id | integer | Winning team's id (`NA` on a tie). |
| loser_team_id | integer | Losing team's id (`NA` on a tie). |
| edge | character | Edge name. Accounting: `shooting`, `turnovers`, `rebounding`, `free_throws`. Splits: `three_pt_points`, `points_off_turnovers`, `fast_break_points`, `points_in_paint`. |
| kind | character | `accounting` for the four parts that add up to the margin, `split` for the box's overlapping point cuts. |
| unit | character | Always `points`. |
| winner_value | double | Winner's points from the edge (`NA` where its box lacks the count). |
| loser_value | double | Loser's points from the edge. |
| points_worth | double | The winner's points from the edge less the loser's. Positive favors the winner; `NA` where one side lacks it. |
| rank | integer | Rank of the edge within the game by `points_worth`, 1 = largest (`NA` last); equal worths keep the edge list's order. |

`moment`: the play that swung each game.

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | The game's ESPN game id. |
| play_id | character | ESPN play id. |
| order | integer | The play's place in its game: its `game_play_number`, or in a game whose play order the release corrected (`order_index`), the `game_play_number` of that place. Join to the plays by `play_id`, not by this. |
| period | integer | Period of the play (after regulation: overtime). |
| clock | character | Game clock of the play as ESPN shows it. |
| team_id | integer | Team credited with the play. |
| text | character | Play description as ESPN writes it. |
| wpa | double | `wp_delta`: home win probability after the play less before it (`NA` for a deciding score). |
| winner_wpa | double | The same change from the winner's side (`NA` on a tie). |
| home_score | integer | Home score after the play. |
| away_score | integer | Away score after the play. |
| rule | character | `max_abs_wpa`: the play with the largest absolute win-probability change (earliest on ties); `deciding_score` where no play has one: the winner's first score after it was last level or behind, so it leads from there to the end. |

`periods`: one row per game and period.

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | The game's ESPN game id. |
| period | integer | Period number, from 1; overtimes follow regulation. |
| period_label | character | `Q1`-`Q4` (NBA) or `H1`-`H2` (college), then `OT`, `OT2`, ... |
| is_overtime | logical | `TRUE` for a period after regulation. |
| home_pts | integer | Home points in the period: its last running score less the previous period's. |
| away_pts | integer | Away points in the period. |
| home_cum | integer | Home running score at the end of the period. |
| away_cum | integer | Away running score at the end of the period. |

`runs`: each side's largest unanswered run (home first).

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | The game's ESPN game id. |
| team_id | integer | Team that made the run. |
| points | integer | Points the side scored in a row with no score by the other side (a score correction stays in the run and counts against its side; both sides scoring on one play ends any run). Earliest on ties. |
| start_order | integer | Play order of the run's first score. |
| end_order | integer | Play order of the run's last score. |
| start_period | integer | Period of the run's first score. |
| end_period | integer | Period of the run's last score. |
| home_score_after | integer | Home score at the end of the run. |
| away_score_after | integer | Away score at the end of the run. |

`performers`: each side's leading scorer.

|             |           |                            |
|-------------|-----------|----------------------------|
| col_name    | type      | description                |
| game_id     | integer   | The game's ESPN game id.   |
| team_id     | integer   | Team of the top performer. |
| player_id   | integer   | ESPN athlete id.           |
| player_name | character | Player's display name.     |
| metric      | character | Always `points`.           |
| value       | double    | The player's points.       |

## See also

[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
and
[`load_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
(or their `load_mbb_*` counterparts) for the inputs.

## Examples

``` r
# Downloads a season of play-by-play and box scores.
gid <- 401616465
pbp <- load_nba_pbp(2024)
tb <- load_nba_team_box(2024)
pb <- load_nba_player_box(2024)
story <- nba_game_story(pbp[pbp$game_id == gid, ], tb[tb$game_id == gid, ], pb[pb$game_id == gid, ])
story$summary
#> # A tibble: 1 × 12
#>     game_id home_team_id away_team_id home_score away_score winner_team_id
#>       <int>        <int>        <int>      <int>      <int>          <int>
#> 1 401616465            4           30        111        100              4
#> # ℹ 6 more variables: loser_team_id <int>, margin <int>, decided <lgl>,
#> #   periods_agree <lgl>, n_periods <int>, overtime <lgl>
head(story$edges, 4)
#> # A tibble: 4 × 10
#>     game_id winner_team_id loser_team_id edge           kind  unit  winner_value
#>       <int>          <int>         <int> <chr>          <chr> <chr>        <dbl>
#> 1 401616465              4            30 rebounding     acco… poin…        5.11 
#> 2 401616465              4            30 three_pt_poin… split poin…       36    
#> 3 401616465              4            30 turnovers      acco… poin…        0.639
#> 4 401616465              4            30 shooting       acco… poin…        0.639
#> # ℹ 3 more variables: loser_value <dbl>, points_worth <dbl>, rank <int>
story$moment[, c("text", "rule")]
#> # A tibble: 1 × 2
#>   text                                                               rule       
#>   <chr>                                                              <chr>      
#> 1 Torrey Craig makes 25-foot three point jumper (Coby White assists) deciding_s…
gid <- 401700176
frames <- lapply(
  list(load_mbb_pbp(2025), load_mbb_team_box(2025), load_mbb_player_box(2025)),
  function(x) x[x$game_id == gid, ]
)
mbb_game_story(frames[[1]], frames[[2]], frames[[3]])$periods
#> # A tibble: 2 × 8
#>     game_id period period_label is_overtime home_pts away_pts home_cum away_cum
#>       <int>  <int> <chr>        <lgl>          <int>    <int>    <int>    <int>
#> 1 401700176      1 H1           FALSE             35       21       35       21
#> 2 401700176      2 H2           FALSE             35       50       70       71
```
