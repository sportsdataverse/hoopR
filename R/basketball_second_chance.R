#' **Second-chance plays: the play flag after an offensive rebound**
#'
#' @description
#' Tags every play of one or many games with its possession, the possession's
#' offense, its chance number and the second-chance flags. `nba_second_chance_plays()`
#' reads NBA games and `mbb_second_chance_plays()` men's college games; both
#' count alike, and both work on a game in progress. They return the same
#' columns, value for value, as sportsdataverse-py's `second_chance_plays()`
#' (`sportsdataverse.nba.nba_second_chance`), and a parity test replays that
#' function's output on real games.
#'
#' **Possessions and offensive rebounds.** A field-goal attempt, a free throw
#' (read by the play type; not a technical), a turnover or a rebound names the
#' offense; a possession runs until such a play is the other team's or the
#' period ends (a play before its period's first play that names an offense
#' belongs to no possession). An
#' **offensive rebound** is a rebound by the team on offense, team rebounds
#' included, but not the dead-ball one between two free throws of a trip, one
#' after a technical free throw, or one with no time left (period clock 0).
#'
#' **Second-chance window.** Every play of a possession strictly after its
#' first offensive rebound, to the end of the possession (the rebound row
#' itself is not in it). A defensive foul or substitution in the window is
#' flagged but counts nothing; only the offense's plays are counted: its field
#' goals (a missed end-of-period heave is no attempt), its free throws (read by
#' the play type, technical free throws included; some college feeds mark no
#' free throw a shooting play) and the assists on its made field goals.
#'
#' A college technical free throw carries no marker in ESPN's feed, so it is a
#' normal free throw there (its rebound can open a window).
#'
#' **Where hoopR and sportsdataverse-py differ** (inputs the releases never
#' carry): a play without a `game_id` belongs to no game here, kept untagged
#' with a warning (sdv-py drops it, with a warning); a game whose first play
#' lacks `home_team_id` or `away_team_id` takes them from its first play that
#' has them (sdv-py stops); and a `NaN` in a number column (clock, score,
#' coordinate) reads as missing (polars orders `NaN` above every number).
#'
#' @param pbp The plays of one or many games, as returned by [load_nba_pbp()]
#'   or [load_mbb_pbp()] (a `data.frame`, tibble or `data.table`). Needs
#'   `game_id`, `game_play_number`, `period_number`, a period clock
#'   (`start_quarter_seconds_remaining` or `start_period_seconds_remaining`),
#'   `team_id`, `type_text`, `text`, `shooting_play`, `scoring_play`,
#'   `home_score`, `away_score`, `home_team_id` and `away_team_id`;
#'   `points_attempted` is used where present (otherwise the text, and
#'   `x_legacy` / `y_legacy` where present, mark a three). Each game's plays
#'   are read in `order_index` order (the corrected play order the releases
#'   carry) where every play of the game has a distinct one, else in
#'   `game_play_number` order.
#'
#' @return `pbp` as a tibble, rows in their input order, plus these columns.
#'   They are `NA` on a play before its period's first play that names an
#'   offense, on every play of a game without one, and on a play without a
#'   `game_id` (such a play belongs to no game; a warning counts them), where
#'   `sc_play_pts` is 0. Columns of these names already in `pbp` are replaced.
#'
#'    |col_name                    |type    |description |
#'    |:---------------------------|:-------|:-----------|
#'    |possession_number           |integer |The play's possession, 1-based within the game. |
#'    |offense_team_id             |integer |The possession's offense (ESPN team id). |
#'    |chance_number               |integer |1 + the possession's offensive rebounds before this play. |
#'    |is_second_chance_possession |logical |The possession has an offensive rebound. |
#'    |is_second_chance_play       |logical |The play is after the possession's first offensive rebound (`chance_number >= 2`). |
#'    |sc_play_pts                 |integer |The offense's points on a counted second-chance make (2, 3 or 1), else 0. |
#'
#' @family second-chance stats
#' @seealso [nba_team_second_chance_box()] and [nba_player_second_chance_box()]
#'   for the per-game counts.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play.
#' pbp <- load_nba_pbp(2025)
#' sc <- nba_second_chance_plays(pbp[pbp$game_id == 401705034, ])
#' sc[sc$is_second_chance_play %in% TRUE, c("text", "chance_number", "sc_play_pts")]
nba_second_chance_plays <- function(pbp) {
  .sc_plays(pbp)
}

#' @rdname nba_second_chance_plays
#' @export
#' @examplesIf interactive()
#' pbp <- load_mbb_pbp(2025)
#' mbb_second_chance_plays(pbp[pbp$game_id == 401721104, ])
mbb_second_chance_plays <- function(pbp) {
  .sc_plays(pbp)
}

