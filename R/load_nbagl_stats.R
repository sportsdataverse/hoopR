# -----------------------------------------------------------------------------
# NBA G League tables from NBA Stats: schedule, play-by-play, possessions and the
# players on the floor. Names and season floors mirror sportsdataverse-py's loaders
# (`load_nbagl_stats_schedule()` is its `load_nbagl_stats_schedules()`, as the NBA's).
# `seasons` is the season's START year, as in every `load_nba_stats_*()` loader.
# -----------------------------------------------------------------------------

#' **Load NBA G League schedules**
#' @name load_nbagl_stats_schedule
NULL
#' @title
#' **Load NBA G League schedules from the data repo**
#' @rdname load_nbagl_stats_schedule
#' @description Loads the `nbagl_stats_schedules` release: one row per NBA G League
#'   regular-season, cup or playoff game with both teams' scores. The running season
#'   also lists the games still to be played. Preseason and all-star games are left
#'   out, and so are the finished games whose ids name no kind of game the league
#'   documents (13 in 2021-22, one each in 2025-26 and 2026-27).
#' @param seasons A vector of 4-digit years -- the season's **START** year
#'   (e.g. `2024` for the 2024-25 season; the `season` column holds the END year,
#'   2025). Published coverage starts at 2009 (2009-10); 2012-13 and 2014-15
#'   aren't published, because their players' time on the floor doesn't match the box
#'   scores often enough.
#'   Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nbagl_stats_schedule", unit = "game", db = TRUE)
#' @source The `nbagl_stats_schedules` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_schedules>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso The Python twin `sportsdataverse.nbagl.load_nbagl_stats_schedules()`.
#' @export
#' @family NBA G League loader functions
#' @examples
#' \donttest{
#'   try(load_nbagl_stats_schedule(seasons = most_recent_nba_stats_season()))
#' }
load_nbagl_stats_schedule <- function(seasons = most_recent_nba_stats_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_release_assets("load_nbagl_stats_schedule", "nbagl_stats_schedules",
                       list(list(stem = "nbagl_schedule", stamps = list())), seasons,
                       first = 2009, gaps = c(2012, 2014), last = most_recent_nba_stats_season(),
                       default = missing(seasons), ext = "rds",
                       dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load NBA G League play-by-play**
#' @name load_nbagl_stats_pbp
NULL
#' @title
#' **Load NBA G League play-by-play from the data repo**
#' @rdname load_nbagl_stats_pbp
#' @description Loads the `nbagl_stats_pbp` release: one row per event of every
#'   finished NBA G League game, in order, with the ten players on the floor. Nearly
#'   every overtime since 2022-23, and the fourth quarter of 31 cup games in 2022-23,
#'   has no clock at the league itself: `seconds_remaining` is `NA` there.
#' @param seasons A vector of 4-digit years -- the season's **START** year
#'   (e.g. `2024` for the 2024-25 season; the `season` column holds the END year,
#'   2025). Published coverage starts at 2009 (2009-10); 2012-13 and 2014-15
#'   aren't published, because their players' time on the floor doesn't match the box
#'   scores often enough.
#'   Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nbagl_stats_pbp", unit = "play", db = TRUE)
#' @source The `nbagl_stats_pbp` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_pbp>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso The Python twin `sportsdataverse.nbagl.load_nbagl_stats_pbp()`.
#' @export
#' @family NBA G League loader functions
#' @examplesIf interactive()
#' \donttest{
#'   # Interactive only: a large file per season.
#'   try(load_nbagl_stats_pbp(seasons = most_recent_nba_stats_season()))
#' }
load_nbagl_stats_pbp <- function(seasons = most_recent_nba_stats_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_release_assets("load_nbagl_stats_pbp", "nbagl_stats_pbp",
                       list(list(stem = "nbagl_play_by_play", stamps = list())), seasons,
                       first = 2009, gaps = c(2012, 2014), last = most_recent_nba_stats_season(),
                       default = missing(seasons), ext = "rds",
                       dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load NBA G League possessions**
#' @name load_nbagl_stats_possessions
NULL
#' @title
#' **Load NBA G League possessions from the data repo**
#' @rdname load_nbagl_stats_possessions
#' @description Loads the `nbagl_stats_possessions` release: one row per possession of
#'   every finished NBA G League game, with the ten players on the floor, the shots,
#'   rebounds and turnovers in it, and how it started. Since 2019-20 most trips to the
#'   line are one free throw worth one, two or three points: `fta` and `ftm` count that
#'   shot once, so take the points from `points`.
#' @param seasons A vector of 4-digit years -- the season's **START** year
#'   (e.g. `2024` for the 2024-25 season; the `season` column holds the END year,
#'   2025). Published coverage starts at 2009 (2009-10); 2012-13 and 2014-15
#'   aren't published, because their players' time on the floor doesn't match the box
#'   scores often enough.
#'   Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nbagl_stats_possessions", unit = "possession", db = TRUE)
#' @source The `nbagl_stats_possessions` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_possessions>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso The Python twin `sportsdataverse.nbagl.load_nbagl_stats_possessions()`.
#' @export
#' @family NBA G League loader functions
#' @examples
#' \donttest{
#'   try(load_nbagl_stats_possessions(seasons = most_recent_nba_stats_season()))
#' }
load_nbagl_stats_possessions <- function(seasons = most_recent_nba_stats_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_release_assets("load_nbagl_stats_possessions", "nbagl_stats_possessions",
                       list(list(stem = "nbagl_possessions", stamps = list())), seasons,
                       first = 2009, gaps = c(2012, 2014), last = most_recent_nba_stats_season(),
                       default = missing(seasons), ext = "rds",
                       dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load NBA G League lineups by play**
#' @name load_nbagl_stats_lineups
NULL
#' @title
#' **Load NBA G League lineups by play from the data repo**
#' @rdname load_nbagl_stats_lineups
#' @description Loads the `nbagl_stats_lineups` release: the ten players on the
#'   floor for each row of [load_nbagl_stats_pbp()], by home and away team. Join the two
#'   on `game_id` and `order_index`.
#' @param seasons A vector of 4-digit years -- the season's **START** year
#'   (e.g. `2024` for the 2024-25 season; the `season` column holds the END year,
#'   2025). Published coverage starts at 2009 (2009-10); 2012-13 and 2014-15
#'   aren't published, because their players' time on the floor doesn't match the box
#'   scores often enough.
#'   Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nbagl_stats_lineups", unit = "play", db = TRUE)
#' @source The `nbagl_stats_lineups` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nbagl_stats_lineups>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @seealso The Python twin `sportsdataverse.nbagl.load_nbagl_stats_lineups()`.
#' @export
#' @family NBA G League loader functions
#' @examples
#' \donttest{
#'   try(load_nbagl_stats_lineups(seasons = most_recent_nba_stats_season()))
#' }
load_nbagl_stats_lineups <- function(seasons = most_recent_nba_stats_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_release_assets("load_nbagl_stats_lineups", "nbagl_stats_lineups",
                       list(list(stem = "nbagl_lineups", stamps = list())), seasons,
                       first = 2009, gaps = c(2012, 2014), last = most_recent_nba_stats_season(),
                       default = missing(seasons), ext = "rds",
                       dbConnection = dbConnection, tablename = tablename, ...)
}
