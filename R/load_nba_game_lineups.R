# -----------------------------------------------------------------------------
# Who was on the floor, from the NBA's play-by-play: each player's game with and without
# them, their stints, and every unit of one to five teammates.
# Names, arguments and season floors mirror sportsdataverse-py's loaders.
# -----------------------------------------------------------------------------

#' **Load NBA on-off results by game**
#' @name load_nba_game_on_off
NULL
#' @title
#' **Load NBA on-off results by game from the data repo**
#' @rdname load_nba_game_on_off
#' @description Loads the `nba_game_on_off` release: one row per player and game, with
#'   the team's points, possessions and ratings while the player was on the floor, while
#'   they were off it, and the difference. Every rating has its sample size in a `_n`
#'   column. One game is a small sample: to rate a season, add up the points and
#'   possessions and divide once.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 1997 (1996-97). Pass `seasons = TRUE` for every
#'   published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_game_on_off", unit = "player per game", db = TRUE)
#' @source The `nba_game_on_off` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_game_on_off>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_game_on_off(seasons = most_recent_nba_season()))
#' }
load_nba_game_on_off <- function(seasons = most_recent_nba_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_game_on_off", "nba_game_on_off",
    list(list(stem = "nba_game_on_off", stamps = list())), seasons,
    first = 1997, last = most_recent_nba_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load NBA player stints by game**
#' @name load_nba_game_stints
NULL
#' @title
#' **Load NBA player stints by game from the data repo**
#' @rdname load_nba_game_stints
#' @description Loads the `nba_game_stints` release: one row per stint, a stretch of one
#'   period with the player on the floor. It has the clock at both ends, the points and
#'   possessions of each side, and the player's own box score in the stint. A player who
#'   stays on through a period break starts a new stint. The league's own substitution
#'   times, without possessions, are in [load_nba_stats_game_rotations()].
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 1997 (1996-97). Pass `seasons = TRUE` for every
#'   published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_game_stints", unit = "stint of a player", db = TRUE)
#' @source The `nba_game_stints` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_game_stints>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_game_stints(seasons = most_recent_nba_season()))
#' }
load_nba_game_stints <- function(seasons = most_recent_nba_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_game_stints", "nba_game_stints",
    list(list(stem = "nba_game_stints", stamps = list())), seasons,
    first = 1997, last = most_recent_nba_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load NBA units of one to five teammates by game**
#' @name load_nba_game_units
NULL
#' @title
#' **Load NBA units of one to five teammates by game from the data repo**
#' @rdname load_nba_game_units
#' @description Loads the `nba_game_units` release: one row per game, team and unit of
#'   one to five players (`n_players`), with the unit's minutes, possessions, points for
#'   and against, ratings, four factors and shot mix. The same minutes are counted again
#'   at every unit size, so filter on `n_players` before adding rows up; `n_players == 5`
#'   is the full lineup.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 1997 (1996-97). Pass `seasons = TRUE` for every
#'   published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_game_units", unit = "unit per game", db = TRUE)
#' @source The `nba_game_units` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_game_units>, published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.
#' @export
#' @family hoopR Loader Functions
#' @examplesIf interactive()
#' \donttest{
#'   # Interactive only: a 37 MB file of about 600,000 rows per season.
#'   try(load_nba_game_units(seasons = most_recent_nba_season()))
#' }
load_nba_game_units <- function(seasons = most_recent_nba_season(), ...,
                                dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_game_units", "nba_game_units",
    list(list(stem = "nba_game_units", stamps = list())), seasons,
    first = 1997, last = most_recent_nba_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
