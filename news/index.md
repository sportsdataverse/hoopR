# Changelog

## **hoopR 3.2.0**

#### **Breaking changes**

These change what existing code gets back from 3.1.0; each is described
in full in the sections below.

- [`load_nba_stats_player_game_logs()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  returns player rows; the team rows it used to return are in
  [`load_nba_stats_team_game_logs()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md).
  Drop and rebuild an
  [`update_nba_stats_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_stats_db.md)
  table built before this release.
- The NBA Stats wrappers default `season` to the previous season (97
  arguments), not the current one. Pass `season` to get the current
  season.
- [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  fits a different model (an intercept, `standardize = FALSE`); its
  values and player order are not comparable with earlier output.
- [`update_mbb_db()`](https://hoopR.sportsdataverse.org/reference/update_mbb_db.md),
  [`update_nba_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_db.md)
  and
  [`update_nba_stats_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_stats_db.md)
  default `dbdir` to `tools::R_user_dir("hoopR", "data")`, not the
  working directory. Pass `dbdir = "."` to keep the old location.
- [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  and
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  return the play `id` as exact character. Database tables built before
  hold rounded numeric ids; rebuild them.
- Join ids are integer: ESPN `game_id` / `athlete_id` in the roster and
  crosswalk loaders, and the NBA Stats ids in `load_nba_*_crosswalk()`.
  The live crosswalk builders
  ([`nba_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_team_crosswalk.md)
  and friends) still return character NBA Stats ids.
