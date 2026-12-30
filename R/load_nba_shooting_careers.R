# -----------------------------------------------------------------------------
# Loaders for three releases published by hoopR-nba-stats-data on 2026-12-25:
# `nba_stats_shooting` (nine tables, one parquet file per table and season),
# `nba_best_stretches` and `nba_college_to_pro` (one season-less file per
# table). Names and arguments mirror sportsdataverse-py's loaders.
# -----------------------------------------------------------------------------

# The tables on `nba_stats_shooting` and the START year of each one's first
# season (sdv-py's NBA_STATS_SHOOTING_TABLES).
.nba_stats_shooting_tables <- c(
  player_shot_locations = 1996, team_shot_locations = 1996,
  player_opp_shot_locations = 1996, team_opp_shot_locations = 1996,
  player_shots = 2013, team_shots = 2013, opp_shots = 2013,
  player_shot_defense = 2013, team_shot_defense = 2013
)

#' **Load hoopR NBA Stats shooting and shot defense**
#' @name load_nba_stats_shooting
NULL
#' @title
#' **Load NBA Stats API shooting by zone, tracked shots or shot defense from the data repo**
#' @rdname load_nba_stats_shooting
#' @description Loads one table of the `nba_stats_shooting` release:
#'
#'   * `player_shot_locations`, `team_shot_locations`: makes, attempts and
#'     percentage in each zone of the floor.
#'   * `player_opp_shot_locations`, `team_opp_shot_locations`: the same for the
#'     opponents, for a player while on the floor.
#'   * `player_shots`, `team_shots`, `opp_shots`: two-pointers, three-pointers
#'     and effective percentage from tracked shots; `opp_shots` is what each
#'     team's opponents shot.
#'   * `player_shot_defense`, `team_shot_defense`: shots taken with the player
#'     or team as the closest defender, against the same shooters' usual
#'     percentage.
#'
#'   Every file stacks regular season and playoffs, per-game averages and
#'   totals and, for shot defense, six kinds of shot that overlap. Filter on
#'   `season_type`, `per_mode` and `defense_category` before summing. In
#'   `player_shot_defense` a player whose listed position changed during the
#'   season has a row per position.
#' @param seasons A vector of 4-digit years -- the season's **START** year
#'   (e.g. `2024` for the 2024-25 season). The four shot location tables start
#'   at 1996 (1996-97), the others at 2013 (2013-14). Pass `seasons = TRUE` for
#'   every published season.
#' @param table Name of the table to load, one of those above.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_stats_shooting", unit = "player or team per season type per per mode (and per defense category in the shot defense tables)", db = TRUE)
#' @return Each table has its own columns, a part of those listed. `season` is
#'   the END year (`2025` for 2024-25).
#' @source The `nba_stats_shooting` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_shooting>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso [load_nba_stats_shots()] for every shot with its location, and the
#'   Python twin `sportsdataverse.nba.load_nba_stats_shooting()`.
#' @export
#' @family NBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_nba_stats_shooting(seasons = 2024, table = "team_shot_locations"))
#' }
load_nba_stats_shooting <- function(seasons = most_recent_nba_stats_season(),
                                    table = NULL,
                                    ...,
                                    dbConnection = NULL, tablename = NULL) {
  valid <- names(.nba_stats_shooting_tables)
  if (length(table) != 1 || !table %in% valid) {
    cli::cli_abort(c(
      "x" = "{.arg table} must be exactly one of the published tables.",
      "i" = "Valid choices: {.val {valid}}."
    ))
  }
  .load_release_assets("load_nba_stats_shooting", "nba_stats_shooting",
                       list(list(stem = table, stamps = list())), seasons,
                       first = .nba_stats_shooting_tables[[table]],
                       last = most_recent_nba_stats_season(),
                       default = missing(seasons),
                       dbConnection = dbConnection, tablename = tablename, ...)
}

