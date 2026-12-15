# CollegeBasketballData (CBD) fixtures

Real payloads for the offline wrapper tests in `tests/testthat/test-cbbd_teams.R` and
`tests/testthat/test-cbbd_games.R` (served by `local_cbbd_fixture()` in `helper-cbbd.R`),
stored gzipped. Each was captured with an `Authorization: Bearer <CBBD_API_KEY>` header; the
bytes are the unmodified response body. The first two were captured on 2026-09-30 UTC (CBD API
v1.29.0) with curl 7.68.0; the last three on 2026-12-15 UTC (CBD API v1.33.0) with curl 8.19.0.

| File | URL | JSON bytes | md5 of the JSON |
|---|---|---:|---|
| `teams_directory_2025.json.gz` | `https://api.collegebasketballdata.com/teams/directory?season=2025` | 66772 | `b4241e4eb97cb76b8fa70b9a5bda59b7` |
| `teams_season_overview_72_2025.json.gz` | `https://api.collegebasketballdata.com/teams/72/season/2025/overview` | 33273 | `caa4b7b659cecae7fdc1b45a8a3b7d3e` |
| `records_duke_2025.json.gz` | `https://api.collegebasketballdata.com/records?season=2025&team=Duke` | 619 | `0ebe603147c38c48ad68c7a70149744c` |
| `teams_ats_acc_2025.json.gz` | `https://api.collegebasketballdata.com/teams/ats?season=2025&conference=ACC` | 10041 | `6775cf6c190450495691b349563df659` |
| `teams_matchup_duke_unc_2020_2025.json.gz` | `https://api.collegebasketballdata.com/teams/matchup?team1=Duke&team2=North%20Carolina&minSeason=2020&maxSeason=2025` | 4944 | `365a8b1dfb5849f790f1e1525bafb798` |

The directory is the 2024-25 season: 364 teams, 31 conferences. Team `72` is Duke; its
2024-25 overview has 15 players, 39 games and 3 shot buckets.

Duke's 2024-25 record is one row (35-4). The 2024-25 ACC ATS table has 18 teams. The
Duke-North Carolina matchup for 2020-2025 has 14 games (Duke 8, North Carolina 6).
