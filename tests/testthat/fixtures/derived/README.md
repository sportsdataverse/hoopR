# Derived season tables

Slices of the season-2026 `.rds` files that `R/load_derived.R` reads, each saved as `<tag>.rds` (short paths,
so the package tarball stays portable),
downloaded from the sportsdataverse-data releases on 2026-12-22:

| File | Rows kept |
|---|---|
| `espn_mens_college_basketball_rolling_windows.rds` | first 3 of 18,748 |
| `ncaa_mbb_metric_curves.rds` | first league, team and player row of 104,452 |
| `espn_mens_college_basketball_percentiles.rds` | all 99 |
| `espn_nba_percentiles.rds` | all 99 |

Ids are character there; the loaders return them as integers.

`ncaa_mbb_blended_rating.rds` holds three rows of the 4,978 in the season-2026 file (a rated player, one under 1,000
possessions and one whose class the roster leaves out), downloaded 2026-12-26.

`mbb_team_adjustment_ledger.parquet` holds every row of three teams from the
published season-2026 file (Parquet only, 64 rows: USC, Yale and a team with a single
game), downloaded 2026-12-22 and written with polars, so each column keeps the producer's type.

## Tables sportsdataverse-data builds itself

`*_official_seasons.rds`, `*_game_team_splits.rds`, `*_game_player_splits.rds` and `nba_shot_lineups.rds` hold the
first three rows of the season-2026 files that `data-raw/basketball_derived/build.py` in sportsdataverse-data built
from the published releases on 2026-12-25, before the tags' first publish. Ids are whole numbers there, except the
league's own `game_id` in the shot lineups, which is text (its leading zeros matter).

## The NBA lineup, rotation, hustle and injury tables

Downloaded 2026-12-30, three rows of each. `nba_game_on_off.rds` (first 3 of 30,783), `nba_game_stints.rds` (first 3
of 129,418), `nba_game_units.rds` (the first unit of one, two and five players, of 598,852),
`nba_stats_game_rotations.rds` (the first 2 of 95,638 and the first stint of an incomplete rotation) and
`nba_stats_game_hustle.rds` (the first 2 of 27,071 and the first reserve) come from the season-2026 files.
`espn_nba_injuries.parquet` holds one player on two snapshot dates and the first row without an injury detail, of the
10,278 in the season-2027 file (Parquet only).

## The NBA G League tables

`nbagl_stats_schedules.rds`, `nbagl_stats_pbp.rds`, `nbagl_stats_possessions.rds` and `nbagl_stats_lineups.rds` hold
the first three rows of the released season-2026 files (791, 393,171, 160,422 and 393,171 rows), downloaded 2027-01-01,
the day they were first published.

## The stats.ncaa.org box score tabs

`ncaa_mbb_linescore.rds` (every period of the first game of 11,326 rows), `ncaa_mbb_team_stats.rds` (three rows of
that game and one overtime row, of 230,637) and `ncaa_mbb_officials.rds` (that game's officials, of 8,128) are slices of
the released season-2027 files, downloaded 2026-12-26. Every id is text there.

## The college tables

Downloaded 2026-12-30. `mbb_adjusted_breakdowns.rds` holds three teams of the 366 in the season-2026 file (UConn,
Duke, Air Force). `mbb_head_coaches.rds` holds seven of 6,121 rows, one team season for each `basis` the file has
(Penn 2010 `record_split`, Arkansas-Pine Bluff 2018 `unresolved`, Air Force 2026 `dated_change`, Duke 2026
`season_only`). `mbb_assistant_coaches.rds` holds Duke 2026, the first row with a `note` and the first with a
`coach_article`, of 15,765. The two coach tables are CC BY-SA 4.0: credit Wikipedia and SportsDataverse.
`.Rbuildignore` keeps both out of the built package, and the tests that read them skip there.
