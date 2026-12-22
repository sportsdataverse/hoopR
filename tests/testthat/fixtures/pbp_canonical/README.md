# Canonical-columns parity fixtures

R ports of sportsdataverse-py's canonical play-by-play functions are tested against sportsdataverse-py's own output
on the same rows.

| File | What |
|---|---|
| `ncaa_mbb_pbp_{2015,2026,2027}.parquet` | Whole contests from the `ncaa_mbb_pbp` release, copied from sportsdataverse-py's `tests/fixtures/bb_ncaa_pbp_canonical` (its README has the contest picks: overtime, a non-Division I opponent, the old page format). |
| `expected_ncaa_pbp_canonical_{year}.parquet` | `contest_id` and the columns sportsdataverse-py's `ncaa_pbp_canonical()` appends to those rows, from sportsdataverse-py 245376c097. |
| `nba_pbp.parquet` / `wnba_pbp.parquet` | The nine NBA games (1997-2026, including the padded 2001 game 0020000376, of an older build) and the one WNBA game of sportsdataverse-py's `tests/fixtures/nba_pbp_canonical` (its README has the picks). The WNBA pbp has no off/def slots. |
| `expected_nba_pbp_canonical_{nba,wnba}_pbp.parquet` | `game_id`, `order_index` and the columns sportsdataverse-py's `nba_pbp_canonical()` appends to those rows, from sportsdataverse-py 245376c097. |
| `{nba,wnba}_possessions.parquet` | The possessions release rows of those games, from the same builds as their pbp (sportsdataverse-py's `tests/fixtures/nba_pbp_canonical`). |
| `expected_nba_pbp_possession_flags_{nba,wnba}.parquet` | `game_id`, `order_index` and the columns sportsdataverse-py's `nba_pbp_possession_flags()` appends, from sportsdataverse-py 245376c097. |
| `possessions_mbb{,_pbp}.parquet` | `ncaa_mbb_possessions` rows and the `ncaa_mbb_pbp` rows of the same contests (2026: 6388769, 6398358, 6388905, 6388907; 2015: 514743, 514736), from sportsdataverse-py's `tests/fixtures/bb_ncaa_pbp_canonical` (its README has the picks: defense points filed under a possession, a non-Division I opponent, overtime, the old page format). |
| `expected_ncaa_possessions_canonical.parquet` | `contest_id`, `poss_num` and the columns sportsdataverse-py's `ncaa_possessions_canonical()` gives those rows, from sportsdataverse-py fb4ef1c689 (#1578: `dreb` with the defense's team rebounds and the rebounds filed under the next possession; #1580: `oreb` with the offensive rebounds filed under the other team's next possession). |
| `possessions_chain{,_pbp}.parquet`, `expected_ncaa_possessions_canonical_chain.parquet` | `ncaa_mbb_possessions` and `ncaa_mbb_pbp` rows of contests 6484063 (2026) and 6647039 (2027, the 2026-12-21 assets), the only two of the 2015, 2026 and 2027 releases where a possession both hands an offensive rebound on and takes one, and the columns sportsdataverse-py's `ncaa_possessions_canonical()` gives them, from sportsdataverse-py 485d631b. |
| `expected_nba_shot_zones_{nba,wnba}.parquet` | `game_id`, `order_index` and the `shot_zone` sportsdataverse-py's `add_shot_zones()` gives `{nba,wnba}_pbp.parquet`, from sportsdataverse-py 485d631b. |
| `expected_nba_possessions_canonical_{nba,wnba}.parquet` | `game_id`, `start_order_index` and the columns sportsdataverse-py's `nba_possessions_canonical()` appends to `{nba,wnba}_possessions.parquet` (with `{nba,wnba}_pbp.parquet`), from sportsdataverse-py 32d5165cc1 (#1572, with `first_shot_type`; its module is identical to the squash merge 54e73b6898). |
| `ncaa_mbb_shots_{2026,2027}.parquet`, `shot_join_{mbb,wbb}_2027_{pbp,shots}.parquet` | The `ncaa_{mbb,wbb}_shots` release rows of the `ncaa_mbb_pbp_{2026,2027}` contests, and three men's and one women's contest picked to pin the time keys (point value, period, result) and the chart's tenths, from sportsdataverse-py's `tests/fixtures/bb_ncaa_pbp_canonical`. 2026 shots carry no timing. |
| `expected_ncaa_pbp_shot_locations_{mbb_2026,mbb_2027,join_mbb_2027,join_wbb_2027}.parquet` | The five columns sportsdataverse-py's `ncaa_pbp_shot_locations()` appends to each pbp, in its row order, from sportsdataverse-py 3cefbf4843. |
| `nba_possessions_edge.parquet`, `expected_nba_{possessions_canonical,pbp_possession_flags}_edge.parquet` | `nba_possessions.parquet` with game 0029600021's periods null, the start of 0029600879's possession at order 18 (a turnover mid-period) null, and the end of 0021201092's possessions at order 7 and 8 null; and sportsdataverse-py #1566's `nba_possessions_canonical()` / `nba_pbp_possession_flags()` output on it with `nba_pbp.parquet`, from branch fix/canonical-possessions-edge-inputs at 5833d24c48 (the `nba_possessions_canonical()` one regenerated at 32d5165cc1, #1572). |

Regenerate the expected files from sportsdataverse-py when its canonical functions change, and record the sha here.
