# -----------------------------------------------------------------------------
# The college tables sportsdataverse-data builds itself (its
# data-raw/college_tables/): opponent-adjusted rates by season, and the head and
# assistant coaches of every team. The coach tables are CC BY-SA 4.0, because
# part of them comes from Wikipedia. sportsdataverse-py's loaders have the same
# names, columns and season convention.
# -----------------------------------------------------------------------------

# Read `{tag}/{tag}.rds`, a tag with one file for every season.
.load_release_table <- function(fn, tag, id_cols, dbConnection = NULL, tablename = NULL, ...) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  in_db <- !is.null(dbConnection) && !is.null(tablename)

  out <- rds_from_url(paste0(.sdv_release_base, tag, "/", tag, ".rds"))
  out <- if (nrow(out)) .ids_as_integer(.na_cols_as_documented(out, fn), id_cols) else .empty_as_documented(fn)
  if (in_db) {
    if (nrow(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    return(NULL)
  }
  class(out) <- c("hoopR_data", "tbl_df", "tbl", "data.frame")
  out
}


#' **Load opponent-adjusted men's college basketball shooting and rebounding rates**
#' @name load_mbb_adjusted_breakdowns
NULL
#' @title
#' **Load opponent-adjusted men's college basketball shooting and rebounding rates from the data repo**
#' @rdname load_mbb_adjusted_breakdowns
#' @description Loads the `mbb_adjusted_breakdowns` release: four rates of every
#'   men's Division I team, adjusted for the opponents it played. They are
#'   effective field-goal percentage (`efg_off`) and effective field-goal
#'   percentage allowed (`efg_def`), offensive rebound percentage allowed
#'   (`orb_def`), and the share of opponents' shots that were threes
#'   (`three_share_def`). One row per team per season.
#'
#'   Each rate has five columns: `_raw` (before any adjustment), `_adj`
#'   (adjusted), `_shrunk` (adjusted, then pulled toward the average team
#'   according to the number of games), `_n` (games) and `_rank`. Compare teams
#'   on `_shrunk`, which `_rank` ranks.
#'
#'   The rates describe a finished season. They are not a forecast. A team needs
#'   ten rated games, and the season in progress has no file.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2005 (2004-05). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_adjusted_breakdowns", unit = "team-season", db = TRUE)
#' @source The `mbb_adjusted_breakdowns` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_adjusted_breakdowns>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @seealso [load_mbb_ratings()] for each team's overall offense and defense.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_mbb_adjusted_breakdowns(seasons = 2026))
#' }
load_mbb_adjusted_breakdowns <- function(seasons = most_recent_mbb_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_adjusted_breakdowns", "mbb_adjusted_breakdowns",
    list(list(stem = "mbb_adjusted_breakdowns", stamps = list())), seasons,
    first = 2005, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds", id_cols = "team_id",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load men's college basketball head coaches**
#' @name load_mbb_head_coaches
NULL
#' @title
#' **Load men's college basketball head coaches from the data repo**
#' @rdname load_mbb_head_coaches
#' @description Loads the `mbb_head_coaches` release: the head coach or coaches
#'   of every men's Division I team, 2010 (2009-10) to 2026, with the games each
#'   one coached. One row per coach and spell, so a team that changed coaches
#'   during the season has a row for each. The release is one file with every
#'   season; filter on `season`, the year the season ends (2026 = 2025-26).
#'
#'   `basis` says how the games were assigned. For the few team seasons that two
#'   people shared or no source divides (`co_head`, `unresolved`), a row is the
#'   coach's official season record: it has no dates, and the rows can add up to
#'   more games than the team played.
#'
#' @section License and credit:
#'   The table is shared under
#'   [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), not under
#'   hoopR's own license. Some change dates, interims and names come from
#'   [Wikipedia](https://en.wikipedia.org/wiki/Main_Page), whose text has that license. Credit
#'   Wikipedia and SportsDataverse, and share anything built from the table under
#'   the same license.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_head_coaches", unit = "coach, team and spell", db = TRUE)
#' @source The `mbb_head_coaches` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_head_coaches>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @export
#' @family MBB coach loader functions
#' @examples
#' \donttest{
#'   try(load_mbb_head_coaches())
#' }
load_mbb_head_coaches <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_release_table("load_mbb_head_coaches", "mbb_head_coaches",
                      id_cols = c("team_id", "first_game_id", "last_game_id"),
                      dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load men's college basketball assistant coaches**
#' @name load_mbb_assistant_coaches
NULL
#' @title
#' **Load men's college basketball assistant coaches from the data repo**
#' @rdname load_mbb_assistant_coaches
#' @description Loads the `mbb_assistant_coaches` release: the assistant coaches
#'   of men's Division I teams, 2013 (2012-13) to 2026, as Wikipedia's articles
#'   on each team's season list them. One row per coach, team and season. The
#'   release is one file with every season; filter on `season`, the year the
#'   season ends (2026 = 2025-26).
#'
#'   Names are as the article prints them and there is no person id, so one coach
#'   can appear under two spellings. A coach who left during the season may or
#'   may not be listed, and a team without an article has no rows. `source_url`
#'   links to the exact revision each row was read from.
#'
#' @section License and credit:
#'   The table comes from [Wikipedia](https://en.wikipedia.org/wiki/Main_Page) and is shared
#'   under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), not
#'   under hoopR's own license. Credit Wikipedia and SportsDataverse, and share
#'   anything built from the table under the same license.
#' @inheritParams load_mbb_head_coaches
#' @eval .returns_rd("load_mbb_assistant_coaches", unit = "coach, team and season", db = TRUE)
#' @source The `mbb_assistant_coaches` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_assistant_coaches>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @export
#' @family MBB coach loader functions
#' @examples
#' \donttest{
#'   try(load_mbb_assistant_coaches())
#' }
load_mbb_assistant_coaches <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_release_table("load_mbb_assistant_coaches", "mbb_assistant_coaches", id_cols = "team_id",
                      dbConnection = dbConnection, tablename = tablename, ...)
}