#' **Second-chance team box: field goals, free throws, points and assists after an offensive rebound**
#'
#' @description
#' One row per game and team (both sides of every game with a play that names
#' an offense) with the team's second-chance counts and its opponent's, from the
#' plays of one or many games, mid-game too. `nba_team_second_chance_box()`
#' reads NBA games and `mbb_team_second_chance_box()` men's college games. They
#' return the same columns, value for value, as sportsdataverse-py's
#' `team_second_chance_box()`.
#'
#' The window and the counted plays are [nba_second_chance_plays()]'s.
#' `sc_pts` reads the running score, as the game story's second-chance points:
#' the rise of the offense's highest score so far on each window play, so a
#' stale row that dips the score and the row that restores it add nothing.
#' `sc_pts_unattributed = sc_pts - sc_fg_pts - sc_ft_pts` is the gap, 0 unless
#' the feed's score and its plays disagree.
#'
#' @param pbp The plays of one or many games; see [nba_second_chance_plays()]
#'   (`athlete_id_2` is used where present: an assist needs the passer).
#'
#' @return A tibble, two rows per game with a play that names an offense
#'   (sorted by `game_id`, the home team first), or zero rows with these
#'   columns. Rates are `NA` when the denominator is 0. Plays without a
#'   `game_id` are left out, with a warning.
#'
#'    |col_name            |type    |description |
#'    |:-------------------|:-------|:-----------|
#'    |game_id             |integer |ESPN game id. |
#'    |team_id             |integer |ESPN team id. |
#'    |opp_team_id         |integer |The opponent's ESPN team id. |
#'    |sc_poss             |integer |Possessions with an offensive rebound. |
#'    |sc_fga              |integer |Second-chance field-goal attempts (a missed end-of-period heave left out). |
#'    |sc_fgm              |integer |Second-chance field goals made. |
#'    |sc_fg3a             |integer |Second-chance three-point attempts. |
#'    |sc_fg3m             |integer |Second-chance threes made. |
#'    |sc_fta              |integer |Second-chance free-throw attempts (technical free throws included). |
#'    |sc_ftm              |integer |Second-chance free throws made. |
#'    |sc_fg_pts           |integer |`2 * sc_fgm + sc_fg3m`. |
#'    |sc_ft_pts           |integer |`sc_ftm`. |
#'    |sc_pts              |integer |Second-chance points from the running score. |
#'    |sc_ast              |integer |Assisted second-chance field goals. |
#'    |sc_pts_unattributed |integer |`sc_pts - sc_fg_pts - sc_ft_pts`: 0 unless the feed's score and its plays disagree. |
#'    |sc_fg_pct           |double  |`sc_fgm / sc_fga`. |
#'    |sc_fg3_pct          |double  |`sc_fg3m / sc_fg3a`. |
#'    |sc_ft_pct           |double  |`sc_ftm / sc_fta`. |
#'    |sc_ppp              |double  |`sc_pts / sc_poss`. |
#'    |opp_sc_poss         |integer |The opponent's `sc_poss`. |
#'    |opp_sc_fga          |integer |The opponent's `sc_fga`. |
#'    |opp_sc_fgm          |integer |The opponent's `sc_fgm`. |
#'    |opp_sc_fg3a         |integer |The opponent's `sc_fg3a`. |
#'    |opp_sc_fg3m         |integer |The opponent's `sc_fg3m`. |
#'    |opp_sc_fta          |integer |The opponent's `sc_fta`. |
#'    |opp_sc_ftm          |integer |The opponent's `sc_ftm`. |
#'    |opp_sc_fg_pts       |integer |The opponent's `sc_fg_pts`. |
#'    |opp_sc_ft_pts       |integer |The opponent's `sc_ft_pts`. |
#'    |opp_sc_pts          |integer |The opponent's `sc_pts`. |
#'    |opp_sc_ast          |integer |The opponent's `sc_ast`. |
#'    |opp_sc_fg_pct       |double  |The opponent's `sc_fg_pct`. |
#'    |opp_sc_ppp          |double  |The opponent's `sc_ppp`. |
#'
#' @family second-chance stats
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play.
#' sc <- nba_team_second_chance_box(load_nba_pbp(2025))
#' tb <- load_nba_team_box(2025)
#' merge(tb, sc, by = c("game_id", "team_id"))
nba_team_second_chance_box <- function(pbp) {
  .sc_team_box(.sc_tagged(pbp))
}

#' @rdname nba_team_second_chance_box
#' @export
#' @examplesIf interactive()
#' sc <- mbb_team_second_chance_box(load_mbb_pbp(2025))
#' sc[, c("game_id", "team_id", "sc_pts", "opp_sc_pts")]
mbb_team_second_chance_box <- function(pbp) {
  .sc_team_box(.sc_tagged(pbp))
}

#' **Second-chance player box: each shooter's field goals and free throws, each passer's assists**
#'
#' @description
#' One row per game, player and team with the player's second-chance counts:
#' the shooter (`athlete_id_1`) gets the field goals and free throws, the
#' passer (`athlete_id_2` on an assisted make) the assist, and `sc_pts` is
#' `sc_fg_pts + sc_ft_pts`. The players' counts add up to
#' [nba_team_second_chance_box()]'s wherever the plays name a shooter and
#' passer of the offense. `nba_player_second_chance_box()` reads NBA games and
#' `mbb_player_second_chance_box()` men's college games. They return the same
#' columns, value for value, as sportsdataverse-py's
#' `player_second_chance_box()`.
#'
#' @param pbp The plays of one or many games plus `athlete_id_1` and
#'   `athlete_id_2`; see [nba_second_chance_plays()].
#' @param player_box `NULL` (the default), or the games' player box, as
#'   returned by [load_nba_player_box()] or [load_mbb_player_box()] (needs
#'   `game_id`, `team_id` and `athlete_id`). When given, every boxed player of
#'   a counted game gets a row (zeros without a second-chance play) and a play
#'   crediting a player to the other team is left out (a box with no rows
#'   gives no rows); without one, every player on a counted play gets a row.
#'
#' @return A tibble, one row per game, player and team, sorted by `game_id`,
#'   `team_id` and `athlete_id` (or zero rows with these columns). Plays
#'   without a `game_id` are left out, with a warning.
#'
#'    |col_name   |type    |description |
#'    |:----------|:-------|:-----------|
#'    |game_id    |integer |ESPN game id. |
#'    |athlete_id |integer |ESPN athlete id. |
#'    |team_id    |integer |ESPN team id of the player's team. |
#'    |sc_fga     |integer |Second-chance field-goal attempts the player took. |
#'    |sc_fgm     |integer |Second-chance field goals the player made. |
#'    |sc_fg3a    |integer |Second-chance three-point attempts the player took. |
#'    |sc_fg3m    |integer |Second-chance threes the player made. |
#'    |sc_fta     |integer |Second-chance free-throw attempts the player took. |
#'    |sc_ftm     |integer |Second-chance free throws the player made. |
#'    |sc_fg_pts  |integer |`2 * sc_fgm + sc_fg3m`. |
#'    |sc_ft_pts  |integer |`sc_ftm`. |
#'    |sc_pts     |integer |`sc_fg_pts + sc_ft_pts`. |
#'    |sc_ast     |integer |Assists on second-chance field goals, credited to the passer. |
#'    |sc_fg_pct  |double  |`sc_fgm / sc_fga` (`NA` without an attempt). |
#'
#' @family second-chance stats
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and player box scores.
#' gid <- 401705034
#' pbp <- load_nba_pbp(2025)
#' pb <- load_nba_player_box(2025)
#' sc <- nba_player_second_chance_box(pbp[pbp$game_id == gid, ], pb[pb$game_id == gid, ])
#' sc[order(-sc$sc_pts), ]
nba_player_second_chance_box <- function(pbp, player_box = NULL) {
  .sc_player_box_checked(pbp, player_box)
}

#' @rdname nba_player_second_chance_box
#' @export
#' @examplesIf interactive()
#' gid <- 401721104
#' pbp <- load_mbb_pbp(2025)
#' pb <- load_mbb_player_box(2025)
#' mbb_player_second_chance_box(pbp[pbp$game_id == gid, ], pb[pb$game_id == gid, ])
mbb_player_second_chance_box <- function(pbp, player_box = NULL) {
  .sc_player_box_checked(pbp, player_box)
}

