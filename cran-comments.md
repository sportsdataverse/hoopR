## Release summary

This is a minor release (3.2.0), an update to 3.1.0 (CRAN, 2026-08-25). The
full list of changes is in NEWS.md. The main additions:

* International basketball: the EuroLeague and EuroCup family and 23 new
  league families (FIBA, ACB, LBA, VTB, B.LEAGUE, NBL, KBL, CBA and others)
  plus per-competition shortcuts for FIBA, Genius Sports and Sportradar
  Atrium competitions. Each family waits at least 1 s between requests to a
  host and raises classed conditions when a request fails or finds nothing
  (`hoopR_no_data`, `hoopR_asset_fetch`, `hoopR_bad_request`; EuroLeague
  raises `hoopR_no_data`, `hoopR_invalid_request` and `hoopR_fetch_error`).
* NBA officiating reports from official.nba.com (`nba_l2m()`,
  `nba_l2m_games()`, `nba_referee_assignments()`), new `load_*()` loaders
  and new CollegeBasketballData endpoints. `cbbd_games_players()` and
  `cbbd_stats_player_season()` gain an `athlete_id` filter, and the five
  `cbbd_stats_*_season()` / `cbbd_stats_team_leaderboard()` functions return
  an empty tibble, not a reported error, when the API has no rows. After
  the data releases' 2026-11 backfill the MBB and NBA loaders accept the newly published
  seasons (MBB player season stats from 2003, NBA game rosters and
  officials and team season stats from 1994), each published as `.rds`,
  so these backfilled loaders do not need arrow for an older season. New
  loaders read the static stats.ncaa.org to ESPN team crosswalk tables
  (`load_mbb_ncaa_espn_*()`), and the MBB schedule and player crosswalks
  carry stats.ncaa.org ids (player crosswalk from 2004).
  `load_mbb_team_adjustment_ledger()` (needs arrow) breaks the men's college
  team ratings down by game.
* `mbb_team_crosswalk()` lists the teams that were Division I in the
  requested season instead of today's teams, and
  `espn_mbb_season_group_teams()` / `espn_nba_season_group_teams()` read
  every page instead of stopping at 200 teams.
* nba.com "Inside the Game" stats: `nba_shotqualityleaders()`,
  `nba_leverageleaders()`, `nba_zonedefenseteamleaders()` and
  `nba_handlescore()` (2025-26 onward), and a `team_id` filter for
  `nba_gravityleaders()`.
* Corrections: the KenPom functions follow the site's current pages (four failed, and
  `kp_efficiency()`, `kp_teamstats()` and the player tables returned some values in the
  wrong column); `espn_*_injuries()`, `espn_*_team_schedule()`, `espn_*_seasons()` and
  other ESPN functions fill columns that were `NA`; the ESPN player functions (game log,
  splits, overview, statistics) return the statistics, which came back empty; `nba_pbp()` returns the right players
  on court when a play and a substitution share a clock time, and with `version = "v2"`
  computes its clock columns correctly.
* `espn_*_team_leaders()`, `espn_*_team_injuries()`, `espn_nba_conferences()`
  and `espn_nba_transactions()` return the data asked for (by default the
  current calendar year of transactions), `espn_mbb_franchises()` returns
  every franchise instead of the first 200, and the ESPN scoreboard and
  betting functions return an empty table for a date with no games or a game
  with no odds.
* `nba_game_story()` and `mbb_game_story()`: how the winner won a game, as
  six tibbles from the play-by-play and box scores (no network calls).
* Canonical play-by-play and possessions columns, so one consumer reads the
  NBA and NCAA releases: `ncaa_pbp_canonical()`, `nba_pbp_canonical()`,
  `nba_pbp_possession_flags()`, `ncaa_possessions_canonical()`,
  `nba_possessions_canonical()` and `ncaa_pbp_shot_locations()` (no network
  calls), ports of the
  sportsdataverse-py functions of the same names whose tests check the
  values against sportsdataverse-py's output on the same rows.
