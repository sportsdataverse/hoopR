# Model-dataset release loaders, mirroring the load_ncaa_mbb.R loader shape.
# Backed by the sportsdataverse-py model programs that publish these
# releases (NBA possession engine, MBB/WBB player value).
# nba_player_impact ships csv/parquet/rds -- rds_from_url() is used to match
# the NBA loader family convention. mbb_player_value / mbb_ratings are
# parquet-only (no csv/rds sibling assets), so those two use parquet_from_url().

#' @title
#' **Load NBA player-impact ratings (RAPM / SPM / BPM / DARKO) from the data repo**
#' @rdname load_mbb_player_value
#' @author Saiem Gilani
#' @description Loads season-level NBA player-impact ratings -- one row per
#'   player-team-season, combining regularized adjusted plus-minus (RAPM),
#'   statistical plus-minus (SPM), box plus-minus (BPM), wins above
#'   replacement (WAR), and a DARKO-style skill/projection pair. Produced by
#'   the sportsdataverse-py NBA/WNBA possession-engine model program; published to the
#'   `nba_player_impact` release tag as csv/parquet/rds.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_player_impact", unit = "player-team-season")
#' @source The `nba_player_impact` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_player_impact>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_nba_player_impact(seasons = most_recent_nba_season()))
#' }
load_nba_player_impact <- function(seasons = most_recent_nba_season(),
                            ...,
                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))
  dots <- rlang::dots_list(...)

  loader <- rds_from_url
  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  if (isTRUE(seasons)) seasons <- 1997:most_recent_nba_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 1997),
            all(seasons <= most_recent_nba_season()))

  urls <- paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    "nba_player_impact/nba_player_impact_", seasons, ".rds"
  )

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  out <- lapply(urls, progressively(loader, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (in_db) {
    if (nrow(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("hoopR_data","tbl_df","tbl","data.frame")
  }
  out
}


#' **Load NBA current-impact ratings**
#' @name load_nba_current_impact
NULL
#' @title
#' **Load NBA current-impact ratings (weekly as-of ratings) from the data repo**
#' @rdname load_nba_current_impact
#' @author Saiem Gilani
#' @param seasons A vector of 4-digit season-ending years (`2026` = 2025-26),
#'   like [load_nba_player_impact()]. Published coverage runs from 2007
#'   (2006-07) to the current season, with no gaps; the default [most_recent_nba_season()] falls back to
#'   the newest published season with a message. Pass `seasons = TRUE` for
#'   every published season. (Min: 2007)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @family Model Dataset loader functions
#' @description Loads the `nba_current_impact` release: each NBA player's
#'   current offensive/defensive impact (points per 100 possessions) as of
#'   opening night and every 7 days after, from every game before that date
#'   -- a box-score prior plus a Kalman-filtered deviation carried across
#'   seasons. Where [load_nba_player_impact()] says what a player did in a
#'   season, this says what to expect from him on a date. Produced by the
#'   sportsdataverse-py `nba_current_impact()` model (published by
#'   `hoopR-nba-stats-data`'s `nba_model_publish current-impact`); `player_id`
#'   is the NBA Stats `person_id`. Coverage starts with 2007 (2006-07).
#' @eval .returns_rd("load_nba_current_impact", unit = "player per as-of date")
#' @source The `nba_current_impact` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_current_impact>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_current_impact(seasons = 2026))
#' }
load_nba_current_impact <- function(seasons = most_recent_nba_season(),
                                    ...,
                                    dbConnection = NULL, tablename = NULL) {
  # END-year seasons, like load_nba_player_impact(): the asset suffix and the
  # `season` column are both the END year.
  .load_release_assets("load_nba_current_impact", "nba_current_impact",
                       list(list(stem = "nba_current_impact", stamps = list())), seasons,
                       first = 2007, last = most_recent_nba_season(),
                       default = missing(seasons), offset = 0L, ext = "rds",
                       dbConnection = dbConnection, tablename = tablename, ...)
}


# The hoopR-nba-stats-data model releases below publish one parquet per
# END-year season (`{tag}/{stem}_{season}.parquet`, through the current
# season); the sportsdataverse-py loaders of the same names read the same
# files unchanged. NBA Stats ids are integer, `game_id` / `lineup_id` stay
# character.
.load_nba_model_release <- function(fn, tag, stem, first, seasons, default,
                                    dbConnection, tablename, ...) {
  .load_release_assets(fn, tag, list(list(stem = stem, stamps = list())), seasons,
                       first = first, last = most_recent_nba_season(),
                       default = default, offset = 0L,
                       id_cols = c("player_id", "person_id", "team_id", "offense_team_id"),
                       dbConnection = dbConnection, tablename = tablename, ...)
}

#' **Load NBA shot-value (shooting above expectation) ratings**
#' @name load_nba_shot_value
NULL
#' @title
#' **Load NBA shot-value ratings (makes and points above the shot-make model) from the data repo**
#' @rdname load_nba_shot_value
#' @author Saiem Gilani
#' @param seasons A vector of 4-digit season-ending years (`2026` = 2025-26).
#'   Published coverage runs from 1997 (1996-97) to the current season, with
#'   no gaps; the default [most_recent_nba_season()] falls back to the newest
#'   published season with a message. Pass `seasons = TRUE` for every
#'   published season. (Min: 1997)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @family Model Dataset loader functions
#' @description Loads the `nba_shot_value` release's season table: one row per
#'   shooter per season (regular-season located field-goal attempts, players
#'   with 50 or more), with makes and points above the shot-make model's
#'   expectation, regressed shooting talent and shot-selection quality.
#'   [load_nba_shot_xfg()] reads the per-attempt scores behind it.
#'
#'   The shot-make booster was trained on the 2022-23 to 2024-25 regular
#'   seasons and its walk-forward check starts in 2018-19, so `xfg` before
#'   then is not validated (recentering still matches each season's make
#'   rate). It reads the play-by-play shot label, so it credits part of the
#'   shooter's skill to the shot. Matches the sportsdataverse-py
#'   `load_nba_shot_value()` loader.
#' @eval .returns_rd("load_nba_shot_value", unit = "shooter per season", db = TRUE)
#' @source The `nba_shot_value` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_shot_value>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_shot_value(seasons = 2026))
#' }
load_nba_shot_value <- function(seasons = most_recent_nba_season(),
                                ...,
                                dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_shot_value", "nba_shot_value", "nba_shot_value", 1997,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}

#' **Load NBA shot-make (xFG) scores per field-goal attempt**
#' @name load_nba_shot_xfg
NULL
#' @title
#' **Load NBA shot-make (xFG) scores per field-goal attempt from the data repo**
#' @rdname load_nba_shot_xfg
#' @author Saiem Gilani
#' @inheritParams load_nba_shot_value
#' @family Model Dataset loader functions
#' @description Loads the `nba_shot_value` release's attempt table: one row
#'   per field-goal attempt, scored by the shot-make model (`xfg`, `xpoints`).
#'   Every season type is included (`season_type_id`); the recentering shift
#'   is fit on the regular season. [load_nba_shot_value()] reads the
#'   per-shooter season table built from it.
#'
#'   The shot-make booster was trained on the 2022-23 to 2024-25 regular
#'   seasons and its walk-forward check starts in 2018-19, so `xfg` before
#'   then is not validated (recentering still matches each season's make
#'   rate). It reads the play-by-play shot label, so it credits part of the
#'   shooter's skill to the shot. Matches the sportsdataverse-py
#'   `load_nba_shot_xfg()` loader.
#' @eval .returns_rd("load_nba_shot_xfg", unit = "field-goal attempt", db = TRUE)
#' @source The `nba_shot_value` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_shot_value>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_shot_xfg(seasons = 2026))
#' }
load_nba_shot_xfg <- function(seasons = most_recent_nba_season(),
                              ...,
                              dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_shot_xfg", "nba_shot_value", "nba_shot_xfg", 1997,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}

#' **Load NBA player-tracking value ratings**
#' @name load_nba_tracking_value
NULL
#' @title
#' **Load NBA player-tracking value ratings from the data repo**
#' @rdname load_nba_tracking_value
#' @author Saiem Gilani
#' @param seasons A vector of 4-digit season-ending years (`2026` = 2025-26).
#'   Published coverage runs from 2014 (2013-14) to the current season, with
#'   no gaps; the default [most_recent_nba_season()] falls back to the newest
#'   published season with a message. Pass `seasons = TRUE` for every
#'   published season. (Min: 2014)
#' @inheritParams load_nba_shot_value
#' @family Model Dataset loader functions
#' @description Loads the `nba_tracking_value` release: one row per player
#'   per season from stats.nba.com's player-tracking tables (regular-season
#'   totals), with rebounding, passing, drive, shot-diet, touch and
#'   rim-protection value over a role-bucket expectation. Matches the
#'   sportsdataverse-py `load_nba_tracking_value()` loader.
#' @eval .returns_rd("load_nba_tracking_value", unit = "player per season", db = TRUE)
#' @source The `nba_tracking_value` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_tracking_value>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_tracking_value(seasons = 2026))
#' }
load_nba_tracking_value <- function(seasons = most_recent_nba_season(),
                                    ...,
                                    dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_tracking_value", "nba_tracking_value", "nba_tracking_value",
                          2014, seasons, missing(seasons), dbConnection, tablename, ...)
}

#' **Load NBA team play-type ratings**
#' @name load_nba_playtype
NULL
#' @title
#' **Load NBA team play-type ratings (opponent-adjusted Synergy efficiency) from the data repo**
#' @rdname load_nba_playtype
#' @author Saiem Gilani
#' @param seasons A vector of 4-digit season-ending years (`2026` = 2025-26).
#'   Published coverage runs from 2016 (2015-16) to the current season, with
#'   no gaps; the default [most_recent_nba_season()] falls back to the newest
#'   published season with a message. Pass `seasons = TRUE` for every
#'   published season. (Min: 2016)
#' @inheritParams load_nba_shot_value
#' @family Model Dataset loader functions
#' @description Loads the `nba_playtype` release: one row per team per
#'   season, with opponent-adjusted points per possession by Synergy play
#'   type and the offense's play-type frequencies. [load_nba_stats_synergy()]
#'   reads the raw Synergy splits. Matches the sportsdataverse-py
#'   `load_nba_playtype()` loader.
#' @eval .returns_rd("load_nba_playtype", unit = "team per season", db = TRUE)
#' @source The `nba_playtype` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_playtype>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_playtype(seasons = 2026))
#' }
load_nba_playtype <- function(seasons = most_recent_nba_season(),
                              ...,
                              dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_playtype", "nba_playtype", "nba_playtype", 2016,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}

#' **Load NBA play-context (transition / halfcourt) splits**
#' @name load_nba_play_context
NULL
#' @title
#' **Load NBA play-context (transition / halfcourt) scoring splits from the data repo**
#' @rdname load_nba_play_context
#' @author Saiem Gilani
#' @inheritParams load_nba_shot_value
#' @family Model Dataset loader functions
#' @description Load the four tables of the `nba_play_context` release, each
#'   one parquet per season:
#'
#'   * `load_nba_play_context_team()`: one row per offense per season, with
#'     transition and halfcourt scoring splits.
#'   * `load_nba_play_context_lineup()`: one row per five-player offensive
#'     lineup per season, with the same splits.
#'   * `load_nba_play_context_player()`: one row per player per offense per
#'     season, with the offense's splits with the player on and off the floor.
#'   * `load_nba_play_context_shots()`: one row per shot with its play context
#'     (transition or halfcourt, putback, second chance, assisted).
#'
#'   Regular season only. Before 2017-18 the play-by-play feed writes 0-0 on
#'   non-scoring rows; the garbage-time margin rule reads that as a blank and
#'   keeps the running score. They match the sportsdataverse-py loaders of
#'   the same names.
#' @source The `nba_play_context` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_play_context>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @eval .returns_rd("load_nba_play_context_team", unit = "offense per season (`load_nba_play_context_team()`)", db = TRUE)
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_play_context_team(seasons = 2026))
#'   try(load_nba_play_context_shots(seasons = 2026))
#' }
load_nba_play_context_team <- function(seasons = most_recent_nba_season(),
                                       ...,
                                       dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_play_context_team", "nba_play_context",
                          "nba_play_context_team", 1997,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}

#' @rdname load_nba_play_context
#' @eval .returns_rd("load_nba_play_context_lineup", unit = "offensive lineup per season (`load_nba_play_context_lineup()`)", db = TRUE)
#' @export
load_nba_play_context_lineup <- function(seasons = most_recent_nba_season(),
                                         ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_play_context_lineup", "nba_play_context",
                          "nba_play_context_lineup", 1997,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}

#' @rdname load_nba_play_context
#' @eval .returns_rd("load_nba_play_context_player", unit = "player per offense per season (`load_nba_play_context_player()`)", db = TRUE)
#' @export
load_nba_play_context_player <- function(seasons = most_recent_nba_season(),
                                         ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_play_context_player", "nba_play_context",
                          "nba_play_context_player", 1997,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}

#' @rdname load_nba_play_context
#' @eval .returns_rd("load_nba_play_context_shots", unit = "shot (`load_nba_play_context_shots()`)", db = TRUE)
#' @export
load_nba_play_context_shots <- function(seasons = most_recent_nba_season(),
                                        ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_nba_model_release("load_nba_play_context_shots", "nba_play_context",
                          "nba_play_context_shots", 1997,
                          seasons, missing(seasons), dbConnection, tablename, ...)
}


#' **Load NCAA men's college basketball player-value ratings (box BPM) from the data repo**
#' @name load_mbb_player_value
NULL
#' @title
#' **Load NCAA men's college basketball player-value ratings (box BPM) from the data repo**
#' @rdname load_mbb_player_value
#' @author Saiem Gilani
#' @description Loads season-level NCAA men's college basketball
#'   player-value ratings -- one row per player-team-season, with a
#'   box-score-derived offensive/defensive/net box plus-minus (BPM). Coverage
#'   starts at 2006 (the earliest season with published box-score inputs of
#'   sufficient quality for the model); this tag is parquet-only, with no
#'   csv/rds sibling assets. Produced by the sportsdataverse-py NCAA MBB model program;
#'   published to the `mbb_player_value` release tag.
#' @param seasons A vector of 4-digit season-ending years for NCAA men's
#'   college basketball. Published coverage runs 2006 through the most recent
#'   season, with no gaps. Pass `seasons = TRUE` for every published season.
#'   (Min: 2006)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_player_value", unit = "player-team-season")
#' @source The `mbb_player_value` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_player_value>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_mbb_player_value(seasons = most_recent_mbb_season()))
#' }
load_mbb_player_value <- function(seasons = most_recent_mbb_season(),
                            ...,
                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))
  dots <- rlang::dots_list(...)

  loader <- parquet_from_url
  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  if (isTRUE(seasons)) seasons <- 2006:most_recent_mbb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2006),
            all(seasons <= most_recent_mbb_season()))

  urls <- paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    "mbb_player_value/mbb_player_value_", seasons, ".parquet"
  )

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  out <- lapply(urls, progressively(loader, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (in_db) {
    if (nrow(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("hoopR_data","tbl_df","tbl","data.frame")
  }
  out
}


#' @title
#' **Load NCAA men's college basketball adjusted efficiency team ratings from the data repo**
#' @rdname load_mbb_player_value
#' @author Saiem Gilani
#' @description Loads season-level NCAA men's college basketball team
#'   ratings -- one row per team-season, with adjusted
#'   (opponent-strength-normalized) offensive/defensive efficiency, adjusted
#'   tempo, raw efficiency, and a national rank. A KenPom-style
#'   adjusted-efficiency-margin rating. This tag is parquet-only, with no
#'   csv/rds sibling assets. Produced by the sportsdataverse-py NCAA MBB model program;
#'   published to the `mbb_ratings` release tag.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_ratings", unit = "team-season")
#' @source The `mbb_ratings` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_ratings>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_mbb_ratings(seasons = most_recent_mbb_season()))
#' }
load_mbb_ratings <- function(seasons = most_recent_mbb_season(),
                            ...,
                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))
  dots <- rlang::dots_list(...)

  loader <- parquet_from_url
  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  if (isTRUE(seasons)) seasons <- 2006:most_recent_mbb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2006),
            all(seasons <= most_recent_mbb_season()))

  urls <- paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    "mbb_ratings/mbb_ratings_", seasons, ".parquet"
  )

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  out <- lapply(urls, progressively(loader, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (in_db) {
    if (nrow(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("hoopR_data","tbl_df","tbl","data.frame")
  }
  out
}


#' **Load men's college basketball game-by-game opponent adjustments**
#' @name load_mbb_team_adjustment_ledger
NULL
#' @title
#' **Load men's college basketball game-by-game opponent adjustments from the data repo**
#' @rdname load_mbb_team_adjustment_ledger
#' @description Loads the `mbb_team_adjustment_ledger` release: how each game adds
#'   up to a team's season rating in [load_mbb_ratings()]. One row per team per
#'   game, with the game's efficiency, the opponent's season rating, the home
#'   edge and the game's own opponent-adjusted offense, defense and margin
#'   (`game_adj_em`). A team's `adj_em` is the mean of its `game_adj_em`.
#'
#'   Two columns answer different questions. `contribution_em` is the game's
#'   share of `adj_em` (a team's shares add up to it). `loo_influence` is how
#'   far the game moved `adj_em`: the rating minus what it would be without
#'   that game.
#'
#'   The season ratings here (`adj_o`, `adj_d`, `adj_em`) leave out the
#'   preseason prior, like the same columns of [load_mbb_ratings()]. The two
#'   agree to about 0.001, except in 2021, when few games linked some
#'   conferences to the rest and they differ by up to 0.03. In the current season
#'   they can also differ when one file was rebuilt after the other. A team with
#'   no schedule link to the other teams is left out of its season. Ids are
#'   integer: `game_id` and `team_id` join [load_mbb_team_box()].
#'   `load_mbb_ratings()` has `team_id` as character.
#'
#'   The files are Parquet, so this function needs the `arrow` package.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2005 (2004-05).
#'   Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_team_adjustment_ledger", unit = "team per game", db = TRUE)
#' @source The `mbb_team_adjustment_ledger` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_team_adjustment_ledger>, published by <https://github.com/sportsdataverse/hoopR-mbb-data>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_mbb_team_adjustment_ledger(seasons = most_recent_mbb_season()))
#' }
load_mbb_team_adjustment_ledger <- function(seasons = most_recent_mbb_season(), ...,
                                            dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_team_adjustment_ledger", "mbb_team_adjustment_ledger",
    list(list(stem = "mbb_team_adjustment_ledger", stamps = list())), seasons,
    first = 2005, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, id_cols = c("game_id", "team_id", "opp_team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load NBA team power index**
#' @name load_nba_team_power_index
NULL
#' @title
#' **Load ESPN's NBA team power index (BPI) from the data repo**
#' @rdname load_nba_team_power_index
#' @description Loads the `espn_nba_team_power_index` release: ESPN's
#'   Basketball Power Index (BPI), one row per team and read date, with the
#'   rating and its offensive and defensive parts, the projected record,
#'   playoff, conference and title chances, and draft-slot projections.
#'   `team_id` is the ESPN team id, the one [load_nba_schedule()] and
#'   [load_nba_team_box()] use.
#'
#'   Seasons through 2026 were read once. From 2027 the file gains a row per
#'   team each day (`as_of_date`), so keep the latest `as_of_date` for one row
#'   per team. `last_updated` is when ESPN computed the table. ESPN computed
#'   2017 to 2020 together in October 2020, and those ratings follow
#'   regular-season results much more closely than later ones do, so don't read
#'   the two groups as one series.
#'
#'   The files are Parquet, so this function needs the `arrow` package.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2017 (2016-17) and has no 2021, which ESPN
#'   lists for three teams only. Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_team_power_index", unit = "team per read date", db = TRUE)
#' @source The `espn_nba_team_power_index` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_team_power_index>, published by <https://github.com/sportsdataverse/cfbfastR-cfb-data>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_nba_team_power_index(seasons = most_recent_nba_season()))
#' }
load_nba_team_power_index <- function(seasons = most_recent_nba_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_team_power_index", "espn_nba_team_power_index",
    list(list(stem = "team_power_index", stamps = list())), seasons,
    first = 2017, last = most_recent_nba_season(), gaps = 2021,
    default = missing(seasons), offset = 0L, id_cols = "team_id",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
