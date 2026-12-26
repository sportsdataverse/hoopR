# -----------------------------------------------------------------------------
# Season tables hoopR-mbb-data and hoopR-nba-data build from the box scores and
# the shots: rolling shooting windows, field-goal percentage by shot distance
# and team-game percentiles. Names, arguments and season floors mirror
# sportsdataverse-py's loaders, so the R and Python calls read the same files.
#
# `seasons` is the season's END year (`2026` = 2025-26), as in every
# `load_mbb_*()` / `load_nba_*()` loader and in the asset names.
# -----------------------------------------------------------------------------

#' **Load men's college basketball shooting form over rolling shot windows**
#' @name load_mbb_rolling_windows
NULL
#' @title
#' **Load men's college basketball shooting form over rolling shot windows from the data repo**
#' @rdname load_mbb_rolling_windows
#' @description Loads the `espn_mens_college_basketball_rolling_windows` release: every
#'   Division I shooter's make rate over his last `window_n` (50 and 200)
#'   field-goal attempts (`metric = "fg_pct"`) and three-point attempts
#'   (`"fg3_pct"`), computed from [load_mbb_shots()]. Windows count attempts,
#'   not games, and cross season boundaries: `cur` is the latest window,
#'   `prev` the window before it, `season_start` the window entering the
#'   season and `career_baseline` every attempt before `cur`'s window. Keep
#'   `qualified` rows before ranking or comparing players. `entity_id` is the
#'   ESPN athlete id and `team_id` the ESPN team id, both integer: they join
#'   `athlete_id` and `team_id` in [load_mbb_player_box()].
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2006 (2005-06). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_rolling_windows", unit = "player per metric per window size")
#' @source The `espn_mens_college_basketball_rolling_windows` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_rolling_windows>, published by <https://github.com/sportsdataverse/hoopR-mbb-data>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_mbb_rolling_windows(seasons = most_recent_mbb_season()))
#' }
load_mbb_rolling_windows <- function(seasons = most_recent_mbb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_rolling_windows", "espn_mens_college_basketball_rolling_windows",
    list(list(stem = "rolling_windows", stamps = list())), seasons,
    first = 2006, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds", id_cols = c("entity_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load men's college basketball field-goal percentage by shot distance**
#' @name load_ncaa_mbb_metric_curves
NULL
#' @title
#' **Load men's college basketball field-goal percentage by shot distance from the data repo**
#' @rdname load_ncaa_mbb_metric_curves
#' @description Loads the `ncaa_mbb_metric_curves` release: field-goal percentage by
#'   shot distance for the league, every team and every player of a season,
#'   computed from [load_ncaa_mbb_shots()] (the stats.ncaa.org shot charts).
#'   One row per entity per distance bucket (`x_lo` inclusive, `x_hi`
#'   exclusive, in feet); an empty bucket has no row. A team row's
#'   `entity_id` and a player row's `team_id` are ESPN team ids. A player
#'   row's `entity_id` is the stats.ncaa.org player id, which is new every
#'   season: `ncaa_player_id` in [load_mbb_player_crosswalk()] maps it to
#'   ESPN. `down` and `epa_per_att` are always `NA` (the football columns of
#'   the cross-league contract).
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2019 (2018-19). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_ncaa_mbb_metric_curves", unit = "entity per distance bucket")
#' @source The `ncaa_mbb_metric_curves` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_metric_curves>, published by <https://github.com/sportsdataverse/hoopR-mbb-data>.
#' @export
#' @family NCAA MBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_mbb_metric_curves(seasons = most_recent_mbb_season()))
#' }
load_ncaa_mbb_metric_curves <- function(seasons = most_recent_mbb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_ncaa_mbb_metric_curves", "ncaa_mbb_metric_curves",
    list(list(stem = "metric_curves", stamps = list())), seasons,
    first = 2019, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds", id_cols = c("entity_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load blended men's college basketball player ratings**
#' @name load_ncaa_mbb_blended_rating
NULL
#' @title
#' **Load blended men's college basketball player ratings from the data repo**
#' @rdname load_ncaa_mbb_blended_rating
#' @description Loads the `ncaa_mbb_blended_rating` release: men's college
#'   basketball players rated season by season, in points per 100 possessions
#'   against an average Division I player, from the box score and on-court
#'   results together. `offense`, `defense` and `rating` are all better when
#'   higher. One row per player per season; those under 1,000 possessions have
#'   no rating (`has_rating` is `FALSE`).
#'
#'   `person_id` follows a player from season to season, though about 2 in 100
#'   returning players have a new one. `player_id` and `team_id` are the
#'   stats.ncaa.org ids, which are new every season; they are integers, as in
#'   the other `load_ncaa_mbb_*()` loaders. [load_ncaa_mbb_rapm()] is a
#'   different rating that reads on-court results only, so don't rank the two
#'   together.
#'
#'   The 2027 file is a snapshot of games through December 23, 2026 and is
#'   not updated daily.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2013 (2012-13). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_ncaa_mbb_blended_rating", unit = "player-season")
#' @source The `ncaa_mbb_blended_rating` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_blended_rating>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @export
#' @family NCAA MBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_mbb_blended_rating(seasons = most_recent_mbb_season()))
#' }
load_ncaa_mbb_blended_rating <- function(seasons = most_recent_mbb_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_ncaa_mbb_blended_rating", "ncaa_mbb_blended_rating",
    list(list(stem = "ncaa_mbb_blended_rating", stamps = list())), seasons,
    first = 2013, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds", id_cols = c("player_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load men's college basketball team-game percentiles**
#' @name load_mbb_percentiles
NULL
#' @title
#' **Load men's college basketball team-game percentiles from the data repo**
#' @rdname load_mbb_percentiles
#' @description Loads the `espn_mens_college_basketball_percentiles` release: the 1st to
#'   99th percentile of a season's Division I men's team-games. 99 rows a
#'   season, one per percentile (`pctile`), and one column per team-game
#'   rate. Each column is ranked on its own, so a row is not one team's game,
#'   and a high rung of `tov_pct` is a turnover-prone game.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2005 (2004-05). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_mbb_percentiles", unit = "percentile per season")
#' @source The `espn_mens_college_basketball_percentiles` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_percentiles>, published by <https://github.com/sportsdataverse/hoopR-mbb-data>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_mbb_percentiles(seasons = most_recent_mbb_season()))
#' }
load_mbb_percentiles <- function(seasons = most_recent_mbb_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_mbb_percentiles", "espn_mens_college_basketball_percentiles",
    list(list(stem = "percentiles", stamps = list())), seasons,
    first = 2005, last = most_recent_mbb_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the NBA team-game percentiles**
#' @name load_nba_percentiles
NULL
#' @title
#' **Load the NBA team-game percentiles from the data repo**
#' @rdname load_nba_percentiles
#' @description Loads the `espn_nba_percentiles` release: the 1st to 99th percentile of
#'   a season's NBA team-games (regular season and playoffs; the play-in, the
#'   All-Star games and the Cup final are left out). 99 rows a season, one
#'   per percentile (`pctile`), and one column per team-game rate. Each
#'   column is ranked on its own, so a row is not one team's game, and a high
#'   rung of `tov_pct` is a turnover-prone game.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 1994 (1993-94). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @eval .returns_rd("load_nba_percentiles", unit = "percentile per season")
#' @source The `espn_nba_percentiles` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_nba_percentiles>, published by <https://github.com/sportsdataverse/hoopR-nba-data>.
#' @export
#' @family hoopR Loader Functions
#' @examples
#' \donttest{
#'   try(load_nba_percentiles(seasons = most_recent_nba_season()))
#' }
load_nba_percentiles <- function(seasons = most_recent_nba_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_release_assets(
    "load_nba_percentiles", "espn_nba_percentiles",
    list(list(stem = "percentiles", stamps = list())), seasons,
    first = 1994, last = most_recent_nba_season(), default = missing(seasons),
    offset = 0L, ext = "rds",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