#' **Second-chance team season: the team box summed per season and season type**
#'
#' @description
#' Sums [nba_team_second_chance_box()]'s rows per team, season and season
#' type; the rates are recomputed from the sums, never averaged. A pure
#' aggregation (no plays), so it also takes per-game rows built elsewhere.
#' `nba_team_second_chance_season()` and `mbb_team_second_chance_season()` are
#' the same function. They return the same columns, value for value, as
#' sportsdataverse-py's `team_second_chance_season()`.
#'
#' @param team_box [nba_team_second_chance_box()]'s rows with `season` and
#'   `season_type` (ESPN's: 2 regular season, 3 postseason; any other kept as
#'   its own rows; a fraction stops) joined on, and `points` (the team's
#'   points) when `sc_pts_share` is wanted.
#'
#' @return A tibble, one row per `season`, `season_type` and `team_id`, in
#'   that order (or zero rows with these columns). Counts are summed with
#'   missing values skipped; rates are `NA` when the denominator is 0.
#'
#'    |col_name            |type    |description |
#'    |:-------------------|:-------|:-----------|
#'    |season              |integer |Season. |
#'    |season_type         |integer |ESPN season type (2 regular season, 3 postseason). |
#'    |team_id             |integer |ESPN team id. |
#'    |games               |integer |Games counted (distinct `game_id`). |
#'    |sc_poss             |integer |Season sum of `sc_poss`. |
#'    |sc_fga              |integer |Season sum of `sc_fga`. |
#'    |sc_fgm              |integer |Season sum of `sc_fgm`. |
#'    |sc_fg3a             |integer |Season sum of `sc_fg3a`. |
#'    |sc_fg3m             |integer |Season sum of `sc_fg3m`. |
#'    |sc_fta              |integer |Season sum of `sc_fta`. |
#'    |sc_ftm              |integer |Season sum of `sc_ftm`. |
#'    |sc_fg_pts           |integer |Season sum of `sc_fg_pts`. |
#'    |sc_ft_pts           |integer |Season sum of `sc_ft_pts`. |
#'    |sc_pts              |integer |Season sum of `sc_pts`. |
#'    |sc_ast              |integer |Season sum of `sc_ast`. |
#'    |sc_pts_unattributed |integer |Season sum of `sc_pts_unattributed`. |
#'    |sc_fg_pct           |double  |`sc_fgm / sc_fga` over the season. |
#'    |sc_fg3_pct          |double  |`sc_fg3m / sc_fg3a` over the season. |
#'    |sc_ft_pct           |double  |`sc_ftm / sc_fta` over the season. |
#'    |sc_ppp              |double  |`sc_pts / sc_poss` over the season. |
#'    |opp_sc_poss         |integer |Season sum of `opp_sc_poss`. |
#'    |opp_sc_fga          |integer |Season sum of `opp_sc_fga`. |
#'    |opp_sc_fgm          |integer |Season sum of `opp_sc_fgm`. |
#'    |opp_sc_fg3a         |integer |Season sum of `opp_sc_fg3a`. |
#'    |opp_sc_fg3m         |integer |Season sum of `opp_sc_fg3m`. |
#'    |opp_sc_fta          |integer |Season sum of `opp_sc_fta`. |
#'    |opp_sc_ftm          |integer |Season sum of `opp_sc_ftm`. |
#'    |opp_sc_fg_pts       |integer |Season sum of `opp_sc_fg_pts`. |
#'    |opp_sc_ft_pts       |integer |Season sum of `opp_sc_ft_pts`. |
#'    |opp_sc_pts          |integer |Season sum of `opp_sc_pts`. |
#'    |opp_sc_ast          |integer |Season sum of `opp_sc_ast`. |
#'    |opp_sc_fg_pct       |double  |`opp_sc_fgm / opp_sc_fga` over the season. |
#'    |opp_sc_ppp          |double  |`opp_sc_pts / opp_sc_poss` over the season. |
#'    |sc_pts_per_game     |double  |`sc_pts / games`. |
#'    |sc_pts_share        |double  |`sc_pts / points` (`NA` when the input carries no `points` or a game lacks it). |
#'
#' @family second-chance stats
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and team box scores.
#' tb <- load_nba_team_box(2025)
#' tb <- data.frame(
#'   game_id = tb$game_id, team_id = tb$team_id, season = tb$season,
#'   season_type = tb$season_type, points = tb$team_score
#' )
#' sc <- nba_team_second_chance_box(load_nba_pbp(2025))
#' games <- merge(sc, tb, by = c("game_id", "team_id"))
#' nba_team_second_chance_season(games)
nba_team_second_chance_season <- function(team_box) {
  .sc_team_season(team_box)
}

#' @rdname nba_team_second_chance_season
#' @export
mbb_team_second_chance_season <- function(team_box) {
  .sc_team_season(team_box)
}

#' **Second-chance player season: the player box summed per season and season type**
#'
#' @description
#' Sums [nba_player_second_chance_box()]'s rows per player, team, season and
#' season type (a player traded within the season gets a row per team);
#' `sc_fg_pct` is recomputed from the sums. A pure aggregation (no plays).
#' `nba_player_second_chance_season()` and `mbb_player_second_chance_season()`
#' are the same function. They return the same columns, value for value, as
#' sportsdataverse-py's `player_second_chance_season()`.
#'
#' @param player_box [nba_player_second_chance_box()]'s rows with `season` and
#'   `season_type` joined on (whole numbers; a fraction stops).
#'
#' @return A tibble, one row per `season`, `season_type`, `athlete_id` and
#'   `team_id`, in that order (or zero rows with these columns). Counts are
#'   summed with missing values skipped; rates are `NA` when the denominator
#'   is 0.
#'
#'    |col_name        |type    |description |
#'    |:---------------|:-------|:-----------|
#'    |season          |integer |Season. |
#'    |season_type     |integer |ESPN season type (2 regular season, 3 postseason). |
#'    |athlete_id      |integer |ESPN athlete id. |
#'    |team_id         |integer |ESPN team id. |
#'    |games           |integer |Games with a box row (distinct `game_id`). |
#'    |sc_fga          |integer |Season sum of `sc_fga`. |
#'    |sc_fgm          |integer |Season sum of `sc_fgm`. |
#'    |sc_fg3a         |integer |Season sum of `sc_fg3a`. |
#'    |sc_fg3m         |integer |Season sum of `sc_fg3m`. |
#'    |sc_fta          |integer |Season sum of `sc_fta`. |
#'    |sc_ftm          |integer |Season sum of `sc_ftm`. |
#'    |sc_fg_pts       |integer |Season sum of `sc_fg_pts`. |
#'    |sc_ft_pts       |integer |Season sum of `sc_ft_pts`. |
#'    |sc_pts          |integer |Season sum of `sc_pts`. |
#'    |sc_ast          |integer |Season sum of `sc_ast`. |
#'    |sc_fg_pct       |double  |`sc_fgm / sc_fga` over the season. |
#'    |sc_pts_per_game |double  |`sc_pts / games`. |
#'
#' @family second-chance stats
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and player box scores.
#' pb <- load_nba_player_box(2025)
#' sc <- nba_player_second_chance_box(load_nba_pbp(2025), pb)
#' ids <- unique(data.frame(
#'   game_id = pb$game_id, athlete_id = pb$athlete_id, team_id = pb$team_id,
#'   season = pb$season, season_type = pb$season_type
#' ))
#' games <- merge(sc, ids, by = c("game_id", "athlete_id", "team_id"))
#' season <- nba_player_second_chance_season(games)
#' head(season[order(-season$sc_pts), ])
nba_player_second_chance_season <- function(player_box) {
  .sc_player_season(player_box)
}