* Second-chance stats (`nba_second_chance_plays()`,
  `nba_team_second_chance_box()`, `nba_player_second_chance_box()`, their
  season sums and the `mbb_` twins): the plays after an offensive rebound
  and their field goals, free throws, points and assists, from the
  play-by-play (no network calls).
* Sixteen new NBA release loaders (Synergy play types, hustle, player
  matchups, injury reports, draft combine, metric curves, rolling windows,
  ESPN depth charts, current impact), one for each data release that had no
  hoopR loader. Each returns its documented column order, whichever release
  file it reads first.
* `load_ncaa_mbb_blended_rating()`: men's college basketball players rated by season, from
  the box score and on-court results together, 2013 onward.
* Four loaders for three new NBA releases: shooting by zone, tracked shots and
  shot defense by season, every player's plus-minus over one to five seasons,
  and men's college seasons linked to the NBA draft and NBA careers.
* Seven loaders for tables built from the ESPN and NBA Stats releases: officials by season,
  team and player splits by game, and NBA shots with the ten players on the court.
* Fixes for ESPN play-by-play, game rosters and prop bets, ESPN wrappers
  that a harmless parse warning emptied, Fox odds, the NBA CDN and G League
  feeds, Torvik, KenPom, `nba_gamerotation()` and `nba_pbp()` on-court players.
  `update_mbb_db()` and `update_nba_db()` now stop, leaving the existing table
  as it was, when the games index cannot be read.
  The wrappers that make their own request (ESPN win probability, the NBA
  and G League CDN feeds, `nba_schedule()`, `ncaa_mbb_teams()`, RotoWire,
  Torvik tournament results) report an HTTP error status instead of parsing
  the error body. A stats.nba.com result set with headers and no rows keeps
  its columns. `nba_defensehub()` and the two box score similarity wrappers
  are defunct: their endpoints answer HTTP 500 or 400 for every parameter set.
* Eight more release loaders: seven `load_nba_stats_*()` for nba.com's
  "Inside the Game" tracking data and `load_nba_team_power_index()`.