- [`nba_defensehub()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md),
  [`nba_boxscoresimilarityscore()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md)
  and
  [`nba_glalumboxscoresimilarityscore()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md)
  are defunct and error when called; the stats.nba.com endpoints answer
  HTTP 500 or 400 for every parameter set tried.
- [`nba_schedule()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  reads each league’s own CDN: `league_id` `"00"` (NBA, the default),
  `"10"` (WNBA) and `"20"` (G League). Any other `league_id` is an
  argument error.
- Parse warnings are real R warnings: 229 call sites that were silent
  and 174 that printed a `cli` message now raise a classed
  `hoopR_warning` naming the function.
  [`suppressMessages()`](https://rdrr.io/r/base/message.html) no longer
  hides them; use `suppressWarnings(<call>, classes = "hoopR_warning")`.
- [`nba_shot_zones()`](https://hoopR.sportsdataverse.org/reference/nba_shot_zones.md)
  classes more shots as `restricted_area` (sportsdataverse-py’s shared
  rim; see “Behavior changes”); none leave it.
- [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  defaults `league_id` to `"00"`, not an empty string.
- [`kp_opptracker()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)
  returns `off_ft_pct` and `off_ft_pct_rk` where it returned
  `off_blk_pct` and `off_blk_pct_rk`: KenPom’s page shows free throws
  there, not blocks.
- [`espn_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_injuries.md)
  and
  [`espn_mbb_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_injuries.md)
  return a row per injured player, not a row per team.
- The `SeasonHighs` and `CareerHighs` sets of
  [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  and
  [`nba_playercareerstats()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  always name the value column `STAT_VALUE`, also where the API sends
  `STATS_VALUE`.

#### **International basketball**

- New wrappers mirroring sportsdataverse-py’s international basketball
  families (same function names, arguments and columns): FIBA, Genius
  Sports, Sportradar Atrium, NBL (Rosetta), SCB (BBL), FEB, TBF, ABA,
  ACB, B.LEAGUE, BNXT, CBA, CEBL, Basketligaen, EASL, IBBA, KBL, KZS,
  LBA, LKL, P. LEAGUE+, TPBL and VTB, plus the men’s per-competition
  aliases. They share one polite transport (at least 1 s between
  requests to a host) and raise classed conditions instead of returning
  empty (but see HTTP 204 below): `hoopR_no_data`, `hoopR_asset_fetch`
  (with a `transient` field) and `hoopR_bad_request`, all inheriting
  `hoopR_error`. In all, 667 new exports (23 families plus 148
  per-competition aliases). Every route is tested at parity with
  sportsdataverse-py on the same fixtures (column names, types, every
  cell and the request sent). Python-only arguments (`return_parsed`,
  `return_as_pandas`) are not ported, and a whole-number double is
  accepted wherever sportsdataverse-py takes an integer. Live tests run
  only with `HOOPR_INTL_LIVE_TESTS=1`; Genius needs `GENIUS_PROXY` and
  CBA `CBA_PROXY`.
- The 32 `tbf_*()` functions (Turkish Basketball Federation) are
  deprecated and will be removed in a later release, as in
  sportsdataverse-py. The federation’s app API answers every request
  with HTTP 403 and a bot-check page (checked 2026-12-15), hoopR does
  not solve bot checks, and the federation publishes no other API. Each
  call warns once per session and then fails with `hoopR_asset_fetch`,
  or `hoopR_bad_request` when an argument is invalid.
- [`vtb_infobasket_pbp()`](https://hoopR.sportsdataverse.org/reference/vtb_infobasket_pbp.md)
  leaves out plays the scorer canceled (`SysStatus` 0), so made shots
  add up to the final score, and names the team of coach and bench
  fouls. `play_second` is `NA` for a play the feed puts after the end of
  its period.
- [`vtb_infobasket_box_score()`](https://hoopR.sportsdataverse.org/reference/vtb_infobasket_box_score.md)
  gives one row for a player the feed lists under two shirt numbers,
  with number and position `NA`. A game whose two entries differ in
  anything else, or sit under both clubs, is refused as a whole
  (`hoopR_asset_fetch`), play-by-play included.
- [`tbf_leaders_minutes()`](https://hoopR.sportsdataverse.org/reference/tbf_leaders_minutes.md)
  returns `value` in minutes. It was `NA` on every row, because the
  league sends a clock (`01:51:58` is 111.97).
- [`nbl_rosetta_match_pbp()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_match_pbp.md)
  lists plays in period order and keeps a play the feed sends twice
  once. A placeholder id is no longer read as a player, and the new
  `rosetta_player_id` holds the only player key of NBL1 plays from 2021
  to 2024.
  [`nbl_rosetta_match_team_box()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_match_team_box.md)
  keeps the team id when the feed sends the team as a bare id.
- [`nbl_rosetta_matches()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_matches.md)
  drops a stray preseason exhibition of another of the three leagues
  instead of refusing the season.
- [`nbl_rosetta_player_game_log()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_player_game_log.md)
  gains `sc_breakdown_double_double_value` and
  `sc_breakdown_double_double_points`.
- [`feb_standings()`](https://hoopR.sportsdataverse.org/reference/feb_standings.md)
  reads the older tables that print league points (2019-20, for one), in
  the new `league_points`.
- The new `rosetta_player_id` and `league_points` columns stand in the
  middle of their tables, so code that picks columns by position must be
  adjusted.
- [`scb_game_teams()`](https://hoopR.sportsdataverse.org/reference/scb_game_teams.md)
  corrects the 2-point and field-goal totals of BBL teams up to 2016-17,
  which the API splits between two columns, when the points confirm it.
- [`ibba_games()`](https://hoopR.sportsdataverse.org/reference/ibba_games.md)
  gives no `segev_game_id` before 2020-21: Segev has since given those
  ids to other games. An empty HTTP 200 answer of the IBBA service is a
  failed fetch (`hoopR_asset_fetch`).
- [`sportpress_game_film()`](https://hoopR.sportsdataverse.org/reference/sportpress_game_film.md)
  no longer refuses a game whose period markers name the wrong side.
- [`acb_pbp()`](https://hoopR.sportsdataverse.org/reference/acb_pbp.md)
  names turnover tag 1 (`TRAVELING`) and play code 600
  (`MINUTE_MARKER`), and
  [`acb_standings()`](https://hoopR.sportsdataverse.org/reference/acb_standings.md)
  is in table order.
- An HTTP 204 or 205 to a data request is a frame with zero rows in
  `acb_*()` and `scb_*()` (a game outside a playoff series, a box score
  before 2002-03), `feb_*()`, `ibba_*()`, `sportpress_*()`,
  `genius_*()`, `nbl_rosetta_*()` and `atrium_*()` with its league
  functions such as
  [`nbl1_schedule()`](https://hoopR.sportsdataverse.org/reference/nbl1_competition.md),
  not an error. For what a request needs first (the Atrium season list,
  the FEB token page, the SCB key page, the BNXT game lookup) it stays
  an error.
- One odd value in the answer of a league site no longer empties or
  shifts a table:
  - In the plays, box scores and lineups of `fiba_*()`, the plays of
    [`nbl_rosetta_match_pbp()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_match_pbp.md)
    and the tables of `vtb_*()`, `lba_*()` and `kzs_*()`, a list or
    object where a plain value belongs is `NA`, with a warning that
    names the game when the table is of one game. In the FIBA functions
    such a list could move the values below it to another row. Lists
    nested in a flattened record stay JSON text.
  - [`nbl_rosetta_match_pbp()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_match_pbp.md)
    reads an `action_id` sent as `"5"`, `"5.0"` or `5.0` as 5, counts
    plays that differ only in that as one, reads a period sent as
    `"1.0"`, and reads a home team sent as its id alone. An `action_id`
    that is no whole number is `NA`, with a warning.
  - [`vtb_infobasket_pbp()`](https://hoopR.sportsdataverse.org/reference/vtb_infobasket_pbp.md)
    and
    [`vtb_infobasket_game_staff()`](https://hoopR.sportsdataverse.org/reference/vtb_infobasket_game_staff.md)
    find the player and the team when the feed sends ids as text or with
    decimals (`"12"`, `"12.0"`, `12.0`).
  - In the FIBA functions a count sent as text with a decimal (`"12.0"`)
    is that whole number. An id sent that way is still `NA`.
  - When reading a body fails in `aba_*()`, `acb_*()`, `fiba_*()`,
    `nbl_rosetta_*()`, `sportpress_*()` or `tbf_*()`, the frame with
    zero rows now comes with a warning.
  - [`nbl_rosetta_next_matches()`](https://hoopR.sportsdataverse.org/reference/nbl_rosetta_next_matches.md)
    gives the division and conference of an NBL1 team by name
    (`"South Men"`) instead of as JSON text.
- [`vtb_league_seasons()`](https://hoopR.sportsdataverse.org/reference/vtb_league_seasons.md)
  gives the English season name and abbreviation as text again. The
  league’s API now sends each in Russian and English, and the columns
  held the JSON text of both.
- [`acb_competition_current()`](https://hoopR.sportsdataverse.org/reference/acb_competition_current.md),
  [`acb_competition_editions()`](https://hoopR.sportsdataverse.org/reference/acb_competition_editions.md),
  [`acb_competition_rounds()`](https://hoopR.sportsdataverse.org/reference/acb_competition_rounds.md)
  and
  [`acb_competition_weeks()`](https://hoopR.sportsdataverse.org/reference/acb_competition_weeks.md)
  return the Liga when no `competition_ids` is given. ACB’s API answers
  an empty list without an id, so they returned nothing by default.
- The Genius league functions ask again for a game whose page named no
  competition, instead of refusing it for an hour, and `sportpress_*()`
  for a finished game that came without its competition, instead of
  refusing it for the session.
- A bot-check page is refused at once (`hoopR_asset_fetch`), under any
  HTTP status, instead of being asked for again.
- The international parsers name each JSON field once per session
  instead of once per row, so a 300-row SCB season table parses in about
  1 s instead of 4.5 s (LBA, NBL and the other families that use the
  same naming helper speed up too).
- The P. LEAGUE+ parsers trim and split each distinct cell text and
  class list once per call instead of once per node, so
  [`pleague_pbp()`](https://hoopR.sportsdataverse.org/reference/pleague_pbp.md)
  for one game takes about 2 s of CPU instead of 4 s. The output is
  unchanged.
- `cba_*()` works again. The CBA host stopped accepting POST in autumn
  2026, so every route is now a GET. An empty record in a list answer
  gives no row. `CBA_DIRECT=1` uses no proxy, even when one is set.
- [`pleague_standings()`](https://hoopR.sportsdataverse.org/reference/pleague_standings.md),
  [`pleague_stat_player()`](https://hoopR.sportsdataverse.org/reference/pleague_stat_player.md),
  [`pleague_player()`](https://hoopR.sportsdataverse.org/reference/pleague_player.md)
  and
  [`pleague_player_seasons()`](https://hoopR.sportsdataverse.org/reference/pleague_player_seasons.md)
  read the page layouts the site switched to in late 2026, next to the
  older ones.
- [`kbl_shots()`](https://hoopR.sportsdataverse.org/reference/kbl_shots.md)
  takes each shooter’s club from the box score, because the shot chart
  can file a player under a former club. It makes one more request per
  call.
  [`kbl_score_track()`](https://hoopR.sportsdataverse.org/reference/kbl_score_track.md)
  and
  [`kbl_game_leaders()`](https://hoopR.sportsdataverse.org/reference/kbl_game_leaders.md)
  no longer refuse such a game. `clock_seconds_left` of
  [`kbl_pbp()`](https://hoopR.sportsdataverse.org/reference/kbl_pbp.md)
  is `NA` when the site gives more time than the period has.
- [`bleague_schedule()`](https://hoopR.sportsdataverse.org/reference/bleague_schedule.md)
  reads days with upcoming games, canceled games, All-Star teams or a
  team not decided yet, and an event that the season does not hold is
  `hoopR_no_data`. Foul codes 20, 21, 91, 93 and 94 of
  [`bleague_pbp()`](https://hoopR.sportsdataverse.org/reference/bleague_pbp.md)
  have names.
- [`easl_pbp()`](https://hoopR.sportsdataverse.org/reference/easl_pbp.md)
  gains `clock` and `clock_seconds`, the time left in the period. The
  server sends it since late 2026.
- `aba_*()` match functions read games they refused: double overtimes, a
  team +/- with a decimal or in scientific notation, a player row
  without paint, second-chance and fast-break points, no “game finished”
  line, or a wrong running score while every play is there.
  [`aba_pbp()`](https://hoopR.sportsdataverse.org/reference/aba_pbp.md)
  warns when the site’s running score or made shots miss the final
  score. `plus_minus` of
  [`aba_box_teams()`](https://hoopR.sportsdataverse.org/reference/aba_box_teams.md)
  is a double, and calls in a row for one game parse its page once.
  [`aba_calendar()`](https://hoopR.sportsdataverse.org/reference/aba_calendar.md)
  and
  [`aba_standings()`](https://hoopR.sportsdataverse.org/reference/aba_standings.md)
  read canceled games, forfeits and provisional tables. Requests are at
  least 2 seconds apart, as the sites ask.
- [`euroleague_game_pbp()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_pbp.md)
  gains `clock` and `clock_seconds`, the time left in the period, and
  numbers each overtime (`quarter` 5, 6, 7; all were 5). `round` of
  [`euroleague_game_header()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_header.md)
  is an integer. Requests are 4 seconds apart over both hosts, and an
  error sent with HTTP 200 is refused.
- [`lba_calendar()`](https://hoopR.sportsdataverse.org/reference/lba_calendar.md)
  takes a `stage` of the playoffs (5 quarterfinals, 6 semifinals, 7
  finals) and reads playoff rounds (2001 = game 1 of the quarterfinals).
  A round that several stages share needs its stage, and a finished
  championship without a round says which rounds it has.
  [`lba_box_score()`](https://hoopR.sportsdataverse.org/reference/lba_box_score.md)
  lists a player who changed clubs once when the two clubs meet, for the
  club whose points and minutes prove it; one who did not play is left
  out, and a game that proves neither club is refused. A 403 is not
  retried.
- [`sportality_pbp()`](https://hoopR.sportsdataverse.org/reference/sportality_pbp.md)
  reads a game in which a team rebound names a player of the other team
  (the name is dropped) or a play was entered after the game-end line.
  [`sportality_schedule()`](https://hoopR.sportsdataverse.org/reference/sportality_schedule.md)
  reads fixtures without a date, and the season directory is read under
  its new key. `team_number` and `pno` of
  [`sportality_player_box()`](https://hoopR.sportsdataverse.org/reference/sportality_player_box.md)
  moved next to `pos`.
- An HTTP 400 or 422 of the KBL and EASL servers is `hoopR_bad_request`,
  as in most other families. It was `hoopR_asset_fetch`.
- In most international families an answer that is only an error code
  and a message is refused as that HTTP status would be, and a bare JSON
  value as a failed fetch (`hoopR_asset_fetch`), even when it comes with
  HTTP 200. So is a B.LEAGUE page that is not HTML.

#### **EuroLeague and EuroCup (`euroleague_*`)**

- New EuroLeague / EuroCup family, `euroleague_*()` (15 functions),
  wrapping the keyless, unofficial Competition Engine
  (`api-live.euroleague.net` v2 + v3) and live
  (`live.euroleague.net/api`) APIs:
  [`euroleague_competitions()`](https://hoopR.sportsdataverse.org/reference/euroleague_competitions.md),
  [`euroleague_seasons()`](https://hoopR.sportsdataverse.org/reference/euroleague_seasons.md),
  [`euroleague_rounds()`](https://hoopR.sportsdataverse.org/reference/euroleague_rounds.md),
  [`euroleague_clubs()`](https://hoopR.sportsdataverse.org/reference/euroleague_clubs.md),
  [`euroleague_people()`](https://hoopR.sportsdataverse.org/reference/euroleague_people.md),
  [`euroleague_games()`](https://hoopR.sportsdataverse.org/reference/euroleague_games.md),
  [`euroleague_game_stats()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_stats.md),
  [`euroleague_game_report()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_report.md),
  `euroleague_standings(kind =)`, `euroleague_player_stats(mode =)`,
  `euroleague_team_stats(mode =)`,
  [`euroleague_game_points()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_points.md)
  (the shot chart, in centimeters from the hoop),
  [`euroleague_game_pbp()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_pbp.md),
  [`euroleague_game_boxscore()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_boxscore.md)
  and
  [`euroleague_game_header()`](https://hoopR.sportsdataverse.org/reference/euroleague_game_header.md).
  They mirror sportsdataverse-py’s `euroleague_*` wrappers (same
  arguments, defaults and snake_case columns) and raise the classed
  `hoopR_no_data` / `hoopR_invalid_request` / `hoopR_fetch_error`
  conditions on a failed request; the live API’s empty “no such game”
  answer is a zero-row tibble with the documented columns. Wrap-only:
  payloads are not redistributed as release assets.

#### **Warnings and errors from wrappers**

- 277 [`tryCatch()`](https://rdrr.io/r/base/conditions.html) blocks had
  a `warning =` handler (195 of them empty), so any warning raised while
  parsing (a coercion NA, a short-variable row-name notice) stopped the
  parse and the wrapper returned an empty or half-built result, silently
  when the handler was empty. Their bodies now run inside
  `.hoopR_with_warnings()`, which re-raises each warning as a classed
  `hoopR_warning` reading `<function>(): <message>` and lets the body
  finish. The original warning’s classes are kept, so
  `suppressWarnings(classes = ...)` filters still match. A warning
  raised in an internal helper names the exported function you called.
- The 126 `.try_catch()` blocks (the ESPN wrappers moved to it earlier
  in this release) use the same helper: 34 of them dropped warnings and
  92 printed them as messages through `.report_api_warning()`.
  `.try_catch()` and `.report_api_warning()` are removed.
- What you see changes: 229 call sites that were silent and 174 that
  printed a `cli` message now raise a real R warning. Code that hid them
  with [`suppressMessages()`](https://rdrr.io/r/base/message.html) needs
  `suppressWarnings(<call>, classes = "hoopR_warning")`.
- Eight error handlers in the international families that re-raised a
  parse failure without its cause now keep it (`parent = e`, or the
  parser’s message appended).
- An HTTP error answer from CollegeBasketballData no longer comes back
  as data. A key below the endpoint’s tier (401) or a used-up monthly
  allowance
  429. used to be parsed like a normal response, so every `cbbd_*()`
       function returned a one-row `hoopR_data` tibble holding the error
       `message` and reported nothing; a server error’s HTML page failed
       with a JSON parse error that hid the status. The shared request
       helpers now check the status before parsing and raise a classed
       `hoopR_http_error` (also a `hoopR_fetch_error`) naming the
       status, the endpoint and CBBD’s `message`, which the function’s
       error handler reports. The NBA Stats
       ([`request_with_proxy()`](https://hoopR.sportsdataverse.org/reference/request_with_proxy.md)),
       Bart Torvik, Basketball-Reference and HoopsHype / Spotrac /
       NBADraft.net helpers check it the same way. A 200 response,
       including an empty `[]`, is parsed as before.
- The wrappers that make their own request check the status the same
  way:
  [`espn_mbb_wp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_wp.md),
  [`espn_nba_wp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_wp.md),
  [`nba_draftboard()`](https://hoopR.sportsdataverse.org/reference/nba_draftcombinestats.md),
  [`nba_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md),
  [`nba_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md),
  [`nba_schedule()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md),
  [`nba_todays_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md),
  [`nbagl_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nbagl_live_pbp.md),
  [`nbagl_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nbagl_live_boxscore.md),
  [`ncaa_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_teams.md),
  [`rotowire_injuries()`](https://hoopR.sportsdataverse.org/reference/rotowire_injuries.md)
  and
  [`torvik_ncaa_results()`](https://hoopR.sportsdataverse.org/reference/torvik_ncaa_results.md).
  An error answer used to be parsed, so they reported a JSON or column
  error that hid the status (a 401 or 500). They now report
  `HTTP <status> from <url>`. The ESPN, Fox and crosswalk helpers that
  check the status with
  [`check_status()`](https://hoopR.sportsdataverse.org/reference/check_status.md)
  raise the same `hoopR_http_error` (as does
  [`nba_data_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_data_pbp.md)),
  so their report names the status and URL instead of “The API returned
  an error”; a 2xx answer other than 200 (204, 206) is no longer an
  error there. The CDN wrappers among them and
  [`ncaa_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_teams.md)
  now also run their body inside `.hoopR_with_warnings()`, so a parse
  warning names the function.
- A season loader such as
  [`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md)
  or
  [`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md)
  says “no data for season” only when that season’s file is not
  published. A download that failed for another reason used to be
  reported a second time as missing data. Every `load_*()` loader given
  a `dbConnection` now writes nothing when no file was read. Some
  created an empty table and others stopped with a database error (“`x`
  must be character or SQL”) that hid the failed download.

#### **Behavior changes**

- [`nba_possession_lineups()`](https://hoopR.sportsdataverse.org/reference/nba_possession_lineups.md)
  picks the home and away teams as sportsdataverse-py’s
  `_pick_home_away()` does: the pair of two different teams with the
  most rows filed under their own side, ties to the smaller id. It took
  the first row of each side, so one row the feed files under the wrong
  side could make both sides the same team. A game whose sides never
  show two different teams now returns no possessions, as in
  sportsdataverse-py.

- [`nba_shot_zones()`](https://hoopR.sportsdataverse.org/reference/nba_shot_zones.md)
  puts a two in the `restricted_area` by sportsdataverse-py’s shared rim
  (sportsdataverse-py
  [\#1588](https://github.com/sportsdataverse/hoopR/issues/1588)): under
  4 ft by the whole-foot `shot_distance` where it reads 3 or under or 5
  or over, else by the exact `x_legacy` / `y_legacy` distance, and with
  no location by a dunk, layup, tip-in or finger-roll `sub_type`. In the
  2026-27 season so far (329 games) restricted-area attempts rise from
  14,884 to 16,130; none leave. R matches Python on every row of the
  1997-98, 2001-02, 2010-11 and 2026-27 NBA seasons.

- [`load_nba_stats_player_game_logs()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  now returns one row per player-game, with `player_id`, `player_name`
  and `fantasy_pts`. Until 2026-11-13 the `nba_stats_player_game_logs`
  release held team rows; those moved to
  [`load_nba_stats_team_game_logs()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md).
  A database table written by
  `update_nba_stats_db(datasets = "player_game_logs")` before this
  release holds team rows: drop `nba_stats_player_game_logs` and rebuild
  it, adding `"team_game_logs"` (now a valid
  [`update_nba_stats_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_stats_db.md)
  dataset).

- The ESPN release loaders, the NBA and MBB crosswalk loaders and
  [`load_ncaa_mbb_rapm()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  /
  [`load_ncaa_mbb_rapm_within_team()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  no longer return an empty table when called with their default season
  before that season is published. The default,
  `most_recent_*_season()`, rolls over before every release tag has its
  file (on 2026-11-04 the standings, MBB crosswalk and NCAA RAPM tags
  stopped at 2026); the loader now checks that the file exists and, if
  not, reads the newest published season with a message, as wehoop and
  fastRhockey do. An explicit request for an unpublished season is kept
  as asked
  ([\#261](https://github.com/sportsdataverse/hoopR/issues/261)).

- [`load_mbb_officials()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  accepts 2003-2024 (except 2010) and
  [`load_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  2003-2024: those seasons are published and were refused by the loader
  floors. After the 2026-11-13 backfill every one of them is also
  published as `.rds`, so they no longer need arrow. The same backfill
  published
  [`load_mbb_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  2003-2024 (ESPN’s single-season player rows are sparse before
  about 2010) and
  [`load_nba_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  /
  [`load_nba_officials()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  1994-2001, and a new ESPN scrape published
  [`load_nba_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  1994-2001; the loaders now accept them. The NBA crosswalk floors were
  already 2002, as published
  ([\#261](https://github.com/sportsdataverse/hoopR/issues/261),
  mirroring sportsdataverse-py#1091).

- [`update_mbb_db()`](https://hoopR.sportsdataverse.org/reference/update_mbb_db.md),
  [`update_nba_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_db.md)
  and
  [`update_nba_stats_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_stats_db.md)
  no longer write to the working directory by default. `dbdir` now
  defaults to the per-user data directory
  `tools::R_user_dir("hoopR", "data")` (created on first use, with a
  message naming it). To keep using a database in the working directory,
  pass `dbdir = "."`.

- The NBA Stats wrappers now default `season` to the previous season. 97
  season arguments defaulted to the current one,
  `year_to_season(most_recent_nba_season() - 1)`, which stats.nba.com
  answers with empty tables until that season’s games begin. On
  2026-10-05 the current season, 2026-27, left
  [`nba_leaguedashplayerstats()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
  [`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md)
  and
  [`nba_teamgamelogs()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)
  empty; the previous season returns 582, 2,460 and 82 rows. They now
  default to `year_to_season(most_recent_nba_season() - 2)`. Pass
  `season` for the current season.
  [`most_recent_nba_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_season.md)
  rolls over in October, so from July to September the default is two
  seasons back from the one just finished. Unchanged:

  - the schedule functions
    ([`nba_schedule()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md),
    [`nba_scheduleleaguev2int()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md),
    [`nbagl_schedule()`](https://hoopR.sportsdataverse.org/reference/nbagl_schedule.md)),
    because a schedule is published before its season starts;
  - the draft and draft-combine functions, whose default
    (`most_recent_nba_season() - 1`) is already the latest completed
    draft;
  - [`nba_teams()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md),
    which reads the current season’s standings (they list all 30 teams
    before the season starts);
  - fixed defaults such as `"2020-21"` and `"22022"`.

  wehoop’s WNBA Stats wrappers use the same previous-season rule, as
  does sportsdataverse-py. The examples and live tests pass the previous
  season too. The
  [`nba_playoffpicture()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md)
  error hint now names `season_id`, the argument it takes, and the
  [`nba_drafthistory()`](https://hoopR.sportsdataverse.org/reference/nba_draftcombinestats.md)
  live test passes `season` rather than an unknown `season_year`, which
  was silently ignored.

- [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  now fits the same model as sportsdataverse-py (a ridge with an
  intercept, on unstandardized player indicators; glmnet and sklearn
  scale and choose the penalty differently), so its values and player
  order change:

  - It fits an intercept. Without one, the league-average points per
    possession leaked into the player coefficients: on the 2025-26
    regular season the possession-weighted mean O-RAPM was +11.4 and
    D-RAPM -11.1. The average O-RAPM and D-RAPM over players are now 0
    (the data do not fix each block’s level; the penalty does).
    Possession-weighted means are not fixed by the model; on 2025-26
    they were +0.30 and +0.07.
  - It no longer standardizes the indicators (`standardize = FALSE`).
    glmnet’s default rescaled each player column, which shrank
    low-minute players less and, with the intercept, made
    cross-validation choose a penalty five times heavier.

  On the 2025-26 regular season, for players with 1,000+ offensive
  possessions, the correlation of `rapm` with sportsdataverse-py’s fit
  rises from 0.960 to 0.989, and with
  [`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
  RAPM from 0.955 to 0.986. The player order is not the same as before
  (Spearman 0.94 for those players, 0.83 for everyone), so earlier
  [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  output is not comparable. Constant `points` (including a single
  possession), or the same ten players on every possession, now returns
  all-zero player values instead of an error, possessions with missing
  `points` are dropped like those with a missing lineup slot, and tiny
  inputs fall back to a fixed `lambda` instead of erroring: silently
  with fewer than 3 possessions (too few for cross-validation), and with
  a warning when cross-validation fails on 3 or more.

- [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  takes `alpha`, a ridge penalty to fit at instead of the one
  cross-validation picks. At the same `alpha` it returns the same
  ratings as sportsdataverse-py, whose default is one fixed penalty for
  every NBA season, about 2682.7.

- [`spotrac_team_cap()`](https://hoopR.sportsdataverse.org/reference/spotrac_team_cap.md)
  returns 30 team rows and the league average, and reads each allocation
  as one amount. Spotrac’s table now carries two advertisement rows
  (they came back as empty rows, 33 in all) and appends each
  allocation’s share of the cap (`$108,246,871 (68.5%)`), which
  `active_cap`, `dead_cap`, `cap_holds` and `top_3` read as one
  run-together number (`10824687168.5`).

#### **New data loaders**

- [`load_nba_stats_team_game_logs()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  reads the new `nba_stats_team_game_logs` release: one row per
  team-game from stats.nba.com `leaguegamelog`, 1996-97 onward.
- Eight new loaders read the `mbb_groups` and `nba_groups` releases on
  sportsdataverse-data, which record conference and division membership
  as it was each season rather than back-applying today’s alignment:
  [`load_mbb_groups()`](https://hoopR.sportsdataverse.org/reference/load_mbb_groups.md)
  /
  [`load_nba_groups()`](https://hoopR.sportsdataverse.org/reference/load_mbb_groups.md)
  (one row per lineage, with one `group_id` kept across renames),
  [`load_mbb_group_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_group_seasons.md)
  /
  [`load_nba_group_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_group_seasons.md)
  (names, parent group and member count as of each season),
  [`load_mbb_group_aliases()`](https://hoopR.sportsdataverse.org/reference/load_mbb_group_aliases.md)
  /
  [`load_nba_group_aliases()`](https://hoopR.sportsdataverse.org/reference/load_mbb_group_aliases.md)
  (the names and ids ESPN, NCAA, KenPom and NBA Stats use for each
  group) and `load_mbb_team_group_seasons(seasons)` (2002 onward) /
  `load_nba_team_group_seasons(seasons)` (1971 onward), one row per team
  per season. Seasons are ending years. The loaders read parquet, not
  the tags’ csv copies, so `team_id` stays character.
- Four more loaders read the provider alias tables in the same releases:
  [`load_mbb_team_aliases()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_aliases.md)
  /
  [`load_nba_team_aliases()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_aliases.md)
  map a Fox, Yahoo, CBS, 247Sports, On3, KenPom, Torvik, NCAA or NBA
  Stats team id or name to the ESPN `team_id`, and
  [`load_mbb_player_aliases()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_aliases.md)
  /
  [`load_nba_player_aliases()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_aliases.md)
  map an NCAA, Fox, Yahoo, KenPom or NBA Stats player id to the ESPN
  `athlete_id`. Each row carries the seasons it holds (`valid_from` /
  `valid_to`), how it was matched and where it came from.
- Seven loaders for tables sportsdataverse-data builds from the
  published play-by-play, box scores, officials and shots, named as in
  sportsdataverse-py:
  [`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md)
  /
  [`load_mbb_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_official_seasons.md)
  (how the games each official worked were played),
  [`load_nba_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_team_splits.md)
  /
  [`load_mbb_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_team_splits.md)
  and
  [`load_nba_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_player_splits.md)
  /
  [`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md)
  (transition, second-chance, points-off-turnover and shot-zone splits
  by game), and
  [`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)
  (every NBA shot since 1996-97 with the ten players on the court).
- Six loaders for NBA releases only the Python package could read:
  [`load_nba_game_on_off()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_on_off.md)
  (the team’s results with each player on and off the floor),
  [`load_nba_game_stints()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_stints.md)
  (each stretch a player was on the floor) and
  [`load_nba_game_units()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_units.md)
  (every unit of one to five teammates), all since 1996-97;
  [`load_nba_stats_game_rotations()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_rotations.md)
  and
  [`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md)
  (the league’s rotations since 2015-16 and hustle statistics since the
  2016 playoffs, by game); and
  [`load_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/load_nba_injuries.md)
  (ESPN’s injury list, saved daily since September 8, 2026). The Python
  twins have the same names.
- Four loaders for the NBA G League since 2009-10:
  [`load_nbagl_stats_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_schedule.md),
  [`load_nbagl_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_pbp.md),
  [`load_nbagl_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_possessions.md)
  and
  [`load_nbagl_stats_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nbagl_stats_lineups.md)
  (the ten players on the floor for every play). Every season was
  checked against its box scores.
- [`load_ncaa_mbb_linescore()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_linescore.md),
  [`load_ncaa_mbb_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_linescore.md)
  and
  [`load_ncaa_mbb_officials()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_linescore.md)
  read three new releases of stats.ncaa.org men’s college basketball
  games: points by period, both teams’ statistics by period, and the
  officials who worked each game. The first season is 2027 (2026-27).
  The Python twins have the same names.
- [`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md)
  reads the new `mbb_adjusted_breakdowns` release: shooting, shooting
  allowed, offensive rebounds allowed and opponents’ share of threes for
  every men’s Division I team, adjusted for the opponents it played,
  2005 to 2026.
- [`load_mbb_head_coaches()`](https://hoopR.sportsdataverse.org/reference/load_mbb_head_coaches.md)
  (2010 to 2026) and
  [`load_mbb_assistant_coaches()`](https://hoopR.sportsdataverse.org/reference/load_mbb_assistant_coaches.md)
  (2013 to 2026) read two new releases of men’s college basketball
  coaches: each head coach with the games of each spell, and each team’s
  assistants. Part of the first table and all of the second come from
  Wikipedia, so both are under CC BY-SA 4.0: credit Wikipedia and
  SportsDataverse. The Python twins have the same names.
- [`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md)
  reads the new `ncaa_mbb_blended_rating` release: one rating per men’s
  college basketball player per season, 2013 onward, in points per 100
  possessions against an average Division I player, from the box score
  and on-court results together, with its offense and defense parts.
  Players under 1,000 possessions are listed without a rating. The
  Python twin has the same name.
- Four loaders for three new NBA releases.
  `load_nba_stats_shooting(seasons, table)` (`nba_stats_shooting`) reads
  one of nine tables: makes and attempts by zone of the floor for
  players and teams, own and opponent (1996-97 on), and tracked shots
  and shots defended (2013-14 on).
  [`load_nba_best_stretches()`](https://hoopR.sportsdataverse.org/reference/load_nba_best_stretches.md)
  holds every player’s regularized plus-minus over each run of one to
  five seasons from 1996-97, and
  [`load_nba_players_from_college()`](https://hoopR.sportsdataverse.org/reference/load_nba_players_from_college.md)
  /
  [`load_nba_college_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_players_from_college.md)
  link men’s college seasons to the NBA draft and NBA careers. The
  Python twins have the same names.
- [`load_nba_stats_l2m()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_l2m.md)
  reads every play the NBA reviewed in a Last Two Minute report, with
  its grade (`nba_stats_l2m`, 2018 on), and
  [`load_nba_stats_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_referee_assignments.md)
  the crew announced for each game (`nba_stats_referee_assignments`,
  2015 on; the 12 games of April 3, 2019 are missing at the source).
  Both take the season’s START year.
- [`nba_l2m()`](https://hoopR.sportsdataverse.org/reference/nba_l2m.md)
  fills `pos_id` for 2026-27 reports, which spell that field another
  way.
- Sixteen loaders for the NBA release tags that had none, with the
  names, arguments and season floors of their sportsdataverse-py twins:
  [`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md)
  (`nba_stats_synergy`, 2015 on; `season_type`, `per_mode`,
  `type_grouping` and `play_type` pick among the 72 files of a season),
  [`load_nba_stats_hustle_player()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md)
  /
  [`load_nba_stats_hustle_team()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md)
  (`nba_stats_hustle`, 2015 on),
  [`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md)
  /
  [`load_nba_stats_matchups_rollup()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md)
  (`nba_stats_matchups`, 2017 on;
  `load_nba_stats_matchups(season_type = "playoffs")` reads the playoff
  pairs and `NULL` both, left out the regular season; on the 2024-25
  `totals` files, read 2026-12-15, 4,262 playoff and 141,255
  regular-season pairs match the Python loader column for column),
  [`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md)
  (`nba_stats_game_matchups`, 2017 on),
  [`load_nba_stats_injury_report()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_injury_report.md)
  (`nba_stats_injury_report`, the league’s official injury reports, 2018
  on), the five draft-combine tables
  [`load_nba_stats_draft_combine_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md)
  / `_anthro()` / `_drills()` / `_spot_shooting()` /
  `_nonstationary_shooting()` (`nba_stats_draft_combine`, 2000 on),
  [`load_nba_stats_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_metric_curves.md)
  (FG% by shot distance) and
  [`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md)
  (rolling shooting form), both 1996 on, and
  [`load_nba_stats_team_strength()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_team_strength.md)
  (adjusted team ratings, strength of schedule, pace and the four
  factors, each with its rank, percentile and sample), 1996 on. Like
  every `load_nba_stats_*()` loader they take the season’s START year.
  Two more take END years:
  [`load_nba_depthcharts()`](https://hoopR.sportsdataverse.org/reference/load_nba_depthcharts.md)
  (`espn_nba_depthcharts`, daily ESPN depth-chart snapshots, 2027 on)
  and
  [`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md)
  (`nba_current_impact`, weekly as-of player impact ratings, 2007 on). A
  file missing inside a published season (no playoffs file yet) is
  skipped quietly; a season with no file at all warns.
- Eight loaders for the NBA model releases of hoopR-nba-stats-data, with
  the names, columns and season floors of their sportsdataverse-py twins
  (seasons are END years):
  [`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md)
  (one row per shooter per season: makes and points above the shot-make
  model, regressed shooting talent, shot-selection quality) and
  [`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md)
  (one row per field-goal attempt with `xfg` / `xpoints`), both from
  `nba_shot_value`, 1997 on;
  [`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)
  (`nba_tracking_value`, player-tracking value over a role-bucket
  expectation, 2014 on);
  [`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md)
  (`nba_playtype`, opponent-adjusted team efficiency by Synergy play
  type, 2016 on); and
  [`load_nba_play_context_team()`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md)
  / `_lineup()` / `_player()` / `_shots()` (`nba_play_context`,
  regular-season transition and halfcourt splits, 1997 on). The
  shot-make model’s `xfg` is not validated before 2018-19.
- Four loaders for the season tables hoopR-mbb-data and hoopR-nba-data
  build from the box scores and the shots, named as in
  sportsdataverse-py (seasons are END years):
  [`load_mbb_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_mbb_rolling_windows.md)
  (every Division I shooter’s field-goal and three-point percentage over
  his last 50 and 200 attempts, 2006 on),
  [`load_ncaa_mbb_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_metric_curves.md)
  (field-goal percentage by shot distance for the league, each team and
  each player, 2019 on), and
  [`load_mbb_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_mbb_percentiles.md)
  (2005 on) /
  [`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md)
  (1994 on), the 1st to 99th percentile of a season’s team-games for 24
  box-score rates.
- [`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md)
  shows how each game adds up to a men’s college team’s
  opponent-adjusted rating in
  [`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md):
  one row per team per game with the game’s efficiency, the opponent’s
  rating, the home edge, the game’s own adjusted margin, its share of
  the season `adj_em` (`contribution_em`) and how far it moved it
  (`loo_influence`). The two tables agree to about 0.001, except in 2021
  (up to 0.03) and when one file of the current season was rebuilt after
  the other. Seasons 2005 on (END years), the same table as in
  sportsdataverse-py; needs `arrow`.
- Eight loaders for published releases that only sportsdataverse-py
  could read, with the same names and columns. Seven load the tracking
  data behind nba.com’s “Inside the Game” (seasons are START years):
  [`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md)
  (every scored dunk, 2024-25 on),
  [`load_nba_stats_handle_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_handle_scores.md)
  (ball-handling segments scored 60 or higher, 2025-26 on),
  [`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md)
  (expected and actual shooting per qualified shooter, 2025-26 on),
  [`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)
  (zone use and results per team, 2025-26 on), and the postgame reports’
  [`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
  [`load_nba_stats_game_report_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_shots.md)
  and
  [`load_nba_stats_game_report_spotlights()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_spotlights.md)
  (2026-27 on).
  [`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md)
  loads ESPN’s Basketball Power Index with its projections (END years,
  2017 on, no 2021; needs `arrow`).

#### **Game story**

- [`nba_game_story()`](https://hoopR.sportsdataverse.org/reference/nba_game_story.md)
  and
  [`mbb_game_story()`](https://hoopR.sportsdataverse.org/reference/nba_game_story.md)
  turn the play-by-play and box scores of one or many games into six
  tibbles that explain the result: the winner’s edges in points (the
  four factors, which add up to the margin exactly, and the box’s point
  splits), the play with the largest win-probability swing (`wp_delta`
  where the plays carry it, else the winner’s score that put it ahead
  for good), the score by period, each side’s longest unanswered run and
  each side’s leading scorer. Same columns as sportsdataverse-py’s
  [`nba_game_story()`](https://hoopR.sportsdataverse.org/reference/nba_game_story.md);
  a parity test replays its output on five real games and four edited
  copies of them.

- A row whose `game_id` is NA, NaN, or a blank, whitespace-only or
  non-numeric string belongs to no game: the game story drops it, with
  one warning that counts the dropped rows per input, as
  sportsdataverse-py does. A blank or non-numeric string id used to slip
  past the drop and its count.

- The game story and the second-chance functions read each game’s plays
  in the corrected order the releases carry (`order_index`), as
  sportsdataverse-py does, and in `game_play_number` order only where a
  play of the game lacks a distinct one. ESPN writes some plays late, so
  in `game_play_number` order the running score steps back. That order
  moved plays in 417 of 435 NBA games in 2026-27 and 88 of 6,275 men’s
  college games in 2025-26; longest runs change in 81 and 3 of them, the
  second-chance box in 54 and 8. A parity test replays four of those
  games in seven cases.

#### **Second-chance stats**

- [`nba_second_chance_plays()`](https://hoopR.sportsdataverse.org/reference/nba_second_chance_plays.md)
  /
  [`mbb_second_chance_plays()`](https://hoopR.sportsdataverse.org/reference/nba_second_chance_plays.md)
  tag every play with its possession, offense, chance number and the
  second-chance flags (`is_second_chance_play`: after the possession’s
  first offensive rebound, team rebounds included).
  [`nba_team_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_box.md)
  and
  [`nba_player_second_chance_box()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_box.md)
  (and their `mbb_` twins) count the offense’s second-chance field
  goals, threes, free throws (technical free throws included), points
  and assists per team (with the opponent’s) and per shooter / passer;
  [`nba_team_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_team_second_chance_season.md)
  and
  [`nba_player_second_chance_season()`](https://hoopR.sportsdataverse.org/reference/nba_player_second_chance_season.md)
  sum them per season. They work on a game in progress and need no
  network. Same columns and values as sportsdataverse-py’s
  `nba_second_chance` module; a parity test replays its output on ten
  real games (NBA and men’s college, overtime, a technical free throw in
  a window, a feed that marks no free throw a shooting play) in nine
  cases, and the four reference-counted games match their counts. Where
  the two differ (inputs the releases never carry): a play without a
  `game_id` belongs to no game here, with a warning; a game whose first
  play lacks its team ids takes them from a later play; and a `NaN`
  number reads as missing.
- Second-chance fixes from sportsdataverse-py
  [\#1430](https://github.com/sportsdataverse/hoopR/issues/1430) and
  [\#1431](https://github.com/sportsdataverse/hoopR/issues/1431), which
  settle hoopR#290’s review: a possession ends with its period, so a
  play before a period’s first play that names an offense (a technical
  free throw) belongs to none; a free throw names the offense by its
  play type, so the college feeds that mark every free throw
  `shooting_play` false (332 men’s 2024-25 games) change the offense on
  a trip and open no window on the dead-ball rebound between free
  throws; a team’s `sc_pts` reads the score the offense keeps (a stale
  dip it recovers from adds nothing, a rescinded score counts nowhere, a
  stretch written with the sides’ scores swapped is put back); a
  supplied player box with no rows gives no rows; and a `season` /
  `season_type` that is not a whole number (2.5, `NaN`) stops. The
  parity test adds NBA 401810108 and men’s college 401824858, 401829458
  and 401827664 (2025-26).

#### **Canonical play-by-play (ports of sportsdataverse-py)**

- [`ncaa_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_canonical.md)
  gives the NCAA men’s play-by-play the names the NBA play-by-play uses:
  `order_index`, `possession_number`, `seconds_remaining`, the ESPN team
  ids, the offense and defense of each row and their players, and the
  `is_*` event flags.
- [`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md)
  gives the NBA Stats play-by-play the NCAA’s names: each side’s team
  id, the posted score carried forward, the free-throw, foul, turnover,
  timeout and challenge classes, the assister’s name and id, `is_paint`,
  and the on-floor ten in both orientations (`off_player_n_id` /
  `def_player_n_id`, `home_n_player_id` / `away_n_player_id`).
- [`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md)
  puts each possession’s offense, defense, `is_transition` and
  `is_garbage_time` on its play-by-play rows, with the NCAA’s
  event-level `is_second_chance` and `is_from_turnover`.
- [`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)
  gives the NCAA men’s possessions the NBA possessions release’s names:
  the ESPN team ids, `is_home_offense`, the players by role, the order
  range and clock, each side’s score before the possession, the
  offense’s box (`fg2a`..`tov`, `points`) and logical flags. A team
  rebound the shooting team takes after its own miss
  (`Deadball Rebound`) counts as an offensive rebound; the defense’s
  after the offense’s missed field goal, and a defensive rebound filed
  under the rebounder’s next possession, count in `dreb`
  (sportsdataverse-py
  [\#1578](https://github.com/sportsdataverse/hoopR/issues/1578)); an
  offensive rebound filed under the other team’s next possession counts
  in `oreb` of the rebounder’s possession before it, or after it when
  the next one has no shot, free throw or turnover of its own
  (sportsdataverse-py
  [\#1580](https://github.com/sportsdataverse/hoopR/issues/1580)). A
  season takes about a third of the time it did (2025-26, 878,168
  possessions: 35 s to 12 s on the same machine), with identical output.
- [`nba_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_possessions_canonical.md)
  adds the rest to the NBA and WNBA possessions: `home_team_id` /
  `away_team_id`, `is_home_offense`, `start_score_off` /
  `start_score_def`, `duration_seconds` from the change of possession,
  `is_assisted`, `first_shot_type` (the offense’s first field-goal
  attempt, in the NCAA release’s classes) and `off_player_n_id` /
  `def_player_n_id`, with `NA` for the columns the WNBA release lacks.
- [`ncaa_pbp_shot_locations()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_shot_locations.md)
  pairs each NCAA field goal with its shot-chart shot, by time and then
  by shooter sequence, and adds `shot_x`, `shot_y`, `shot_distance`,
  `shot_zone` and `shot_match`.
- All six are ports of the `sportsdataverse-py` functions of the same
  names, and their tests check the values against `sportsdataverse-py`’s
  output on the same release rows.

#### **ESPN**

- The ESPN player functions return the player’s statistics. They came
  back empty or `NA`, because the parsers expected another layout than
  ESPN sends:

  - [`espn_nba_player_gamelog()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_player_overview.md)
    and
    [`espn_mbb_player_gamelog()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_player_overview.md)
    have one row per game, with the game, the opponent and one numeric
    column per statistic (`points`, `total_rebounds`,
    `field_goals_made`, …).
  - `espn_*_player_splits()` has one row per split (month, opponent,
    arena, …), and `espn_*_player_overview()` fills its statistics, last
    games and fantasy outlook.
  - `espn_*_player_stats_v3()` has a tibble per category ESPN sends
    (averages, totals, misc totals), with one row per season and team.
    The element names are ESPN’s; the old ones are kept but stay empty.
  - `espn_*_player_statisticslog()` has a row per season total and per
    team, `espn_*_player_eventlog()` adds `team_id` and `played`, and
    `espn_*_player_awards()` fills `name` and `description`.

- [`espn_nba_game_rosters()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  and
  [`espn_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  return the roster again. ESPN leaves a field out when it has no value
  for it (a jersey, a birthplace, a team color, the statistics link),
  and one such gap emptied the whole game. A missing field is now `NA`
  and the documented columns are always there.

  - A listed player whose ESPN profile is gone (HTTP 404) is left out
    with a warning; any other failed request is reported and the result
    is empty, so a roster is never silently short.
  - The number on the player’s profile is in `athlete_jersey_number`,
    now documented; `jersey` is the number on the game’s roster, which
    older games do not have.
  - `contract_active` and `contract_active_1` held a neighbouring field
    when a contract listed an expiration date.

- `espn_*_team_leaders()` ranks the players of the team and `season`
  asked for. `category` is ESPN’s key for the statistic, such as
  `pointsPerGame`. `rank` is ESPN’s order, which puts players with
  enough games first.

- `espn_*_team_injuries()` reads the league’s injury report, because
  ESPN’s page for one team is always empty.

- [`espn_nba_conferences()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_conferences.md)
  lists the conferences, with the league’s group id in
  `parent_group_id`; the ESPN list it read is empty for the NBA.

- [`espn_mbb_franchises()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_franchises.md)
  returns every franchise (1,468 in December 2026). It stopped at the
  first 200.

- [`espn_nba_transactions()`](https://hoopR.sportsdataverse.org/reference/espn_nba_transactions.md)
  returns the transactions of the year asked for (by default the current
  calendar year). ESPN sends the date, the team and a description, so
  the other columns are `NA`.

- [`espn_nba_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)
  and
  [`espn_mbb_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)
  return an empty table for a date with no games, and
  [`espn_nba_betting()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  and
  [`espn_mbb_betting()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  a game with no odds or no predictor, instead of failing.

- [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  and
  [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  return a game whose plays name fewer players than usual. They stopped
  with “‘names’ attribute \[3\] must be the same length as the vector
  \[2\]” (mostly men’s college games through 2008).

- `score_value` is 1 on a play ESPN labels a made free throw in
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md).
  ESPN ships 0 on them from 2013 to 2019 and on some in 2020, so summing
  the column missed those points.

- [`espn_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_injuries.md)
  and
  [`espn_mbb_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_injuries.md)
  return a row per injured player. They returned one row of `NA` per
  team, because ESPN nests the players under the team. `athlete_id`
  comes from the player’s page link, and `season` is the season of
  ESPN’s report, which is always the current one.

- [`espn_nba_team_schedule()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_schedule.md)
  /
  [`espn_mbb_team_schedule()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_schedule.md)
  fill the opponent, home or away, score, winner, season type and
  broadcast columns, and
  [`espn_nba_game_odds()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_odds.md)
  /
  [`espn_mbb_game_odds()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_odds.md)
  the money lines (with the opening and closing ones where ESPN has
  them). All of these were `NA`.

- `espn_*_venues()`, `espn_*_coaches()`, `espn_*_athletes_index()` and
  `espn_*_seasons()` return the details, not only ids: venue names and
  cities, coach names and teams, player names, positions and headshots,
  season dates. ESPN now lists all four as links only, so every other
  column was `NA` and `espn_*_seasons()` had one row. Each link is now
  read, ten at a time: most lists take under 5 seconds, the college
  venues up to 15 and a full college season of athletes about 45
  (`limit` reads fewer). An athlete’s `link` is the player’s page on
  ESPN.com; it was the address in ESPN’s API, which stays in `ref_url`.
  The athletes’ `team_id`, `jersey` and `status` are ESPN’s latest, not
  those of `season`, and `active` has no effect: filter by `status`.
  ESPN no longer sends a venue’s `capacity`.

- `espn_*_leaders()` fills `athlete_name` and `team_abbrev`, which were
  `NA` for the same reason.

- Where ESPN lists links only, the id in the link is read: `season` and
  `award_id` in `espn_*_player_awards()`, and `play_id` in
  `espn_*_game_probabilities()`. `espn_*_player_overview()` finds the
  next game again.

- The help pages of 21 `espn_mbb_*()` functions no longer call them
  women’s college basketball functions.

- Every ESPN play-by-play result carries `play_id`, a character copy of
  the play `id`, right after it:
  [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  the `Plays` frame of
  [`espn_mbb_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_nba_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  and
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  /
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md).
  The parsers made it only when ESPN listed the play’s participants, and
  the release assets publish only `id`. Game story and win probability
  frames use the same name. An
  [`update_mbb_db()`](https://hoopR.sportsdataverse.org/reference/update_mbb_db.md)
  /
  [`update_nba_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_db.md)
  table built before gets the column, filled from `id`, the next time a
  season is appended. A table from 3.1.0 or earlier stores `id` as a
  rounded number; it warns instead, and needs the rebuild noted above.

- ESPN wrappers no longer return an empty frame when parsing raises a
  harmless warning. Their `tryCatch(warning =)` handlers unwound the
  whole parse, so a
  [`data.frame()`](https://rdrr.io/r/base/data.frame.html) “row names
  were found from a short variable” warning made
  [`espn_nba_team_current_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_current_roster.md)
  return a 0 x 0 tibble; the warning is now re-raised naming the
  function and parsing carries on, across all 126 ESPN call sites (see
  “Warnings and errors from wrappers” above).

- [`espn_nba_game_team_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_team_linescores.md)
  /
  [`espn_mbb_game_team_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_team_linescores.md)
  (and the `athlete_id`s they feed) read the roster ESPN now serves
  inline as `entries`; they read only the old paginated `items` and
  always returned 0 rows.

- [`espn_nba_game_propbets()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_propbets.md)
  /
  [`espn_mbb_game_propbets()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_propbets.md)
  read ESPN’s prices, now nested as `{value, open}`; coercing that list
  errored and every call returned 0 rows.

- [`fox_nba_odds()`](https://hoopR.sportsdataverse.org/reference/fox_basketball_odds.md)
  /
  [`fox_mbb_odds()`](https://hoopR.sportsdataverse.org/reference/fox_basketball_odds.md)
  find the odds six-pack, which Fox now nests as a module under
  `sectionList`; they always returned 0 rows.

- The
  [`espn_mbb_game_play()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_play.md)
  /
  [`espn_mbb_game_play_personnel()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_play_personnel.md)
  examples pass the 18-digit play id as a string: as a number it was
  rounded and 404ed. The
  [`ibba_leaders()`](https://hoopR.sportsdataverse.org/reference/ibba_leaders.md)
  example quotes `stat_type = "pts"`.

- [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  the `Plays` frame of
  [`espn_nba_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_mbb_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  and
  [`helper_espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/helper_espn_nba_pbp.md)
  /
  [`helper_espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/helper_espn_mbb_pbp.md)
  now rebuild `home_score` / `away_score` from the scoring plays (in
  ESPN’s order, a made free throw shipped with `scoreValue` 0
  counting 1) and keep the rebuild only when its last row equals the
  official final. When the feed is missing scoring plays and ESPN’s
  score falls somewhere on its way to the final, the missing points are
  added where ESPN’s scores show them; otherwise ESPN’s per-play scores
  are kept. A new last column, `score_source` (`"rebuilt"` / `"patched"`
  / `"espn"`), says which. This repairs plays keyed late (ESPN’s score
  ran backwards and could end short of the final), NBA 2013-2019 free
  throws, and college neutral-site games whose scores were stored on the
  wrong side. Mirrors sportsdataverse/sportsdataverse-py#830;
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  /
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  carry the column once a season is republished.

- [`helper_espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/helper_espn_nba_pbp.md)
  /
  [`helper_espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/helper_espn_mbb_pbp.md),
  which the R creation scripts of `hoopR-nba-data` / `hoopR-mbb-data`
  run on sportsdataverse-py’s processed `json/final` payloads, no longer
  fail with “Names must be unique” on a payload whose plays already
  carry `coordinate.x.raw` / `coordinate.y.raw` (sportsdataverse-py#844
  and later). Such a payload is already transformed, so its coordinates
  are kept as they are; any other payload is transformed exactly as
  before, except that the transformed pair now puts every free throw on
  the line, matched case-insensitively: the college “MadeFreeThrow” type
  (made or missed) was transformed from ESPN’s (25, 0) (`coordinate_x` =
  +/-41.75) and now reads `coordinate_x` = +/-28, `coordinate_y` = 0, as
  in sportsdataverse-py; its raw pair still keeps ESPN’s (25, 0). A
  “MadeFreeThrow” row carrying ESPN’s “no location” sentinel (about
  -2.1e8) also lands at +/-28 on the transformed pair; its raw pair
  keeps the sentinel.
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  share the helper. Seasons already published by
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (hoopR-mbb-data) keep “MadeFreeThrow” `coordinate_x` at +/-41.75 until
  they are republished; new processing gives +/-28.

- [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  the `Plays` frame of `espn_{mbb,nba}_game_all()` and
  `helper_espn_{mbb,nba}_pbp()` add the clock, period and timeout
  columns the `load_{mbb,nba}_pbp()` releases carry: `game_play_number`,
  `time`, `clock_minutes` / `clock_seconds`, `home_timeout_called` /
  `away_timeout_called`, `half` (and NBA `qtr`, `game_half`, `period`),
  the `lag_` / `lead_` period and half columns, and `start_` / `end_`
  seconds remaining in the period (NBA: quarter and half) and game, a
  period’s last play ending at 0:00. Values equal sportsdataverse-py’s
  row for row on seven real games. The pickcenter line columns
  (`game_spread`, `home_favorite`, …), `*_team_name_alt` and
  `athlete_name_1..3` stay release-only.

- [`espn_mbb_team_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md)
  /
  [`espn_nba_team_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md)
  for a past season now build the roster from that season’s published
  player box scores
  ([`load_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  /
  [`load_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)).
  When that season’s box scores cannot be read (none published, or no
  network) they warn and return an empty roster, like the other ESPN
  wrappers, instead of today’s roster or an error. ESPN’s roster
  endpoint ignores `?season=`, so a past season used to return today’s
  roster under the past season’s label, which also fed
  [`mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_player_crosswalk.md)
  /
  [`nba_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_player_crosswalk.md).
  Mirrors sportsdataverse/sportsdataverse-py#782.

#### **NBA Stats, CDN and G League**

- [`nba_teams()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)
  returns an empty frame when a request fails; it returned the function
  itself.
  [`nba_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_player_crosswalk.md)
  carries on when one team’s NBA Stats or Fox roster is missing.

- `nba_pbp(version = "v3")`, the default, returns the right players on
  court when a play and a substitution share a clock time. Every play at
  that time got the lineup after the substitution, so on 12% of fouls in
  the 66 games checked, the player charged with it was not among the
  five. The lineups are now those of sportsdataverse-py: a play before
  the team’s substitution has the lineup before it, and the clock’s
  tenths of a second count. A game whose `gamerotation` is missing or
  does not add up to five players for the whole game (about 1% of them)
  gets its lineups from the substitutions instead of wrong ones or `NA`.

- [`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  names the right assister, stealer, blocker and incoming player when
  both teams have a player of that last name. The first one in the box
  score was taken, an opponent about 1% of the time. A name that still
  fits several players gives `NA`.

- `nba_pbp(version = "v2")` returns the right `minute_game` and
  `time_remaining`. The seconds were added with the wrong sign, so
  `time_remaining` rose as a minute ran, and an overtime counted as 12
  minutes instead of 5. The two columns now follow the default
  `version = "v3"` path.

- nba.com’s “Inside the Game” stats get wrappers:
  [`nba_shotqualityleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  (shot difficulty, with a `team_id` filter),
  [`nba_leverageleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md),
  [`nba_zonedefenseteamleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  (`type = "defense"` or `"offense"`) and
  [`nba_handlescore()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  (one row per handle for the whole season, its nested `VIDEO_DATA`
  flattened into `video_data_*` columns).
  [`nba_gravityleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  takes a `team_id` filter. The endpoints have NBA data from 2025-26 on
  (2024-25 answers HTTP 500); with `league_id = "10"` shot quality and
  gravity also return the WNBA’s 2025 and 2026 seasons. The G League has
  none. The server returns qualified players only (and high-scoring
  handles only); the help page gives the smallest values returned for
  2025-26.

- [`nbagl_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nbagl_live_pbp.md)
  and
  [`nbagl_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nbagl_live_boxscore.md)
  returned nothing on every call. They sent no browser headers, and
  cdn-gleague.nba.com answered with a 403 “Access Denied” page. The NBA
  CDN wrappers
  ([`nba_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md),
  [`nba_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md),
  [`nba_todays_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md),
  [`nba_schedule()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  and the two G League ones) now share one header set, which adds
  Chrome’s client hints and fetch metadata (verified on Windows R; Linux
  and macOS libcurl builds are unverified). The old set only worked over
  HTTP/2. Over HTTP/1.1, which is all cdn-gleague.nba.com speaks,
  cdn.nba.com answered it with the same 403 and cdn-gleague.nba.com with
  its home page. New offline tests parse captured payloads from both
  hosts. The live tests for
  [`nba_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md),
  [`nba_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  and
  [`nba_todays_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  used to skip when the call came back empty, so a refused request
  passed as a skip. They fail now; the scoreboard test still skips when
  the feed lists no games.

- [`nba_schedule()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  returned the NBA schedule for every `league_id`. `"20"` read
  `scheduleLeagueV2_2.json` on cdn.nba.com, which is a second copy of
  the NBA’s (`leagueId` “00”), and `"10"` read the NBA file itself. Each
  league now comes from its own CDN host: `"10"` from cdn.wnba.com,
  `"20"` from cdn-gleague.nba.com. A payload for another league is
  reported and returns `NULL`, and any other `league_id` is an argument
  error. `season_type_description` labels a `5` game “Play-In Game” only
  for the NBA; the WNBA (Commissioner’s Cup final) and the G League use
  that digit for other events and get `NA`.

- [`nba_todays_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  printed an “Invalid arguments” error about `unnest` on a day without
  games. It now returns an empty result quietly; a payload with no games
  list at all is still reported.

- [`nba_data_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_data_pbp.md)
  returned nothing on every call. data.nba.com answered a request
  without browser headers with a 403 “Access Denied” page, and the
  parser failed on the empty shell it serves for 2025-26 games. It now
  sends the CDN header set. data.nba.com has play-by-play for 2016-17
  through 2024-25; a later game returns an empty result with a message.

- [`nba_data_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_data_pbp.md)
  and the six CDN wrappers no longer discard their result when a warning
  is raised while parsing: an empty `warning` handler in their
  [`tryCatch()`](https://rdrr.io/r/base/conditions.html) abandoned the
  parse at the first warning. The warning now reaches the caller along
  with the data.

- [`nba_leaguedashplayerptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md)
  and
  [`nba_leaguedashteamptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md)
  now send `shot_dist_range` as `ShotDistRange`; the argument was
  accepted but never sent, so every call returned unfiltered shots. The
  four hustle wrappers
  ([`nba_leaguehustlestatsplayer()`](https://hoopR.sportsdataverse.org/reference/nba_leaguehustlestatsplayer.md),
  [`nba_leaguehustlestatsplayerleaders()`](https://hoopR.sportsdataverse.org/reference/nba_leaguehustlestatsplayer.md),
  [`nba_leaguehustlestatsteam()`](https://hoopR.sportsdataverse.org/reference/nba_leaguehustlestatsplayer.md),
  [`nba_leaguehustlestatsteamleaders()`](https://hoopR.sportsdataverse.org/reference/nba_leaguehustlestatsplayer.md))
  never sent `last_n_games` either, and those stats.nba.com endpoints
  have no `LastNGames` filter, so the argument is now deprecated and
  warns when supplied.

- [`nba_defensehub()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md),
  [`nba_boxscoresimilarityscore()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md)
  and
  [`nba_glalumboxscoresimilarityscore()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md)
  turned spaces in `player_scope` and the season types into `+` before
  the request encoded them, so stats.nba.com got `All%2BPlayers` and
  `Regular%2BSeason` and answered HTTP 400. They now send the values as
  given (`All%20Players`), like the other wrappers;
  [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  drops the same substitution. With the queries fixed, stats.nba.com
  still answered `defensehub` and `glalumboxscoresimilarityscore` with
  HTTP 500 and `boxscoresimilarityscore` with HTTP 400, so the three
  wrappers are now defunct (below).

- [`nba_defensehub()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md),
  [`nba_boxscoresimilarityscore()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md)
  and
  [`nba_glalumboxscoresimilarityscore()`](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md)
  are defunct: they stop in
  [`lifecycle::deprecate_stop()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html)
  before any request. Live calls on 2026-11-24 and 2026-11-25
  (residential IP) with hoopR’s defaults and with nba_api’s documented
  parameters got HTTP 500 from `defensehub` and
  `glalumboxscoresimilarityscore` (also with two G League alumni), and
  HTTP 400 from `boxscoresimilarityscore`, which rejects every
  `Person1Season` / `Person2Season` value, a year or a season string.
  nba_api lists the first two as not working and dropped the third in
  v1.6.0. Use
  [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  for the league leaders by stat. The three share one help page,
  [`` ?`hoopR-defunct` ``](https://hoopR.sportsdataverse.org/reference/hoopR-defunct.md),
  without the old return tables and examples.
  ([\#286](https://github.com/sportsdataverse/hoopR/issues/286))

- [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  sends `LeagueID=00` by default, as its help says. It sent an empty
  `LeagueID`, for which stats.nba.com answers with no season or career
  totals and placeholder `SeasonHighs` and `CareerHighs` rows.

- The `SeasonHighs` and `CareerHighs` sets of
  [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  and
  [`nba_playercareerstats()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  always name the value column `STAT_VALUE`. The API sends `STATS_VALUE`
  (and no `GAME_ID`) in an older layout it still uses for some players,
  such as `SeasonHighs` for a player with no current-season games.

- A stats.nba.com result set with headers and no rows now keeps its
  columns: a 0-row tibble with the header names instead of a 0x0 tibble.
  `nba_stats_map_result_sets()` also maps a `resultSet` object (one set)
  instead of reading one cell of it, so
  [`nba_gamerotation()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md),
  [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md),
  [`nba_leaguedashplayerptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
  [`nba_playerestimatedmetrics()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  and
  [`nba_teamestimatedmetrics()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)
  now call it in place of their own copies, and the two shot-location
  wrappers build their sets the same way.
  [`nba_bind_sets()`](https://hoopR.sportsdataverse.org/reference/nba_bind_sets.md),
  [`nba_join_sets()`](https://hoopR.sportsdataverse.org/reference/nba_bind_sets.md)
  and
  [`nba_nest_sets()`](https://hoopR.sportsdataverse.org/reference/nba_bind_sets.md)
  give a headers-only set’s columns the type a populated set has for
  them, so a character column of no rows does not stop the bind or join
  (CodeRabbit review).

- [`nba_leaguedashteamshotlocations()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md)
  no longer adds a column the API does not send (`Less_Than_5_ft._NA`)
  to an empty result.

- A stats.nba.com [`{}`](https://rdrr.io/r/base/Paren.html) answer (some
  retired V2 endpoints) now gives an empty list.
  `nba_stats_map_result_sets()` and six wrappers with their own copy of
  it counted `1:length(NULL)` as two result sets and returned two
  unnamed empty tibbles.
  [`nba_bind_sets()`](https://hoopR.sportsdataverse.org/reference/nba_bind_sets.md)
  turns that empty list into an empty tibble (it used to stop), so
  `nba_bind_sets(nba_*())` still gives no rows.

- [`nba_videoeventsasset()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md)
  is no longer deprecated: the endpoint serves clips for a real
  `game_event_id` (the default `0` matches no play), and the video
  envelope is now parsed into its `Meta` and `playlist` tables instead
  of two empty frames.

- [`nba_gamerotation()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  works again: stats.nba.com rejected its parameter order and a
  duplicated `Accept-Encoding` header
  ([\#190](https://github.com/sportsdataverse/hoopR/issues/190)).

- `nba_pbp(version = "v2")` no longer errors when a player is
  substituted on and off at the same clock time; the on-court columns
  read the right event column
  ([\#186](https://github.com/sportsdataverse/hoopR/issues/186),
  [\#210](https://github.com/sportsdataverse/hoopR/issues/210)).

- [`nba_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_player_crosswalk.md)
  pairs eight players whose ESPN and NBA Stats names are too different
  to match (Nene, Flip Murray, DJ Mbenga, Vassilis Spanoulis, Gustavo
  Ayon, Viacheslav Kravtsov, Gigi Datome, Omari Spellman). They came
  back `unmatched`. The pairs are the ones sportsdataverse-py uses.

#### **College basketball (CBD, NCAA, Torvik, crosswalks)**

- KenPom functions read the pages KenPom serves today. All but the
  defensive half of
  [`kp_teamstats()`](https://hoopR.sportsdataverse.org/reference/kp_pomeroy_ratings.md)
  and
  [`kp_opptracker()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)
  are now tested on saved pages.

  - [`kp_box()`](https://hoopR.sportsdataverse.org/reference/kp_box.md),
    [`kp_team_history()`](https://hoopR.sportsdataverse.org/reference/kp_team_history.md),
    [`kp_coach_history()`](https://hoopR.sportsdataverse.org/reference/kp_coach_history.md)
    and
    [`kp_team_lineups()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)
    failed on the current layout and work again.
  - [`kp_efficiency()`](https://hoopR.sportsdataverse.org/reference/kp_pomeroy_ratings.md)
    returned offensive and defensive ratings in the tempo and possession
    length columns, and
    [`kp_teamstats()`](https://hoopR.sportsdataverse.org/reference/kp_pomeroy_ratings.md)
    shifted `off_a_pct`, `off_fg_3a_pct`, `adj_o` and their defensive
    twins by one statistic. Both now read KenPom’s column labels, and
    stop if a column they need is gone. Possession lengths before 2010
    are `NA`, not 0.
  - [`kp_team_players()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)
    and
    [`kp_team_player_stats()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)
    returned the assist rate as `dr_pct`, and cut a rank that ends in
    zero (140 became 14). `player` is the name alone, without the
    player’s KenPom Player of the Year rank.
  - [`kp_team_players()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)
    says that a KenPom login is needed when none is set.
  - [`kp_opptracker()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md)’s
    `off_blk_pct` and `off_blk_pct_rk` held free throw percentage and
    are now `off_ft_pct` and `off_ft_pct_rk`.
  - `kp_playerstats(conf_only = TRUE)` limits the leaders to conference
    games; it sent a value KenPom ignores.
  - `ncaa_seed` in
    [`kp_pomeroy_archive_ratings()`](https://hoopR.sportsdataverse.org/reference/kp_pomeroy_archive_ratings.md)
    is the seed alone (1, not 12 for a one seed that finished second),
    [`kp_confstats()`](https://hoopR.sportsdataverse.org/reference/kp_confstats.md)
    fills `close` and `blowouts`,
    [`kp_conf()`](https://hoopR.sportsdataverse.org/reference/kp_conf.md)
    fills the winning trends’ `value`, and
    [`kp_officials()`](https://hoopR.sportsdataverse.org/reference/kp_arenas.md)
    returns the official’s name without the fouls-above-average figure.

- New
  [`load_mbb_ncaa_espn_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_mbb_ncaa_espn_team_crosswalk.md),
  [`load_mbb_ncaa_espn_schools()`](https://hoopR.sportsdataverse.org/reference/load_mbb_ncaa_espn_team_crosswalk.md)
  and
  [`load_mbb_ncaa_espn_school_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_ncaa_espn_team_crosswalk.md)
  read the static (all-seasons) stats.ncaa.org to ESPN tables on the
  `mbb_crosswalk` release: one row per season and stats.ncaa.org team id
  (2009-10 on, the table sportsdataverse-py’s
  `ncaa_espn_team_crosswalk(league = "mbb")` returns), one per NCAA
  school, and one per school, sport and season. stats.ncaa.org mints a
  new team id every season, so this is the join from the
  `load_ncaa_mbb_*()` tables to the ESPN-based `load_mbb_*()` tables.
  ESPN ids come back integer; the NCAA ids stay integer as published.
  wehoop ships the WBB twins (`load_wbb_ncaa_espn_*()`).

- [`load_mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
  accepts seasons from 2004 (it started at 2025), now that the
  `mbb_crosswalk` release carries the 2004-2024 player crosswalks. The
  MBB schedule and player crosswalks gain stats.ncaa.org ids,
  `ncaa_contest_id` (after the other providers’ game ids) and
  `ncaa_player_id` (after `kp_player_id`), so `load_ncaa_mbb_*()` rows
  join to the ESPN ids through them. Both stay character, like the
  `contest_id` / `player_id` of the `load_ncaa_mbb_*()` loaders. The two
  loaders’ help pages now list their columns.

- `mbb_schedule_crosswalk(include_kenpom = TRUE)` no longer aborts on
  KenPom’s numeric `game_date` (`20201128`): the date now parses as
  `YYYYMMDD`, and each team’s KenPom schedule is fetched inside its own
  error handler.

- Added
  [`cbbd_teams_directory()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_directory.md)
  (CBD `/teams/directory`, upstream v1.29.0): the season’s full team
  directory, as a named list of `teams` and `conferences`.

- Added
  [`cbbd_teams_season_overview()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_season_overview.md)
  (CBD `/teams/{teamId}/season/{season}/overview`, upstream v1.29.0): a
  stored full-season team overview, as a named list of `team`, `record`,
  `ratings`, `efficiency`, `shooting`, `players`, `schedule` and
  `sources` tibbles.

- Added
  [`cbbd_ratings_history()`](https://hoopR.sportsdataverse.org/reference/cbbd_ratings_history.md)
  (CBD `/ratings/history`, upstream v1.32.0): daily snapshots of each
  team’s adjusted efficiency and SRS ratings, with the day’s national
  ranks and the 1-, 7- and 30-day change in net rating. Give a `date`, a
  `team` or both. The endpoint needs a Patreon Tier 2 key for the
  current season and Tier 3 for earlier ones.

- Added
  [`cbbd_api_key_info()`](https://hoopR.sportsdataverse.org/reference/cbbd_api_key_info.md)
  (CBD `/info`, upstream v1.32.0): one row with your key’s tier, monthly
  allowance (shared with CollegeFootballData), calls used and left, and
  next reset. The request costs no calls.

- Added
  [`cbbd_records()`](https://hoopR.sportsdataverse.org/reference/cbbd_records.md)
  (CBD `/records`, upstream v1.33.0): team records and splits (total,
  conference, home, away, neutral site, regular season, postseason).
  Give a `season`, a `team` / `team_id` or both.

- Added
  [`cbbd_teams_ats()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_ats.md)
  (CBD `/teams/ats`, upstream v1.33.0): each team’s against-the-spread
  record for a season, with the games each lines provider supplied in a
  nested `provider_counts` column.

- Added
  [`cbbd_teams_matchup()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams_matchup.md)
  (CBD `/teams/matchup`, upstream v1.33.0): every game between two
  teams, one row per game, with the head-to-head summary (`team1_wins`,
  `team2_wins`, …) as attributes of the tibble.

- Added
  [`cbbd_games_pregame_features()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_pregame_features.md)
  (CBD `/games/pregame/features`, upstream v1.35.0): pregame features,
  one row per team per game (record, four-factor efficiency, rest,
  ratings, market line). Pages of 500 rows; the `next_cursor` attribute
  feeds `cursor`. Needs a Patreon Tier 2 key.

- Added
  [`cbbd_games_schedule()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_schedule.md)
  (CBD `/games/schedule`, upstream v1.35.0): the games on one Eastern
  date (today, or the next day with games, by default), with the
  response’s `selection`, `next_date`, `coverage` and `next_cursor` as
  attributes of the tibble. On a date with no betting lines the
  `market_*` columns are `NA`.

- Added
  [`cbbd_games_preview()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_preview.md)
  (CBD `/games/{gameId}/preview`, upstream v1.35.0): one game’s details
  and pregame analysis, as a named list of `game`, `analysis`, `teams`,
  `recent_results`, `meetings`, `shooting`, `leaders`, `broadcasts` and
  `issues` tibbles. Needs a Patreon Tier 2 key.

- Added
  [`cbbd_players_search()`](https://hoopR.sportsdataverse.org/reference/cbbd_players_search.md)
  (CBD `/player/search`, upstream v1.35.0): up to 100 players matching a
  name, with each player’s team stints in a nested `team_stints` column.
  The `id` column is the `athlete_id` other CBD functions take.

- Added
  [`cbbd_stats_player_summary()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_player_summary.md)
  (CBD `/stats/player/summary`, upstream v1.35.0): season totals,
  ratings, win shares and shooting breakdowns by player and team. Pages
  of 500 rows; the `next_cursor` attribute feeds `cursor`. Needs a
  Patreon Tier 2 key. Upstream does not serve every season yet (HTTP 422
  for 2024 to 2027 on 2026-12-22).

- [`cbbd_games_players()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md)
  and
  [`cbbd_stats_player_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md)
  gain `athlete_id` (CBD `athleteId`, upstream v1.35.0) to filter to one
  player.

- [`cbbd_stats_team_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_team_leaderboard()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_team_shooting_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_player_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md)
  and
  [`cbbd_stats_player_shooting_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md)
  return an empty tibble when the API has no rows, instead of reporting
  “is.data.frame(x) is not TRUE”.

- [`ncaa_mbb_NET_rankings()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_NET_rankings.md)
  failed on every call with “invalid first argument” and returned an
  empty tibble: it recorded its arguments with
  `mget(setdiff(names(formals()), "..."))`, and for a function with no
  arguments current R returns `NULL` from that
  [`setdiff()`](https://generics.r-lib.org/reference/setops.html), which
  [`mget()`](https://rdrr.io/r/base/get.html) rejects. It records none
  now. A new offline test runs the parser on a two-row NET table built
  inline; the live test stays skipped.

- [`mbb_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_team_crosswalk.md)
  now reads every source as of the requested season, matching the
  sportsdataverse-py builder (sportsdataverse-py
  [\#604](https://github.com/sportsdataverse/hoopR/issues/604) /
  [\#605](https://github.com/sportsdataverse/hoopR/issues/605)) that
  `hoopR-mbb-data` runs by default:

  - `espn_conference` is the conference each team was in that season,
    under that season’s name, from the `mbb_groups` release. It used to
    be today’s ESPN name (the 2025 WAC read “United Athletic
    Conference”). The ESPN Core v2 group walk is gone.
  - `fox_section` comes from Fox’s `league/standings?groupId=&season=`
    for that season (2017-18 on; earlier seasons get `NA`), not today’s
    standings. Fox lists teams under the conference they join the next
    season, so `fox_section` is `NA` where it disagrees with
    `espn_conference`, or where fewer than two teams that stay put the
    next season confirm the Fox conference. `fox_team_id` is kept.
  - A blocked (403) or empty Torvik response now raises an error of
    class `crosswalk_source_error` instead of writing an all-`NA`
    `bart_conf`. Seasons before 2008 skip Torvik, which starts there.
  - A season missing from `teams_links` gets `NA` `kp_*` instead of the
    newest season’s KenPom conferences.
  - Any failed source (ESPN, Fox, Torvik, or the conference reference)
    now raises instead of being reported and returned as an empty
    tibble.
  - The team list is that season’s Division I, not today’s 365 teams for
    every season: the `mbb_groups` reference, ESPN’s Division I group
    for the season (a team it lists needs ten games on
    [`load_mbb_schedule()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
    which leaves out Hartford 2024-2027 and St. Francis Brooklyn 2024),
    and any team with ten distinct games under a Division I conference
    on its own side of the schedule. Seasons now run from 326
    teams (2004) to 365 (2026, 2027), and match Torvik’s team count in
    2010, 2012-2019 and 2022-2027. In the other seasons the extra teams
    are ones that both ESPN’s group and the reference list but Torvik
    leaves out: reclassifying programs, the 2020-21 opt-outs (the Ivy
    League, Bethune-Cookman, Maryland Eastern Shore) and Morris Brown
    in 2009. Name columns are ESPN’s current names, which the alias
    tables follow; a program ESPN no longer lists keeps that season’s
    names. A season whose schedule is not published yet (before October)
    raises an error. Port of wehoop
    [\#143](https://github.com/sportsdataverse/hoopR/issues/143).

- [`espn_mbb_season_group_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md)
  and
  [`espn_nba_season_group_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md)
  read every page of a group’s teams. The Division I group (about 365
  teams) used to stop at the first 200.

- [`torvik_ratings()`](https://hoopR.sportsdataverse.org/reference/torvik_ratings.md)
  returned an empty tibble for every season from 2008 to 2021: those
  files quote one header, `fread()` warns while fixing it, and the
  warning discarded the season. That warning is no longer fatal.

- [`torvik_player_stats()`](https://hoopR.sportsdataverse.org/reference/torvik_player_stats.md)
  returned columns named `v1`, `v2`, … instead of `player_name`, `team`,
  `o_rtg` and the rest. barttorvik’s player csv now has 78 fields: 11
  undocumented ones follow the 67 that hoopR names. The 67 keep their
  names, and the new fields come back as `v68` to `v78`. The live Torvik
  tests now run only with `TORVIK_TESTS=1`.

- The KenPom team-page functions
  ([`kp_team_schedule()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_gameplan()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_opptracker()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_team_players()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_minutes_matrix()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_team_player_stats()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_team_depth_chart()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md),
  [`kp_team_lineups()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md))
  and
  [`kp_team_history()`](https://hoopR.sportsdataverse.org/reference/kp_team_history.md)
  returned nothing for seasons after the last one in `teams_links`
  (2026). They now build the KenPom page link from the team name, so the
  current season works. The `teams_links` documentation now describes
  its team-season rows.

- `teams_links` adds the 2026-27 season (`Year` 2027): 365 teams in 32
  conferences, with that season’s realignment (for example the rebuilt
  Pac-12 and the WAC teams in the UAC). It now covers 2002-2027, 9,044
  rows. `data-raw/pull_team_links.R` now adds only the missing seasons
  (or rebuilds a range you pass it) and logs in with the current httr2
  [`login()`](https://hoopR.sportsdataverse.org/reference/kp_user_pw.md).

- [`mbb_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_team_crosswalk.md)
  adds six name columns from sources it does not fetch: `ncaa_team`,
  `espn_pbp_name`, `warren_nolan_team`, `team_247`, `sref_slug` (the
  Sports-Reference URL slug) and `sref_team`. They come from the new
  bundled table `mbb_team_names` (368 teams, keyed on `espn_team_id`),
  which `data-raw/mbb_team_names.R` builds from
  `data-raw/dict_hoopR.csv`. The names are as the 2023 source recorded
  them (some predate a rename) and are the same for every season; an
  unknown name is `NA`. The duplicate `data-raw/dict_test.csv` is gone.

- The crosswalk’s Torvik and KenPom alias tables add 11 older names from
  the dict (for example `IUPUI`, `Houston Baptist`, `Dixie St.`,
  `New Orleans`; KenPom also gets its `Texas A&M Commerce` spelling) and
  drop `St. Thomas` -\> `St. Thomas-Minnesota`, which matched nothing
  since ESPN renamed the team; the Fox alias with the same stale target
  is gone too. Against the 2026 ESPN directory, 361 of 362 teams now
  join Torvik and KenPom (359 before); only West Florida, new to
  Division I in 2026-27, does not. Older KenPom seasons gain 2 to 8
  teams each.

- With past seasons’ teams in the crosswalk, both alias tables add
  `St. Francis NY`, `Centenary` and `Winston Salem St.`, and KenPom adds
  eight 2002-2016 names (`Arkansas Little Rock`, `IPFW`,
  `Southwest Missouri St.`, `Southwest Texas St.`, `Texas Pan American`,
  `Troy St.`, `Middle Tennessee St.`, `Utah Valley St.`). Every team
  KenPom lists for a 2002-2027 season now joins, except St. Francis (PA)
  in 2024; Torvik misses it for 2008-2024. Both call it `Saint Francis`,
  ESPN’s name for it only from 2025, so one alias cannot serve every
  season.

#### **NBA officiating (`nba_l2m`, `nba_l2m_games`, `nba_referee_assignments`)**

New scrapers for official.nba.com officiating data, parity-tested
against sportsdataverse-py’s `sportsdataverse.nba.nba_officiating` on
the same captured fixtures:
[`nba_l2m()`](https://hoopR.sportsdataverse.org/reference/nba_l2m.md)
(Last Two Minute report calls/game/stats),
[`nba_l2m_games()`](https://hoopR.sportsdataverse.org/reference/nba_l2m_games.md)
(a season’s L2M game index), and
[`nba_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/nba_referee_assignments.md)
(NBA/G-League/WNBA referee crew assignments + replay center officials
for a date). Port of the scraping logic in
[atlhawksfanatic/L2M](https://github.com/atlhawksfanatic/L2M) (MIT).
Every returned table (calls/game/stats, listing,
officials/replay_center) shares its column names and types with a typed
prototype tibble, which is what the empty path returns, so
[`dplyr::bind_rows()`](https://dplyr.tidyverse.org/reference/bind_rows.html)
across calls (e.g. looping dates) always works; id columns
(team/official/`pos_id`/`pos_team_id`) are integer. HTTP and payload
failures (a 404, a blocked fetch, a 200 whose body is not the expected
report) raise classed conditions (`hoopR_no_data` / `hoopR_fetch_error`,
both inheriting `hoopR_error`) instead of returning an empty result,
mirroring sportsdataverse-py’s `NoDataError`/`AssetFetchError`
vocabulary.
[`nba_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/nba_referee_assignments.md)
returns zero rows for a league the feed holds nothing on that day: the G
League and WNBA in 2015-16 and 2016-17, or a date whose crews are not
posted yet.

#### **Release loaders: season floors, play ids, join ids**

- Every `load_mbb_*()` / `load_nba_*()` / `load_*_crosswalk()` loader
  now accepts exactly the seasons its sportsdataverse-data release tag
  publishes, and its error lists them.
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  accepts the published 2003 season (it stopped at 2006) and, like
  [`load_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  rejects the unpublished 2004-2005.
  [`load_mbb_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_nba_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  start at 2025,
  [`load_mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
  at 2004,
  [`load_mbb_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  and
  [`load_mbb_officials()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  at 2003,
  [`load_mbb_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  and
  [`load_mbb_standings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  at 2003,
  [`load_mbb_schedule_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
  at 2008, and
  [`load_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  takes 2002 onward; before, `seasons = TRUE` asked for every missing
  season and warned once per season.
  [`load_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  and
  [`load_nba_player_core()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  now reach back to the published 1994 season. The MBB crosswalks are
  capped at
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md)
  instead of the NBA season.
- [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  /
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  return the play `id` as an exact character string, like
  [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md).
  The `.rds` asset stores it as a double, which cannot hold the 18-digit
  MBB ids (about 41% of the 2025 ids collided), so the loaders read the
  `.parquet` asset when arrow is installed and warn when they fall back
  to the `.rds`. `helper_espn_{mbb,nba}_pbp()` also keep the id exact on
  sportsdataverse-py’s processed payloads, where it is a JSON number.
  Database tables built by `update_{mbb,nba}_db()` before this change
  hold the rounded ids in a numeric column; rebuild them
  (`force_rebuild = TRUE`) to get exact ids.
- ESPN join ids are integer in every loader: `game_id` from
  `load_{mbb,nba}_game_rosters()`, `athlete_id` from
  `load_{mbb,nba}_rosters()`, `espn_game_id` / `espn_athlete_id` from
  the crosswalk loaders and the `*espn_game_id` / `*espn_team_id`
  columns of `load_ncaa_mbb_*()` were character, so joins to the box
  scores and schedules failed.
- The NBA Stats ids of
  [`load_nba_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
  (`nba_team_id`),
  [`load_nba_schedule_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
  (`nba_home_team_id` / `nba_away_team_id`) and
  [`load_nba_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md)
  (`nba_player_id`) are integer, as in the `load_nba_stats_*()` loaders;
  they were character, so a join to those loaders needed a cast.
  `nba_game_id` keeps its leading zeros (`"0022300001"`) as character.
  The live builders
  ([`nba_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_team_crosswalk.md)
  and friends) still return character NBA Stats ids.
- [`load_nba_stats_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_metric_curves.md)
  and
  [`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md)
  return `entity_id` and `team_id` as integer stats.nba.com ids, as
  sportsdataverse-py does; the release files publish them as character,
  so they did not join the other NBA Stats loaders without a cast. Both
  loaders are new in 3.2.0. The shared id cast now turns a value that is
  not a whole number (`"1.5"`) into `NA` with a warning instead of
  truncating it.
- Every `load_*()` release loader’s help page names its release tag on
  sportsdataverse-data in a Source section, with the repository that
  publishes it.
- [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  put the light logo in `home_team_logo` when ESPN lists the away team
  first; they used to put the dark one there.
- [`tail()`](https://rdrr.io/r/utils/head.html) works on the result of
  every loader. The group, model, NBA Stats and NCAA MBB loaders and
  [`load_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  /
  [`load_nba_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  still gave their tibble a `data.table` class, so
  [`tail()`](https://rdrr.io/r/utils/head.html) failed with “Can’t
  subset columns past the end”
  ([\#88](https://github.com/sportsdataverse/hoopR/issues/88)). They now
  return the same `hoopR_data` / `tbl_df` / `data.frame` class as the
  other loaders.
- A slow release download no longer drops a season from a multi-season
  load. The `.rds` and `.parquet` readers behind every release-backed
  `load_*()` loader raise the download timeout to at least 150 seconds
  (a larger `options(timeout)` is kept, and the option is restored
  afterwards) and retry a failed download twice. A 404 is not retried.
  If a file still fails, the warning names its URL and says the result
  is incomplete; the seasons that loaded are still returned.
- [`update_mbb_db()`](https://hoopR.sportsdataverse.org/reference/update_mbb_db.md)
  and
  [`update_nba_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_db.md)
  build from the published releases. They took their seasons from two
  old lists of games, so a new men’s college table held 2006-2010, 2022
  and 2023 only and a new NBA table stopped at 2023. A new table now
  holds every published season: 2003 and 2006 onward for men’s college,
  2002 onward for the NBA.
- [`update_mbb_db()`](https://hoopR.sportsdataverse.org/reference/update_mbb_db.md)
  and
  [`update_nba_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_db.md)
  bring an existing table up to date. The check for missing games read
  the first four digits of a game id as its season, so it never added
  anything. Each season that lacks a published game is now downloaded
  again and replaced. The first run on a table built before this release
  adds every season it lacks, more than 1 GB of downloads for men’s
  college.
- The same two functions write one season at a time, since the full
  men’s college table (33 million plays, about 17 GB) does not fit in
  memory, and they,
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  and
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  add the columns an existing table lacks. A season’s old rows go only
  once its new ones are downloaded, and nothing is changed when a
  schedule cannot be read.
- A column no row of a season’s release file fills now has its
  documented type instead of the class the file stored it as. The
  draft-combine loaders (`load_nba_stats_draft_combine_*()`) returned
  the measures the combine retired (`bench_press`, `body_fat_pct`,
  `height_w_shoes`, the spot and off-the-dribble shooting splits) as
  `logical` for 2023 onward and as `integer` / `numeric` / `character`
  for 2019, so seasons loaded one at a time had different schemas. The
  NCAA MBB loaders returned `period` and `sec_left`
  ([`load_ncaa_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md))
  and `player_count_error`
  ([`load_ncaa_mbb_lineups()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md))
  as `vctrs_unspecified`. The 2027 shots release fills `period` and
  `sec_left`, so they are documented and returned as `integer` and
  `numeric` (all `NA` for 2019-2026); `player_count_error` is still
  empty in every lineups release and stays `logical`. Every loader built
  on the multi-file release reader (the `load_nba_stats_*()` release
  tags,
  [`load_nba_depthcharts()`](https://hoopR.sportsdataverse.org/reference/load_nba_depthcharts.md),
  [`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md))
  and every `load_ncaa_mbb_*()` loader applies the same cast, to
  all-`NA` columns only.
- The multi-file release reader returns columns in the documented order,
  whichever file it read first: the hustle player `totals` files store
  `box_outs` after `box_out_player_rebs`, so
  `load_nba_stats_hustle_player(per_mode = "totals")` returned a
  different order from a `pergame` read.

#### **Dependencies**

- ggplot2 is no longer in Suggests: no function, example or test uses
  it. It moved to `Config/Needs/website`, for the articles that plot.
- [`update_mbb_db()`](https://hoopR.sportsdataverse.org/reference/update_mbb_db.md)
  /
  [`update_nba_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_db.md)
  read the stored game ids with a plain DBI query: on an existing table
  they called
  [`dplyr::tbl()`](https://dplyr.tidyverse.org/reference/tbl.html),
  which needs dbplyr, a package hoopR does not declare.
- data.table must now be 1.15.0 or later (was 1.14.0), the first version
  whose `fread(file =)` downloads a url, as `csv_from_url(file = )` may
  be asked to.
- Imports trimmed so `R CMD check` no longer notes too many non-default
  packages. glmnet and Matrix moved to Suggests:
  [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  now needs them installed (it says so with an install prompt if they
  are missing). stringdist moved to Suggests: the live player-crosswalk
  builders
  [`nba_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_player_crosswalk.md)
  and
  [`mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_player_crosswalk.md)
  now need it; the cached `load_*_crosswalk()` loaders do not. magrittr
  and lubridate are no longer dependencies (`%>%` still comes from
  dplyr; date parsing now uses base R with the same results).
- Rcpp and RcppParallel are no longer dependencies (hoopR has no
  compiled code), and the unused Suggests furrr, future, ggrepel,
  rmarkdown and yaml are gone.
- withr is a new import, and xml2 moved from Suggests to Imports
  (several parsers call it directly). digest is a new Suggests, needed
  only by the CBA wrappers.
- Minimum versions raised: cli (\>= 3.0.0), httr2 (\>= 1.2.0, to make
  several requests at once), rlang (\>= 1.0.0) and, for the tests,
  testthat (\>= 3.1.9).
- tibble and glue moved from Suggests to Imports: the ESPN parsers and
  the NBA schedule code call them on normal code paths (both already
  arrive with dplyr, so nothing new is installed). arrow stays in
  Suggests; the parquet loaders now warn that arrow is needed and return
  an empty table when it is missing, instead of a misleading “Failed to
  read_parquet”.
- `ByteCompile: false`: the package is no longer byte-compiled at
  install. The compiled code doubled the installed `R/` directory (4.2
  MB, 1.7 MB without it); R’s JIT compiler still compiles each function
  the first time it is called, so only that first call is slower. Lazy
  data is now xz-compressed (`LazyDataCompression: xz`).

#### **Documentation**

- New article on the college player rating
  ([`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md)):
  how it works, how it did on later games and what it can’t do. The NBA
  player impact article covers the dated ratings of
  [`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md).
- The win probability article describes the model in the current files:
  fitted on 2022, 2023 and 2025, with a pregame number that blends in
  last season. It described an older fit on 2023 alone.
- `game_spread` in
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  and
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  is documented as the home team’s line, negative when the home team is
  favored; the help pages had the sign the wrong way round. The released
  files of 2013 to 2026 held it without a sign until December 28, 2026,
  and now have it. `home_team_spread` keeps the opposite sign in every
  season.
- [`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  says when each staff list was taken: usually after the season, so it
  can hold the next season’s hires. `is_assistant` is documented as the
  role code it is, with `coach_type` the column to filter on.
- The ESPN NBA and men’s college box score and game roster functions say
  what `active`, `did_not_play` and `reason` hold. In a box score
  `active` marks who was on the floor at the end, not who was active for
  the game; in
  [`espn_nba_game_rosters()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  and
  [`espn_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  it is the player’s status today.
- Every returned column now has a description. 2,204 columns of 130
  functions had none, most of them `nba_*()` ranks, splits and box score
  columns; the rank texts say which end is 1, read from real responses.
  621 descriptions that gave WNBA teams, players or league ids as their
  example now give NBA or college ones.
- [`load_ncaa_mbb_rapm_within_team()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  documents `rapm_net` as `rapm_off - rapm_def`, as the release computes
  it (it read `rapm_off + rapm_def`), and `rapm_def` as points allowed,
  so a negative value is good. The league-wide
  [`load_ncaa_mbb_rapm()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  is unchanged: `rapm_net = orapm + drapm`, with a positive `drapm`
  good.
- [`check_status()`](https://hoopR.sportsdataverse.org/reference/check_status.md)
  carries the `internal` keyword; it was `Internal`, which R and pkgdown
  do not read as internal.
- The package now ships its `CITATION` file, so `citation("hoopR")`
  gives the curated entry with the CRAN DOI.
- Examples that call stats.nba.com, Basketball-Reference or KenPom run
  only in interactive sessions; those hosts refuse requests from most
  servers.
- New article, “NBA Stats API Parameter Descriptions”, and dataset
  `parameter_descriptions`: each query parameter the `nba_*()`
  stats.nba.com wrappers send, with its API name, description, accepted
  values, default and the functions that take it
  ([\#248](https://github.com/sportsdataverse/hoopR/issues/248)).
- New dataset `return_columns` and article “Return Columns”: one row per
  column of every data frame 983 hoopR functions return (function, list
  element, column name, type and description), searchable on the site;
  `subset(return_columns, fn == "nba_pbp")` gives one function’s columns
  in R. The descriptions name R types and `NA`, not the polars types
  (`Int64`, `Utf8`) and `null` of the sportsdataverse-py docs they came
  from. The NBA and men’s college basketball functions (`load_nba_*`,
  `load_mbb_*`, `espn_nba_*`, `espn_mbb_*`, `nba_*`) keep their column
  tables in the help page; the other 649 functions (the international
  families, `cbbd_*`, `fox_*`, `kp_*`, `torvik_*`, `realgm_*`,
  `ncaa_mbb_*`, `nbagl_*`, `bref_*`, `euroleague_*`) now say what one
  row is and point to the dataset and the article. Together with
  `ByteCompile: false` this brings the installed size to about 6.5 MB (R
  1.7 MB, help 3.9 MB). An install that keeps the source references
  (`R_KEEP_PKG_SOURCE=yes`, as on GitHub Actions) is about 8.4 MB,
  because `R/` then holds them too (3.6 MB).
- The
  [`mbb_schedule_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_schedule_crosswalk.md)
  and
  [`mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_player_crosswalk.md)
  examples run only in interactive sessions: each builds a whole season
  from several sources (the player crosswalk fetches every team’s
  roster) and took 1.5 to 2.5 minutes. The
  [`cbbd_plays_date()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md)
  and
  [`cbbd_plays_tournament()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md)
  examples now ask for one championship-game date and the eight-game
  2024 CIT instead of a full slate and the NCAA tournament.
- Faster examples:
  [`cba_pbp()`](https://hoopR.sportsdataverse.org/reference/cba_pbp.md)
  asks for one quarter,
  [`sportpress_player_rankings()`](https://hoopR.sportsdataverse.org/reference/sportpress_player_rankings.md)
  for the top 5 per category and
  [`fox_mbb_teams_all()`](https://hoopR.sportsdataverse.org/reference/fox_mbb_teams_all.md)
  for 3 seed calls. These run only in interactive sessions:
  [`lkl_results()`](https://hoopR.sportsdataverse.org/reference/lkl_results.md)
  (it pages through a whole season),
  [`mbb_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_team_crosswalk.md)
  (one Fox request per conference, plus ESPN and Torvik), the
  `espn_*_game_rosters()` examples (one request per athlete), the
  `espn_*_pbp()`, `espn_*_team_box()` and `espn_*_player_box()` examples
  (the same summary request as `espn_*_game_all()`;
  [`espn_nba_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  still runs), and the release loaders whose one-season file is 7-80 MB
  ([`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_nba_stats_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  and the NCAA MBB pbp, shots, lineups, matchup-stints, possessions and
  player-box loaders).
  [`espn_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_teams.md),
  [`torvik_game_schedule()`](https://hoopR.sportsdataverse.org/reference/torvik_game_schedule.md),
  [`torvik_game_stats()`](https://hoopR.sportsdataverse.org/reference/torvik_game_stats.md),
  [`espn_mbb_powerindex()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_powerindex.md),
  [`atrium_player_stats()`](https://hoopR.sportsdataverse.org/reference/atrium_player_stats.md),
  [`espn_mbb_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md),
  [`aba_box_players()`](https://hoopR.sportsdataverse.org/reference/aba_box_players.md),
  [`aba_box_teams()`](https://hoopR.sportsdataverse.org/reference/aba_box_teams.md),
  [`aba_calendar()`](https://hoopR.sportsdataverse.org/reference/aba_calendar.md),
  [`aba_game()`](https://hoopR.sportsdataverse.org/reference/aba_game.md),
  [`aba_pbp()`](https://hoopR.sportsdataverse.org/reference/aba_pbp.md)
  and 15 of the 17 `load_nba_stats_*()` loaders on
  [`?load_nba_stats_coaches`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  also run their examples only interactively
  ([`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  and
  [`load_nba_stats_draft()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  still run).
- The help pages of the 22 largest function families (ESPN MBB and NBA,
  and most international families) link to one family index page
  ([`?family_espn_mbb`](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md),
  [`?family_acb`](https://hoopR.sportsdataverse.org/reference/family_acb.md),
  …) in “See also” instead of listing every other member. The lists
  repeated each family on every page and were 1.2 MB of the installed
  help.
- The column tables of 20 release loaders now match the files the
  releases publish (checked against the 2026 season, and 2025 to rule
  out one-season quirks), with the missing columns added, the ones no
  longer published removed and the types corrected:
  [`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (`half` and the `lag_` / `lead_` period and half columns in place of
  `qtr`, `game_half` and their lags, no `period` besides
  `period_number`, and `athlete_id_1` / `athlete_id_2` in place of
  `participants_*_athlete_id`),
  [`load_nba_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_mbb_schedule()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_mbb_team_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (separate made / attempted counts and `opponent_team_*` columns),
  [`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
  (the `boban_*` columns in place of `darko_*`, plus the `_n` / `_rank`
  / `_pct` and REML columns),
  [`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
  [`load_mbb_player_value()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
  [`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  [`load_nba_stats_player_boxscores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  [`load_nba_stats_team_boxscores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  [`load_nba_stats_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  [`load_nba_stats_officials()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  [`load_nba_stats_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  (`season_type_id`), and the types of the counts in
  [`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md),
  [`load_nba_stats_matchups_rollup()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md),
  [`load_nba_stats_hustle_player()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md),
  [`load_nba_stats_hustle_team()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md)
  and
  [`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md)
  (numeric: integer in `totals` files, double per game; reading both per
  modes gives double; the 2026-27
  [`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md)
  totals file stores them as double too).
- [`spotrac_team_cap()`](https://hoopR.sportsdataverse.org/reference/spotrac_team_cap.md)’s
  return columns follow the table Spotrac now serves (`total_cap`,
  `cap_space`, `cap_status`, `active_cap`, `dead_cap`, `cap_holds`,
  `top_3`, `players`, `age`); `total_cap_allocations` and
  `cap_space_all` are gone.
- The DESCRIPTION explains NBA, ESPN, NCAA, FIBA, ACB, VTB, NBL, KBL and
  CBA on first use, and the help pages use ASCII punctuation (`-`, `x`)
  in place of em dashes, en dashes and multiplication signs.
- [`?espn_mbb_season_ranking`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_ranking.md)
  links
  [`espn_mbb_week_ranking()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_week_ranking.md)
  and
  [`espn_nba_week_ranking()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_week_ranking.md)
  for the ranked teams instead of an unfilled template name and a
  “forthcoming” wrapper;
  [`espn_mbb_game_play()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_play.md)
  and
  [`espn_nba_game_play()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_play.md)
  point at
  [`espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  for play ids instead of `pbp()`; and
  [`?espn_nba_season_rankings`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_rankings.md)
  qualifies the women’s college pointer as
  [`wehoop::espn_wbb_season_rankings()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_rankings.html).
- [`load_nba_stats_schedule()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  names the right sources on its help page (`leaguegamelog` and
  `scheduleleaguev2`, not `leaguegamefinder`) and lists the season types
  the files hold.

#### **Tests**

- Offline replay tests for the ESPN, Fox, international,
  CollegeBasketballData, Torvik and salary / mock-draft wrappers: each
  call’s HTTP responses are recorded once
  (`data-raw/http_fixtures/record_fixtures.R`, arrays trimmed to five
  items) and replayed through httr2 mocks, so the wrappers run on CI
  with no network. The fixtures are `.Rbuildignore`d; the tests skip
  without them. The recorder never requests stats.nba.com,
  stats.ncaa.org, Sports Reference or KenPom. Also new: mocked tests of
  the play-by-play database builders.
- Offline replay tests for the stats.nba.com wrappers in the box-score
  (V2 and V3), league-dashboard, leaders and play-by-play families, one
  call per wrapper: 36 assert each parsed data frame’s rows, column
  names and classes, 2 assert the empty result of a retired endpoint
  that now answers [`{}`](https://rdrr.io/r/base/Paren.html), and 9
  assert that a defunct wrapper still signals its error. The responses
  were recorded once from a residential connection by
  `data-raw/http_fixtures/record_nba_stats.R`, which paces itself
  (env-tunable `STATS_RATE_HITS` / `STATS_RATE_WINDOW` /
  `STATS_RATE_MAX`), stops at the first 403 or 429 and resumes where it
  stopped; CI and CRAN never contact stats.nba.com. The fixtures
  (`tests/testthat/fixtures/nba_stats/`, 55 KB) are `.Rbuildignore`d
  like the others.
- The internal
  [`clean_team_names_NCAA_merge()`](https://hoopR.sportsdataverse.org/reference/clean_team_names_NCAA_merge.md)
  errored on every call (it used `.data$` inside a data.table `[`); it
  now maps the names.

## **hoopR 3.1.0**

CRAN release: 2026-08-25

Released to CRAN on 2026-08-25, on top of 3.0.0. Headline change is a
**58-wrapper ESPN endpoint expansion** that brings hoopR’s ESPN coverage
to parity with wehoop — athlete coverage, team detail, event detail,
league catalog, news, calendar, injuries, plus draft / freeagents /
transactions for the NBA. Also includes bug fixes for endpoint behavior
that drifted after CRAN submission, the package-wide `@return`
documentation upgrade, and a proxy-support restoration that addresses a
regression introduced by the 3.0.0 `httr` → `httr2` migration.

#### **NBA cross-source crosswalks (`nba_*_crosswalk` + `load_nba_*_crosswalk`)**

New convenience functions that link team / schedule / player identities
across ESPN, the NBA Stats API, and Fox Sports on a shared
`espn_team_id` key:
[`nba_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_team_crosswalk.md),
[`nba_schedule_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_schedule_crosswalk.md)
(joins on the local Eastern-Time game date), and
[`nba_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/nba_player_crosswalk.md)
(ESPN-anchored deterministic fuzzy matching), each paired with a
`load_nba_*_crosswalk()` cached loader. Adds
[`fox_nba_teams()`](https://hoopR.sportsdataverse.org/reference/fox_basketball_teams.md)
/
[`fox_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/fox_basketball_teams.md)
deriving the Fox team directory from the standings endpoint. A shared
internal `.bb_*` matching engine (`R/crosswalk_basketball.R`) backs the
builders.

#### **MBB cross-source crosswalks (`mbb_*_crosswalk` + `load_mbb_*_crosswalk`)**

New convenience functions that link team / schedule / player identities
across ESPN, KenPom (`teams_links` bundled data — no auth required),
Bart Torvik (`barttorvik.com`), and Fox Sports on a shared
`espn_team_id` key:
[`mbb_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_team_crosswalk.md),
[`mbb_schedule_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_schedule_crosswalk.md)
(joins on ET game date via Torvik’s game schedule), and
[`mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_player_crosswalk.md)
(ESPN-anchored deterministic fuzzy matching vs. Fox), each paired with a
`load_mbb_*_crosswalk()` cached loader. Torvik and KenPom team names are
bridged to ESPN via curated alias tables (`.mbb_bart_alias`,
`.mbb_kp_alias`) and a
[`.bb_normalize_college_team()`](https://hoopR.sportsdataverse.org/reference/dot-bb_normalize_college_team.md)
contracting normalizer (expands State/Saint abbreviations). Fox names
are bridged via `.mbb_fox_display_alias`. Adds
[`fox_mbb_teams_all()`](https://hoopR.sportsdataverse.org/reference/fox_mbb_teams_all.md)
to enumerate the full MBB Fox Bifrost team directory (conference-seed
walking). Backed by the shared `.bb_*` engine in
`R/crosswalk_basketball.R`.

#### **Fox Sports basketball wrappers (`fox_nba_*` / `fox_mbb_*`)**

Read-only Fox Sports “Bifrost” basketball wrappers over
`api.foxsports.com/bifrost/v1/{nba,cbk}/*`, complementing the
`espn_nba_*` / `espn_mbb_*` families. Eight wrappers per league flatten
Fox’s layout-oriented JSON (sections → tables → rows → cells) into tidy
`hoopR_data` tibbles: `fox_<lg>_pbp` (period-based play-by-play),
`_boxscore`, `_odds`, `_team_roster`, `_team_stats`, `_team_gamelog`,
`_standings`, `_league_leaders`. A shared internal layer backs both
leagues. Parallels the cfbfastR / sportsdataverse-py `fox_*` families.

#### **CollegeBasketballData API (`cbbd_*`)**

New `cbbd_*()` function family wrapping the [CollegeBasketballData
API](https://api.collegebasketballdata.com) (the men’s college
basketball sibling of CollegeFootballData, which `cfbfastR` wraps with
`cfbd_*`). 38 endpoint wrappers cover the full v1 surface across 13
categories:

- **Games**:
  [`cbbd_games()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
  [`cbbd_games_media()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
  [`cbbd_games_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
  [`cbbd_games_players()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md),
  [`cbbd_scoreboard()`](https://hoopR.sportsdataverse.org/reference/cbbd_games_media.md)
- **Plays**:
  [`cbbd_plays_game()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md),
  [`cbbd_plays_player()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md),
  [`cbbd_plays_team()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md),
  [`cbbd_plays_date()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md),
  [`cbbd_plays_tournament()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md),
  [`cbbd_play_types()`](https://hoopR.sportsdataverse.org/reference/cbbd_play_types.md)
- **Substitutions**:
  [`cbbd_substitutions_game()`](https://hoopR.sportsdataverse.org/reference/cbbd_substitutions_game.md),
  [`cbbd_substitutions_player()`](https://hoopR.sportsdataverse.org/reference/cbbd_substitutions_game.md),
  [`cbbd_substitutions_team()`](https://hoopR.sportsdataverse.org/reference/cbbd_substitutions_game.md)
- **Stats**:
  [`cbbd_stats_team_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_team_leaderboard()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_team_shooting_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_player_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md),
  [`cbbd_stats_player_shooting_season()`](https://hoopR.sportsdataverse.org/reference/cbbd_stats_team_season.md)
- **Lineups**:
  [`cbbd_lineups_team()`](https://hoopR.sportsdataverse.org/reference/cbbd_lineups_game.md),
  [`cbbd_lineups_game()`](https://hoopR.sportsdataverse.org/reference/cbbd_lineups_game.md)
- **Ratings**:
  [`cbbd_ratings_srs()`](https://hoopR.sportsdataverse.org/reference/cbbd_ratings_srs.md),
  [`cbbd_ratings_adjusted()`](https://hoopR.sportsdataverse.org/reference/cbbd_ratings_srs.md),
  [`cbbd_ratings_elo()`](https://hoopR.sportsdataverse.org/reference/cbbd_ratings_srs.md)
- **Rankings**:
  [`cbbd_rankings()`](https://hoopR.sportsdataverse.org/reference/cbbd_rankings.md)
- **Lines**:
  [`cbbd_lines()`](https://hoopR.sportsdataverse.org/reference/cbbd_lines.md),
  [`cbbd_lines_providers()`](https://hoopR.sportsdataverse.org/reference/cbbd_lines.md)
- **Recruiting**:
  [`cbbd_recruiting_players()`](https://hoopR.sportsdataverse.org/reference/cbbd_recruiting_players.md),
  [`cbbd_recruiting_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_recruiting_players.md),
  [`cbbd_recruiting_portal()`](https://hoopR.sportsdataverse.org/reference/cbbd_recruiting_players.md)
- **Draft**:
  [`cbbd_draft_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_draft_picks.md),
  [`cbbd_draft_positions()`](https://hoopR.sportsdataverse.org/reference/cbbd_draft_picks.md),
  [`cbbd_draft_picks()`](https://hoopR.sportsdataverse.org/reference/cbbd_draft_picks.md)
- **Teams / Venues / Conferences**:
  [`cbbd_teams()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams.md),
  [`cbbd_teams_roster()`](https://hoopR.sportsdataverse.org/reference/cbbd_teams.md),
  [`cbbd_venues()`](https://hoopR.sportsdataverse.org/reference/cbbd_venues.md),
  [`cbbd_conferences()`](https://hoopR.sportsdataverse.org/reference/cbbd_conferences.md),
  [`cbbd_conferences_history()`](https://hoopR.sportsdataverse.org/reference/cbbd_conferences.md)

The API requires a free Bearer-token key stored in the `CBBD_API_KEY`
environment variable; see
[`?register_cbbd`](https://hoopR.sportsdataverse.org/reference/register_cbbd.md).
Helpers
[`cbbd_key()`](https://hoopR.sportsdataverse.org/reference/register_cbbd.md),
[`has_cbbd_key()`](https://hoopR.sportsdataverse.org/reference/register_cbbd.md)
and
[`check_cbbd_key()`](https://hoopR.sportsdataverse.org/reference/register_cbbd.md)
mirror the `cfbfastR` key pattern. Every wrapper returns a `hoopR_data`
tibble with a 3-column `@return` table, routes through hoopR’s shared
`httr2` request layer (retries / timeouts / proxy), and reports errors
via the standard `cli` reporters.

#### **Bart Torvik / T-Rank (`torvik_*`)**

New `torvik_*()` function family pulling publicly available men’s
college basketball data directly from
[barttorvik.com](https://barttorvik.com) — no account or API key
required (analogous to how `kp_*` scrapes KenPom). These wrap the
auth-free, self-describing data files (the interactive `.php` pages
behind barttorvik’s JavaScript browser check are intentionally avoided):

- **[`torvik_ratings()`](https://hoopR.sportsdataverse.org/reference/torvik_ratings.md)**
  — year-end / current T-Rank team ratings: adjusted offensive/defensive
  efficiency, `barthag`, projected record, SOS, wins above bubble,
  adjusted tempo (`{year}_team_results.csv`).
- **[`torvik_team_factors()`](https://hoopR.sportsdataverse.org/reference/torvik_team_factors.md)**
  — team four factors and shooting splits: eFG%, TOV%, OREB%/DREB%, FT
  rate, 2P/3P/FT splits and assist rates, each with its national rank
  (`{year}_fffinal.csv`).
- **[`torvik_game_schedule()`](https://hoopR.sportsdataverse.org/reference/torvik_game_schedule.md)**
  — full game-by-game schedule and results with pre-game predictions and
  post-game quality metrics (`{year}_super_sked.json`).
- **[`torvik_ncaa_results()`](https://hoopR.sportsdataverse.org/reference/torvik_ncaa_results.md)**
  — historical NCAA tournament performance by team, coach, conference or
  seed, including PASE / PAKE and round-by-round counts
  (`cgi-bin/ncaat.cgi`).
- **[`torvik_player_stats()`](https://hoopR.sportsdataverse.org/reference/torvik_player_stats.md)**
  — every player’s advanced season stat line: offensive rating, usage,
  shooting splits, rebounding/assist/turnover rates, box plus/minus and
  per-game box averages (`getadvstats.php`).
- **[`torvik_game_stats()`](https://hoopR.sportsdataverse.org/reference/torvik_game_stats.md)**
  — per-team-game stats: adjusted and raw offensive/defensive
  efficiency, four factors on both ends, tempo, result and pre-game win
  probability (`getgamestats.php`).

Requests route through hoopR’s shared
[`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md)
layer with a browser User-Agent; every wrapper returns a `hoopR_data`
tibble with a 3-column `@return` table and reports errors via the
standard `cli` reporters. (Note: the `cbbdata`/`api.cbbdata.com` service
that previously brokered Torvik data is defunct, so these wrap
barttorvik.com directly.)

#### **Basketball-Reference (`bref_*`)**

New `bref_*()` function family scraping publicly available NBA data from
Basketball-Reference — a source hoopR previously did not cover at all
(no account or API key required):

- **[`bref_players_stats()`](https://hoopR.sportsdataverse.org/reference/bref_players_stats.md)**
  — league-wide player season stats; pick the table with
  `table = "per_game"` / `"totals"` / `"advanced"` / `"per_minute"` /
  `"per_poss"`.
- **[`bref_teams_stats()`](https://hoopR.sportsdataverse.org/reference/bref_teams_stats.md)**
  — team season stats (`per_game`, `totals`, `per_poss`, `advanced`,
  `opponent`).
- **[`bref_standings()`](https://hoopR.sportsdataverse.org/reference/bref_standings.md)**
  — end-of-season conference standings with SRS and a playoff flag.
- **[`bref_draft()`](https://hoopR.sportsdataverse.org/reference/bref_draft.md)**
  — draft results paired with each pick’s career totals and advanced
  metrics.
- **[`bref_awards()`](https://hoopR.sportsdataverse.org/reference/bref_awards.md)**
  — end-of-season award voting (MVP, ROY, DPOY, SMOY, MIP, Clutch POY,
  COY) in one tidy tibble.
- **[`bref_team_roster()`](https://hoopR.sportsdataverse.org/reference/bref_team_roster.md)**
  — a team’s season roster.
- **[`bref_player_game_log()`](https://hoopR.sportsdataverse.org/reference/bref_player_game_log.md)**
  — a player’s game-by-game log for a season (by Basketball-Reference
  player-id slug, e.g. `jokicni01`).
- **[`bref_player_bios()`](https://hoopR.sportsdataverse.org/reference/bref_player_bios.md)**
  — the player index for a starting letter (career span, position,
  height/weight, birth date, college) plus each player’s
  Basketball-Reference id slug — a ready-made player **dictionary**.
- **[`bref_injuries()`](https://hoopR.sportsdataverse.org/reference/bref_injuries.md)**
  — the current Basketball-Reference NBA injury report.

Two Sports-Reference quirks are handled centrally: secondary tables
hidden in HTML comments are un-commented, and columns are read from each
cell’s `data-stat` attribute (so the multi-row “over-headers” don’t
mangle column names). Routes through hoopR’s shared
[`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md)
with a browser User-Agent. **Basketball-Reference rate-limits aggressive
scraping (~20 requests/minute)** — space repeated calls with
[`Sys.sleep()`](https://rdrr.io/r/base/Sys.sleep.html). Tests are gated
behind `BREF_TESTS=1`. No new dependencies (`rvest` already in
`Imports`).

#### **Salary & mock-draft sources (Spotrac / HoopsHype / NBADraft.net)**

New wrappers for third-party NBA salary and mock-draft sites, all public
HTML, no key required:

- **[`spotrac_team_cap()`](https://hoopR.sportsdataverse.org/reference/spotrac_team_cap.md)**
  — team salary-cap allocations, cap space, active players and average
  age from Spotrac (spotrac.com).

- **[`hoopshype_salaries()`](https://hoopR.sportsdataverse.org/reference/hoopshype_salaries.md)**
  — the **full league’s** player salaries (one row per player-season,
  current + future contract years) from HoopsHype (hoopshype.com).
  HoopsHype is now a Next.js app whose single salaries page paginates
  client-side, but each team page embeds that team’s complete roster in
  its `__NEXT_DATA__` payload — so this iterates the 30 team pages and
  stitches them together (~600 players) via a team-by-team approach.

- **[`nbadraft_mock_draft()`](https://hoopR.sportsdataverse.org/reference/nbadraft_mock_draft.md)**
  — the current consensus mock draft (both rounds) from
  [NBADraft.net](https://www.nbadraft.net).

**Basketball Insiders** was evaluated but **not** wrapped: its old
salary-widget backend (`hw-files.com`) is offline, and the surviving
page only exposes a team-cap summary redundant with
[`spotrac_team_cap()`](https://hoopR.sportsdataverse.org/reference/spotrac_team_cap.md).
For league-wide player salaries,
[`espn_nba_player_contracts()`](https://hoopR.sportsdataverse.org/reference/espn_nba_player_contracts.md)
remains the most complete source.

#### **RealGM (`realgm_*`) — Cloudflare-challenge bypass via headless Chrome**

RealGM (basketball.realgm.com) sits behind a Cloudflare JavaScript
challenge (`cf-mitigated: challenge`) that returns **HTTP 403** to every
libcurl-based client (`httr2`, `httr`, `rvest`) regardless of headers —
Cloudflare fingerprints the TLS handshake (JA3) *and* demands a
JavaScript proof-of-work to mint the `cf_clearance` cookie. An earlier
source audit recorded RealGM as **dead** on that basis. It is **not**
dead — it is reachable with a real browser engine, and 17 `realgm_*()`
wrappers now cover the NBA endpoint surface:

*Players & personnel*

- **[`realgm_players()`](https://hoopR.sportsdataverse.org/reference/realgm_players.md)**
  — active NBA player index (position, ht/wt, age, current team, years
  of service, pre-draft team / international club, nationality).
- **[`realgm_players_abroad()`](https://hoopR.sportsdataverse.org/reference/realgm_players_abroad.md)**
  — NBA-affiliated players on international rosters, with NBA-rights
  status (a view no first-party feed provides).
- **[`realgm_future_free_agents()`](https://hoopR.sportsdataverse.org/reference/realgm_future_free_agents.md)**
  — projected free-agent classes with Bird / veteran status, production,
  and the player’s listed **agent**.
- **[`realgm_coaches()`](https://hoopR.sportsdataverse.org/reference/realgm_coaches.md)**
  /
  **[`realgm_gms()`](https://hoopR.sportsdataverse.org/reference/realgm_gms.md)**
  — current head coaches / general managers with tenure and nationality.

*Standings, teams & stats*

- **[`realgm_standings()`](https://hoopR.sportsdataverse.org/reference/realgm_standings.md)**
  — both conferences with record, streak, splits.
- **[`realgm_teams()`](https://hoopR.sportsdataverse.org/reference/realgm_teams.md)**
  — team index with division and conference.
- **`realgm_player_stats(season, stat_type, season_type)`** —
  qualified-player leaderboards (Averages / Totals / Per-X / Advanced /
  Misc, across Regular Season / Playoffs / Preseason / Summer League).
- **`realgm_team_stats(season, stat_type, season_type)`** — team
  statistics.
- **[`realgm_individual_seasons()`](https://hoopR.sportsdataverse.org/reference/realgm_individual_seasons.md)**
  /
  **[`realgm_individual_games()`](https://hoopR.sportsdataverse.org/reference/realgm_individual_games.md)**
  — all-time best individual season / single-game leaderboards.

*Draft & salary*

- **`realgm_draft(year)`** — past-draft results (rounds 1–2 +
  undrafted), with pre-draft team and nationality.
- **[`realgm_draft_prospects()`](https://hoopR.sportsdataverse.org/reference/realgm_draft_prospects.md)**
  — current draft-prospect statistics.
- **[`realgm_early_entry()`](https://hoopR.sportsdataverse.org/reference/realgm_early_entry.md)**
  — early-entrant / withdrawal list.
- **[`realgm_salary_cap()`](https://hoopR.sportsdataverse.org/reference/realgm_salary_cap.md)**
  — salary-cap history & projections (cap, tax, aprons, exceptions).
- **[`realgm_rookie_scale()`](https://hoopR.sportsdataverse.org/reference/realgm_rookie_scale.md)**
  — rookie-scale contract amounts by pick.

*Transactions*

- **[`realgm_transactions()`](https://hoopR.sportsdataverse.org/reference/realgm_transactions.md)**
  — the league transactions log (RealGM publishes it as a dated
  narrative, not a table, so this parses the page DOM into one row per
  transaction with a real `Date`).

Self-describing returns carry their query parameters back as columns
([`realgm_player_stats()`](https://hoopR.sportsdataverse.org/reference/realgm_player_stats.md)/[`realgm_team_stats()`](https://hoopR.sportsdataverse.org/reference/realgm_team_stats.md)
echo `season`/`stat_type`/ `season_type`;
[`realgm_draft()`](https://hoopR.sportsdataverse.org/reference/realgm_draft.md)
echoes `draft_year` and a `round` label). Every wrapper drives headless
Chrome through the optional
[`chromote`](https://rstudio.github.io/chromote/) package (Chrome solves
the challenge natively in ~2 seconds). `chromote` + Google Chrome are
therefore a **Suggests-level** requirement for the `realgm_*` family
only; every other hoopR source still works with the standard HTTP stack.

#### **NBA injury reports (`rotowire_injuries()` / `bref_injuries()`)**

RotoWorld (`rotoworld.com`) was a long-standing NBA injuries source, but
NBC has since shut it down (it now 301-redirects to
`nbcsports.com/fantasy`; the injuries tool is gone). Two live
replacements:

- **[`rotowire_injuries()`](https://hoopR.sportsdataverse.org/reference/rotowire_injuries.md)**
  — the current NBA injury report from
  [RotoWire](https://www.rotowire.com) (a separate, live company).
  RotoWire renders the grid client-side from a JSON table endpoint, so
  this reads that JSON directly (player, team, position, injury, status,
  RotoWire player URL). The projected return date is subscriber-only and
  comes back as `NA`.
- **[`bref_injuries()`](https://hoopR.sportsdataverse.org/reference/bref_injuries.md)**
  — a second source, the Basketball-Reference injury report (see above).

#### **Basketball analytics utilities (`nba_*`, no network)**

A set of pure, vectorized basketball-math helpers — standard efficiency
/ rating / four-factor calculators. All return `NA` (not `Inf`/`NaN`) on
a zero denominator and are league-agnostic (NBA / WNBA / college box
scores):

- Shooting:
  [`nba_true_shooting_pct()`](https://hoopR.sportsdataverse.org/reference/nba_true_shooting_pct.md),
  [`nba_effective_fg_pct()`](https://hoopR.sportsdataverse.org/reference/nba_effective_fg_pct.md),
  [`nba_ft_rate()`](https://hoopR.sportsdataverse.org/reference/nba_ft_rate.md).
- Rating / pace:
  [`nba_possessions()`](https://hoopR.sportsdataverse.org/reference/nba_possessions.md),
  [`nba_pace()`](https://hoopR.sportsdataverse.org/reference/nba_pace.md),
  [`nba_offensive_rating()`](https://hoopR.sportsdataverse.org/reference/nba_offensive_rating.md),
  [`nba_defensive_rating()`](https://hoopR.sportsdataverse.org/reference/nba_defensive_rating.md),
  [`nba_net_rating()`](https://hoopR.sportsdataverse.org/reference/nba_net_rating.md).
- Player rate stats:
  [`nba_game_score()`](https://hoopR.sportsdataverse.org/reference/nba_game_score.md)
  (Hollinger),
  [`nba_usage_rate()`](https://hoopR.sportsdataverse.org/reference/nba_usage_rate.md),
  [`nba_assist_pct()`](https://hoopR.sportsdataverse.org/reference/nba_assist_pct.md),
  [`nba_assist_to_turnover()`](https://hoopR.sportsdataverse.org/reference/nba_assist_to_turnover.md),
  [`nba_turnover_pct()`](https://hoopR.sportsdataverse.org/reference/nba_turnover_pct.md),
  [`nba_oreb_pct()`](https://hoopR.sportsdataverse.org/reference/nba_oreb_pct.md),
  and
  [`nba_four_factors()`](https://hoopR.sportsdataverse.org/reference/nba_four_factors.md)
  (a tidy four-factors tibble).
- Scaling / enrichment:
  [`nba_per_minutes()`](https://hoopR.sportsdataverse.org/reference/nba_per_minutes.md)
  (per-36 by default),
  [`nba_per_possessions()`](https://hoopR.sportsdataverse.org/reference/nba_per_possessions.md)
  (per-100), and
  [`nba_add_advanced_metrics()`](https://hoopR.sportsdataverse.org/reference/nba_add_advanced_metrics.md),
  which detects the standard box-score columns present in a data frame
  and appends the advanced metrics it can compute.

#### **NBA player / team dictionaries & media (`nba_*`)**

- **[`nba_player_dict()`](https://hoopR.sportsdataverse.org/reference/nba_player_dict.md)**
  /
  **[`nba_team_dict()`](https://hoopR.sportsdataverse.org/reference/nba_team_dict.md)**
  — tidy player and team dictionaries (ids, names, teams,
  conference/division) for joining ids to names and fetching media, with
  headshot / logo URLs attached.
- **[`nba_player_headshot_url()`](https://hoopR.sportsdataverse.org/reference/nba_player_headshot_url.md)**
  /
  **[`nba_team_logo_url()`](https://hoopR.sportsdataverse.org/reference/nba_team_logo_url.md)**
  — vectorized builders for the official NBA CDN headshot and logo URLs.

#### **NBA result-set helpers (`nba_bind_sets()` / `nba_join_sets()` / `nba_nest_sets()`)**

hoopR’s NBA Stats wrappers return the endpoint’s `resultSets` verbatim
as a *named list of tibbles* (structure-faithful, lossless). These three
pure helpers reduce that list to a single tibble on demand — making
explicit, and composable, the three common result-set reductions:

- **`nba_bind_sets(tag_column = )`** — row-bind the sets into one long
  tibble, tagging each row with its origin (tactic **B**); columns
  absent from a set fill with `NA`. For sets that share a schema, or to
  stack with a tag.
- **`nba_join_sets(join_key = )`** — successively left-join the sets
  into one wide tibble on a shared key (tactic **C**). For different
  facets of one entity (e.g. `PlayerStats` + `TeamStats` on `GAME_ID`).
- **`nba_nest_sets(keep_cols = , nest_col = )`** — keep the key
  column(s) wide and nest every other column into a list-column,
  preserving the set origin (tactic **D**). For heterogeneous sets that
  can’t be bound or joined (e.g. a player profile’s season totals /
  career totals / awards).

All three take a named list of tibbles (an `nba_*()` return) and always
return a tibble. The default hoopR return (the list itself) is the “keep
them all” option.

#### **NBA combined-dataset wrappers (`nba_tidy_*()`)**

The per-dataset equivalent of the result-set helpers: each fetches a
specific multi-result-set endpoint and applies its canonical reduction
in one call, so you get the munged tibble directly. All are resilient to
the empty / partial sets stats.nba.com occasionally returns.

- **[`nba_tidy_franchise_history()`](https://hoopR.sportsdataverse.org/reference/nba_tidy_franchise_history.md)**
  — \[nba_franchisehistory()\]’s active + defunct sets row-bound into
  one franchise timeline, tagged `active` / `defunct` (tactic **B**).
- **`nba_tidy_boxscore(game_id)`** — a traditional player box score with
  each player’s team totals joined on by `GAME_ID` + `TEAM_ID` (team
  columns suffixed `_team`) (tactic **C**).
- **`nba_tidy_player_profile(player_id)`** — \[nba_playerprofilev2()\]’s
  many `PLAYER_ID`-keyed tables (season/career totals, highs, rankings)
  nested into a `.data` list-column, one row per table (tactic **D**).

#### **ESPN endpoint naming convention (game\_*/player\_*)**

The 3.1.0 ESPN wrappers are renamed to the shared sportsdataverse
taxonomy used by cfbfastR (and mirrored in wehoop):
`event_competitor* → game_team*`, `event_competition → game`,
`event_* → game_*`, and `athlete_* → player_*` (60 functions). These
wrappers are new in this dev cycle and were never on CRAN, so the rename
is applied directly (no deprecation shims). The web-common-v3
`/athletes/{id}/stats` wrapper becomes `*_player_stats_v3` (kept
alongside the core-v2 `*_player_stats`, a different endpoint).

#### **New data loaders**

13 new `load_*()` loaders bring NBA and MBB dataset coverage toward
parity with the wehoop `load_wnba_*()` / `load_wbb_*()` families,
reading the corresponding `espn_nba_*` /
`espn_mens_college_basketball_*` release tags on `sportsdataverse-data`:

- **NBA (7):**
  [`load_nba_standings()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_draft()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_officials()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md).
- **MBB (6):**
  [`load_mbb_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_standings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_officials()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).

Player/team season-stats loaders return long-format frames (averages /
totals / miscellaneous categories). Draft is NBA-only. All accept a
`seasons` vector (min 2002, draft min 2003) and the same `dbConnection`
/ `tablename` dots used by the `update_*_db()` helpers.

#### **New exported functions**

58 new ESPN wrappers added across 8 domains (29 per league × 2 leagues +
4 NBA-only). All built on shared internal helpers in
`R/espn_basketball_*_helpers.R` so each MBB / NBA pair stays DRY — one
bugfix in the helper propagates to both public wrappers. Same
internal-helpers-plus-thin-shims pattern wehoop uses for its WBB / WNBA
pair.

##### *Athlete coverage (×8 per league)*

| Function | Endpoint family | Description |
|----|----|----|
| `espn_mbb_athlete_info()` / `espn_nba_athlete_info()` | site-v2 | Athlete bio / team / position / status / college / draft info. |
| `espn_mbb_athlete_overview()` / `espn_nba_athlete_overview()` | web-common-v3 | Season overview + last-5-games + news + rotowire notes. |
| `espn_mbb_athlete_stats()` / `espn_nba_athlete_stats()` | web-common-v3 | Per-category stats as a named list (averages / totals). |
| `espn_mbb_athlete_gamelog()` / `espn_nba_athlete_gamelog()` | web-common-v3 | Game-by-game log. |
| `espn_mbb_athlete_splits()` / `espn_nba_athlete_splits()` | web-common-v3 | Long-format home / away / opponent splits. |
| `espn_mbb_athlete_eventlog()` / `espn_nba_athlete_eventlog()` | core-v2 | Per-event log. `statistics.$ref` URLs returned as `statistics_ref` character column (not auto-resolved). |
| `espn_mbb_athlete_awards()` / `espn_nba_athlete_awards()` | core-v2 | Awards (sparse / often empty); empty payload returns a canonical-shape empty tibble. |
| `espn_mbb_athlete_statisticslog()` / `espn_nba_athlete_statisticslog()` | core-v2 | Per-season statistics log. |

##### *Team detail (×5 per league)*

| Function | Description |
|----|----|
| [`espn_mbb_team()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) / [`espn_nba_team()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) | Single-team info as a named list (`Info`, `Record`, `NextEvent`, `StandingSummary`, `Coaches`). |
| [`espn_mbb_team_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) / [`espn_nba_team_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) | Roster (one row per athlete with position, height, weight, headshot). |
| [`espn_mbb_team_schedule()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_schedule.md) / [`espn_nba_team_schedule()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_schedule.md) | Schedule (one row per event with opponent, venue, broadcast, result). |
| [`espn_mbb_team_leaders()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) / [`espn_nba_team_leaders()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) | Statistical leaders in long format per category-rank-athlete. |
| [`espn_mbb_team_news()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_news.md) / [`espn_nba_team_news()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_news.md) | Team-scoped news feed. |

##### *Event detail (×4 per league)*

| Function | Description |
|----|----|
| `espn_mbb_event_odds()` / `espn_nba_event_odds()` | Game-level odds (one row per provider). |
| `espn_mbb_event_probabilities()` / `espn_nba_event_probabilities()` | Paginated play-level win probabilities (page loop capped at 50 pages; respects `limit`). |
| `espn_mbb_event_officials()` / `espn_nba_event_officials()` | Per-game officials. |
| `espn_mbb_event_broadcasts()` / `espn_nba_event_broadcasts()` | Broadcast outlets. |

##### *League catalog (×6 per league)*

| Function | Description |
|----|----|
| [`espn_mbb_leaders()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_leaders.md) / [`espn_nba_leaders()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_leaders.md) | League leaders (web-common-v3 `statistics/byathlete`). |
| [`espn_mbb_venues()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_venues.md) / [`espn_nba_venues()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_venues.md) | Venue catalog. |
| [`espn_mbb_coaches()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coaches.md) / [`espn_nba_coaches()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coaches.md) | Coach roster. |
| [`espn_mbb_athletes_index()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_athletes_index.md) / [`espn_nba_athletes_index()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_athletes_index.md) | Paginated athlete index with progress messages. |
| [`espn_mbb_seasons()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_seasons.md) / [`espn_nba_seasons()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_seasons.md) | Season list. |
| [`espn_mbb_season_info()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_info.md) / [`espn_nba_season_info()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_info.md) | Single-season info. |

##### *News + calendar (×2 per league)*

| Function | Description |
|----|----|
| [`espn_mbb_news()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_news.md) / [`espn_nba_news()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_news.md) | League-level news feed (site-v2 `/news`). |
| [`espn_mbb_calendar()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_calendar.md) / [`espn_nba_calendar()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_calendar.md) | Scoreboard calendar blocks (site-v2 `/scoreboard?dates={season}`). |

##### *Injuries (×2 per league)*

| Function | Description |
|----|----|
| [`espn_mbb_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_injuries.md) / [`espn_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_injuries.md) | League-wide injury feed (site-v2 `/injuries`). |
| [`espn_mbb_team_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_injuries.md) / [`espn_nba_team_injuries()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_injuries.md) | Team-scoped injury feed (site-v2 `/teams/{id}/injuries`). |

MBB injury data is typically sparse on ESPN; both variants return an
empty tibble (rather than erroring) when no injuries are reported.

##### *NBA-only ESPN endpoints*

| Function | Description |
|----|----|
| [`espn_nba_draft()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Paginates core-v2 `/seasons/{year}/draft` (up to 20 pages); flat tibble of picks. |
| [`espn_nba_freeagents()`](https://hoopR.sportsdataverse.org/reference/espn_nba_freeagents.md) | Wraps core-v2 `/seasons/{year}/freeagents`; returns an empty tibble outside the off-season free-agent window. |
| [`espn_nba_transactions()`](https://hoopR.sportsdataverse.org/reference/espn_nba_transactions.md) | Wraps site-v2 `/transactions?season={year}&limit={limit}` with null-safe `to_team_id` for release transactions. |
| [`espn_nba_conferences()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_conferences.md) | NBA-side analog of [`espn_mbb_conferences()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_conferences.md), against the NBA scoreboard-conferences endpoint. |

##### *Tier 1 core-v2 expansion (crawler-driven)*

22 new wrappers across 9 resource families, surfaced by an internal
`$ref`-following crawler that mapped the reachable basketball API
surface (21,962 fetches, 1,570 unique templates across all 4 basketball
leagues). Each wrapper is a thin shim over a shared
`.espn_basketball_*()` helper. WNBA + WBB siblings ship in wehoop’s
matching release.

| Function | Description |
|----|----|
| [`espn_nba_team_season_profile()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) / [`espn_mbb_team_season_profile()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team.md) | Era-correct team identity in a specific season plus `$ref` URLs for deeper resources (record, statistics, leaders, coaches, etc.). Historical depth back to **1947** (NBA) / **1939** (MBB). |
| [`espn_nba_franchise()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_franchise.md) / [`espn_mbb_franchise()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_franchise.md) | Franchise-level metadata. IDs are stable across relocations and rebrands. |
| [`espn_nba_franchises()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_franchises.md) / [`espn_mbb_franchises()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_franchises.md) | Index of franchise IDs in the league. |
| `espn_nba_athlete_contracts()` | Index of contract seasons recorded for an NBA athlete (NBA-only — WNBA athletes return empty). |
| `espn_nba_athlete_contract()` | Salary, cap-rule flags, Bird status, and trade protections for one (athlete × season). |
| [`espn_nba_season_awards()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_awards.md) / [`espn_mbb_season_awards()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_awards.md) | Index of award IDs given out in a season. |
| [`espn_nba_award()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_award.md) / [`espn_mbb_award()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_award.md) | Award detail with winners (one row per winner; multi-recipient awards like All-NBA return 5 rows). |
| [`espn_nba_futures()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_futures.md) / [`espn_mbb_futures()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_futures.md) | Per-season futures betting board in long format (one row per market × team × sportsbook). |
| [`espn_nba_tournaments()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournaments.md) / [`espn_mbb_tournaments()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournaments.md) | Index of league-tracked tournaments. |
| [`espn_nba_tournament()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournament.md) / [`espn_mbb_tournament()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournament.md) | Single tournament metadata + seasons-list `$ref`. |
| [`espn_nba_tournament_seasons()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournament_seasons.md) / [`espn_mbb_tournament_seasons()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournament_seasons.md) | Seasons in which a given tournament was held. |
| [`espn_nba_team_record()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_record.md) / [`espn_mbb_team_record()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_record.md) | Long-format record breakdown for one team in one season-type (Overall / Home / Road / vs Conference / etc.). |
| [`espn_nba_coach()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coach.md) / [`espn_mbb_coach()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coach.md) | Single-coach biography, current team / college refs, and counts of career-record + per-season coaching entries. |
| [`espn_nba_powerindex()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_powerindex.md) / [`espn_mbb_powerindex()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_powerindex.md) | Per-season Basketball Power Index and related metrics, long format (one row per team × stat). |

##### *Tier 2A core-v2 expansion — season metadata*

10 new wrappers across 5 resource families covering season-level
metadata: season types, the per-(season × season-type) leaderboards, and
(mostly college-only) season rankings. Backed by a shared
`R/espn_basketball_season_meta_helpers.R`. WNBA + WBB siblings ship in
wehoop’s matching release.

| Function | Description |
|----|----|
| [`espn_nba_season_types()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_types.md) / [`espn_mbb_season_types()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_types.md) | Index of season-type IDs that exist for one season (1 = preseason, 2 = regular, 3 = postseason, 4 = off-season). |
| [`espn_nba_season_type()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_type.md) / [`espn_mbb_season_type()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_type.md) | Single season-type detail (start / end dates, has-groups / has-standings / has-legs flags, `$ref` URLs to deeper resources). |
| [`espn_nba_season_leaders()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_leaders.md) / [`espn_mbb_season_leaders()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_leaders.md) | Per-(season × season-type) leaderboards in long format (one row per category × rank). 14–15 categories × 25 leaders ≈ 350 rows. |
| [`espn_nba_season_rankings()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_rankings.md) / [`espn_mbb_season_rankings()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_rankings.md) | Index of season-level rankings recorded for a season (NBA / WNBA return zero; MBB / WBB return AP Top 25 + Coaches Poll). |
| [`espn_nba_season_ranking()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_ranking.md) / [`espn_mbb_season_ranking()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_ranking.md) | Per-week snapshot index for one ranking source — each row resolves to a per-week ranked-teams endpoint. |

##### *Tier 2A core-v2 expansion — weeks + per-week rankings*

8 new wrappers across 4 resource families covering the week structure of
a season. Backed by a shared `R/espn_basketball_week_helpers.R`. WNBA +
WBB siblings ship in wehoop’s matching release.

| Function | Description |
|----|----|
| [`espn_nba_season_weeks()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_weeks.md) / [`espn_mbb_season_weeks()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_weeks.md) | Index of weeks within one (season × season-type). Typical: ~20 weeks for regular season. NBA / WNBA also have weeks; rankings only populate for MBB / WBB. |
| [`espn_nba_season_week()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_week.md) / [`espn_mbb_season_week()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_week.md) | Single-week metadata (number, start / end dates, text label, `$ref` to the per-week rankings endpoint). |
| [`espn_nba_week_rankings()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_week_rankings.md) / [`espn_mbb_week_rankings()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_week_rankings.md) | Index of ranking sources for one week (NBA returns zero; MBB returns AP + Coaches). |
| [`espn_nba_week_ranking()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_week_ranking.md) / [`espn_mbb_week_ranking()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_week_ranking.md) | The ranked teams (typically 25 rows) for one (season-type × week × source). Includes current / previous rank, points, first-place votes, trend, record summary, team `$ref`. |

##### *Tier 2A core-v2 expansion — groups (conferences and divisions)*

8 new wrappers across 4 resource families covering the per-season group
hierarchy (conferences, divisions, and member teams). Backed by a shared
`R/espn_basketball_group_helpers.R`. WNBA + WBB siblings ship in
wehoop’s matching release.

| Function | Description |
|----|----|
| [`espn_nba_season_groups()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_groups.md) / [`espn_mbb_season_groups()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_groups.md) | Index of group IDs (conferences / divisions) for one (season × season-type). |
| [`espn_nba_season_group()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md) / [`espn_mbb_season_group()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md) | Single-group metadata (name, abbreviation, midsize / short name, `is_conference` flag) plus `$ref` URLs to parent, children, member teams, and standings. |
| [`espn_nba_season_group_children()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md) / [`espn_mbb_season_group_children()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md) | Index of child groups (e.g. divisions inside a conference, or conferences inside the NCAA Division I umbrella group). |
| [`espn_nba_season_group_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md) / [`espn_mbb_season_group_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_season_group.md) | Index of team IDs that belong to the group for that (season × season-type). |

##### *Tier 2A core-v2 expansion — team deep + coach-in-season*

7 new wrappers across 4 resource families covering deeper per-team and
per-coach core-v2 endpoints. Backed by a shared
`R/espn_basketball_team_deep_helpers.R`. WNBA + WBB siblings (where
applicable) ship in wehoop’s matching release.

| Function | Description |
|----|----|
| [`espn_nba_team_odds_records()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_odds_records.md) / [`espn_mbb_team_odds_records()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_odds_records.md) | Long-format odds-records breakdown (Money Line / ATS / O/U × Overall / Home / Road × W/L/Push). Sparse — many (team × season-type) combinations return empty. Default `season_type = 0` (all-types aggregate, where ESPN actually populates). |
| [`espn_nba_team_depthchart()`](https://hoopR.sportsdataverse.org/reference/espn_nba_team_depthchart.md) | NBA-only long-format depth chart (one row per position × rank × athlete). |
| [`espn_nba_team_season_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_season_roster.md) / [`espn_mbb_team_season_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_season_roster.md) | Per-season roster (core-v2 `seasons/{y}/teams/{id}/athletes`). Distinct from the existing site-v2 `espn_*_team_roster()`: era-correct, available back to the league’s earliest season. |
| [`espn_nba_coach_season()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coach_season.md) / [`espn_mbb_coach_season()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coach_season.md) | Single-coach metadata for one (coach × season). Includes name, birth info, and `$ref`s to person / college / team. Sparse coverage — many combinations 404. |

##### *Tier 2A core-v2 expansion — athlete career + draft pick*

5 new wrappers across 3 resource families covering career-level athlete
endpoints and the single-draft-pick lookup. Backed by
`R/espn_basketball_athlete_career_helpers.R` and
`R/espn_basketball_draft_helpers.R`.

| Function | Description |
|----|----|
| `espn_nba_athlete_seasons()` / `espn_mbb_athlete_seasons()` | List of seasons an athlete appeared in. |
| `espn_nba_athlete_career_stats()` / `espn_mbb_athlete_career_stats()` | Long-format career stats. Default `stat_type = 0L` fetches the standard “All Splits” / regular-season view; pass a vector like `c(0L, 1L, 2L)` to bind multiple types (postseason / career aggregate) via a `stat_type_id` column. Coverage of types 1 and 2 is sparse — many athletes only populate type 0. |
| [`espn_nba_draft_pick()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Single NBA draft-pick detail (defaults to most-recent NBA season, round 1, pick 1). MBB has no draft endpoint, so this wrapper is NBA-only on the hoopR side. |

##### *Tier 2B core-v2 expansion — athlete event log + draft completion*

5 new wrappers across 2 resource families. Extends the athlete and draft
endpoint coverage with the remaining per-season core-v2 endpoints.

| Function | Description |
|----|----|
| `espn_nba_athlete_eventlog_v2()` / `espn_mbb_athlete_eventlog_v2()` | Per-season event log from core-v2 (`seasons/{y}/athletes/{id}/eventlog`). One row per (event × team) appearance with `played` flag + event/competition `$ref`s. Distinct from the existing `espn_*_athlete_eventlog()` which hits the web-common-v3 gamelog endpoint with stats per game. |
| [`espn_nba_draft_rounds()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Round-level summary for one NBA draft year (one row per round with pick count + completion status). |
| [`espn_nba_draft_athletes()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Index of every athlete in a given NBA draft year (~102 entries: 60 picks + undrafted invitees). |
| [`espn_nba_draft_status()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Single-row snapshot of one draft year’s current state. |

##### *Tier 2B core-v2 expansion — event meta endpoints*

8 new wrappers across 4 resource families. Each wraps
`events/{eid}/competitions/{cid}/...` and is added to both NBA and MBB
shim files (16 new public functions across both leagues per package = 8
each).

| Function | Description |
|----|----|
| `espn_nba_event_situation()` / `espn_mbb_event_situation()` | Live game situation: timeouts, fouls, fouls-to-give, bonus state, last-play `$ref`. Single-row tibble. |
| `espn_nba_event_predictor()` / `espn_mbb_event_predictor()` | Pre-game predictor statistics in long format (one row per team × stat). Stats include matchup quality, predicted score, win pct, team-predicted MoV. Returns empty for events without predictor data. |
| `espn_nba_event_powerindex()` / `espn_mbb_event_powerindex()` | Per-event power-index `$ref` index. Coverage is sparse — most events return zero items. |
| `espn_nba_event_propbets()` / `espn_mbb_event_propbets()` | Per-(event × provider) prop-bet markets in long format. One row per (athlete × prop type) with american / decimal / fraction odds + current target line. Auto-paginates. |

##### *Tier 2B core-v2 expansion — event competitor sub-resources*

5 new resource families under
`events/{eid}/competitions/{cid}/competitors/{team_id}/`, each shimmed
for NBA and MBB (10 new public functions per package). Pair the team_id
with the event_id from `espn_*_schedule()` (or any
`boxscore.teams[].id`).

| Function | Description |
|----|----|
| `espn_nba_event_competitor_linescores()` / `espn_mbb_event_competitor_linescores()` | Per-quarter scoring for one team in one event. One row per period (regulation + overtime). |
| `espn_nba_event_competitor_leaders()` / `espn_mbb_event_competitor_leaders()` | Top performers per team in long format: one row per (category × athlete rank). Categories typically include points, rebounds, assists, and rating. |
| `espn_nba_event_competitor_roster()` / `espn_mbb_event_competitor_roster()` | Game-day roster index for one team. Returns athlete ids + core-v2 `$ref` URLs for deferred dereferencing. |
| `espn_nba_event_competitor_statistics()` / `espn_mbb_event_competitor_statistics()` | Full team-game statistics in long format (one row per category × stat) with both numeric values and display strings. |
| `espn_nba_event_competitor_records()` / `espn_mbb_event_competitor_records()` | Team records as of the event: overall / home / away / conference / division breakdowns. |

##### *Tier 2F core-v2 expansion — typed-detail companions*

5 new resource families completing index/detail pairs for existing
wrappers. NBA-only or 3-league coverage where the underlying ESPN
endpoint isn’t symmetric:

| Function | Description |
|----|----|
| `espn_nba_event_official_detail()` / `espn_mbb_event_official_detail()` | Per-official details (name, position, order) for one event. **Note**: the URL segment is the *crew order* (1-indexed) not the ESPN stable official_id — the wrapper takes `order =` to match `event_officials()$order`. |
| [`espn_nba_team_record_detail()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_record_detail.md) / [`espn_mbb_team_record_detail()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_record_detail.md) | Per-record stat array in long format. Use `team_record()` to enumerate `record_id` values (overall / home / away / conference / per-opponent). Returns 21 rows × 15 cols for one NBA record. |
| [`espn_nba_coach_record()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coach_record.md) / [`espn_mbb_coach_record()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_coach_record.md) / `espn_wbb_coach_record()` | Coach career record by type in long format. Types: 0 = Total, 1 = Pre Season, 2 = Regular Season, 3 = Post Season. |
| [`espn_nba_tournament_season()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournament_season.md) / [`espn_mbb_tournament_season()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_tournament_season.md) | Single tournament-year detail (id, displayName, numberOfRounds, bracketology `$ref`). |
| [`espn_nba_draft_athlete_detail()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Rich single-row drafted-player record: height/weight, position, pick (overall/round/team), athlete `$ref`. |

##### *Tier 2E.2 core-v2 expansion — team-season stats + quick lookups*

3 new resource families across NBA + MBB (5 new exports — season_draft
is NBA-only). Surfaces the full team-season stat sheet (with league rank
per stat), a quick-lookup wrapper for a single team’s final score in one
event, and the draft-year top-level metadata.

| Function | Description |
|----|----|
| [`espn_nba_team_season_statistics()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_season_statistics.md) / [`espn_mbb_team_season_statistics()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_season_statistics.md) | **Full team-season-type stat sheet in long format** (one row per category × stat). Each row carries `rank` + `rank_display_value` for league ranking per stat. Smoke-tested: 109 rows × 13 cols for one NBA team. |
| `espn_nba_event_competitor_score()` / `espn_mbb_event_competitor_score()` | Single-row final score for one team in one event: `value`, `display_value`, `winner` flag, source metadata. |
| [`espn_nba_season_draft()`](https://hoopR.sportsdataverse.org/reference/espn_nba_draft.md) | Draft-year top-level metadata: `year`, `number_of_rounds`, `display_name`, plus sub-refs to athletes/rounds/status. |

##### *Tier 2E.1 core-v2 expansion — event-scoped player + play deep dives*

4 new resource families covering per-game player stats, starter/DNP
metadata, single-play detail, and on-court personnel (8 new public
functions per package).

| Function | Description |
|----|----|
| `espn_nba_event_player_box()` / `espn_mbb_event_player_box()` | **Per-game box score for one athlete** in long format (one row per category × stat). Same shape as `event_competitor_statistics()` but scoped to a single athlete-in-event. Smoke-tested: 99 rows × 12 cols for one NBA athlete. |
| `espn_nba_event_competitor_roster_entry()` / `espn_mbb_event_competitor_roster_entry()` | Per-athlete game-day roster row: `starter` flag, `did_not_play` + `reason`, `ejected`, `period` of entry, `for_player_id` if a substitution. |
| `espn_nba_event_play()` / `espn_mbb_event_play()` | Rich single-play detail: sequence, period, clock, type, text, scoring/shooting flags, score, team `$ref`, shot coordinates. |
| `espn_nba_event_play_personnel()` / `espn_mbb_event_play_personnel()` | Players on court at a specific play in long format. Coverage is sparse — many plays return zero rows; wrapper returns a typed empty tibble. |

##### *Tier 2D core-v2 expansion — position dictionary*

2 new resource families for the league-specific position dictionary (4
new public functions). Position ids are **not** shared across the
basketball family — id `1` resolves to `Point Guard` in NBA and `Center`
in MBB. These wrappers make the dictionary explicit so users can
disambiguate position `$ref` URLs in athlete records.

| Function | Description |
|----|----|
| [`espn_nba_positions()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_positions.md) / [`espn_mbb_positions()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_positions.md) | League position dictionary index. One row per position with id + canonical `$ref`. |
| [`espn_nba_position()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_position.md) / [`espn_mbb_position()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_position.md) | Single-position detail: id, name, displayName, abbreviation, leaf flag, parent `$ref`. |

#### **Behavior changes to existing functions**

##### *Bug fixes*

| Function | Fix |
|----|----|
| [`nba_schedule()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | Migrated off the retired `stats.nba.com/stats/scheduleleaguev2` endpoint (returns `Connection was reset` across multiple client environments; issues [\#184](https://github.com/sportsdataverse/hoopR/issues/184) and [\#187](https://github.com/sportsdataverse/hoopR/issues/187)) to the public CDN at `cdn.nba.com/static/json/staticData/scheduleLeagueV2.json`. Same `leagueSchedule.gameDates[].games[]` payload, no authentication or special headers, stays current with the live season. G-League schedules now come from the `_2`-suffixed variant on the same CDN. For historical seasons (CDN only serves the current season) the function emits a [`message()`](https://rdrr.io/r/base/message.html) directing users at `load_nba_schedule(seasons = ...)`. Also initializes `games <- NULL` before `tryCatch` (issue [\#184](https://github.com/sportsdataverse/hoopR/issues/184)). Verified 2026-05-16: returns 1,398 NBA games × 52 cols for 2025-26. |
| [`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md) | Reordered query-string parameter ordering to put `LeagueID` first. As of 2026 the NBA Stats API rejects the alphabetical ordering (`Counter, DateFrom, DateTo, Direction, LeagueID, ...`) with a Cloudflare HTML error page; `LeagueID`-first matches the nba.com client and parses successfully. Verified 2026-05-16: returns 2,460 NBA rows with `SEASON_ID=22025`. Parallel fix to the WNBA equivalent in `wehoop`. |
| [`ncaa_mbb_NET_rankings()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_NET_rankings.md) | Hardened against NCAA.com column drift. The function now uses `dplyr::rename(dplyr::any_of(...))` so renamed / added columns (e.g. new `Quad 1..4` headers) no longer break the documented schema; existing consumers keep working and new columns ride along untouched. |
| ESPN wrappers | Moved [`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md) and [`check_status()`](https://hoopR.sportsdataverse.org/reference/check_status.md) *inside* `tryCatch` so transient HTTP errors surface as `cli_alert_danger()` + empty fallback rather than escaping the function. Affects every `espn_nba_*` / `espn_mbb_*` wrapper. |
| [`ncaa_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_teams.md) | No longer returns `NA` ids. `stats.ncaa.org` migrated team links from the legacy `/team/{team_id}/{season_id}` pair to a single modern `/teams/{season_team_id}` resource, so the previous `str_extract("(\\d+)/(\\d+)")` matched nothing. The function now extracts ids from whichever url shape is present (legacy rows populate `team_id`/`season_id`; modern rows populate the new `season_team_id` column), so the id columns are never all-`NA` when the site flips formats. |

#### **Documentation improvements**

##### *@return column descriptions on every exported function*

Every `@return` markdown table across the 39 R source files is upgraded
from two columns (`col_name | types`) to three columns
(`col_name | types | description`). **6,039 total table rows** touched;
every result set on every function now ships a per-column description in
`?<function>` help, the pkgdown reference, and the rendered man pages.

**Coverage** — frequency-weighted, what `?fn` readers actually see —
**58.4% of the 6,039 [@return](https://github.com/return) table rows now
carry a hand-quality description** (curated + ESPN-API + mined). The
remaining 41.6% are heuristic-fallback rows; the heuristic generator’s
snake_case expansion + suffix rules cover most of those acceptably, and
the long tail is dominated by single-occurrence columns from low-traffic
NBA Stats endpoints.

**Description sources** (precedence order, first match wins):

1.  `tools/docs/column_descriptions_curated.csv` — 619 hand-authored
    entries covering high-traffic columns and basketball / ESPN domain
    conventions.
2.  `tools/docs/column_descriptions_api.csv` — 188 ESPN-authored
    descriptions mined live from 14 endpoints per league across both
    `nba` and `mens-college-basketball`, covering 9 endpoint families:
    core-v2 athlete statistics (per-season, post-season, career),
    core-v2 team statistics, core-v2 statisticslog, core-v2 leaders,
    web-v3 athlete stats / splits / gamelog / overview, and web-v3
    statistics/byathlete leaderboards. Three response shapes are
    recognized: nested categories with stats objects, parallel arrays
    under categories, and top-level parallel-array shapes (splits /
    gamelog).
3.  Mined `\item{...}{...}` lines from existing `\describe{}` blocks.
4.  Heuristic patterns driven by column-name suffixes (`*_id`, `*_pct`,
    `*_made`, `*_attempted`, `*_per_36`, etc.) with basketball-friendly
    noun substitution.

**New tooling under `tools/docs/`** (`.Rbuildignore`’d via the existing
`^tools$` rule):

| File | Purpose |
|----|----|
| `build_column_descriptions.R` | One-shot dictionary builder. |
| `column_descriptions_curated.csv` | Hand-edit surface; overrides API / mined / heuristic outputs. |
| `column_descriptions_api.csv` | ESPN-API-mined descriptions, regenerated by `mine_api_descriptions.R`. |
| `column_descriptions.csv` | Generated dictionary (1,956 rows; 619 curated, 168 ESPN-API, 5 mined, 0 parameter-overlap, 1,164 heuristic). |
| `mine_api_descriptions.R` | Driver that probes the ESPN endpoints which self-document their stat columns. |
| `audit_column_descriptions.R` | Coverage / leverage diagnostic. |
| `markdown_man_table_helper.R` | Programmatic helpers (`load_column_descriptions()`, `make_return_table_md()`, `roxygenize_return()`, `augment_return_tables_in_file()`, `augment_all_r_files()`, `mine_espn_api_descriptions(url)`). |
| `espn_endpoints_catalog.md` | Basketball-scoped ESPN endpoint reference used to scope the miner. |

The sweep is idempotent and offline (no API calls needed for the
augmentation itself; existing `|col_name|types|` tables in each
`@return` block are the parse input).

#### **Internals**

##### *HTTP layer — proxy support restored*

When the package migrated from `httr` to `httr2` in 3.0.0, the legacy
[`httr::use_proxy()`](https://httr.r-lib.org/reference/use_proxy.html)
plumbing was dropped and
[`request_with_proxy()`](https://hoopR.sportsdataverse.org/reference/request_with_proxy.md)
quietly stopped honoring proxies (its `...` was preserved purely for
source compatibility). Both
[`request_with_proxy()`](https://hoopR.sportsdataverse.org/reference/request_with_proxy.md)
and the lower-level
[`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md)
now accept a `proxy =` argument:

- `proxy = NULL` (default) — libcurl reads `http_proxy` / `https_proxy`
  / `no_proxy` env vars automatically.
- `proxy = "http://host:port"` — string form, forwarded to
  `httr2::req_proxy(url = ...)`.
- `proxy = list(url=, port=, username=, password=, auth=)` — named list
  spread into
  [`httr2::req_proxy()`](https://httr2.r-lib.org/reference/req_proxy.html)
  for authenticated proxies.

Resolution order in
[`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md):
explicit `proxy =` arg → `getOption("hoopR.proxy")` → libcurl env vars.
The `...` thread works for NBA Stats wrappers (which forward into
[`request_with_proxy()`](https://hoopR.sportsdataverse.org/reference/request_with_proxy.md));
ESPN / KenPom / NBA G-League wrappers call
[`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md)
directly without `...`, so use `options(hoopR.proxy = ...)` at the top
of the session to cover those without per-function plumbing.

##### *Error-handling consolidation*

| Helper | Role |
|----|----|
| `.report_api_error(e, hint, args)` | Standardized `tryCatch` error handler — emits a `cli_alert_danger()` with hint text plus the captured arg list, then returns an empty fallback. |
| `.report_api_warning(w, args)` | Companion warning handler. |
| [`.interp_braces()`](https://hoopR.sportsdataverse.org/reference/dot-interp_braces.md) | Internal helper for safely interpolating `{var}` syntax in cli alerts when the variable might contain braces of its own. |
| [`.capture_args()`](https://hoopR.sportsdataverse.org/reference/dot-capture_args.md) | Helper used at the top of arg-less wrappers (i.e. those whose only formal is `...`) so the error/warning reporters still see the call args. Equivalent to `mget(setdiff(names(formals()), "..."))` for wrappers with formals. |

Every `tryCatch(expr = ...)` block in ESPN, NBA Stats, and KenPom
wrappers now uses these helpers instead of hand-rolled
`cli::cli_alert_danger("{Sys.time()}: ...")` strings. Behavior is the
same; the message includes the captured args, which makes failed-call
debugging much faster.

##### *Dependency cleanup*

- Removed `glue` from `Imports`; demoted to `Suggests` (retained only
  for downstream package-level references).
- Replaced `glue::glue(...)` call-sites with
  [`sprintf()`](https://rdrr.io/r/base/sprintf.html) /
  [`paste0()`](https://rdrr.io/r/base/paste.html) / base R in URL
  builders, `pad_id()`, `pad_time()`, and `cli` alert strings.
- Replaced
  [`glue::glue_sql()`](https://glue.tidyverse.org/reference/glue_sql.html)
  with parameterized
  [`DBI::dbExecute()`](https://dbi.r-dbi.org/reference/dbExecute.html) /
  [`DBI::dbGetQuery()`](https://dbi.r-dbi.org/reference/dbGetQuery.html)
  calls in `load_*` family functions.

##### *Tooling*

- Ported wehoop’s `tools/` patch scripts (`patch_df_list_init.R`,
  `patch_return_var_init.R`, `flip_expect_equal_cols.R`,
  `inject_skip_guard.R`, `inject_skip_helpers.R`,
  `sweep_error_handlers.R`, `find_parse_errors.R`) for future audit /
  sweep work.
- Added `tools/run_doctoc.R` — a no-deps R replacement for the npm
  `doctoc` CLI, used to regenerate the NEWS.md / CONTRIBUTING.md TOCs.
  Run with
  `Rscript tools/run_doctoc.R --maxlevel 2 NEWS.md CONTRIBUTING.md`.

##### *Test infrastructure*

- Live API test env vars enabled by default in the R CMD check workflow
  (previously had to be set per-job).
- Additional test-suite hardening sweeps applied via the ported `tools/`
  scripts: return-value init guards on edge-case wrappers,
  subset-direction column assertions, skip-on-empty guards where
  wrappers can legitimately return empty.

#### **Late-cycle additions and fixes (August 2026)**

##### *NCAA MBB + shots + model-dataset loaders*

36 further bulk-data loaders, following the established `load_*()`
shape:

- A 13-function NCAA men’s-basketball family reading the
  stats.ncaa.org-derived datasets produced by the companion
  `sportsdataverse-py` engine (hoopR ships loaders only):
  [`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md),
  `_shots()`, `_lineups()`, `_matchup_stints()`, `_possessions()`,
  `_rapm()` (league-wide regularized adjusted plus-minus),
  `_rapm_within_team()`, `_player_box()`, `_team_box()`, `_rosters()`,
  `_team_rosters()`, `_schedule()`, and `_team_ids()`.
- [`load_nba_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md)
  and
  [`load_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  for ESPN shot events (20-column schema verified against real
  downloaded assets).
  [`load_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  documents and enforces the 2004/2005 gap seasons (no shot-coordinate
  assets were published for those two seasons).
- Three model datasets:
  [`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
  (RAPM/SPM/BPM/DARKO),
  [`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
  (KenPom-style adjusted efficiency), and
  [`load_mbb_player_value()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
  (box-BPM), reading the `nba_player_impact` / `mbb_ratings` /
  `mbb_player_value` release tags. The latter two are parquet-only, so
  [`parquet_from_url()`](https://hoopR.sportsdataverse.org/reference/parquet_from_url.md)
  is added to `utils.R` and `arrow` moves into `Suggests`.
- An 18-function `nba_stats` release-dataset family mirroring the
  `wnba_stats_*` loaders in `wehoop`: 17 tag loaders
  ([`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
  `_draft()`, `_game_lineups()`, `_game_rosters()`, `_lineups()`,
  `_officials()`, `_pbp()`, `_player_boxscores()`,
  `_player_game_logs()`, `_player_season_stats()`, `_possessions()`,
  `_rosters()`, `_schedule()`, `_shots()`, `_standings()`,
  `_team_boxscores()`, `_team_season_stats()`) plus
  [`load_nba_stats_leaguedash()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_leaguedash.md)
  (a 36-table cube),
  [`update_nba_stats_db()`](https://hoopR.sportsdataverse.org/reference/update_nba_stats_db.md),
  and
  [`most_recent_nba_stats_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_stats_season.md).
  **Seasons are keyed on the START year** (e.g. `2024` = the 2024-25
  season), unlike the ESPN-backed `load_nba_*()` family which keys on
  the season’s end year — documented on each function.

All were verified live against the published release assets, with
returns documentation derived from the real files.

##### *Database write plumbing*

- `...` is now genuinely forwarded to
  [`DBI::dbWriteTable()`](https://dbi.r-dbi.org/reference/dbWriteTable.html)
  across 23 loader call sites, and the dead
  `dots <- rlang::dots_list(...)` capture that never fed anywhere is
  removed.
- 16 loaders that accepted/documented an optional
  `dbConnection`/`tablename` write without performing it now perform it:
  [`load_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_standings()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_officials()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_draft()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_rosters()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_nba_player_core()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
  [`load_mbb_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_player_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_team_stats()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_standings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_officials()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
  [`load_mbb_player_core()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).
- Repaired the `hoopR_data` class vector (`make_hoopR_data()` and every
  `load_nba_*()` / `load_mbb_*()` / crosswalk loader): `"data.table"`
  had been mixed into the class vector alongside `"tbl_df"` without the
  internal state `data.table` needs, so
  [`tail()`](https://rdrr.io/r/utils/head.html)/[`head()`](https://rdrr.io/r/utils/head.html)
  dispatched `data.table:::tail.data.table()`, whose row-filter
  re-dispatched to `tibble:::[.tbl_df()` (column semantics, not row
  semantics) and threw
  `Error in x[i]: Can't subset columns past the end.`
  [`tail()`](https://rdrr.io/r/utils/head.html)/[`head()`](https://rdrr.io/r/utils/head.html)/
  [`print()`](https://rdrr.io/r/base/print.html)/[`dplyr::filter()`](https://dplyr.tidyverse.org/reference/filter.html)
  now work correctly on loader results. Fixes
  [\#88](https://github.com/sportsdataverse/hoopR/issues/88).

##### *NBA Stats API lifecycle corrections*

A residential-IP live re-probe (2026-08-24) of the `nba_stats` family’s
mis-flagged/untested/dead-exported endpoints, backed by real probes
rather than the endpoint catalog’s capture flags alone:

- **Restored**:
  [`nba_scoreboardv2()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  ([`lifecycle::deprecate_stop()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html)
  removed — confirmed live with real rows).
- **Newly soft-deprecated**:
  [`nba_videoeventsasset()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md)
  — HTTP 200 with zero rows across multiple game/event IDs;
  `lifecycle::deprecate_warn(when = "3.1.0")` (call still proceeds).
- **Documented as league-scoped, not deprecated**:
  [`nba_boxscoreadvancedv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md)
  is dead for NBA (`LeagueID '00'`) but live for WNBA (`'10'`) and
  G-League (`'20'`) — gains a `@details` note instead of a deprecation.
- Probe dates and rationale recorded in `@details` on every
  already-deprecated endpoint that was re-probed and kept deprecated
  ([`nba_boxscorehustlev2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md),
  [`nba_homepageleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  /
  [`nba_homepagev2()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  /
  [`nba_leaderstiles()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md),
  [`nba_boxscoreplayertrackv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md),
  [`nba_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md),
  [`nba_teamhistoricalleaders()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md),
  [`nba_videodetails()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md),
  [`nba_winprobabilitypbp()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)).
- Doc notes:
  [`nba_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  /
  [`nba_scoreboardv2()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  point real-time users at
  [`nba_todays_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md);
  [`nba_homepageleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  notes `stat_category = "Defense"` was never supported upstream; a
  shared
  [`?hoopR`](https://hoopR.sportsdataverse.org/reference/hoopR-package.md)
  note covers `stats.nba.com` / `stats.wnba.com` blocking
  datacenter/cloud IPs and the `options(hoopR.proxy = ...)` escape
  hatch.
- **LeagueID-first hardening sweep**: the `LeagueID`-first
  parameter-ordering fix applied to
  [`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md)
  in 3.1.0 (see Bug fixes above) is now applied mechanically to every
  other `nba_stats_*.R` wrapper that sends a `LeagueID` param — 78
  params-list sites across 15 files. No signature or behavior changes.
- [`espn_mbb_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)
  unioned four ESPN group IDs (56, 55, 50, 100) without deduplicating,
  so a game tagged under more than one group was double-counted (e.g. 18
  rows for a 10-game slate). Fixed with
  `dplyr::distinct(game_id, .keep_all = TRUE)`. Fixes
  [\#160](https://github.com/sportsdataverse/hoopR/issues/160).

##### *ESPN fixes*

- [`espn_mbb_betting()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  /
  [`espn_nba_betting()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md):
  ESPN’s Site v2 `summary` payload now frequently ships an empty
  `pickcenter` array. Both now cascade to the Core v2 event odds
  endpoint and map its columns onto the documented `pickcenter` shape
  when the summary is empty. Fixes
  [\#136](https://github.com/sportsdataverse/hoopR/issues/136),
  [\#153](https://github.com/sportsdataverse/hoopR/issues/153),
  [\#173](https://github.com/sportsdataverse/hoopR/issues/173).
- [`espn_mbb_standings()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_standings.md)
  switches from ESPN’s flat `level=1` list to `level=3`
  (conference-grouped), which includes D1 newcomers the flat list drops,
  and gains a `conference` column.
  [`espn_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_teams.md)
  backfills the same conference-crawl information for team ids its own
  flat `teams?limit=1000` fetch independently drops. Fixes
  [\#144](https://github.com/sportsdataverse/hoopR/issues/144) (all 366
  teams now returned).
- [`espn_mbb_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)
  /
  [`espn_nba_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md):
  `max_year` was character, so `max_year + 1` threw for out-of-range
  seasons — cast to integer.
  [`espn_mbb_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)
  also passed a bare season year straight through to ESPN’s `dates=`
  param, which ESPN treats as calendar-year-only (Jan 1 onward),
  silently dropping the season’s November/December games; for a
  season-year input it now additionally queries the prior calendar year
  and backfills the high-volume window (which otherwise hits ESPN’s
  `limit=1000` cap before reaching Nov/Dec) with one request per day,
  filtered to the season ESPN itself assigns each game and deduplicated.
  Fixes [\#150](https://github.com/sportsdataverse/hoopR/issues/150).

##### *KenPom fix*

- [`kp_team_depth_chart()`](https://hoopR.sportsdataverse.org/reference/kp_team_schedule.md):
  KenPom removed the `#dc-table` table from `team.php` — the page now
  ships an empty `<div id="depth-chart">` rendered client-side from a
  `const players = [...]` JSON array embedded in an inline `<script>`
  tag. The parser is repointed at that embedded JSON. The new source
  reports each rostered player’s percentage of minutes at every position
  rather than a single starter/backup per slot, so **the return shape
  changed from one wide row per team to one row per player** with
  `pct_pg`/`pct_sg`/`pct_sf`/`pct_pf`/`pct_c` columns. Fixes
  [\#152](https://github.com/sportsdataverse/hoopR/issues/152).

##### *CI*

- Bumped r-hub actions to v1.7.7 (node 24 runners).
- Added `skip_on_cran()` to every `test_that()` block (466 blocks).

#### **Release / CRAN preparation**

- Added `cph` (copyright holder) role to `Saiem Gilani` in `Authors@R`
  (CRAN strict requirement caught between releases).
- DESCRIPTION normalized via
  [`usethis::use_tidy_description()`](https://usethis.r-lib.org/reference/tidyverse.html)
  — field order, alphabetized Imports/Suggests, reflowed long lines.
- `.gitignore` anchored from bare `docs` to `/docs` so only the
  repo-root pkgdown output is ignored (the bare pattern was also
  matching `tools/docs/`).

## **hoopR 3.0.0**

CRAN release: 2026-03-24

#### **New exported functions**

##### *NBA Play-by-Play V3*

| Function / change | Description |
|----|----|
| [`nba_playbyplayv3()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md) | Dedicated wrapper for the NBA Stats PlayByPlayV3 endpoint. |
| [`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md) default flip | Now defaults to `version = "v3"` (was `"v2"`). Pass `version = "v2"` for the previous behavior. |
| [`nba_pbps()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md) default flip | Same default flip applies. |
| [`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md) `p` parameter | Now optional (default `NULL`) — previously required even when not using progress tracking. |

Internal V3→V2 compatibility pipeline backs
[`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
so callers keep V2-compatible columns while gaining V3-only columns
(`x_legacy`, `y_legacy`, `shot_distance`, `shot_result`,
`is_field_goal`, `points_total`, `shot_value`):

| Helper (internal) | Role |
|----|----|
| [`.v3_to_v2_format()`](https://hoopR.sportsdataverse.org/reference/dot-v3_to_v2_format.md) | Converts V3 play-by-play data to V2-compatible column format with mapped event types and player resolution. |
| [`.build_player_roster()`](https://hoopR.sportsdataverse.org/reference/dot-build_player_roster.md) | Retrieves player roster from [`nba_boxscoretraditionalv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) for name-to-ID resolution during V3-to-V2 conversion. |
| [`.players_on_court_v3()`](https://hoopR.sportsdataverse.org/reference/dot-players_on_court_v3.md) | Rewritten — uses [`nba_gamerotation()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) stint data with interval mapping for robust on-court determination (replaces the previous substitution-parsing approach). |

Removed
[`stringr::str_match`](https://stringr.tidyverse.org/reference/str_match.html)
import from NAMESPACE — V3 clock parsing now uses base R regex
functions.

##### *NBA Boxscore Summary V3*

| Function | Description |
|----|----|
| [`nba_boxscoresummaryv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | Returns a named list of 9 data frames: `GameSummary`, `GameInfo`, `ArenaInfo`, `Officials`, `LineScore`, `InactivePlayers`, `LastFiveMeetings`, `OtherStats`, `AvailableVideo`. |

##### *New NBA Stats API endpoint wrappers*

| Function | Description |
|----|----|
| [`nba_commonteamyears()`](https://hoopR.sportsdataverse.org/reference/nba_commonallplayers.md) | Team IDs with their active year ranges. |
| [`nba_dunkscoreleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | Dunk tracking data with biomechanics, scores, and style metrics. |
| [`nba_gravityleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | Gravity scores — how much defensive attention each player draws. |
| [`nba_iststandings()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md) | In-Season Tournament (NBA Cup) standings. |
| [`nba_scheduleleaguev2int()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | International schedule data with broadcaster information. |
| [`nba_teamandplayersvsplayers()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md) | Team and player lineup comparison stats (5 datasets). |
| [`nba_videoeventsasset()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md) | Video event asset data for a given game event. |

##### *ESPN & G-League functions*

| Function | Description |
|----|----|
| [`espn_nba_team_current_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_current_roster.md) | Current NBA team roster from ESPN. |
| [`espn_mbb_team_current_roster()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_current_roster.md) | Current MBB team roster from ESPN. |
| [`nbagl_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nbagl_live_pbp.md) | Live G-League play-by-play. |
| [`nbagl_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nbagl_live_boxscore.md) | Live G-League box score. |

#### **Behavior changes to existing functions**

##### *Bug fixes*

| Function | Fix |
|----|----|
| [`nba_iststandings()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md) | Nested games column now properly flattened. |
| [`nba_dunkscoreleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | HTTP 400 error caused by empty-string parameters now resolved. |
| [`nbagl_pbp()`](https://hoopR.sportsdataverse.org/reference/nbagl_pbp.md) | Avoids on-court enrichment dependency failures for G-League game IDs by using the stable core play-by-play path. |
| [`kp_box()`](https://hoopR.sportsdataverse.org/reference/kp_box.md) | Referee link extraction updated — CSS selectors now match current KenPom HTML structure (`div.refline` with href-based filtering). |
| [`kp_team_history()`](https://hoopR.sportsdataverse.org/reference/kp_team_history.md) | CSS selector updated to `table#player-table`; team name assignment now uses the display name instead of the URL slug. |
| [`kp_kpoy()`](https://hoopR.sportsdataverse.org/reference/kp_pomeroy_ratings.md) example | Year bumped from 2021 to 2026 for current-season relevance. |

**Return-value initialization sweep.** Fixed `df_list` not initialized
before `tryCatch` in **147 NBA Stats API wrapper functions**, preventing
crashes on API errors. Same pattern applied to: \*
[`nba_data_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_data_pbp.md)
(`plays_df` init). \*
[`nba_playbyplayv3()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
and
[`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
(`data` init). \* NBAGL wrappers (return-object init across error
paths).

**Other fixes:** \* `helper-skip.R` test guard functions now use string
comparison (`!= "1"`) instead of numeric comparison (`== 0`). \*
V3-style data.frame parsing fixed for leader/standings endpoints. \*
`%||%` import added for R \< 4.4.0 compatibility. \* `teams_links`
dataset updated with 2026 season team data.

#### **Deprecations**

Calling any of these now errors with a structured
`lifecycleDeprecatedError` that names a replacement. All deprecations
were prompted by unstable / partial / empty endpoint responses observed
in production.

| Deprecated function | Replacement | Reason |
|----|----|----|
| [`nba_boxscorefourfactorsv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md) | [`nba_boxscorefourfactorsv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | Unstable/partial V2 responses |
| [`nba_boxscoremiscv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md) | [`nba_boxscoremiscv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | Unstable/partial V2 responses |
| [`nba_boxscorescoringv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md) | [`nba_boxscorescoringv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | Unstable/partial V2 responses |
| [`nba_boxscoreusagev2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md) | [`nba_boxscoreusagev3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | Unstable/partial V2 responses |
| [`nba_boxscoreplayertrackv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md) | [`nba_boxscoreplayertrackv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | Unstable/partial V2 responses |
| [`nba_boxscorehustlev2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md) | [`nba_hustlestatsboxscore()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md) | Unstable/partial V2 responses |
| [`nba_homepageleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | Unstable/empty responses |
| [`nba_homepagev2()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | Unstable/empty responses |
| [`nba_leaderstiles()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md) | Unstable/empty responses |
| [`nba_teamgamestreakfinder()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md) | [`nba_teamgamelogs()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md) | Unstable/empty responses |
| [`nba_teamhistoricalleaders()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md) | [`nba_franchiseleaders()`](https://hoopR.sportsdataverse.org/reference/nba_franchisehistory.md) | Unstable/empty responses |
| [`nba_videodetails()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md) | [`nba_videodetailsasset()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md) | Unstable/empty responses |
| [`nba_winprobabilitypbp()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | [`nba_playbyplayv3()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md) | Unstable/empty responses |
| [`nba_playercareerbycollege()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md) | [`nba_playercareerbycollegerollup()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md) / [`nba_leaguedashplayerbiostats()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md) | Unstable/empty responses |
| [`nba_playernextngames()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md) | [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md) | Unstable/empty responses |
| [`nba_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | [`nba_scoreboardv3()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | Unstable/empty responses |
| [`nba_scoreboardv2()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | [`nba_scoreboardv3()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md) | Unstable/partial responses |

#### **Internals**

##### *HTTP backend migration (httr → httr2)*

**Breaking change**: `httr` is replaced with `httr2` as the HTTP backend
for every API call across the package, and `httr` is removed from
`Imports`. Migration map:

| Aspect | Before (2.1.0 and earlier) | After (3.0.0) |
|----|----|----|
| HTTP client backend | `httr` | `httr2` |
| `httr` package availability | Auto-imported with `hoopR` | Removed from `Imports` — [`library(httr)`](https://httr.r-lib.org/) yourself if your downstream code still needs it |
| [`request_with_proxy()`](https://hoopR.sportsdataverse.org/reference/request_with_proxy.md) body | [`rvest::session()`](https://rvest.tidyverse.org/reference/session.html) + [`httr::config()`](https://httr.r-lib.org/reference/config.html) arguments | [`httr2::request()`](https://httr2.r-lib.org/reference/request.html) + retry pipeline |
| All ESPN / NBA Stats / NBA G-League / NCAA / KenPom HTTP calls | Mixed direct backend calls | Routed through shared internal helpers ([`.retry_request()`](https://hoopR.sportsdataverse.org/reference/dot-retry_request.md), [`.resp_text()`](https://hoopR.sportsdataverse.org/reference/dot-resp_text.md)) backed by `httr2` |
| [`check_status()`](https://hoopR.sportsdataverse.org/reference/check_status.md) internal | [`httr::status_code()`](https://httr.r-lib.org/reference/status_code.html) | [`httr2::resp_status()`](https://httr2.r-lib.org/reference/resp_status.html) |
| KenPom session authentication | [`rvest::session()`](https://rvest.tidyverse.org/reference/session.html) with `httr` cookies | `httr2` cookie-jar via [`login()`](https://hoopR.sportsdataverse.org/reference/kp_user_pw.md) / [`.kp_get_page()`](https://hoopR.sportsdataverse.org/reference/dot-kp_get_page.md) / [`.kp_request()`](https://hoopR.sportsdataverse.org/reference/dot-kp_request.md) helpers |
| libcurl \>= 8.x / curl R \>= 7.0.0 segfaults | Triggered | Resolved (`httr2` does not have the affected code path) |

*Note: proxy plumbing on
[`request_with_proxy()`](https://hoopR.sportsdataverse.org/reference/request_with_proxy.md)
was quietly dropped during this migration. The restoration shipped in
`3.1.0` — see above.*

##### *Messaging migration (usethis → cli)*

- Replaced all `usethis::ui_*()` messaging calls in database builder and
  loader functions with `cli` equivalents.

| Old call | New call |
|----|----|
| [`usethis::ui_stop()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | [`cli::cli_abort()`](https://cli.r-lib.org/reference/cli_abort.html) |
| [`usethis::ui_oops()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | [`cli::cli_alert_danger()`](https://cli.r-lib.org/reference/cli_alert.html) |
| [`usethis::ui_todo()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | [`cli::cli_ul()`](https://cli.r-lib.org/reference/cli_ul.html) |
| [`usethis::ui_info()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | [`cli::cli_alert_info()`](https://cli.r-lib.org/reference/cli_alert.html) |
| [`usethis::ui_value()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | `{.val}` inline markup |
| [`usethis::ui_path()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | `{.file}` inline markup |
| [`usethis::ui_code()`](https://usethis.r-lib.org/reference/ui-legacy-functions.html) | `{.code}` inline markup |

- Moved `usethis` from `Imports` to `Suggests` (retained for
  [`usethis::edit_r_environ()`](https://usethis.r-lib.org/reference/edit.html)
  documentation references).

##### *Stability and test robustness*

- Hardened API-facing tests against live schema drift and intermittent
  empty payloads.
- Added explicit skip-on-empty guards for lineup and NCAA teams tests to
  avoid false negatives when upstream endpoints return no rows.
- Updated expected columns for currently active payloads in key NBA
  endpoints (including
  [`nba_playercareerstats()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md),
  [`nba_playerdashptshotdefend()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
  and
  [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)).
- Improved
  [`nba_playerprofilev2()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  assertions to validate core columns while tolerating empty optional
  result sets.
- Converted 400+ `expect_equal(colnames())` assertions to `expect_in()`
  for subset validation, preventing test failures when APIs add new
  columns.
- Added tests for all new endpoints with column validation and rate
  limiting.
- Added `skip_ncaa_mbb_test()` and `skip_ncaa_wbb_test()` helpers.
- Updated ESPN test expectations for current API responses.
- Updated NBAGL tests to validate NBA Stats-backed return shapes
  ([`nbagl_players()`](https://hoopR.sportsdataverse.org/reference/nbagl_players.md)
  and
  [`nbagl_standings()`](https://hoopR.sportsdataverse.org/reference/nbagl_standings.md)
  named-list returns, and current schedule/PBP core columns).

##### *Dependency changes*

Dependency status before / after the release. Users with strict
dependency pinning or downstream packages that re-export hoopR
functionality should review this table.

| Dependency | Before (2.1.0) | After (3.0.0) | Why |
|----|----|----|----|
| `httr` | `Imports` | Removed | Replaced by `httr2` (see HTTP migration above) |
| `httr2` | — | `Imports` | New HTTP backend |
| `usethis` | `Imports` | `Suggests` | Messaging migration to `cli`; retained only for [`usethis::edit_r_environ()`](https://usethis.r-lib.org/reference/edit.html) doc references |
| `furrr` | `Imports` | `Suggests` | Optional parallel features only; not required for core functionality |
| `future` | `Imports` | `Suggests` | Same as `furrr` — optional parallel features |
| `lifecycle` | — | `Imports` | Required for the new [`lifecycle::deprecate_stop()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html) deprecation pattern |
| `qs` | `Imports` | Removed | No longer used by any code path |

##### *CI, build, and contribution improvements*

- Added workflow-level concurrency and explicit permissions to GitHub
  Actions workflows.
- Clarified optional environment variable usage in CI for live API test
  toggles.
- Updated package build ignores to exclude local development folders
  from source checks.
- Updated GitHub Actions to v4.
- Cleaned up `.Rbuildignore` duplicates.
- Internal `nba_endpoint()` registry updated with all V3 boxscore
  endpoints and `boxscoresummaryv3`.
- Added comprehensive `CONTRIBUTING.md` with naming conventions and test
  environment documentation.

##### *Social branding (Twitter → X)*

- Updated all social media links and badges from Twitter to X across
  README, pkgdown site, and vignettes.
- Shields.io badge `logo=twitter` → `logo=x`; profile URLs `twitter.com`
  → `x.com`.
- pkgdown navbar icon updated from `fa-twitter` to `fa-x-twitter`.

## **hoopR 2.1.0**

CRAN release: 2023-11-25

- `load_nba_*()` functions now use `sportsdataverse-data` releases url
  instead of `hoopR-data` repository URL
- `load_mbb_*()` functions now use `sportsdataverse-data` releases url
  instead of `hoopR-data` repository URL
- [`nba_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  and
  [`nba_pbps()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  functions add parameter `on_court` (default `TRUE`) to return on-court
  players for each play event, courtesy of
  [@shufinskiy](https://github.com/shufinskiy)

## **hoopR 2.0.0**

#### **NBA Stats API Live Endpoints**

- [`nba_live_pbp()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  function added.
- [`nba_live_boxscore()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  function added.
- [`nba_todays_scoreboard()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  function added.

#### **NBA Boxscore V3 (and V3-styled) Endpoints Added**

- [`nba_scoreboardv3()`](https://hoopR.sportsdataverse.org/reference/nba_schedule.md)
  function added.
- [`nba_boxscoretraditionalv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscoreadvancedv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscoremiscv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscorescoringv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscoreusagev3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscorefourfactorsv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscoreplayertrackv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscorematchupsv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscorehustlev2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.
- [`nba_boxscoredefensivev2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.

#### **Other NBA Stats API functions added**

- [`nba_shotchartlineupdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md)
  function added.
- [`nba_synergyplaytypes()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md)
  function added.
- [`nba_franchiseleaderswrank()`](https://hoopR.sportsdataverse.org/reference/nba_franchisehistory.md)
  function added.
- [`nba_videodetailsasset()`](https://hoopR.sportsdataverse.org/reference/nba_videodetails.md)
  function added.
- [`nba_infographicfanduelplayer()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  function added.
- [`nba_teams()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)
  function added.

#### **Other Functions Added**

- [`ncaa_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_teams.md)
  function added.

#### **Proxy Capability Added and Other Notes**

- Add rlang dots option for passing
  [`httr::use_proxy()`](https://httr.r-lib.org/reference/use_proxy.html)
  option to `nba_*()` functions
- Returns documentation added for all working NBA Stats API endpoints
  and ESPN functions
- Tests added for all working NBA Stats API endpoints and ESPN
  functions, over 1000 tests when run locally

## **hoopR 1.9.1**

- Updates under-the-hood urls to the ESPN site API v2 summary endpoints

## **hoopR 1.9.0**

- Takes care of tidyselect deprecation of data masking for certain tidyr
  and dplyr functions.
- Regular minor maintenance on `kp_*` functions
- [`espn_mbb_game_rosters()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  function added.
- [`espn_nba_game_rosters()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
  function added.

## **hoopR 1.8.1**

- [`espn_mbb_player_stats()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_player_stats.md)
  function exported properly.
- [`espn_nba_player_stats()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_player_stats.md)
  function exported properly.
- Fixing headers for `kp_` functions.

## **hoopR 1.8.0**

CRAN release: 2022-06-17

- [`espn_mbb_player_stats()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_player_stats.md)
  function added.
- [`espn_mbb_team_stats()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_stats.md)
  function added.
- [`espn_nba_player_stats()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_player_stats.md)
  function added.
- [`espn_nba_team_stats()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_team_stats.md)
  function added.

## **hoopR 1.7.0**

- [`nba_pbps()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)
  function added, courtesy of
  [@papagorgio23](https://github.com/papagorgio23).
- [`nbagl_players()`](https://hoopR.sportsdataverse.org/reference/nbagl_players.md)
  function added, courtesy of Billy Fryer.
- [`nbagl_schedule()`](https://hoopR.sportsdataverse.org/reference/nbagl_schedule.md)
  function added, courtesy of Billy Fryer.
- [`nbagl_pbp()`](https://hoopR.sportsdataverse.org/reference/nbagl_pbp.md)
  function added, courtesy of Billy Fryer.
- [`nbagl_standings()`](https://hoopR.sportsdataverse.org/reference/nbagl_standings.md)
  function added, courtesy of Billy Fryer.
- [`nba_gamerotation()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
  function added.

## **hoopR 1.6.0**

- [`nba_playerindex()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  function added.
- [`nba_playerheadshot()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)
  function added.
- [`nba_drafthistory()`](https://hoopR.sportsdataverse.org/reference/nba_draftcombinestats.md)
  function added.

## **hoopR 1.5.0**

CRAN release: 2021-11-10

- Major documentation update to include names of returned lists of data
  frames for all exported NBA Stats API, ESPN API, KenPom, NCAA and Data
  repository functions.

## **hoopR 1.4.5**

- Add
  [`kp_referee()`](https://hoopR.sportsdataverse.org/reference/kp_arenas.md)
  function

## **hoopR 1.4.4**

- Remove referee ranks from
  [`kp_box()`](https://hoopR.sportsdataverse.org/reference/kp_box.md)
  function

## **hoopR 1.4.3**

- Option configs changed to revert to user options

## **hoopR 1.4.2**

- Implement additional boxscore function parameters for
  `nba_boxscore(.*)` functions

## **hoopR 1.4.1**

- Update `teams_links` internal dataset for 2022 (need a better solve
  here)
- Added `nba_teams` dataset for working with the NBA Stats API

## **hoopR 1.4.0**

- [`hoopR::espn_mbb_betting()`](https://hoopr.sportsdataverse.org/reference/espn_mbb_betting.html)
  function added
- [`hoopR::espn_nba_betting()`](https://hoopr.sportsdataverse.org/reference/espn_nba_betting.html)
  function added

## **hoopR 1.3.1**

- Fix
  [`kp_winprob`](https://hoopr.sportsdataverse.org/reference/kp_winprob.html)
  function, adding runs as third output

## **hoopR 1.3.0**

#### **Add Full Coverage for NBA Stats API**

Adding roughly 127 functions

| Function                              | File Location             |
|---------------------------------------|---------------------------|
| nba_alltimeleadersgrids               | R/nba_stats_leaders.R     |
| nba_assistleaders                     | R/nba_stats_leaders.R     |
| nba_assisttracker                     | R/nba_stats_leaders.R     |
| nba_boxscoreadvancedv2                | R/nba_stats_boxscore.R    |
| nba_boxscoredefensive                 | R/nba_stats_boxscore.R    |
| nba_boxscorefourfactorsv2             | R/nba_stats_boxscore.R    |
| nba_boxscorematchups                  | R/nba_stats_boxscore.R    |
| nba_boxscoremiscv2                    | R/nba_stats_boxscore.R    |
| nba_boxscoreplayertrackv2             | R/nba_stats_boxscore.R    |
| nba_boxscorescoringv2                 | R/nba_stats_boxscore.R    |
| nba_boxscoresimilarityscore           | R/nba_stats_boxscore.R    |
| nba_boxscoresummaryv2                 | R/nba_stats_boxscore.R    |
| nba_boxscoretraditionalv2             | R/nba_stats_boxscore.R    |
| nba_boxscoreusagev2                   | R/nba_stats_boxscore.R    |
| nba_commonallplayers                  | R/nba_stats_roster.R      |
| nba_commonplayerinfo                  | R/nba_stats_roster.R      |
| nba_commonplayoffseries               | R/nba_stats_roster.R      |
| nba_commonteamroster                  | R/nba_stats_roster.R      |
| nba_cumestatsplayer                   | R/nba_stats_cume.R        |
| nba_cumestatsplayergames              | R/nba_stats_cume.R        |
| nba_cumestatsteam                     | R/nba_stats_cume.R        |
| nba_cumestatsteamgames                | R/nba_stats_cume.R        |
| nba_defensehub                        | R/nba_stats_leaders.R     |
| nba_draftboard                        | R/nba_stats_draft.R       |
| nba_draftcombinedrillresults          | R/nba_stats_draft.R       |
| nba_draftcombinenonstationaryshooting | R/nba_stats_draft.R       |
| nba_draftcombineplayeranthro          | R/nba_stats_draft.R       |
| nba_draftcombinespotshooting          | R/nba_stats_draft.R       |
| nba_draftcombinestats                 | R/nba_stats_draft.R       |
| nba_fantasywidget                     | R/nba_stats_lineups.R     |
| nba_franchisehistory                  | R/nba_stats_franchise.R   |
| nba_franchiseleaders                  | R/nba_stats_franchise.R   |
| nba_franchiseplayers                  | R/nba_stats_franchise.R   |
| nba_glalumboxscoresimilarityscore     | R/nba_stats_boxscore.R    |
| nba_homepageleaders                   | R/nba_stats_leaders.R     |
| nba_homepagev2                        | R/nba_stats_leaders.R     |
| nba_hustlestatsboxscore               | R/nba_stats_boxscore.R    |
| nba_leaderstiles                      | R/nba_stats_leaders.R     |
| nba_leaguedashlineups                 | R/nba_stats_lineups.R     |
| nba_leaguedashoppptshot               | R/nba_stats_league_dash.R |
| nba_leaguedashplayerbiostats          | R/nba_stats_league_dash.R |
| nba_leaguedashplayerclutch            | R/nba_stats_league_dash.R |
| nba_leaguedashplayerptshot            | R/nba_stats_league_dash.R |
| nba_leaguedashplayershotlocations     | R/nba_stats_league_dash.R |
| nba_leaguedashplayerstats             | R/nba_stats_league_dash.R |
| nba_leaguedashptdefend                | R/nba_stats_league_dash.R |
| nba_leaguedashptstats                 | R/nba_stats_league_dash.R |
| nba_leaguedashptteamdefend            | R/nba_stats_league_dash.R |
| nba_leaguedashteamclutch              | R/nba_stats_league_dash.R |
| nba_leaguedashteamptshot              | R/nba_stats_league_dash.R |
| nba_leaguedashteamshotlocations       | R/nba_stats_league_dash.R |
| nba_leaguedashteamstats               | R/nba_stats_league_dash.R |
| nba_leaguegamefinder                  | R/nba_stats_league.R      |
| nba_leaguegamelog                     | R/nba_stats_league.R      |
| nba_leaguehustlestatsplayer           | R/nba_stats_hustle.R      |
| nba_leaguehustlestatsplayerleaders    | R/nba_stats_hustle.R      |
| nba_leaguehustlestatsteam             | R/nba_stats_hustle.R      |
| nba_leaguehustlestatsteamleaders      | R/nba_stats_hustle.R      |
| nba_leagueleaders                     | R/nba_stats_leaders.R     |
| nba_leaguelineupviz                   | R/nba_stats_lineups.R     |
| nba_leagueplayerondetails             | R/nba_stats_lineups.R     |
| nba_leagueseasonmatchups              | R/nba_stats_lineups.R     |
| nba_leaguestandings                   | R/nba_stats_league.R      |
| nba_leaguestandingsv3                 | R/nba_stats_league.R      |
| nba_matchupsrollup                    | R/nba_stats_lineups.R     |
| nba_pbp                               | R/nba_stats_pbp.R         |
| nba_playerawards                      | R/nba_stats_player.R      |
| nba_playercareerbycollege             | R/nba_stats_player.R      |
| nba_playercareerbycollegerollup       | R/nba_stats_player.R      |
| nba_playercareerstats                 | R/nba_stats_player.R      |
| nba_playercompare                     | R/nba_stats_player.R      |
| nba_playerdashboardbyclutch           | R/nba_stats_player_dash.R |
| nba_playerdashboardbygamesplits       | R/nba_stats_player_dash.R |
| nba_playerdashboardbygeneralsplits    | R/nba_stats_player_dash.R |
| nba_playerdashboardbylastngames       | R/nba_stats_player_dash.R |
| nba_playerdashboardbyopponent         | R/nba_stats_player_dash.R |
| nba_playerdashboardbyshootingsplits   | R/nba_stats_player_dash.R |
| nba_playerdashboardbyteamperformance  | R/nba_stats_player_dash.R |
| nba_playerdashboardbyyearoveryear     | R/nba_stats_player_dash.R |
| nba_playerdashptpass                  | R/nba_stats_player_dash.R |
| nba_playerdashptreb                   | R/nba_stats_player_dash.R |
| nba_playerdashptshotdefend            | R/nba_stats_player_dash.R |
| nba_playerdashptshots                 | R/nba_stats_player_dash.R |
| nba_playerestimatedmetrics            | R/nba_stats_player.R      |
| nba_playerfantasyprofile              | R/nba_stats_player.R      |
| nba_playerfantasyprofilebargraph      | R/nba_stats_player.R      |
| nba_playergamelog                     | R/nba_stats_player.R      |
| nba_playergamelogs                    | R/nba_stats_player.R      |
| nba_playergamestreakfinder            | R/nba_stats_player.R      |
| nba_playernextngames                  | R/nba_stats_player.R      |
| nba_playerprofilev2                   | R/nba_stats_player.R      |
| nba_playervsplayer                    | R/nba_stats_player.R      |
| nba_playoffpicture                    | R/nba_stats_league.R      |
| nba_schedule                          | R/nba_stats_pbp.R         |
| nba_scoreboard                        | R/nba_stats_scoreboard.R  |
| nba_scoreboardv2                      | R/nba_stats_scoreboard.R  |
| nba_shotchartdetail                   | R/nba_stats_shotchart.R   |
| nba_shotchartleaguewide               | R/nba_stats_shotchart.R   |
| nba_teamdashboardbyclutch             | R/nba_stats_team_dash.R   |
| nba_teamdashboardbygamesplits         | R/nba_stats_team_dash.R   |
| nba_teamdashboardbygeneralsplits      | R/nba_stats_team_dash.R   |
| nba_teamdashboardbylastngames         | R/nba_stats_team_dash.R   |
| nba_teamdashboardbyopponent           | R/nba_stats_team_dash.R   |
| nba_teamdashboardbyshootingsplits     | R/nba_stats_team_dash.R   |
| nba_teamdashboardbyteamperformance    | R/nba_stats_team_dash.R   |
| nba_teamdashboardbyyearoveryear       | R/nba_stats_team_dash.R   |
| nba_teamdashlineups                   | R/nba_stats_team_dash.R   |
| nba_teamdashptpass                    | R/nba_stats_team_dash.R   |
| nba_teamdashptreb                     | R/nba_stats_team_dash.R   |
| nba_teamdashptshots                   | R/nba_stats_team_dash.R   |
| nba_teamdetails                       | R/nba_stats_team.R        |
| nba_teamestimatedmetrics              | R/nba_stats_team.R        |
| nba_teamgamelog                       | R/nba_stats_team.R        |
| nba_teamgamelogs                      | R/nba_stats_team.R        |
| nba_teamgamestreakfinder              | R/nba_stats_team.R        |
| nba_teamhistoricalleaders             | R/nba_stats_team.R        |
| nba_teaminfocommon                    | R/nba_stats_team.R        |
| nba_teamplayerdashboard               | R/nba_stats_team.R        |
| nba_teamplayeronoffdetails            | R/nba_stats_team.R        |
| nba_teamplayeronoffsummary            | R/nba_stats_team.R        |
| nba_teamvsplayer                      | R/nba_stats_team.R        |
| nba_teamyearbyyearstats               | R/nba_stats_team.R        |
| nba_videodetails                      | R/nba_stats_video.R       |
| nba_videoevents                       | R/nba_stats_video.R       |
| nba_videostatus                       | R/nba_stats_video.R       |
| nba_winprobabilitypbp                 | R/nba_stats_scoreboard.R  |

## **hoopR 1.2.0**

#### **Add schedule loaders**

- [`hoopR::load_mbb_schedule()`](https://hoopr.sportsdataverse.org/reference/load_mbb_schedule.html)
  function added
- [`hoopR::load_nba_schedule()`](https://hoopr.sportsdataverse.org/reference/load_nba_schedule.html)
  function added

## **hoopR 1.1.0**

#### **Add team box score loaders**

- [`hoopR::load_mbb_team_box()`](https://hoopr.sportsdataverse.org/reference/load_mbb_team_box.html)
  function added
- [`hoopR::load_nba_team_box()`](https://hoopr.sportsdataverse.org/reference/load_nba_team_box.html)
  function added

#### **Add player box score loaders**

- [`hoopR::load_mbb_player_box()`](https://hoopr.sportsdataverse.org/reference/load_mbb_player_box.html)
  function added
- [`hoopR::load_nba_player_box()`](https://hoopr.sportsdataverse.org/reference/load_nba_player_box.html)
  function added

## **hoopR 1.0.5**

#### **Standings functions**

- [`hoopR::espn_nba_standings()`](https://hoopr.sportsdataverse.org/reference/espn_nba_standings.html)
- [`hoopR::espn_mbb_standings()`](https://hoopr.sportsdataverse.org/reference/espn_mbb_standings.html)

## **hoopR 1.0.4**

#### **Add retry**

- Adding [`httr::retry()`](https://httr.r-lib.org/reference/RETRY.html)
  to all function calls to more naturally navigate rejected/failed
  requests from the API.

## **hoopR 1.0.2-3**

#### **Quick fix for update db functions**

## **hoopR 1.0.1-4**

#### **Dependency pruning**

This update is a non-user facing change to package dependencies to
shrink the list of dependencies.

## **hoopR 1.0.0**

#### **Package renamed to hoopR**

To reflect that the package is no longer just a men’s college basketball
and KenPom package, but also an NBA package.

#### **Clean names and team returns**

- All functions have now been given the
  [`janitor::clean_names()`](https://sfirke.github.io/janitor/reference/clean_names.html)
  treatment
- [`hoopR::espn_mbb_teams()`](https://hoopr.sportsdataverse.org/reference/espn_mbb_teams.html)
  has updated the returns to be more identity information related only
- [`hoopR::espn_nba_teams()`](https://hoopr.sportsdataverse.org/reference/espn_nba_teams.html)
  to be more identity information related only
- All tests were updated

#### **Loading capabilities added to the package**

- [`hoopR::load_mbb_pbp()`](https://hoopr.sportsdataverse.org/reference/load_mbb_pbp.html)
  and
  [`hoopR::update_mbb_db()`](https://hoopr.sportsdataverse.org/reference/update_mbb_db.html)
  functions added
- [`hoopR::load_nba_pbp()`](https://hoopr.sportsdataverse.org/reference/load_nba_pbp.html)
  and
  [`hoopR::update_nba_db()`](https://hoopr.sportsdataverse.org/reference/update_nba_db.html)
  functions added

## **hoopR 0.4**

- Added support for ESPN’s NBA play-by-play endpoints with the addition
  of the following functions:
- [`hoopR::espn_nba_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md) -
  a convenience wrapper function around the following three functions
  (returns the results as a list of three data frames)
- [`hoopR::espn_nba_team_box()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
- [`hoopR::espn_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
- [`hoopR::espn_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
- [`hoopR::espn_nba_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_teams.md)
- [`hoopR::espn_nba_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)

## **hoopR 0.3.0**

#### **Dependencies**

- `R` version 3.5.0 or greater dependency added
- `purrr` version 0.3.0 or greater dependency added
- `rvest` version 1.0.0 or greater dependency added
- `progressr` version 0.6.0 or greater dependency added
- `usethis` version 1.6.0 or greater dependency added
- `xgboost` version 1.1.0 or greater dependency added
- `tidyr` version 1.0.0 or greater dependency added
- `stringr` version 1.3.0 or greater dependency added
- `tibble` version 3.0.0 or greater dependency added
- `furrr` dependency added
- `future` dependency added

#### **Test coverage**

- Added tests for all KP and ESPN functions

##### **Function Naming Convention Change**

- All functions sourced from [kenpom.com](https://kenpom.com/) will
  start with `kp_` as opposed to `get_`
- Similarly, data and metrics sourced from ESPN will begin with `espn_`
  as opposed to `cbb_`. Moreover, all references to `cbb_` have been
  changed to `mbb_` as appropriate.
- Data sourced directly from the NCAA website will start the function
  with `ncaa_`

## **hoopR 0.2.0-3**

- Added support for ESPN’s men’s college basketball play-by-play
  endpoints with the addition of the following functions:
- [`hoopR::espn_mbb_game_all()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md) -
  a convenience wrapper function around the following three functions
  (returns the results as a list of three data frames)
- [`hoopR::espn_mbb_team_box()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
- [`hoopR::espn_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
- [`hoopR::espn_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_game_all.md)
- [`hoopR::espn_mbb_teams()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_teams.md)
  (bumps to v0.2.1)
- [`hoopR::espn_mbb_conferences()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_conferences.md)
  (bumps to v0.2.1)
- [`hoopR::espn_mbb_scoreboard()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_scoreboard.md)
  (bumps to v0.2.2)
- [`hoopR::ncaa_mbb_NET_rankings()`](https://hoopR.sportsdataverse.org/reference/ncaa_mbb_NET_rankings.md)
  (bumps to v0.2.3)
- [`hoopR::espn_mbb_rankings()`](https://hoopR.sportsdataverse.org/reference/espn_mbb_rankings.md)
  (bumps to v0.2.3)

## **hoopR 0.1.0**

- Minor fixes

## **hoopR 0.0.0.9**

Initial Commits, remaining tasks:

- Game Prep Tables
- ~~Player Career Tables~~
- ~~Game Box Scores~~
- ~~Argument assertions~~
