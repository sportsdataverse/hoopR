# The stats.ncaa.org box score tabs: line score, team stats and officials, one
# release tag each, published by ncaa-mbb-hoops-data from the 2026-27 season on.

#' **Load NCAA men's college basketball line scores, team stats and officials**
#' @name load_ncaa_mbb_linescore
NULL
#' @title
#' **Load NCAA men's college basketball line scores, team stats and officials from the data repo**
#' @rdname load_ncaa_mbb_linescore
#' @description `load_ncaa_mbb_linescore()` loads the `ncaa_mbb_linescore`
#'   release: the points each team scored in each period, from the
#'   stats.ncaa.org box score of each men's college basketball game. `final`,
#'   `game_date`, `venue` and `attendance` repeat on every row of a game, so
#'   take one row per game and team before adding up `final`, and one per game before
#'   adding up `attendance`. Seasons start at 2027 (2026-27), the first one
#'   published, and hold only the games whose page has been captured.
#' @param seasons A vector of 4-digit years, the season's **END** year (2027 = 2026-27).
#'   Published coverage starts at 2027. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_ncaa_mbb_linescore", unit = "game, team and period", db = TRUE)
#' @source The `ncaa_mbb_linescore` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_linescore>, published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.
#' @export
#' @family NCAA MBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_mbb_linescore(seasons = most_recent_mbb_season()))
#' }
load_ncaa_mbb_linescore <- function(seasons = most_recent_mbb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_ncaa_mbb_linescore", "ncaa_mbb_linescore",
    list(list(stem = "ncaa_mbb_linescore", stamps = list())), seasons,
    first = 2027, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    id_cols = c("team_espn_team_id", "espn_game_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' @title
#' **Load NCAA men's college basketball line scores, team stats and officials from the data repo**
#' @rdname load_ncaa_mbb_linescore
#' @description `load_ncaa_mbb_team_stats()` loads the `ncaa_mbb_team_stats`
#'   release: both teams' statistics for the whole game and by period, from the
#'   stats.ncaa.org team stats page of each men's college basketball game.
#'   Values are text, as printed. The period `total` is the whole game, so
#'   filter `period` before adding up. Games parsed before December 26, 2026
#'   carry the overtime label (`1stOT`) in `stat` and `total` in `period`: drop
#'   rows whose `stat` ends in `OT` until the file is rebuilt. Seasons start at
#'   2027 (2026-27), the first one published, and hold only the games whose
#'   page has been captured.
#' @eval .returns_rd("load_ncaa_mbb_team_stats", unit = "game, statistic and period", db = TRUE)
#' @source The `ncaa_mbb_team_stats` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_team_stats>, published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.
#' @export
#' @family NCAA MBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_mbb_team_stats(seasons = most_recent_mbb_season()))
#' }
load_ncaa_mbb_team_stats <- function(seasons = most_recent_mbb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_ncaa_mbb_team_stats", "ncaa_mbb_team_stats",
    list(list(stem = "ncaa_mbb_team_stats", stamps = list())), seasons,
    first = 2027, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    id_cols = c("away_team_espn_team_id", "home_team_espn_team_id", "espn_game_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' @title
#' **Load NCAA men's college basketball line scores, team stats and officials from the data repo**
#' @rdname load_ncaa_mbb_linescore
#' @description `load_ncaa_mbb_officials()` loads the `ncaa_mbb_officials`
#'   release: the officials who worked each men's college basketball game, from
#'   its stats.ncaa.org officials page. [load_mbb_officials()] reads ESPN's
#'   list, which goes back further and has ESPN's own official ids. Seasons
#'   start at 2027 (2026-27), the first one published, and hold only the games
#'   whose page has been captured.
#' @eval .returns_rd("load_ncaa_mbb_officials", unit = "game and official", db = TRUE)
#' @source The `ncaa_mbb_officials` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_officials>, published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.
#' @export
#' @family NCAA MBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_mbb_officials(seasons = most_recent_mbb_season()))
#' }
load_ncaa_mbb_officials <- function(seasons = most_recent_mbb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_ncaa_mbb_officials", "ncaa_mbb_officials",
    list(list(stem = "ncaa_mbb_officials", stamps = list())), seasons,
    first = 2027, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    id_cols = c("espn_game_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
