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

`mbb_team_adjustment_ledger.parquet` holds every row of three teams from the
published season-2026 file (Parquet only, 64 rows: USC, Yale and a team with a single
game), downloaded 2026-12-22 and written with polars, so each column keeps the producer's type.