#' @rdname nba_player_second_chance_season
#' @export
mbb_player_second_chance_season <- function(player_box) {
  .sc_player_season(player_box)
}

# ---- schemas ----

.SC_COUNTS <- c(
  "sc_fga", "sc_fgm", "sc_fg3a", "sc_fg3m", "sc_fta", "sc_ftm",
  "sc_fg_pts", "sc_ft_pts", "sc_pts", "sc_ast"
)
.SC_TEAM_COUNTS <- c("sc_poss", .SC_COUNTS, "sc_pts_unattributed")
.SC_OPP_COUNTS <- paste0("opp_", c("sc_poss", .SC_COUNTS))
.SC_TEAM_RATES <- c("sc_fg_pct", "sc_fg3_pct", "sc_ft_pct", "sc_ppp")
.SC_OPP_RATES <- c("opp_sc_fg_pct", "opp_sc_ppp")
.SC_CLOCKS <- c("start_quarter_seconds_remaining", "start_period_seconds_remaining")
.SC_REQUIRED <- c(
  "game_id", "game_play_number", "period_number", "team_id", "type_text",
  "text", "shooting_play", "scoring_play", "home_score", "away_score",
  "home_team_id", "away_team_id"
)

.sc_types <- function(int = character(), dbl = character(), lgl = character()) {
  c(
    stats::setNames(rep("integer", length(int)), int),
    stats::setNames(rep("double", length(dbl)), dbl),
    stats::setNames(rep("logical", length(lgl)), lgl)
  )
}

.SC_SCHEMAS <- list(
  plays = c(
    possession_number = "integer", offense_team_id = "integer",
    chance_number = "integer", is_second_chance_possession = "logical",
    is_second_chance_play = "logical", sc_play_pts = "integer"
  ),
  team_box = c(
    .sc_types(c("game_id", "team_id", "opp_team_id", .SC_TEAM_COUNTS)),
    .sc_types(dbl = .SC_TEAM_RATES),
    .sc_types(.SC_OPP_COUNTS),
    .sc_types(dbl = .SC_OPP_RATES)
  ),
  player_box = c(
    .sc_types(c("game_id", "athlete_id", "team_id", .SC_COUNTS)),
    .sc_types(dbl = "sc_fg_pct")
  ),
  team_season = c(
    .sc_types(c("season", "season_type", "team_id", "games", .SC_TEAM_COUNTS)),
    .sc_types(dbl = .SC_TEAM_RATES),
    .sc_types(.SC_OPP_COUNTS),
    .sc_types(dbl = c(.SC_OPP_RATES, "sc_pts_per_game", "sc_pts_share"))
  ),
  player_season = c(
    .sc_types(c("season", "season_type", "athlete_id", "team_id", "games", .SC_COUNTS)),
    .sc_types(dbl = c("sc_fg_pct", "sc_pts_per_game"))
  )
)

# ---- the plays: possessions, offensive rebounds and the window ----

#' The plays of every game with a play that names an offense, tagged
#'
#' A list of vectors, one element per tagged play (games sorted by `game_id`,
#' plays in play order), with `row` the play's row in `pbp`; `NULL`
#' when no game has a play that names an offense. Rows without a `game_id` are
#' left out with a warning.
#' @keywords internal
#' @noRd
.sc_tagged <- function(pbp, extra = character()) {
  .sc_require(pbp, extra)
  gid <- .sc_int(pbp$game_id)
  miss <- is.na(gid)
  if (any(miss)) {
    n <- sum(miss)
    cli::cli_warn("second-chance count: left out {n} play{?s} without a numeric {.field game_id}.")
  }
  rows <- which(!miss)
  gid <- gid[rows]
  idx <- .bb_index_key(pbp[["order_index"]][rows], gid)
  pn <- .sc_num(pbp$game_play_number)[rows]
  # play order within each game; a missing play number sorts first, as in sdv-py
  o <- order(gid, idx, pn, method = "radix", na.last = FALSE)
  ord <- rows[o]
  if (!length(ord)) return(NULL)
  p <- .sc_flags(pbp, ord, gid[o])
  p <- .sc_split_events(p)
  keep <- p$game %in% unique(p$game[p$new])
  if (!any(keep)) return(NULL)
  .sc_window(lapply(p, function(v) if (length(v) == length(keep)) v[keep] else v))
}

#' Stop when `pbp` lacks a column the count reads (a period clock counts as one)
#' @keywords internal
#' @noRd
.sc_require <- function(pbp, extra = character()) {
  if (!is.data.frame(pbp)) {
    cli::cli_abort("{.arg pbp} must be a data frame.")
  }
  missing <- setdiff(c(.SC_REQUIRED, extra), names(pbp))
  if (length(missing)) {
    cli::cli_abort("The second-chance count needs {.field {missing}}.")
  }
  if (!any(.SC_CLOCKS %in% names(pbp))) {
    quarter <- .SC_CLOCKS[1]
    period <- .SC_CLOCKS[2]
    cli::cli_abort("The second-chance count needs a period clock: {.field {quarter}} or {.field {period}}.")
  }
  invisible(pbp)
}

#' Every sorted play's event flags (`ord` the rows of `pbp`, `game` their game ids)
#' @keywords internal
#' @noRd
.sc_flags <- function(pbp, ord, game) {
  col <- function(name) {
    if (name %in% names(pbp)) pbp[[name]][ord] else rep(NA, length(ord))
  }
  tt <- .sc_chr(col("type_text"))
  txt <- .sc_chr(col("text"))
  shoot <- .sc_lgl(col("shooting_play"))
  made <- .sc_lgl(col("scoring_play"))
  # a free throw by its play type: some college feeds leave shooting_play
  # false on every free throw
  is_ft <- .sc_has(tt, "free ?throw")
  fga <- shoot & !is_ft
  clocks <- intersect(.SC_CLOCKS, names(pbp))
  clk <- .sc_num(pbp[[clocks[1]]][ord])
  for (k in clocks[-1]) {
    fill <- is.na(clk)
    clk[fill] <- .sc_num(pbp[[k]][ord])[fill]
  }
  # (*UCP): a Unicode word boundary, as Rust's regex (an accented letter is a word character)
  heave <- "(*UCP)\\bheave\\b"
  score <- function(name) {
    s <- .gs_ffill(.sc_num(col(name)), game)
    s[is.na(s)] <- 0
    trunc(s)
  }
  list(
    row = ord, game = game,
    period = .sc_num(col("period_number")),
    clk = clk,
    team = .sc_int(col("team_id")),
    home_team = .sc_int(col("home_team_id")),
    away_team = .sc_int(col("away_team_id")),
    hs = score("home_score"),
    as = score("away_score"),
    text = txt,
    fga = fga,
    heave_miss = fga & (.sc_has(tt, heave) | .sc_has(txt, heave)) & !made,
    three = fga & .sc_three(pbp, ord, txt),
    ft = is_ft,
    tech = is_ft & (.sc_has(tt, "technical") | .sc_has(txt, "technical")),
    made = made,
    tov = .sc_has(tt, "turnover") | tt == "Traveling",
    reb = .sc_has(tt, "rebound"),
    ftc = is_ft,
    athlete_1 = if ("athlete_id_1" %in% names(pbp)) .sc_int(col("athlete_id_1")),
    athlete_2 = if ("athlete_id_2" %in% names(pbp)) .sc_int(col("athlete_id_2"))
  )
}