# Read one season-less release file for the loader `fn`, or append it to `tablename`.
.load_whole_release_table <- function(fn, path, dbConnection, tablename, ...) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  out <- .na_cols_as_documented(rds_from_url(paste0(.sdv_release_base, path)), fn)
  if (!is.null(dbConnection) && !is.null(tablename)) {
    if (nrow(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    return(NULL)
  }
  class(out) <- c("hoopR_data", "tbl_df", "tbl", "data.frame")
  out
}

#' **Load NBA players' best stretches of one to five seasons**
#' @name load_nba_best_stretches
NULL
#' @title
#' **Load every NBA player's rating over each run of one to five seasons**
#' @rdname load_nba_best_stretches
#' @author Saiem Gilani
#' @description Loads one row per player and window of one to five straight
#'   regular seasons from 1996-97. Each window is one regularized plus-minus
#'   fit over all of its possessions, in points per 100 possessions, with a
#'   standard error. A player needs at least 2,000 offensive possessions a
#'   season on average and 1,000 in every season of the window.
#'
#'   Compare ratings only within one `n_seasons`: a longer window is pulled
#'   toward zero less. The typical `rating_se` is about 2.3 for one season and
#'   1.4 for five, so the top places are close to ties.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_best_stretches", unit = "player and window", db = TRUE)
#' @source The `nba_best_stretches` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_best_stretches>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso [load_nba_player_impact()] for one season at a time, and the Python
#'   twin `sportsdataverse.nba.load_nba_best_stretches()`.
#' @export
#' @family NBA career loader functions
#' @examples
#' \donttest{
#'   try(load_nba_best_stretches())
#' }
load_nba_best_stretches <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_whole_release_table("load_nba_best_stretches", "nba_best_stretches/nba_best_stretches.rds",
                            dbConnection, tablename, ...)
}

#' **Load men's college seasons linked to the NBA**
#' @name load_nba_players_from_college
NULL
#' @title
#' **Load NBA players and men's college seasons linked to each other**
#' @rdname load_nba_players_from_college
#' @author Saiem Gilani
#' @description `load_nba_players_from_college()` loads one row per NBA person:
#'   every draft pick from 2003 on plus every undrafted player first seen in
#'   the NBA from 2003-04 on, with the ESPN college id where one was found and
#'   NBA regular-season totals. `load_nba_college_seasons()` loads one row per
#'   men's college player and season on ESPN from 2002-03 on, with the later
#'   draft slot and NBA totals where the player is linked.
#'
#'   ESPN hardly covers college basketball in 2002-03 and 2003-04, so those
#'   drafts are mostly unlinked. A college player who was never linked has
#'   missing NBA columns, which is not proof of never having played in the NBA.
#'   Don't train a model on career totals where `first4_complete` is `FALSE`.
#'   The ids are character: use `as.integer(nba_id)` to join `player_id` in the
#'   `load_nba_stats_*()` loaders.
#' @inheritParams load_nba_best_stretches
#' @eval .returns_rd("load_nba_players_from_college", unit = "NBA person (`load_nba_players_from_college()`)", db = TRUE)
#' @source The `nba_college_to_pro` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_college_to_pro>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso [load_mbb_player_value()] for the college box plus-minus,
#'   [load_nba_player_impact()] for the NBA ratings, and the Python twins
#'   `sportsdataverse.nba.load_nba_players_from_college()` /
#'   `load_nba_college_seasons()`.
#' @export
#' @family NBA career loader functions
#' @examples
#' \donttest{
#'   try(load_nba_players_from_college())
#' }
load_nba_players_from_college <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_whole_release_table("load_nba_players_from_college", "nba_college_to_pro/nba_players_from_college.rds",
                            dbConnection, tablename, ...)
}

#' @rdname load_nba_players_from_college
#' @eval .returns_rd("load_nba_college_seasons", unit = "college player and season (`load_nba_college_seasons()`)", db = TRUE)
#' @export
#' @examples
#' \donttest{
#'   try(load_nba_college_seasons())
#' }
load_nba_college_seasons <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_whole_release_table("load_nba_college_seasons", "nba_college_to_pro/mens_college_seasons_to_nba.rds",
                            dbConnection, tablename, ...)
}
