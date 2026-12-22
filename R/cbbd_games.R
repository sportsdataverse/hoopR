#' @title
#' **CBD Games**
#' @rdname cbbd_games_media
#' @description
#' **Get college basketball games from the CollegeBasketballData API.**
#' @param season (*integer* optional): Season, 4-digit ending-year (e.g. `2024`).
#'   Defaults to `most_recent_mbb_season()`.
#' @param season_type (*character* optional): One of `regular`, `postseason`,
#'   `preseason`.
#' @param team (*character* optional): Team name filter.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @param start_date_range (*character* optional): ISO 8601 start of date range.
#' @param end_date_range (*character* optional): ISO 8601 end of date range.
#' @param status (*character* optional): One of `scheduled`, `in_progress`,
#'   `final`, `postponed`, `cancelled`.
#' @param tournament (*character* optional): Tournament filter.
#' @eval .returns_rd("cbbd_games", inline = FALSE, unit = "game")
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games(season = 2024, team = "Duke"))
#' }
cbbd_games <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                       conference = NULL, start_date_range = NULL, end_date_range = NULL,
                       status = NULL, tournament = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games", {
      data <- .cbbd_get("/games", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range,
        status = status, tournament = tournament))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Games from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no games data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Game Media**
#' @description
#' **Get game broadcast media information from the CollegeBasketballData API.**
#' @eval .returns_rd("cbbd_games_media", inline = FALSE, unit = "game")
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games_media(season = 2024, team = "Duke"))
#' }
cbbd_games_media <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                             conference = NULL, start_date_range = NULL, end_date_range = NULL,
                             tournament = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games_media", {
      data <- .cbbd_get("/games/media", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range, tournament = tournament))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Game Media from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no game media available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @rdname cbbd_games_media