#' A three: `points_attempted` 3 where the frame has it; otherwise the text and
#' the location (24 feet or more in the text, or past every league's arc by
#' `x_legacy` / `y_legacy`) unless the text says "two point"
#' @keywords internal
#' @noRd
.sc_three <- function(pbp, ord, txt) {
  named <- .sc_has(txt, "three point")
  if ("points_attempted" %in% names(pbp)) {
    pa <- .sc_num(pbp$points_attempted[ord])
    return((!is.na(pa) & pa == 3) | named)
  }
  coord <- function(name) {
    if (name %in% names(pbp)) .sc_num(pbp[[name]][ord]) else rep(NA_real_, length(ord))
  }
  x <- coord("x_legacy")
  y <- coord("y_legacy")
  beyond <- abs(x) >= 220 | sqrt(x^2 + y^2) >= 237.5
  beyond[is.na(beyond)] <- FALSE
  feet <- grepl("(*UCP)\\b(2[4-9]|[3-9]\\d)-foot", txt, perl = TRUE)
  named | ((feet | beyond) & !.sc_has(txt, "two point"))
}

#' The possession of every play (`poss`), its start (`new`) and the offensive
#' rebounds (`oreb`), per game, as sportsdataverse-py's `_split_events`
#' @keywords internal
#' @noRd
.sc_split_events <- function(p) {
  g <- p$game
  n <- length(g)
  # each game's sides: its first play's (sdv-py's rule; it stops when that is
  # missing), else its first play that names them
  side <- function(x) {
    known <- which(!is.na(x))
    known <- known[!duplicated(g[known])]
    x[known][match(g, g[known])]
  }
  home <- side(p$home_team)
  away <- side(p$away_team)
  on_side <- !is.na(p$team) & (.gs_same(p$team, home) | .gs_same(p$team, away))
  kind <- ifelse(p$fga, "fga", ifelse(p$tech, "tech", ifelse(p$ft, "ft", NA_character_)))
  prev_shot <- .gs_lag(.gs_ffill(kind, g), g)
  next_shot <- .sc_lead(.sc_bfill(kind, g), g)
  next_clk <- .sc_lead(.sc_bfill(ifelse(is.na(kind), NA_real_, p$clk), g), g)
  off <- (p$fga | (p$ft & !p$tech) | p$tov | p$reb) & on_side
  e <- which(off)
  ge <- g[e]
  te <- p$team[e]
  pe <- p$period[e]
  new_e <- (te != .gs_lag(te, ge)) | (pe != .gs_lag(pe, ge))
  new_e[is.na(new_e)] <- TRUE
  dead_ball <- prev_shot[e] == "ft" & next_shot[e] %in% c("ft", "tech") & next_clk[e] == p$clk[e]
  dead_ball[is.na(dead_ball)] <- FALSE
  not_tech <- is.na(prev_shot[e]) | prev_shot[e] != "tech"
  oreb_e <- p$reb[e] & !new_e & p$clk[e] > 0 & not_tech & !dead_ball
  oreb_e[is.na(oreb_e)] <- FALSE
  poss <- rep(NA_real_, n)
  poss[e] <- .sc_group_cumsum(as.integer(new_e), ge)
  # a play belongs to the last possession of its own period: one before its
  # period's first play that names an offense belongs to none
  # (the last such play's period as it is, NA included, as sdv-py's join_asof)
  last_e <- rep(NA_integer_, n)
  last_e[e] <- e
  last_e <- .gs_ffill(last_e, g)
  poss <- poss[last_e]
  poss_per <- p$period[last_e]
  # (a play that names the offense is its own possession's, whatever its period)
  poss[!off & (is.na(poss_per) | is.na(p$period) | poss_per != p$period)] <- NA_real_
  p$poss <- poss
  p$new <- p$oreb <- rep(FALSE, n)
  p$new[e] <- new_e
  p$oreb[e] <- oreb_e
  p$home <- home
  p$away <- away
  p
}

#' The second-chance tags of every play: the possession's offense, its chance
#' number, the possession and window flags, a counted play by the offense
#' (`cnt`), its event points (`pts`) and the rise of the offense's kept score
#' (`own_rise`: [.sc_score_rise()] of the [.sc_unswapped()] running score, as
#' sdv-py's `_dh` / `_da`)
#' @keywords internal
#' @noRd
.sc_window <- function(p) {
  g <- p$game
  kept <- .sc_unswapped(p$hs, p$as, p$made, p$team, p$home_team, p$away_team, g)
  in_poss <- !is.na(p$poss)
  # a possession's rows are contiguous: its key is the running count of starts
  pkey <- ifelse(in_poss, cumsum(p$new), NA_integer_)
  p$offense <- .gs_ffill(ifelse(p$new, p$team, NA_integer_), g)
  p$offense[!in_poss] <- NA_integer_
  oreb <- as.integer(p$oreb)
  chance <- rep(NA_integer_, length(g))
  scp <- rep(NA, length(g))
  if (any(in_poss)) {
    k <- pkey[in_poss]
    chance[in_poss] <- 1L + .sc_group_cumsum(oreb[in_poss], k) - oreb[in_poss]
    scp[in_poss] <- .sc_group_any(oreb[in_poss], k)
  }
  p$chance <- chance
  p$scp <- scp
  p$pkey <- pkey
  home_offense <- .gs_same(p$offense, p$home)
  p$own_rise <- ifelse(home_offense, .sc_score_rise(kept$hs, g), .sc_score_rise(kept$as, g))
  p$win <- p$chance >= 2L
  cnt <- p$win & p$team == p$offense
  p$cnt <- !is.na(cnt) & cnt
  shot <- p$fga & !p$heave_miss
  p$shot <- shot
  p$pts <- ifelse(
    p$cnt & p$made & shot, 2L + as.integer(p$three),
    ifelse(p$cnt & p$made & p$ftc, 1L, 0L)
  )
  p
}

