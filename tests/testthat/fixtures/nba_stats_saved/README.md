# Saved stats.nba.com responses

Real response bodies for `test-nba_stats_saved.R` and `test-nba_pbp_v2_clock.R`, one gzipped
body per URL in `index.json`, each with its source. Nothing is requested from stats.nba.com
to build them: `data-raw/http_fixtures/import_nba_stats.R` copies the bodies from two public
SportsDataverse repositories.

| Source | Commit | What |
|---|---|---|
| `sportsdataverse/sportsdataverse-py`, `tests/fixtures/`, `tests/nba/fixtures/` | `485d631b` | one capture per endpoint, cut to a few rows |
| `sportsdataverse/hoopR-nba-stats-raw`, `nba_stats/json/` | `6a9ace502` | whole payloads of game 0022200021 |

The import compares the parameters a payload says it was requested with to the wrapper's own
request, and stops if they differ. The version 2 play-by-play is a G League game:
stats.nba.com answers `{}` for NBA games.
