# **Second-chance plays: the play flag after an offensive rebound**

Tags every play of one or many games with its possession, the
possession's offense, its chance number and the second-chance flags.
`nba_second_chance_plays()` reads NBA games and
`mbb_second_chance_plays()` men's college games; both count alike, and
both work on a game in progress. They return the same columns, value for
value, as sportsdataverse-py's `second_chance_plays()`
(`sportsdataverse.nba.nba_second_chance`), and a parity test replays
that function's output on real games.

**Possessions and offensive rebounds.** A field-goal attempt, a free
throw (read by the play type; not a technical), a turnover or a rebound
names the offense; a possession runs until such a play is the other
team's or the period ends (a play before its period's first play that
names an offense belongs to no possession). An **offensive rebound** is
a rebound by the team on offense, team rebounds included, but not the
dead-ball one between two free throws of a trip, one after a technical
free throw, or one with no time left (period clock 0).

**Second-chance window.** Every play of a possession strictly after its
first offensive rebound, to the end of the possession (the rebound row
itself is not in it). A defensive foul or substitution in the window is
flagged but counts nothing; only the offense's plays are counted: its
field goals (a missed end-of-period heave is no attempt), its free
throws (read by the play type, technical free throws included; some
college feeds mark no free throw a shooting play) and the assists on its
made field goals.

A college technical free throw carries no marker in ESPN's feed, so it
is a normal free throw there (its rebound can open a window).

**Where hoopR and sportsdataverse-py differ** (inputs the releases never
carry): a play without a `game_id` belongs to no game here, kept
untagged with a warning (sdv-py drops it, with a warning); a game whose
first play lacks `home_team_id` or `away_team_id` takes them from its
first play that has them (sdv-py stops); and a `NaN` in a number column
(clock, score, coordinate) reads as missing (polars orders `NaN` above
every number).

## Usage

``` r
nba_second_chance_plays(pbp)

mbb_second_chance_plays(pbp)
```

## Arguments

- pbp:

  The plays of one or many games, as returned by
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  or
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (a `data.frame`, tibble or `data.table`). Needs `game_id`,
  `game_play_number`, `period_number`, a period clock
  (`start_quarter_seconds_remaining` or
  `start_period_seconds_remaining`), `team_id`, `type_text`, `text`,
  `shooting_play`, `scoring_play`, `home_score`, `away_score`,
  `home_team_id` and `away_team_id`; `points_attempted` is used where
  present (otherwise the text, and `x_legacy` / `y_legacy` where
  present, mark a three). Each game's plays are read in `order_index`
  order (the corrected play order the releases carry) where every play
  of the game has a distinct one, else in `game_play_number` order.

## Value

`pbp` as a tibble, rows in their input order, plus these columns. They
are `NA` on a play before its period's first play that names an offense,
on every play of a game without one, and on a play without a `game_id`
(such a play belongs to no game; a warning counts them), where
`sc_play_pts` is 0. Columns of these names already in `pbp` are
replaced.

|  |  |  |
|----|----|----|
| col_name | type | description |
| possession_number | integer | The play's possession, 1-based within the game. |
| offense_team_id | integer | The possession's offense (ESPN team id). |
| chance_number | integer | 1 + the possession's offensive rebounds before this play. |
| is_second_chance_possession | logical | The possession has an offensive rebound. |
| is_second_chance_play | logical | The play is after the possession's first offensive rebound (`chance_number >= 2`). |
| sc_play_pts | integer | The offense's points on a counted second-chance make (2, 3 or 1), else 0. |

## See also

[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md)
and
[`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md)
for the per-game counts.

Other second-chance stats:
[`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md),
[`nba_player_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_season.md),
[`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md),
[`nba_team_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_season.md)

## Examples

``` r
# Downloads a season of play-by-play.
pbp <- load_nba_pbp(2025)
sc <- nba_second_chance_plays(pbp[pbp$game_id == 401705034, ])
sc[sc$is_second_chance_play %in% TRUE, c("text", "chance_number", "sc_play_pts")]
#> # A tibble: 57 × 3
#>    text                                                chance_number sc_play_pts
#>    <chr>                                                       <int>       <int>
#>  1 Deni Avdija misses 14-foot jumper                               2           0
#>  2 Jaxson Hayes misses dunk                                        2           0
#>  3 Toumani Camara shooting foul                                    2           0
#>  4 Rui Hachimura makes free throw 1 of 2                           2           1
#>  5 Rui Hachimura makes free throw 2 of 2                           2           1
#>  6 Jaxson Hayes offensive charge                                   2           0
#>  7 Jaxson Hayes turnover                                           2           0
#>  8 Rui Hachimura loose ball foul                                   2           0
#>  9 Dalton Knecht enters the game for Rui Hachimura                 2           0
#> 10 Shaedon Sharpe makes driving layup (Scoot Henderso…             2           2
#> # ℹ 47 more rows
pbp <- load_mbb_pbp(2025)
mbb_second_chance_plays(pbp[pbp$game_id == 401721104, ])
#> # A tibble: 447 × 166
#>    game_play_number id           play_id sequence_number type_id type_text text 
#>               <int> <chr>        <chr>             <int>   <int> <chr>     <chr>
#>  1                1 40172110411… 401721…       112255277     615 Jumpball  Star…
#>  2                2 40172110411… 401721…       112255280     615 Jumpball  Jump…
#>  3                3 40172110411… 401721…       112255282     615 Jumpball  Jump…
#>  4                4 40172110411… 401721…       112255580     598 Lost Bal… Chic…
#>  5                5 40172110411… 401721…       112255910     572 LayUpShot Abdu…
#>  6                6 40172110411… 401721…       112256024     558 JumpShot  CJ D…
#>  7                7 40172110411… 401721…       112256213     572 LayUpShot Abdu…
#>  8                8 40172110411… 401721…       112256434     598 Lost Bal… Nobl…
#>  9                9 40172110411… 401721…       112256504     572 LayUpShot Devi…
#> 10               10 40172110411… 401721…       112256562     558 JumpShot  Jale…
#> # ℹ 437 more rows
#> # ℹ 159 more variables: away_score <int>, home_score <int>,
#> #   period_number <int>, period_display_value <chr>, clock_display_value <chr>,
#> #   scoring_play <lgl>, score_value <int>, team_id <int>, athlete_id_1 <int>,
#> #   wallclock <chr>, shooting_play <lgl>, points_attempted <int>,
#> #   short_description <chr>, athlete_id_2 <int>, game_id <int>, season <int>,
#> #   season_type <int>, home_team_id <int>, home_team_name <chr>, …
```
