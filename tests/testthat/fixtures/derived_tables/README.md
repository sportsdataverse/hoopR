# Derived season tables

Slices of the season-2026 `.rds` files that `R/load_derived.R` reads, each at `<tag>/<file>`,
downloaded from the sportsdataverse-data releases on 2026-12-22:

| File | Rows kept |
|---|---|
| `espn_mens_college_basketball_rolling_windows/rolling_windows_2026.rds` | first 3 of 18,748 |
| `ncaa_mbb_metric_curves/metric_curves_2026.rds` | first league, team and player row of 104,452 |
| `espn_mens_college_basketball_percentiles/percentiles_2026.rds` | all 99 |
| `espn_nba_percentiles/percentiles_2026.rds` | all 99 |

Ids are character there; the loaders return them as integers.