.sc_plays <- function(pbp) {
  tagged <- .sc_tagged(pbp)
  out <- tibble::as_tibble(as.data.frame(pbp))
  out <- out[, setdiff(names(out), names(.SC_SCHEMAS$plays)), drop = FALSE]
  n <- nrow(out)
  cols <- list(
    possession_number = rep(NA_integer_, n),
    offense_team_id = rep(NA_integer_, n),
    chance_number = rep(NA_integer_, n),
    is_second_chance_possession = rep(NA, n),
    is_second_chance_play = rep(NA, n),
    sc_play_pts = rep(0L, n)
  )
  if (!is.null(tagged)) {
    r <- tagged$row
    cols$possession_number[r] <- as.integer(tagged$poss)
    cols$offense_team_id[r] <- as.integer(tagged$offense)
    cols$chance_number[r] <- as.integer(tagged$chance)
    cols$is_second_chance_possession[r] <- tagged$scp
    cols$is_second_chance_play[r] <- tagged$win
    cols$sc_play_pts[r] <- as.integer(tagged$pts)
  }
  for (k in names(cols)) out[[k]] <- cols[[k]]
  out
}

# ---- the boxes ----

#' The counted events' sums per group `key` (no `sc_pts`, `sc_poss` or `sc_ast`)
#' @keywords internal
#' @noRd
.sc_counts <- function(shot, made, three, ftc, key) {
  s <- function(x) {
    v <- tapply(as.integer(x), factor(key, levels = unique(key)), sum)
    as.integer(v)
  }
  list(
    key = unique(key),
    sc_fga = s(shot), sc_fgm = s(shot & made),
    sc_fg3a = s(shot & three), sc_fg3m = s(shot & three & made),
    sc_fta = s(ftc), sc_ftm = s(ftc & made)
  )
}

#' Made field goals whose text credits an assist and that name the passer (when
#' the plays carry one)
#' @keywords internal
#' @noRd
.sc_assisted <- function(p, i) {
  credit <- p$fga[i] & p$made[i] & .sc_has(p$text[i], "assist")
  if (!is.null(p$athlete_2)) credit <- credit & !is.na(p$athlete_2[i])
  credit
}

.sc_team_box <- function(p) {
  if (is.null(p)) return(.sc_empty("team_box"))
  first <- !duplicated(p$game)
  games <- p$game[first]
  out <- data.frame(
    game_id = rep(games, each = 2L),
    team_id = as.vector(rbind(p$home[first], p$away[first])),
    opp_team_id = as.vector(rbind(p$away[first], p$home[first]))
  )
  key <- paste(out$game_id, out$team_id)
  lookup <- function(k, v) {
    x <- v[match(key, k)]
    x[is.na(x)] <- 0L
    as.integer(x)
  }
  # possessions with an offensive rebound, per offense
  pf <- !is.na(p$pkey) & !duplicated(p$pkey)
  pk <- paste(p$game[pf], p$offense[pf])
  scp <- tapply(as.integer(p$scp[pf] %in% TRUE), factor(pk, levels = unique(pk)), sum)
  out$sc_poss <- lookup(unique(pk), as.integer(scp))
  i <- which(p$cnt)
  ck <- paste(p$game[i], p$offense[i])
  cnt <- .sc_counts(p$shot[i], p$made[i], p$three[i], p$ftc[i], ck)
  for (k in c("sc_fga", "sc_fgm", "sc_fg3a", "sc_fg3m", "sc_fta", "sc_ftm")) {
    out[[k]] <- lookup(cnt$key, cnt[[k]])
  }
  w <- which(p$win %in% TRUE)
  wk <- paste(p$game[w], p$offense[w])
  pts <- tapply(p$own_rise[w], factor(wk, levels = unique(wk)), sum)
  out$sc_pts <- lookup(unique(wk), as.integer(pts))
  a <- i[.sc_assisted(p, i)]
  ak <- paste(p$game[a], p$offense[a])
  out$sc_ast <- lookup(unique(ak), as.integer(table(factor(ak, levels = unique(ak)))))
  out <- .sc_points(out)
  out$sc_pts_unattributed <- out$sc_pts - out$sc_fg_pts - out$sc_ft_pts
  out <- .sc_team_rates(out)
  own <- paste(out$game_id, out$team_id)
  oi <- match(paste(out$game_id, out$opp_team_id), own)
  for (k in c("sc_poss", .SC_COUNTS)) out[[paste0("opp_", k)]] <- out[[k]][oi]
  out <- .sc_team_rates(out, "opp_")
  .sc_frame(out, "team_box")
}

#' `sc_fg_pts` and `sc_ft_pts` from the made counts
#' @keywords internal
#' @noRd
.sc_points <- function(x) {
  x$sc_fg_pts <- 2L * x$sc_fgm + x$sc_fg3m
  x$sc_ft_pts <- x$sc_ftm
  x
}

#' The team rates from the counts (`prefix` `"opp_"` for the opponent's two)
#' @keywords internal
#' @noRd
.sc_team_rates <- function(x, prefix = "") {
  get_col <- function(name) x[[paste0(prefix, name)]]
  x[[paste0(prefix, "sc_fg_pct")]] <- .sc_ratio(get_col("sc_fgm"), get_col("sc_fga"))
  x[[paste0(prefix, "sc_ppp")]] <- .sc_ratio(get_col("sc_pts"), get_col("sc_poss"))
  if (!nzchar(prefix)) {
    x$sc_fg3_pct <- .sc_ratio(x$sc_fg3m, x$sc_fg3a)
    x$sc_ft_pct <- .sc_ratio(x$sc_ftm, x$sc_fta)
  }
  x
}

#' The player box of `pbp`, `player_box` checked before the plays are tagged
#' @keywords internal
#' @noRd
.sc_player_box_checked <- function(pbp, player_box) {
  if (!is.null(player_box)) .sc_need(player_box, c("game_id", "team_id", "athlete_id"), "player_box")
  .sc_player_box(.sc_tagged(pbp, c("athlete_id_1", "athlete_id_2")), player_box)
}

