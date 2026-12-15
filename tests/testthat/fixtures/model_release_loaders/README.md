# model_release_loaders fixtures

The first three rows of real `sportsdataverse/sportsdataverse-data` release
assets, downloaded 2026-12-14 from
`https://github.com/sportsdataverse/sportsdataverse-data/releases/download/<tag>/<file>`
and written with polars `head(3).write_parquet()`, so every column and dtype is
the producer's own. Copied unchanged from sportsdataverse-py
`tests/fixtures/model_release_loaders/` (commit 76420aa4935). Used by
`test-load_nba_model_releases.R`, which mocks the parquet reader onto these
files so the offline tests stay offline.

| file | release tag | producer |
|---|---|---|
| `nba_shot_value_2026.parquet`, `nba_shot_xfg_2026.parquet` | `nba_shot_value` | hoopR-nba-stats-data |
| `nba_tracking_value_2026.parquet` | `nba_tracking_value` | hoopR-nba-stats-data |
| `nba_playtype_2026.parquet` | `nba_playtype` | hoopR-nba-stats-data |
| `nba_play_context_{team,lineup,player,shots}_2026.parquet` | `nba_play_context` | hoopR-nba-stats-data |

Refresh after a producer changes a schema: take the new 2026 asset's first
three rows again and update `data-raw/return_columns.csv` in the same change.