#' @title
#' **CBD Team Box Scores**
#' @description
#' **Get team box score statistics from the CollegeBasketballData API.**
#' @eval .returns_rd("cbbd_games_teams", inline = FALSE, unit = "team-game")
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games_teams(season = 2024, team = "Duke"))
#' }
cbbd_games_teams <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                             conference = NULL, start_date_range = NULL, end_date_range = NULL,
                             tournament = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games_teams", {
      data <- .cbbd_get("/games/teams", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range, tournament = tournament))
      df <- janitor::clean_names(dplyr::as_tibble(jsonlite::flatten(data)))
      df <- make_hoopR_data(df, "CBD Team Box Scores from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team box score data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @rdname cbbd_games_media
#' @title
#' **CBD Player Box Scores**
#' @description
#' **Get player box score statistics from the CollegeBasketballData API.**
#' @param athlete_id (*integer* optional): CollegeBasketballData athlete id
#'   filter. See [cbbd_players_search()].
#' @eval .returns_rd("cbbd_games_players", inline = FALSE, unit = "team-game")
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games_players(season = 2024, team = "Duke"))
#' }
cbbd_games_players <- function(season = most_recent_mbb_season(), season_type = NULL, team = NULL,
                               conference = NULL, start_date_range = NULL, end_date_range = NULL,
                               tournament = NULL, athlete_id = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games_players", {
      data <- .cbbd_get("/games/players", query = list(
        season = season, seasonType = season_type, team = team, conference = conference,
        startDateRange = start_date_range, endDateRange = end_date_range, tournament = tournament,
        athleteId = athlete_id))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Player Box Scores from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no player box score data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Scoreboard**
#' @rdname cbbd_games_media
#' @description
#' **Get the current scoreboard from the CollegeBasketballData API.**
#' @param conference (*character* optional): Conference abbreviation filter.
#' @eval .returns_rd("cbbd_scoreboard", inline = FALSE, unit = "game")
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_scoreboard(conference = "ACC"))
#' }
cbbd_scoreboard <- function(conference = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_scoreboard", {
      data <- .cbbd_get("/scoreboard", query = list(conference = conference))
      df <- janitor::clean_names(dplyr::as_tibble(jsonlite::flatten(data)))
      df <- make_hoopR_data(df, "CBD Scoreboard from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no scoreboard data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team Records**
#' @description
#' **Get team records and splits from the CollegeBasketballData API.**
#'
#' Provide at least a `season` or a `team` / `team_id`.
#' @param season (*integer* optional): Season, 4-digit ending-year (e.g. `2025`).
#'   Defaults to `most_recent_mbb_season()`. Pass `season = NULL` with a `team`
#'   or `team_id` to return every season the team played.
#' @param team (*character* optional): Team name filter. Omit when using `team_id`.
#' @param conference (*character* optional): Conference abbreviation filter.
#' @param team_id (*integer* optional): CollegeBasketballData team id filter.
#' @eval .returns_rd("cbbd_records", inline = FALSE, unit = "team season")
#' @return On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `data.frame()` is returned. When the API has no
#'   rows, the result is a `hoopR_data` tibble with no columns.
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_records(season = 2025, team = "Duke"))
#' }
cbbd_records <- function(season = most_recent_mbb_season(), team = NULL, conference = NULL,
                         team_id = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_records", {
      data <- .cbbd_get("/records", query = list(
        season = season, team = team, conference = conference, teamId = team_id))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Team Records from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team records data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Pregame Features**
#' @description
#' **Get pregame features, one row per team per game, from the CollegeBasketballData API.**
#'
#' Returns up to 500 rows per page; pass the `next_cursor` attribute of one page
#' as `cursor` to get the next. The endpoint needs a Patreon Tier 2 key, and
#' Tier 3 for earlier seasons.
#' @param season (*integer* required): Season, 4-digit ending-year (e.g. `2025`).
#'   Defaults to `most_recent_mbb_season()`.
#' @param game_id (*integer* optional): CollegeBasketballData game id filter.
#' @param team_id (*integer* optional): CollegeBasketballData team id filter.
#' @param date (*character* optional): Eastern date filter (`YYYY-MM-DD`).
#' @param cursor (*character* optional): The `next_cursor` attribute of the
#'   previous page.
#' @eval .returns_rd("cbbd_games_pregame_features", inline = FALSE, unit = "team-game")
#' @return The page's `season`, `availability`, `reason` and `next_cursor`
#'   are attributes of the tibble (`attr(x, "next_cursor")` is `NULL` on the
#'   last page).
#'
#'   On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `data.frame()` is returned, which has no
#'   `next_cursor` either. A page that was read is a `hoopR_data` tibble, so
#'   check `inherits(x, "hoopR_data")` before taking a missing cursor for the
#'   last page.
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games_pregame_features(season = 2025, team_id = 72))
#' }
cbbd_games_pregame_features <- function(season = most_recent_mbb_season(), game_id = NULL, team_id = NULL,
                                        date = NULL, cursor = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games_pregame_features", {
      data <- .cbbd_get("/games/pregame/features", query = list(
        season = season, gameId = game_id, teamId = team_id, date = date, cursor = cursor))
      df <- .cbbd_fill_null_groups(.cbbd_rows_tbl(data$rows), "cbbd_games_pregame_features")
      df <- make_hoopR_data(df, "CBD Pregame Features from collegebasketballdata.com", Sys.time())
      attr(df, "season") <- data$season
      attr(df, "availability") <- data$availability
      attr(df, "reason") <- data$reason
      attr(df, "next_cursor") <- data$nextCursor
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no pregame features available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Game Schedule**
#' @description
#' **Get the games scheduled on one date from the CollegeBasketballData API.**
#'
#' With no `date`, upstream returns today, or the next day with games. Returns
#' up to 500 games per page; pass the `next_cursor` attribute of one page as
#' `cursor` to get the next.
#' @param date (*character* optional): Eastern date (`YYYY-MM-DD`).
#' @param cursor (*character* optional): The `next_cursor` attribute of the
#'   previous page.
#' @eval .returns_rd("cbbd_games_schedule", inline = FALSE, unit = "game")
#' @return The response's `selection` (`today`, `next`, `explicit` or `none`),
#'   `date`, `next_date`, `assembled_at`, `coverage` (a named list) and
#'   `next_cursor` are attributes of the tibble (`attr(x, "next_cursor")` is
#'   `NULL` on the last page).
#'
#'   On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `data.frame()` is returned, which has no
#'   `next_cursor` either. A page that was read is a `hoopR_data` tibble, so
#'   check `inherits(x, "hoopR_data")` before taking a missing cursor for the
#'   last page.
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games_schedule(date = "2025-03-20"))
#' }
cbbd_games_schedule <- function(date = NULL, cursor = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games_schedule", {
      data <- .cbbd_get("/games/schedule", query = list(date = date, cursor = cursor))
      df <- .cbbd_fill_null_groups(.cbbd_rows_tbl(data$games), "cbbd_games_schedule")
      df <- make_hoopR_data(df, "CBD Game Schedule from collegebasketballdata.com", Sys.time())
      attr(df, "selection") <- data$selection
      attr(df, "date") <- data$date
      attr(df, "next_date") <- data$nextDate
      attr(df, "assembled_at") <- data$assembledAt
      attr(df, "coverage") <- data$coverage
      attr(df, "next_cursor") <- data$nextCursor
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no game schedule available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Game Preview**
#' @description
#' **Get one game's details and pregame analysis from the CollegeBasketballData API.**
#'
#' The endpoint needs a Patreon Tier 2 key. When upstream sends no analysis for
#' the game (`detail_reason` in `game` says why, for example `final`), every
#' component but `game` and `issues` is a tibble with no columns.
#' @param game_id (*integer* required): CollegeBasketballData game id. See
#'   [cbbd_games()] or [cbbd_games_schedule()] for valid values.
#' @eval .returns_rd("cbbd_games_preview", inline = FALSE)
#' @return `game` and `analysis` (cutoff, provisional flag, market line and
#'   series summary) have one row; `teams` has one row per side. `teams`,
#'   `recent_results`, `shooting` and `leaders` carry a `side` column (`home`
#'   or `away`); `meetings` holds the previous head-to-head games. When upstream
#'   sends `null` for a whole group (a game with no market line, say), its
#'   columns (`market_*`) are `NA`.
#'
#'   On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `list()` is returned.
#' @keywords CBD Games
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble bind_rows bind_cols tibble
#' @family CBD Games Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_games_preview(game_id = 5881))
#' }
cbbd_games_preview <- function(game_id) {
  .args <- .capture_args()

  df <- list()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_games_preview", {
      data <- .cbbd_get(paste0("/games/", game_id, "/preview"))
      an <- data$analysis
      record <- function(x) .cbbd_record_tbl(.cbbd_drop_empty_arrays(x))
      sides <- intersect(c("home", "away"), names(an))
      df <- list(
        game = record(c(data[intersect("assembledAt", names(data))], data$game)),
        analysis = record(an[setdiff(names(an), c("home", "away"))]),
        teams = dplyr::bind_rows(lapply(sides, function(s) record(c(list(side = s), an[[s]])))),
        recent_results = .cbbd_tagged_rows(lapply(sides, function(s) {
          list(tags = list(side = s), rows = an[[s]]$recentResults)
        })),
        meetings = .cbbd_rows_tbl(an$series$meetings),
        shooting = .cbbd_tagged_rows(unlist(lapply(sides, function(s) {
          lapply(c("shooting", "opponentShooting"), function(k) {
            list(tags = list(side = s, kind = janitor::make_clean_names(k)), rows = an[[s]][[k]]$buckets)
          })
        }), recursive = FALSE)),
        leaders = .cbbd_tagged_rows(unlist(lapply(sides, function(s) {
          lapply(c("usage", "scorers"), function(k) {
            list(tags = list(side = s, category = k), rows = an[[s]]$leaders[[k]])
          })
        }), recursive = FALSE)),
        broadcasts = .cbbd_rows_tbl(an$broadcasts),
        issues = .cbbd_rows_tbl(data$issues)
      )
      df <- Map(function(x, component) .cbbd_fill_null_groups(x, "cbbd_games_preview", component), df, names(df))
      df <- lapply(df, make_hoopR_data, "CBD Game Preview from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no game preview available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' Stack CBD array sections that share a row grain, tagging each with its keys
#'
#' @param parts A list of `list(tags = <named list of scalars>, rows = <data.frame>)`.
#'   Parts whose `rows` is empty or not a data frame are dropped.
#' @return One tibble with the tag columns first; 0 columns when every part is empty.
#' @keywords internal
#' @noRd
.cbbd_tagged_rows <- function(parts) {
  out <- lapply(parts, function(p) {
    tbl <- .cbbd_rows_tbl(p$rows)
    if (!nrow(tbl)) return(NULL)
    tags <- dplyr::as_tibble(p$tags)[rep(1L, nrow(tbl)), , drop = FALSE]
    dplyr::bind_cols(tags, tbl[setdiff(names(tbl), names(tags))])
  })
  dplyr::bind_rows(out)
}
