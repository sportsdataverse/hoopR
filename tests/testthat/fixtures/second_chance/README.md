# Second-chance parity fixtures

Inputs and oracle for `test-second_chance.R`, written by `data-raw/parity_second_chance_oracle.py` (see its
docstring for the run command). The inputs are real released games read with sportsdataverse-py's loaders (the
hoopR data releases), projected to the columns the second-chance count reads, one parquet per league and input
(`second_chance_{pbp,team_box,player_box}_{nba,mbb}.parquet`); the oracles are sportsdataverse-py's
`nba_second_chance` output on the same inputs, one parquet per frame, keyed by `case` and `league`.

| Games | Why |
|---|---|
| NBA 401616465 (2023-24) | the game story's hand-counted game; stale rows dip the running score |
| NBA 401703371 (2024-25, OT) | the season's first overtime game: three offensive rebounds then a make and an and-one (plays 215-222), a team rebound at 0.0 (332), a dead-ball team rebound between overtime free throws (467) |
| NBA 401703388 (2024-25) | the season's first regular-season game with a technical free throw the offense shot in a window |
| MBB 401721104 (2024-25) | named by the design spec |
| MBB 401700195 (2024-25, OT) | the season's first overtime game |
| MBB 401700233 (2024-25) | a feed that marks every free throw `shooting_play` false: a free throw names the offense by its play type |
| NBA 401810108 (2025-26) | a technical free throw before the third quarter's first play that names an offense, after a second quarter that ends on an offensive rebound: it belongs to no possession (sdv-py #1430) |
| MBB 401824858, 401829458 (2025-26) | a stretch the feed wrote with the sides' scores swapped: put back before the running score is read (sdv-py #1431) |
| MBB 401827664 (2025-26) | a rescinded free throw: the score it never gets back to counts nowhere (sdv-py #1431) |

Cases (the R test makes the same edit to the one input per league): `scored` (as released),
`no_points_attempted` (the column dropped: a three from the text and location), `no_assist_passer` (`athlete_id_2`
dropped: the team box's assist test needs no passer; the player box needs the column), `null_game_id` (plays 5, 6
and 7 of each league's first game without a `game_id`), `midgame` (each game's plays up to its middle play
number: a game in progress), `nulls` (the generator's `NULL_COLS` missing on a fixed pattern of rows, some rows
several at once: the null rules), `coordinates` (no `points_attempted`; `x_legacy` / `y_legacy` on a fixed pattern
of rows: a three by location), `two_clocks` (both period clocks, a second apart, each missing on its own rows: the
clock fallback) and `heave` (shot texts that name a heave or only look like one, "Heaven" and an accented
"Éheave": the heave rule and its word boundary). The last four are edits the releases never carry; they pin rules
the real games do not reach. The documented divergences below are checked against the unedited input instead. Season oracles (`team_season`, `team_season_no_points`, `player_season`) are for `scored`.

Documented divergences (none occurs in a release):

- sportsdataverse-py drops the plays without a `game_id`, with a warning; hoopR keeps them, in no game and with
  no tags, with a warning (the id rule of the game story). The test compares every row with a `game_id` and checks
  those three plays carry no tags.
- A game whose first play lacks `home_team_id` / `away_team_id`: sportsdataverse-py stops (`int(None)`); hoopR takes
  the first play that has them.
- A `NaN` in a number column: polars orders `NaN` above every number (so `NaN > 0` is true and `backward_fill`
  keeps it); hoopR reads it as missing.

Beyond the fixtures, on 2026-11-30 (sportsdataverse-py with #1430 and #1431, against this branch) the whole
2025-26 NBA season (642,472 plays; 2,650 team rows; 34,858 player rows), the whole 2024-25 men's college season
(2,190,101 plays; 12,272 team rows; 202,177 player rows; 332 games whose free throws are all marked non-shooting) and
the whole 2025-26 men's college season gave identical plays tags, team boxes and player boxes in both packages. That
run is not committed (the inputs are hundreds of MB).

`second_chance_hand_counts.parquet` and `second_chance_coverage.parquet` copy the NBA and men's college games of
sportsdataverse-py's `tests/fixtures/second_chance/hand_counts.yaml`: reference counts written by a row-by-row walk
that shares no code with the module, committed there before the module ran on the games, and the plays that cover
each edge case of the spec.

Captured 2026-11-30 from sportsdataverse-py b37de954ea1 (PR #1430, after #1431; the generator prints the commit and
the date).