* The NBA crosswalk loaders, and the new `load_nba_stats_metric_curves()`
  and `load_nba_stats_rolling_windows()`, return the NBA Stats team and
  player ids as integer, like the other `load_nba_stats_*()` loaders, and
  every release loader's help page links the release tag it reads. A column
  that no row of a release file fills now takes its documented type (the
  draft-combine and NCAA MBB loaders returned such columns as logical or
  `vctrs_unspecified`), and `spotrac_team_cap()` again parses Spotrac's
  cap table (it read two ad rows and each amount's share of the cap).
* Changes that alter what 3.1.0 code gets back (listed under "Breaking
  changes" in NEWS.md): `load_nba_stats_player_game_logs()` returns player
  rows (team rows moved to `load_nba_stats_team_game_logs()`); the NBA
  Stats wrappers default `season` to the previous season; `nba_rapm()`
  fits a different model; `update_*_db()` default `dbdir` is
  `tools::R_user_dir("hoopR", "data")`, not the working directory; the
  pbp loaders return the play `id` as exact character; the roster and
  crosswalk loaders return integer join ids; `nba_schedule()` accepts only
  `league_id` `"00"`, `"10"` and `"20"`, each read from its own CDN;
  `nba_defensehub()` and the two box score similarity wrappers are defunct;
  parse warnings are now real R warnings: 229 call sites that were silent
  and 174 that printed a `cli` message now raise a classed `hoopR_warning`
  that names the function, so `suppressMessages()` no longer hides them
  (use `suppressWarnings(<call>, classes = "hoopR_warning")`);
  `nba_shot_zones()` classes more shots as `restricted_area`;
  `nba_playerprofilev2()` defaults `league_id` to `"00"`; and the
  `SeasonHighs`/`CareerHighs` value column is always `STAT_VALUE`. Also
  visible, though a fix rather than a breaking change: a
  CollegeBasketballData 401 (key
  below the endpoint's tier) or 429 (monthly allowance used up) is now
  reported as an HTTP error naming the status, and the function returns an
  empty data frame, instead of a one-row tibble that holds the error
  message.
* Dependencies: Rcpp and RcppParallel (unused; the package has no compiled
  code), magrittr and lubridate are no longer imported; glmnet, Matrix and
  stringdist moved to Suggests; withr and xml2 are now imported; ggplot2
  (used by no function, example or test) left Suggests; bit64 joined
  Suggests (the game-story and second-chance functions use it, via
  `rlang::check_installed()`, to read 64-bit integer columns).
* The package now ships its `inst/CITATION` file, and three new datasets:
  `parameter_descriptions` (10 KB), `mbb_team_names` (6 KB) and
  `return_columns` (266 KB, xz): the returned columns of 1,023 functions.
  The NBA and ESPN/NCAA men's college basketball help pages keep their
  column tables; the pages of the other 657 functions (647 whose tables
  moved there, and ten new wrappers) point to `return_columns` instead.
* `ByteCompile: false`: the package is no longer byte-compiled at install
  (the byte code was 2.5 MB of the installed size); R's JIT compiles each
  function on first use.
* The 32 `tbf_*()` functions (Turkish Basketball Federation) are new in 3.2.0
  and already call `lifecycle::deprecate_warn()`: the federation's API started
  to answer every request with HTTP 403 while this version was in development.
  They will be removed in a later release. Their examples run inside `try()`
  in `\donttest{}`.

## Test environments

The checks below ran on 9e570bb22 (2026-12-11), the head of main; the
submitted commit differs from it only in this file and NEWS.md.

* Local Windows 10 x64 (build 19045), R 4.6.0 (ucrt),
  `R CMD check --as-cran --timings --run-donttest` with the PDF manual, on
  the tarball built from `git archive` of 9e570bb22 (4,972,387 bytes), with
  `_R_CHECK_CRAN_INCOMING_REMOTE_=true` and an empty user `.Renviron` (no
  API keys; NOT_CRAN and every live-test variable unset), 2026-12-11
  (US Eastern), while this machine was running other heavy jobs.
* R-hub v2, R-devel, `--as-cran --no-manual`, on 9e570bb22, 2026-12-11
  (US Eastern) (https://github.com/sportsdataverse/hoopR/actions/runs/48931608624):
  `Status: OK` on linux and windows, no test failures or warnings;
  installed size 8.7 Mb (linux) and 8.6 Mb (windows), reported as INFO.
  Its macOS job was left out: on every R-hub run this week (hoopR, wehoop,
  fastRhockey, cfbfastR, cfb4th) it hung in R setup for over an hour
  before the check started.
* GitHub Actions R-CMD-check (`--as-cran --no-manual`, R release) on
  9e570bb22 (https://github.com/sportsdataverse/hoopR/actions/runs/48929235802):
  `Status: OK` on macos-latest and ubuntu-latest. Those jobs run with
  `NOT_CRAN=true`, so the tests that skip on CRAN run there too (26,939
  passes, 0 failures, 0 warnings).
* win-builder: not used (unreachable from this machine since 2026-11-24).

## R CMD check results

0 errors | 0 warnings | 0 notes on R-hub (linux and windows, R-devel;
R-hub does not run `\donttest{}` examples).

Locally, tests: 0 failures, 0 warnings (333 s in the check: 16,897 passes,
1,437 skips; the skipped tests need the network, credentials, or files that
are not in the tarball). The PDF and HTML manuals build. The local R 4.6.0
run gave 2 notes, both from this machine's network and load on the night of
the check:

* checking CRAN incoming feasibility ... NOTE: the README's six
  `https://sportsdataverse.org/status` links failed with a TLS error
  (`libcurl error code 35`, schannel `SEC_E_INVALID_TOKEN`). Re-tried on
  2026-12-12, each answers 200 (a 308 redirect to
  `https://www.sportsdataverse.org/status`). The same links were OK in the
  previous local check, on 2026-12-11.

* checking examples ... NOTE

  ```
  Examples with CPU (user + system) or elapsed time > 5s
                           user system elapsed
  load_ncaa_mbb_lineups    2.94   4.93   35.20
  scb_games                3.73   0.06    5.58
  load_nba_pbp             2.43   0.52   13.94
  espn_mbb_team            2.71   0.12    9.54
  espn_mbb_player_overview 2.08   0.28    6.33
  load_nba_team_crosswalk  0.42   0.07   15.97
  vtb_infobasket_box_score 0.42   0.00    5.42
  load_mbb_pbp             0.37   0.03    5.24
  load_mbb_player_value    0.23   0.03    5.07
  load_nba_stats_synergy   0.11   0.00    5.18
  ```

  All ten are networked `\donttest{}` examples, and the time is network
  wait and machine load. The last three used under 0.5 s of CPU each in
  the check itself. Re-timed one at a time afterwards with
  `system.time(example(fn, package = "hoopR", run.donttest = TRUE))`, none
  used 5 s of CPU: `load_ncaa_mbb_lineups` 0.84 s (11.15 s elapsed),
  `scb_games` 3.82 s, `load_nba_pbp` 2.86 s (its help page downloads five
  one-season files: play-by-play, team and player box scores, schedule and
  shots), `espn_mbb_team` 2.24 s, `espn_mbb_player_overview` 1.56 s,
  `load_nba_team_crosswalk` 0.27 s and `vtb_infobasket_box_score` 0.38 s
  (2.27 s elapsed).
  In the local check of the previous head (cfcd0986f) on 2026-12-11 only
  `load_nba_pbp` (1.94 s CPU, 5.95 s elapsed) and `lba_box_score` (0.16 s
  CPU, 8.28 s elapsed) went over 5 s elapsed.

* checking installed package size ... INFO

  ```
  installed size is  6.7Mb
  sub-directories of 1Mb or more:
    R      1.8Mb
    help   4.1Mb
  ```

  hoopR now documents 1,364 exported functions (621 in 3.1.0), most of the
  new ones the international league families. A plain `R CMD INSTALL` of
  the tarball built from the v3.1.0 tag is 4.4 MB (help 2.4 MB). To keep
  the growth down:
  - The 22 largest families link to one family index page instead of
    listing every other member in each page's "See also" (n^2 links per
    family).
  - The return-column tables of 647 functions outside the NBA and men's
    college basketball families moved from their help pages to the
    `return_columns` dataset.
  - `ByteCompile: false` in DESCRIPTION: the byte code more than doubled
    the `R/` directory (1.8 MB without it, 4.2 MB with it). The functions
    are mostly HTTP wrappers and parsers whose time goes to the network;
    R's JIT compiler still compiles each function the first time it is
    called.

  An install that keeps source references (`R_KEEP_PKG_SOURCE=yes`, as on
  GitHub Actions) is larger, because `R/` then holds them as well.

  The tarball is 4.97 MB (3.1.0 was 1.03 MB on CRAN), most of the growth being
  test fixtures. Seven test-fixture folders whose tests skip when the
  folder is absent are left out of it.

## Examples

These examples run only in interactive sessions (`@examplesIf interactive()`):

* Hosts that refuse or stall requests from data-center machines:
  Basketball-Reference (the nine `bref_*()` pages), and the stats.nba.com
  helpers `nba_player_dict()`, `nba_team_dict()`, `nba_tidy_boxscore()`,
  `nba_tidy_franchise_history()`, `nba_tidy_player_profile()`,
  `nba_tracking_aggregate()` and `nba_shot_zones()`. The `nba_*()`
  stats.nba.com endpoint wrappers show their usage in Details and have no
  runnable examples.
* KenPom (the 11 `kp_*()` pages): the site needs a paid subscription login.
* Crosswalk builders, which build a whole season from several sources:
  `mbb_team_crosswalk()` (one Fox request per conference),
  `mbb_schedule_crosswalk()`, `mbb_player_crosswalk()` (every team's
  roster), `nba_team_crosswalk()`, `nba_schedule_crosswalk()` and
  `nba_player_crosswalk()` (it also calls stats.nba.com for each team's
  roster).
* Large downloads: the release loaders whose one-season file is 5.6 to 80 MB
  (`load_mbb_pbp()`, `load_mbb_player_box()`, `load_mbb_shots()`,
  `load_nba_stats_pbp()`, `load_nba_stats_game_matchups()`, and the NCAA
  MBB pbp, shots, lineups, matchup-stints, possessions and player-box
  loaders).
* Shared pages: `?load_nba_stats_coaches` documents 18 one-season
  `load_nba_stats_*()` loaders; `load_nba_stats_coaches()` and
  `load_nba_stats_draft()` still run (1.2 s elapsed together), the other
  16 are interactive-only. On `?load_ncaa_mbb_lineups`, the six large NCAA
  loaders listed above are interactive-only and the other seven run.
* Season inputs: the canonical play-by-play and possessions functions, the
  second-chance functions and the game-story functions make no network
  calls themselves, but their examples first load a season of
  play-by-play (and, for the game-story functions, box scores) with
  `load_nba_pbp()`, `load_nba_team_box()`, `load_nba_player_box()`,
  `load_nba_stats_pbp()`, `load_nba_stats_possessions()`,
  `load_mbb_pbp()`, `load_mbb_team_box()`, `load_mbb_player_box()`,
  `load_ncaa_mbb_pbp()` and `load_ncaa_mbb_possessions()`. Their tests run
  on committed fixtures.
* Slow parsing (2-5 s of CPU): `torvik_game_schedule()` and
  `torvik_game_stats()` (a whole season each), `espn_mbb_powerindex()`,
  `atrium_player_stats()`, `espn_mbb_game_all()`, `aba_box_players()`,
  `aba_box_teams()` and `aba_pbp()`.
* Slow host: `aba_calendar()` and `aba_game()` (aba-liga.com took 23-30 s
  to answer the first request of a check run, three runs out of five).
* Many requests: `espn_mbb_teams()` (ESPN's directory of about 360 teams,
  7 s), `lkl_results()` (pages through a whole season), the
  `espn_*_game_rosters()` examples (one request per athlete), and the
  `espn_*_pbp()`, `espn_*_team_box()` and `espn_*_player_box()` examples,
  which make the same summary request as `espn_*_game_all()`;
  `espn_nba_game_all()` still runs.

The RealGM examples are in `\dontrun{}`: RealGM serves its pages behind a
Cloudflare JavaScript challenge, so the functions read them through headless
Chrome (`chromote`, in Suggests), which CRAN machines do not have.

All other networked examples are in `\donttest{}`. Without network access
the ESPN, `load_*()`, CollegeBasketballData, Torvik, G League and Fox
functions return an empty data frame with a warning. The international
families raise `hoopR_asset_fetch`, and EuroLeague and the officiating
functions `hoopR_fetch_error`, classed conditions that name the URL; their
examples are wrapped in `try()`. Without an API
key, as on CRAN, the CollegeBasketballData examples stop at once with a
message inside `try()`.

`update_mbb_db()`, `update_nba_db()` and `update_nba_stats_db()` no longer
default to the working directory: `dbdir` now defaults to
`tools::R_user_dir("hoopR", "data")`. No example runs them.

## Tests

Every test that needs the network is off on CRAN. Each source has an opt-in
environment variable (`ESPN_TESTS`, `NBA_STATS_TESTS`, ...) that CRAN does
not set; most of those tests also call `skip_on_cran()`, and a few rely on
the environment variable alone. The tests that run on CRAN read committed
fixtures and mock the HTTP layer. The recorded-response replay tests
(`test-*_offline.R`) call `skip_on_cran()`, and their fixtures are not in the
tarball.

## URLs

kenpom.com and the www.nba.com stats pages answer HTTP 403 to non-browser
clients (bot protection); the links work in a browser and were present in
3.1.0. The help pages name Basketball-Reference without linking to it: the
site answers automated requests (such as the incoming URL check) with HTTP
503.

## Reverse dependencies

There are no reverse dependencies on CRAN
(`tools::package_dependencies("hoopR", reverse = TRUE, which = "most")`,
and `which = "all"`, against the CRAN cloud mirror, 2026-12-11).
