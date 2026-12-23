# Play-order parity fixtures

Inputs and oracle for `test-play_order.R`, written by `data-raw/parity_play_order_oracle.py` (see its docstring for
the run command) with sportsdataverse-py 7f969ae9a on 2026-12-23. The inputs are real released games read with
sportsdataverse-py's loaders (the hoopR data releases), projected to the columns the game story and the second-chance
count read, `league` in front; `wp_delta` is sportsdataverse-py's in-game win probability on the corrected order. The
oracles are its `nba_game_story()` and second-chance output on the same inputs, one parquet per frame, keyed by `case`
and `league`.

| Game | What its two play orders tell apart |
|---|---|
| NBA 401909277 (2026-27) | runs, second-chance box |
| NBA 401909878 (2026-27) | the deciding score |
| MBB 401808539 (2025-26) | runs, second-chance box |
| MBB 401828160 (2025-26) | the deciding score |

Cases (the R test makes the same edit): `released`, `one_null` (one play of the league's first game has no
`order_index`: that game falls back to `game_play_number`, the other does not), `repeated` (two plays of the first
game share one: the same), `no_index` (the column dropped), `shuffled` (the index as text, the rows reversed: the same
answer as `released`), and `no_wp` / `no_wp_no_index` (`released` and `no_index` with `wp_delta` missing, so the
deciding score is read off the play order).

The story oracle is computed without the period clocks, so it leaves out sportsdataverse-py's `second_chance_points`
edge, and drops its `pbp_partial` flag (false for all of these games); hoopR's story has neither.
