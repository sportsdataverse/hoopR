# -----------------------------------------------------------------------------
# Basketball tables sportsdataverse-data builds from the published play-by-play,
# box scores, officials and shots with sportsdataverse-py: officials by season,
# team and player splits by game, and shots with the players on the court.
# Names, arguments and season floors mirror sportsdataverse-py's loaders.
# -----------------------------------------------------------------------------

#' **Load the officials of the NBA by season**
#' @name load_nba_official_seasons
NULL
#' @title
#' **Load the officials of the NBA by season from the data repo**
#' @rdname load_nba_official_seasons
#' @description Loads the `espn_nba_official_seasons` release: how the regular-season NBA
#'   games each official worked were played (fouls, free throws, pace, home results). It
#'   describes the games, not the official's calls, and the officials of a game share its
#'   numbers. ESPN names the officials without an id, so `official_id` is `NA`: match
#'   seasons on `official_name`.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2000 (1999-00). Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_official_seasons", unit = "official per season")
#' @source The `espn_nba_official_seasons` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_official_seasons>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_official_seasons(seasons = most_recent_nba_season()))
#' }
load_nba_official_seasons <- function(seasons = most_recent_nba_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_official_seasons", "espn_nba_official_seasons",
    list(list(stem = "official_seasons", stamps = list())), seasons,
    first = 2000, last = most_recent_nba_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the NBA team splits by game**
#' @name load_nba_game_team_splits
NULL
#' @title
#' **Load the NBA team splits by game from the data repo**
#' @rdname load_nba_game_team_splits
#' @description Loads the `espn_nba_game_team_splits` release, built from ESPN's
#'   play-by-play: transition and half court, second chances, points off turnovers, shot
#'   zones and scoring runs of each team in each NBA game. A game ESPN has no plays for has
#'   no row.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2007 (2006-07). 2016 is left out: ESPN's plays miss too
#'   many baskets in that season. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_game_team_splits", unit = "team per game")
#' @source The `espn_nba_game_team_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_game_team_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_game_team_splits(seasons = most_recent_nba_season()))
#' }
load_nba_game_team_splits <- function(seasons = most_recent_nba_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_game_team_splits", "espn_nba_game_team_splits",
    list(list(stem = "game_team_splits", stamps = list())), seasons,
    first = 2007, last = most_recent_nba_season(), gaps = 2016, default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the NBA player splits by game**
#' @name load_nba_game_player_splits
NULL
#' @title
#' **Load the NBA player splits by game from the data repo**
#' @rdname load_nba_game_player_splits
#' @description Loads the `espn_nba_game_player_splits` release, built from ESPN's
#'   play-by-play: each player's shots by zone, how many were assisted, second-chance and
#'   transition scoring, and rates per 100 possessions in each NBA game. A game without
#'   plays or without a box score has no row.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2007 (2006-07). 2016 is left out: ESPN's plays miss too
#'   many baskets in that season. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_game_player_splits", unit = "player per game")
#' @source The `espn_nba_game_player_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_game_player_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_game_player_splits(seasons = most_recent_nba_season()))
#' }
load_nba_game_player_splits <- function(seasons = most_recent_nba_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_game_player_splits", "espn_nba_game_player_splits",
    list(list(stem = "game_player_splits", stamps = list())), seasons,
    first = 2007, last = most_recent_nba_season(), gaps = 2016, default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the NBA shots with the ten players on the court**
#' @name load_nba_shot_lineups
NULL
#' @title
#' **Load the NBA shots with the ten players on the court from the data repo**
#' @rdname load_nba_shot_lineups
#' @description Loads the `nba_shot_lineups` release: every NBA field-goal attempt of the
#'   league's shot chart with the five players of each side on the court. `matched` is
#'   `FALSE` where no possession of the shooting team holds the shot's clock, and the
#'   players are `NA` there. `game_id` and the player and team ids are the league's own, not
#'   ESPN's.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26). The
#'   `load_nba_stats_*()` loaders name the same season by its **START** year. Published
#'   coverage starts at 1997 (1996-97). Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_shot_lineups", unit = "field-goal attempt")
#' @source The `nba_shot_lineups` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_shot_lineups>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_shot_lineups(seasons = most_recent_nba_season()))
#' }
load_nba_shot_lineups <- function(seasons = most_recent_nba_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_shot_lineups", "nba_shot_lineups",
    list(list(stem = "shot_lineups", stamps = list())), seasons,
    first = 1997, last = most_recent_nba_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the officials of men's college basketball by season**
#' @name load_mbb_official_seasons
NULL
#' @title
#' **Load the officials of men's college basketball by season from the data repo**
#' @rdname load_mbb_official_seasons
#' @description Loads the `espn_mens_college_basketball_official_seasons` release: how the
#'   regular-season men's college basketball games each official worked were played (fouls,
#'   free throws, pace, home results). It describes the games, not the official's calls, and
#'   the officials of a game share its numbers. ESPN names the officials without an id, so
#'   `official_id` is `NA`: match seasons on `official_name`.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2005 (2004-05). 2009, 2010 are left out: ESPN names the
#'   officials of too few games in those seasons. Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_official_seasons", unit = "official per season")
#' @source The `espn_mens_college_basketball_official_seasons` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_official_seasons>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_mbb_official_seasons(seasons = most_recent_mbb_season()))
#' }
load_mbb_official_seasons <- function(seasons = most_recent_mbb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_official_seasons", "espn_mens_college_basketball_official_seasons",
    list(list(stem = "official_seasons", stamps = list())), seasons,
    first = 2005, last = most_recent_mbb_season(), gaps = c(2009, 2010), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load men's college basketball team splits by game**
#' @name load_mbb_game_team_splits
NULL
#' @title
#' **Load men's college basketball team splits by game from the data repo**
#' @rdname load_mbb_game_team_splits
#' @description Loads the `espn_mens_college_basketball_game_team_splits` release, built
#'   from ESPN's play-by-play: transition and half court, second chances, points off
#'   turnovers, shot zones and scoring runs of each team in each men's college basketball
#'   game. A game ESPN has no plays for has no row.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2011 (2010-11). Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_game_team_splits", unit = "team per game")
#' @source The `espn_mens_college_basketball_game_team_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_game_team_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_mbb_game_team_splits(seasons = most_recent_mbb_season()))
#' }
load_mbb_game_team_splits <- function(seasons = most_recent_mbb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_game_team_splits", "espn_mens_college_basketball_game_team_splits",
    list(list(stem = "game_team_splits", stamps = list())), seasons,
    first = 2011, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load men's college basketball player splits by game**
#' @name load_mbb_game_player_splits
NULL
#' @title
#' **Load men's college basketball player splits by game from the data repo**
#' @rdname load_mbb_game_player_splits
#' @description Loads the `espn_mens_college_basketball_game_player_splits` release, built
#'   from ESPN's play-by-play: each player's shots by zone, how many were assisted,
#'   second-chance and transition scoring, and rates per 100 possessions in each men's
#'   college basketball game. A game without plays or without a box score has no row.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2011 (2010-11). Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_game_player_splits", unit = "player per game")
#' @source The `espn_mens_college_basketball_game_player_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_game_player_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_mbb_game_player_splits(seasons = most_recent_mbb_season()))
#' }
load_mbb_game_player_splits <- function(seasons = most_recent_mbb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_game_player_splits", "espn_mens_college_basketball_game_player_splits",
    list(list(stem = "game_player_splits", stamps = list())), seasons,
    first = 2011, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
