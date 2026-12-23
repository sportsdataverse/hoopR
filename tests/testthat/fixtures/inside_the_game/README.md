# inside_the_game fixtures

Three real rows of `sportsdataverse/sportsdataverse-data` release assets,
downloaded 2026-12-23 from
`https://github.com/sportsdataverse/sportsdataverse-data/releases/download/<tag>/<file>`.
Every column and dtype is the producer's own. Used by
`test-load_nba_inside_the_game.R`, which mocks the release readers onto these
files so the offline tests stay offline.

| file | release tag | rows | producer |
|---|---|---|---|
| `dunk_scores_2027.rds` | `nba_stats_dunk_scores` | first three | hoopR-nba-stats-data |
| `handle_scores_2027.rds` | `nba_stats_handle_scores` | first three | hoopR-nba-stats-data |
| `shot_quality_2027.rds` | `nba_stats_shot_quality` | first three | hoopR-nba-stats-data |
| `zone_defense_2027.rds` | `nba_stats_zone_defense` | first three | hoopR-nba-stats-data |
| `game_report_moments_2027.rds` | `nba_stats_game_report_moments` | first three | hoopR-nba-stats-data |
| `game_report_shots_2027.rds` | `nba_stats_game_report_shots` | first three | hoopR-nba-stats-data |
| `game_report_spotlights_2027.rds` | `nba_stats_game_report_spotlights` | first of each `module` | hoopR-nba-stats-data |
| `team_power_index_{2020,2027}.parquet` | `espn_nba_team_power_index` | first three | cfbfastR-cfb-data |

The `.rds` files were cut with `saveRDS(as.data.frame(d[i, ]), version = 2)`,
the `.parquet` files with polars `head(3).write_parquet()`.

Refresh after a producer changes a schema, all in the same change: cut the
rows again, update the loader's rows in `data-raw/return_columns.csv`, run
`Rscript data-raw/return_columns.R` and `devtools::document()`, then update the
shapes at the top of the test file.