.sc_player_box <- function(p, player_box) {
  cnt_cols <- c("sc_fga", "sc_fgm", "sc_fg3a", "sc_fg3m", "sc_fta", "sc_ftm", "sc_ast")
  counted <- data.frame(game_id = integer(), team_id = integer(), athlete_id = integer())
  if (!is.null(p)) {
    i <- which(p$cnt)
    s <- i[!is.na(p$athlete_1[i])]
    sk <- paste(p$game[s], p$offense[s], p$athlete_1[s])
    shooter <- .sc_counts(p$shot[s], p$made[s], p$three[s], p$ftc[s], sk)
    sf <- !duplicated(sk)
    shooter <- data.frame(
      game_id = p$game[s][sf], team_id = p$offense[s][sf], athlete_id = p$athlete_1[s][sf],
      shooter[setdiff(names(shooter), "key")]
    )
    a <- i[.sc_assisted(p, i)]
    ak <- paste(p$game[a], p$offense[a], p$athlete_2[a])
    af <- !duplicated(ak)
    passer <- data.frame(
      game_id = p$game[a][af], team_id = p$offense[a][af], athlete_id = p$athlete_2[a][af],
      sc_ast = as.integer(table(factor(ak, levels = unique(ak))))
    )
    counted <- merge(shooter, passer, by = c("game_id", "team_id", "athlete_id"), all = TRUE, sort = FALSE)
  }
  # a supplied box with no rows is an empty roster, not a missing box
  if (!is.null(player_box)) {
    boxed <- data.frame(
      game_id = .sc_int(player_box$game_id),
      team_id = .sc_int(player_box$team_id),
      athlete_id = .sc_int(player_box$athlete_id)
    )
    boxed <- boxed[!duplicated(boxed), , drop = FALSE]
    games <- if (is.null(p)) integer() else unique(p$game)
    boxed <- boxed[!is.na(boxed$game_id) & boxed$game_id %in% games, , drop = FALSE]
    bk <- paste(boxed$game_id, boxed$team_id, boxed$athlete_id)
    ck <- paste(counted$game_id, counted$team_id, counted$athlete_id)
    # a box row with a missing id matches no play
    ci <- match(bk, ck)
    ci[is.na(boxed$team_id) | is.na(boxed$athlete_id)] <- NA_integer_
    for (k in intersect(cnt_cols, names(counted))) boxed[[k]] <- counted[[k]][ci]
    counted <- boxed
  }
  for (k in cnt_cols) {
    v <- if (k %in% names(counted)) counted[[k]] else rep(NA_integer_, nrow(counted))
    v[is.na(v)] <- 0L
    counted[[k]] <- as.integer(v)
  }
  counted <- .sc_points(counted)
  counted$sc_pts <- counted$sc_fg_pts + counted$sc_ft_pts
  counted$sc_fg_pct <- .sc_ratio(counted$sc_fgm, counted$sc_fga)
  o <- order(counted$game_id, counted$team_id, counted$athlete_id, method = "radix", na.last = FALSE)
  .sc_frame(counted[o, , drop = FALSE], "player_box")
}

# ---- the season summaries ----

.sc_team_season <- function(team_box) {
  .sc_need(team_box, c("game_id", "team_id", "season", "season_type", .SC_TEAM_COUNTS, .SC_OPP_COUNTS), "team_box")
  x <- data.frame(
    season = .sc_key_int(team_box$season, "season"),
    season_type = .sc_key_int(team_box$season_type, "season_type"),
    team_id = .sc_int(team_box$team_id)
  )
  agg <- .sc_season_sums(x, team_box, c(.SC_TEAM_COUNTS, .SC_OPP_COUNTS))
  if (!nrow(agg$out)) return(.sc_empty("team_season"))
  out <- agg$out
  points <- if ("points" %in% names(team_box)) .sc_num(team_box$points) else rep(NA_real_, nrow(team_box))
  # a game without its points leaves the share NA rather than over the games that have them
  tot <- rowsum(points, agg$group, reorder = TRUE)[, 1L]
  out <- .sc_team_rates(out)
  out <- .sc_team_rates(out, "opp_")
  out$sc_pts_per_game <- .sc_ratio(out$sc_pts, out$games)
  out$sc_pts_share <- .sc_ratio(out$sc_pts, tot)
  .sc_frame(out, "team_season")
}

.sc_player_season <- function(player_box) {
  .sc_need(player_box, c("game_id", "athlete_id", "team_id", "season", "season_type", .SC_COUNTS), "player_box")
  x <- data.frame(
    season = .sc_key_int(player_box$season, "season"),
    season_type = .sc_key_int(player_box$season_type, "season_type"),
    athlete_id = .sc_int(player_box$athlete_id),
    team_id = .sc_int(player_box$team_id)
  )
  agg <- .sc_season_sums(x, player_box, .SC_COUNTS)
  if (!nrow(agg$out)) return(.sc_empty("player_season"))
  out <- agg$out
  out$sc_fg_pct <- .sc_ratio(out$sc_fgm, out$sc_fga)
  out$sc_pts_per_game <- .sc_ratio(out$sc_pts, out$games)
  .sc_frame(out, "player_season")
}

#' One row per distinct key row of `x` (sorted, missing values first): its
#' distinct `game_id`s and the sums of `counts` (missing values skipped), and
#' the rows of each group
#' @keywords internal
#' @noRd
.sc_season_sums <- function(x, frame, counts) {
  if (!nrow(x)) return(list(out = x[0, , drop = FALSE], group = integer()))
  k <- do.call(paste, c(unname(as.list(x)), sep = "\r"))
  o <- do.call(order, c(unname(as.list(x)), list(method = "radix", na.last = FALSE)))
  k_sorted <- unique(k[o])
  # each row's group, numbered in output order (so rowsum's sorted groups line up)
  group <- match(k, k_sorted)
  out <- x[match(k_sorted, k), , drop = FALSE]
  gid <- frame$game_id
  if (inherits(gid, "integer64")) gid <- as.character(gid)
  pair <- !duplicated(data.frame(group, gid))
  out$games <- tabulate(group[pair], nbins = length(k_sorted))
  values <- matrix(
    unlist(lapply(counts, function(col) .sc_num(frame[[col]])), use.names = FALSE),
    nrow = nrow(x), dimnames = list(NULL, counts)
  )
  sums <- rowsum(values, group, reorder = TRUE, na.rm = TRUE)
  for (col in counts) out[[col]] <- sums[, col]
  rownames(out) <- NULL
  list(out = out, group = group)
}

#' A season key column as integer: a string that is not a number stops (as
#' sdv-py's cast raises), and so does a fraction (sdv-py's `_season_keys`
#' raises rather than truncating 2.5 into season type 2)
#' @keywords internal
#' @noRd
.sc_key_int <- function(x, name) {
  if (is.factor(x)) x <- as.character(x)
  v <- .sc_int(x)
  bad <- is.na(v) & !is.na(x)
  if (is.character(x)) bad <- bad & nzchar(trimws(x))
  num <- .sc_num(x)
  bad <- bad | is.nan(num) | (!is.na(num) & is.finite(num) & num != trunc(num))
  if (any(bad)) {
    example <- as.character(x[bad][1])
    cli::cli_abort("{.field {name}} must be a whole number; got {.val {example}}.")
  }
  v
}

# ---- the running score (sdv-py's nba_game_splits._unswapped / _score_rise) ----

