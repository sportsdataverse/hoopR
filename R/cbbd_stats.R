#' @title
#' **CBD Team Season Stats**
#' @description
#' **Get team season statistics from the CollegeBasketballData API.**
#' @param season (*integer* optional): Season, 4-digit ending-year (e.g. `2024`).
#'   Defaults to `most_recent_mbb_season()`.
#' @param season_type (*character* optional): One of `regular`, `postseason`,
#'   `preseason`.
#' @param team (*character* optional): Team name filter.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @param start_date_range (*character* optional): ISO 8601 start of date range.
#' @param end_date_range (*character* optional): ISO 8601 end of date range.
#' @eval .returns_rd("cbbd_stats_team_season", inline = FALSE, unit = "team-season")
#' @keywords CBD Stats
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Stats Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_stats_team_season(season = 2024, team = "Duke"))
#' }
cbbd_stats_team_season <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                                   conference = NULL, start_date_range = NULL, end_date_range = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_stats_team_season", {
      data <- .cbbd_get("/stats/team/season", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Team Season Stats from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team season stats available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team Stats Leaderboard**
#' @rdname cbbd_stats_team_season
#' @description
#' **Get the team statistics leaderboard from the CollegeBasketballData API.**
#' @param team (*character* optional): Team name filter.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @eval .returns_rd("cbbd_stats_team_leaderboard", inline = FALSE, unit = "team")
#' @keywords CBD Stats
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Stats Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_stats_team_leaderboard(season = 2024))
#' }
cbbd_stats_team_leaderboard <- function(season = most_recent_mbb_season(), team = NULL, conference = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_stats_team_leaderboard", {
      data <- .cbbd_get("/stats/team/leaderboard", query = list(season = season, team = team, conference = conference))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Team Stats Leaderboard from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team stats leaderboard available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @rdname cbbd_stats_team_season
#' @title
#' **CBD Team Shooting Stats**
#' @description
#' **Get team season shooting statistics from the CollegeBasketballData API.**
#' @param season_type (*character* optional): One of `regular`, `postseason`,
#'   `preseason`.
#' @param team (*character* optional): Team name filter.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @param start_date_range (*character* optional): ISO 8601 start of date range.
#' @param end_date_range (*character* optional): ISO 8601 end of date range.
#' @eval .returns_rd("cbbd_stats_team_shooting_season", inline = FALSE, unit = "team-season")
#' @keywords CBD Stats
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Stats Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_stats_team_shooting_season(season = 2024, team = "Duke"))
#' }
cbbd_stats_team_shooting_season <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                                            conference = NULL, start_date_range = NULL, end_date_range = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_stats_team_shooting_season", {
      data <- .cbbd_get("/stats/team/shooting/season", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Team Shooting Stats from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team shooting stats available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @rdname cbbd_stats_team_season
#' @title
#' **CBD Player Season Stats**
#' @description
#' **Get player season statistics from the CollegeBasketballData API.**
#' @param season_type (*character* optional): One of `regular`, `postseason`,
#'   `preseason`.
#' @param team (*character* optional): Team name filter.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @param start_date_range (*character* optional): ISO 8601 start of date range.
#' @param end_date_range (*character* optional): ISO 8601 end of date range.
#' @param athlete_id (*integer* optional): CollegeBasketballData athlete id
#'   filter. See [cbbd_players_search()].
#' @eval .returns_rd("cbbd_stats_player_season", inline = FALSE, unit = "player-season")
#' @keywords CBD Stats
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Stats Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_stats_player_season(season = 2024, team = "Duke"))
#' }
cbbd_stats_player_season <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                                     conference = NULL, start_date_range = NULL, end_date_range = NULL,
                                     athlete_id = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_stats_player_season", {
      data <- .cbbd_get("/stats/player/season", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range,
        athleteId = athlete_id))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Player Season Stats from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no player season stats available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @rdname cbbd_stats_team_season
#' @title
#' **CBD Player Shooting Stats**
#' @description
#' **Get player season shooting statistics from the CollegeBasketballData API.**
#' @eval .returns_rd("cbbd_stats_player_shooting_season", inline = FALSE, unit = "player-season")
#' @keywords CBD Stats
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Stats Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_stats_player_shooting_season(season = 2024, team = "Duke"))
#' }
cbbd_stats_player_shooting_season <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                                              conference = NULL, start_date_range = NULL, end_date_range = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_stats_player_shooting_season", {
      data <- .cbbd_get("/stats/player/shooting/season", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Player Shooting Stats from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no player shooting stats available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Player Season Summary**
#' @description
#' **Get season totals and shooting breakdowns by player and team from the CollegeBasketballData API.**
#'
#' Returns up to 500 rows per page; pass the `next_cursor` attribute of one
#' page as `cursor` to get the next. The endpoint needs a Patreon Tier 2 key.
#'
#' Upstream does not serve every season: it answers HTTP 422, "Player summaries
#' are unavailable for this season", for the others, and the function reports
#' that and returns an empty `data.frame()`. On 2026-12-22 it gave that answer
#' for 2024 through 2027, so the columns below follow the API specification and
#' have not been checked against a response.
#' @param season (*integer* required): Season, 4-digit ending-year (e.g. `2025`).
#'   Defaults to `most_recent_mbb_season()`.
#' @param athlete_id (*integer* optional): CollegeBasketballData athlete id
#'   filter. See [cbbd_players_search()].
#' @param team (*character* optional): Team name filter.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @param position (*character* optional): Position abbreviation filter.
#' @param min_minutes (*integer* optional): Only players with at least this many
#'   minutes for the team.
#' @param min_attempts (*integer* optional): Only players with at least this many
#'   box-score field goal attempts.
#' @param cursor (*character* optional): The `next_cursor` attribute of the
#'   previous page.
#' @eval .returns_rd("cbbd_stats_player_summary", inline = FALSE, unit = "player-team-season")
#' @return The page's `season` and `next_cursor` are attributes of the tibble
#'   (`attr(x, "next_cursor")` is `NULL` on the last page).
#'
#'   On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `data.frame()` is returned, which has no
#'   `next_cursor` either. A page that was read is a `hoopR_data` tibble, so
#'   check `inherits(x, "hoopR_data")` before taking a missing cursor for the
#'   last page.
#' @keywords CBD Stats
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Stats Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_stats_player_summary(season = 2025, team = "Duke"))
#' }
cbbd_stats_player_summary <- function(season = most_recent_mbb_season(), athlete_id = NULL, team = NULL,
                                      conference = NULL, position = NULL, min_minutes = NULL,
                                      min_attempts = NULL, cursor = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_stats_player_summary", {
      data <- .cbbd_get("/stats/player/summary", query = list(
        season = season, athleteId = athlete_id, team = team, conference = conference,
        position = position, minMinutes = min_minutes, minAttempts = min_attempts, cursor = cursor))
      df <- .cbbd_fill_null_groups(.cbbd_rows_tbl(data$rows), "cbbd_stats_player_summary")
      df <- make_hoopR_data(df, "CBD Player Season Summary from collegebasketballdata.com", Sys.time())
      attr(df, "season") <- data$season
      attr(df, "next_cursor") <- data$nextCursor
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no player season summary available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}
