# Game story parity fixtures

Inputs and oracle for `test-game_story.R`, written by `data-raw/parity_game_story_oracle.py` (see its
docstring for the run command). The inputs are real released games read with sportsdataverse-py's loaders
(the hoopR data releases), projected to the columns `nba_game_story()` / `mbb_game_story()` read, with a
`case` and a `league` column; the oracles are sportsdataverse-py's `nba_game_story()` output on the same
inputs, one parquet per frame.

| Games | Why |
|---|---|
| NBA 401616465 (2024) | stale repeats of first-quarter plays dip the running score: without win probability the deciding score must be the lead the winner keeps |
| NBA 401810169 (2026) | the away row's `total_turnovers` is null: the four parts still add up to the margin |
| NBA 401703371 (2025, OT), MBB 401700195 (2025, OT) | the season's first overtime game in each league |
| MBB 401700176 (2025) | the season's first men's college game whose running score goes down (a score correction) |

Cases: `scored` (as released, `wp_delta` from sportsdataverse-py's win-probability model), `no_wp` (`wp_delta`
null), `null_game_id` (three plays and one player row without a `game_id`), `one_side_count` (one side's
`offensive_rebounds` null in 401616465), `no_splits` (the box's split columns dropped), `tie` (401616465's
finals both 100) and `loser_only_split` (the 401616465 winner's `fast_break_points` null).

Captured 2026-11-29 from sportsdataverse-py bc1cd7a7ca4 (the generator prints the commit and the date).