#' Each side's running score with every stretch the feed wrote with the sides
#' swapped put back, per game (`g`, contiguous): a row whose two scores are the
#' previous row's exchanged, 4 or more apart, is a switch; the last stretch is
#' right, and a stretch with an odd number of switches after it is swapped back
#' only when more of its scoring plays raise the other team's column than the
#' scorer's
#' @keywords internal
#' @noRd
.sc_unswapped <- function(hs, as, made, team, home, away, g) {
  if (!length(g)) return(list(hs = hs, as = as))
  ph <- .gs_lag(hs, g)
  pa <- .gs_lag(as, g)
  sw <- as.integer(!is.na(ph) & hs == pa & as == ph & abs(hs - as) >= 4)
  # the switches after each row, within its game (constant on a stretch)
  after <- rev(.sc_group_cumsum(rev(sw), rev(g))) - sw
  up_h <- !is.na(ph) & hs > ph
  up_a <- !is.na(pa) & as > pa
  by_home <- made & .gs_same(team, home)
  by_away <- made & .gs_same(team, away)
  wrong <- (by_home & up_a & !up_h) | (by_away & up_h & !up_a)
  right <- (by_home & up_h & !up_a) | (by_away & up_a & !up_h)
  # a stretch is one block of rows (after never rises within a game)
  n <- length(g)
  k <- cumsum(c(TRUE, g[-1L] != g[-n] | after[-1L] != after[-n]))
  n_wrong <- rowsum(as.integer(wrong), k, reorder = FALSE)[k, 1L]
  n_right <- rowsum(as.integer(right), k, reorder = FALSE)[k, 1L]
  flip <- after %% 2L == 1L & n_wrong > n_right
  list(hs = ifelse(flip, as, hs), as = ifelse(flip, hs, as))
}

#' A side's points on each play, per game (`g`, contiguous): the rise of the
#' score it keeps (its highest so far, capped at the highest on a later row,
#' then never falling), so a stale dip it recovers from adds nothing and a
#' score it never gets back to is taken off where it was scored
#' @keywords internal
#' @noRd
.sc_score_rise <- function(s, g) {
  if (!length(s)) return(s)
  later <- .sc_lead(rev(.sc_group_cummax(rev(s), rev(g))), g)
  later[is.na(later)] <- s[is.na(later)]
  m <- pmin(.sc_group_cummax(s, g), later)
  level <- -rev(.sc_group_cummax(rev(-m), rev(g)))
  prev <- .gs_lag(level, g)
  prev[is.na(prev)] <- 0
  level - prev
}

# ---- small helpers ----

#' Stop when a season input lacks a column
#' @keywords internal
#' @noRd
.sc_need <- function(x, cols, arg) {
  if (!is.data.frame(x)) cli::cli_abort("{.arg {arg}} must be a data frame.")
  missing <- setdiff(cols, names(x))
  if (length(missing)) cli::cli_abort("{.arg {arg}} needs {.field {missing}}.")
  invisible(x)
}

#' `num / den` as double, `NA` when the denominator is 0, negative or missing
#' @keywords internal
#' @noRd
.sc_ratio <- function(num, den) {
  num <- as.double(num)
  den <- as.double(den)
  ifelse(!is.na(den) & den > 0, num / den, NA_real_)
}

#' A pattern found in each element, case-insensitively (`NA` reads as blank)
#' @keywords internal
#' @noRd
.sc_has <- function(x, pattern) grepl(pattern, x, ignore.case = TRUE, perl = TRUE)

#' An id or count as R integer: an `integer64` exactly, a blank or non-numeric
#' string (or a `NaN`) as `NA`
#' @keywords internal
#' @noRd
.sc_int <- function(x) {
  if (inherits(x, "integer64")) {
    rlang::check_installed("bit64")
    return(bit64::as.integer.integer64(x))
  }
  if (is.factor(x)) x <- as.character(x)
  suppressWarnings(as.integer(x))
}

#' A number as double (an `integer64` exactly up to 2^53; a non-numeric string `NA`)
#' @keywords internal
#' @noRd
.sc_num <- function(x) {
  if (inherits(x, "integer64")) {
    rlang::check_installed("bit64")
    return(bit64::as.double.integer64(x))
  }
  if (is.factor(x)) x <- as.character(x)
  suppressWarnings(as.double(x))
}

#' A flag as logical, `NA` read as `FALSE`
#' @keywords internal
#' @noRd
.sc_lgl <- function(x) {
  x <- as.logical(x)
  !is.na(x) & x
}

#' Text, `NA` read as blank
#' @keywords internal
#' @noRd
.sc_chr <- function(x) {
  x <- as.character(x)
  x[is.na(x)] <- ""
  x
}

#' A running sum within each run of equal `g` (runs contiguous; vectorized,
#' so a season of possessions costs one pass)
#' @keywords internal
#' @noRd
.sc_group_cumsum <- function(x, g) {
  n <- length(x)
  if (!n) return(integer())
  cs <- cumsum(x)
  start <- c(TRUE, g[-1L] != g[-n])
  base <- (cs - x)[start]
  cs - base[cumsum(start)]
}

#' Whether each run of equal `g` (runs contiguous) has a positive `x`, per element
#' @keywords internal
#' @noRd
.sc_group_any <- function(x, g) {
  n <- length(x)
  if (!n) return(logical())
  run <- cumsum(c(TRUE, g[-1L] != g[-n]))
  (rowsum(x, run, reorder = FALSE)[, 1L] > 0)[run]
}

#' The running maximum within each run of equal `g` (runs contiguous)
#' @keywords internal
#' @noRd
.sc_group_cummax <- function(x, g) {
  n <- length(x)
  if (!n) return(x)
  start <- c(TRUE, g[-1L] != g[-n])
  # shift each run above every earlier one, take one running max, shift back
  run <- cumsum(start)
  lift <- (max(x) - min(x) + 1) * (run - 1)
  cummax(x + lift) - lift
}

#' The next element within the group (`NA` at each group's end)
#' @keywords internal
#' @noRd
.sc_lead <- function(x, g) rev(.gs_lag(rev(x), rev(g)))

#' The next non-NA value carried backward within the group
#' @keywords internal
#' @noRd
.sc_bfill <- function(x, g) rev(.gs_ffill(rev(x), rev(g)))

#' Select a frame's schema columns in order, cast, as a tibble
#' @keywords internal
#' @noRd
.sc_frame <- function(df, name) {
  schema <- .SC_SCHEMAS[[name]]
  cast <- list(integer = as.integer, double = as.double, logical = as.logical)
  cols <- lapply(names(schema), function(col) cast[[schema[[col]]]](df[[col]]))
  names(cols) <- names(schema)
  tibble::as_tibble(cols)
}

#' A schema's zero-row tibble
#' @keywords internal
#' @noRd
.sc_empty <- function(name) {
  tibble::as_tibble(lapply(.SC_SCHEMAS[[name]], function(type) vector(type, 0L)))
}
