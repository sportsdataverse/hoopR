#' @title
#' **CBD Teams**
#' @description
#' **Get college basketball teams from the CollegeBasketballData API.**
#' @param conference (*character* optional): Conference abbreviation filter
#'   (e.g. `ACC`). See [cbbd_conferences()] for valid values.
#' @param season (*integer* optional): Season, in 4-digit format ending-year
#'   (e.g. `2024` for the 2023-24 season). Defaults to
#'   `most_recent_mbb_season()`.
#' @eval .returns_rd("cbbd_teams", inline = FALSE, unit = "team")
#' @keywords CBD Teams
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Teams Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_teams(conference = "ACC"))
#' }
cbbd_teams <- function(conference = NULL, season = most_recent_mbb_season()) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_teams", {
      data <- .cbbd_get("/teams", query = list(conference = conference, season = season))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Teams from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no teams data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team Roster**
#' @rdname cbbd_teams
#' @description
#' **Get a college basketball team roster from the CollegeBasketballData API.**
#' @param team (*character* optional): Team name filter (e.g. `Duke`).
#' @eval .returns_rd("cbbd_teams_roster", inline = FALSE, unit = "team")
#' @keywords CBD Teams
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Teams Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_teams_roster(season = 2024, team = "Duke"))
#' }
cbbd_teams_roster <- function(season = most_recent_mbb_season(), team = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_teams_roster", {
      data <- .cbbd_get("/teams/roster", query = list(season = season, team = team))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Team Roster from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no roster data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team Directory**
#' @description
#' **Get the full team directory and conference metadata for a season from the CollegeBasketballData API.**
#' @param season (*integer* required): Season, in 4-digit format ending-year
#'   (e.g. `2025` for the 2024-25 season). Defaults to
#'   `most_recent_mbb_season()`.
#' @eval .returns_rd("cbbd_teams_directory", inline = FALSE)
#' @keywords CBD Teams
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Teams Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_teams_directory(season = 2025))
#' }
cbbd_teams_directory <- function(season = most_recent_mbb_season()) {
  .args <- .capture_args()

  df <- list()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_teams_directory", {
      data <- .cbbd_get("/teams/directory", query = list(season = season))
      df <- list(
        teams = .cbbd_rows_tbl(data$teams),
        conferences = .cbbd_rows_tbl(data$conferences)
      )
      df <- lapply(df, function(x) {
        x <- make_hoopR_data(x, "CBD Team Directory from collegebasketballdata.com", Sys.time())
        attr(x, "season") <- data$season
        attr(x, "season_label") <- data$seasonLabel
        x
      })
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team directory data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team Season Overview**
#' @description
#' **Get a stored full-season overview of one team from the CollegeBasketballData API.**
#' @param team_id (*integer* required): CollegeBasketballData team id. See
#'   [cbbd_teams()] or [cbbd_teams_directory()] for valid values.
#' @param season (*integer* required): Season, in 4-digit format ending-year
#'   (e.g. `2025` for the 2024-25 season). Defaults to
#'   `most_recent_mbb_season()`.
#' @eval .returns_rd("cbbd_teams_season_overview", inline = FALSE)
#' @keywords CBD Teams
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble tibble
#' @family CBD Teams Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_teams_season_overview(team_id = 72, season = 2025))
#' }
cbbd_teams_season_overview <- function(team_id, season = most_recent_mbb_season()) {
  .args <- .capture_args()

  df <- list()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_teams_season_overview", {
      data <- .cbbd_get(paste0("/teams/", team_id, "/season/", season, "/overview"))
      df <- list(
        # intersect(): a field upstream drops would otherwise come back as an
        # NA-named NULL and flatten into a junk `na` column
        team = .cbbd_record_tbl(c(data[intersect(c("teamId", "season", "seasonLabel", "generatedAt", "formatVersion"), names(data))], data$team)),
        record = .cbbd_record_tbl(data$record),
        ratings = .cbbd_record_tbl(data$ratings),
        efficiency = .cbbd_record_tbl(data$efficiency),
        shooting = .cbbd_rows_tbl(data$shooting$buckets),
        players = .cbbd_rows_tbl(data$players$rows),
        schedule = .cbbd_rows_tbl(data$schedule$games),
        sources = .cbbd_record_tbl(data$sources)
      )
      df <- lapply(df, make_hoopR_data, "CBD Team Season Overview from collegebasketballdata.com", Sys.time())
      attr(df$shooting, "tracked_attempts") <- data$shooting$trackedAttempts
      attr(df$shooting, "coverage") <- data$shooting$coverage
      attr(df$players, "coverage") <- data$players$coverage
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team season overview data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team ATS Records**
#' @description
#' **Get against-the-spread records for a season from the CollegeBasketballData API.**
#' @param season (*integer* required): Season, in 4-digit format ending-year
#'   (e.g. `2025` for the 2024-25 season). Defaults to
#'   `most_recent_mbb_season()`.
#' @param team (*character* optional): Team name filter (e.g. `Duke`). Omit
#'   when using `team_id`.
#' @param conference (*character* optional): Conference abbreviation filter
#'   (e.g. `ACC`).
#' @param team_id (*integer* optional): CollegeBasketballData team id filter.
#' @eval .returns_rd("cbbd_teams_ats", inline = FALSE, unit = "team")
#' @return On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `data.frame()` is returned. When the API has no
#'   rows, the result is a `hoopR_data` tibble with no columns.
#' @keywords CBD Teams
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Teams Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_teams_ats(season = 2025, conference = "ACC"))
#' }
cbbd_teams_ats <- function(season = most_recent_mbb_season(), team = NULL, conference = NULL,
                           team_id = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_teams_ats", {
      data <- .cbbd_get("/teams/ats", query = list(
        season = season, team = team, conference = conference, teamId = team_id))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Team ATS Records from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team ATS data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' @title
#' **CBD Team Matchup**
#' @description
#' **Get the historical matchups between two teams from the CollegeBasketballData API.**
#' @param team1 (*character* optional): The first team name. Provide exactly
#'   one of `team1` or `team1_id`.
#' @param team2 (*character* optional): The second team name. Provide exactly
#'   one of `team2` or `team2_id`.
#' @param min_season (*integer* optional): Includes games in or after this season.
#' @param max_season (*integer* optional): Includes games in or before this season.
#' @param team1_id (*integer* optional): The first team's CollegeBasketballData id.
#' @param team2_id (*integer* optional): The second team's CollegeBasketballData id.
#' @eval .returns_rd("cbbd_teams_matchup", inline = FALSE, unit = "game")
#' @return The matchup summary rides along as attributes of the tibble:
#'   `team1`, `team2`, `team1_id`, `team2_id`, `min_season`, `max_season`,
#'   `team1_wins`, `team2_wins`, `unresolved`, `unknown_eligibility_games` and
#'   `score_conflict_games` (e.g. `attr(x, "team1_wins")`). An attribute is
#'   absent if the API sends `null` for it. Most dplyr verbs keep the
#'   attributes unchanged, so after a `filter()` they still describe the full
#'   matchup, not the remaining rows; `summarise()` drops them.
#' @return On a request error (a missing API key, an HTTP error) the error is
#'   reported and an empty `data.frame()` is returned. When the two teams have
#'   no games in range, the result is a `hoopR_data` tibble with no columns
#'   that still carries the summary attributes.
#' @keywords CBD Teams
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Teams Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_teams_matchup(team1 = "Duke", team2 = "North Carolina"))
#' }
cbbd_teams_matchup <- function(team1 = NULL, team2 = NULL, min_season = NULL, max_season = NULL,
                               team1_id = NULL, team2_id = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_teams_matchup", {
      data <- .cbbd_get("/teams/matchup", query = list(
        team1 = team1, team2 = team2, minSeason = min_season, maxSeason = max_season,
        team1Id = team1_id, team2Id = team2_id))
      df <- .cbbd_rows_tbl(data$games)
      df <- make_hoopR_data(df, "CBD Team Matchup from collegebasketballdata.com", Sys.time())
      summary_fields <- c(
        team1 = "team1", team2 = "team2", team1_id = "team1Id", team2_id = "team2Id",
        min_season = "minSeason", max_season = "maxSeason", team1_wins = "team1Wins",
        team2_wins = "team2Wins", unresolved = "unresolved",
        unknown_eligibility_games = "unknownEligibilityGames",
        score_conflict_games = "scoreConflictGames")
      for (nm in names(summary_fields)) {
        attr(df, nm) <- data[[summary_fields[[nm]]]]
      }
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no team matchup data available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}

#' Flatten a nested CBD record into one row's worth of named scalars
#'
#' @description Ported from cfbfastR's `.cfbd_flatten_scalars()`. Nested
#'   objects are walked with `_`-joined names; `NULL` or an empty array becomes `NA`. One
#'   difference: an atomic vector longer than one (`sources$notes`) is kept,
#'   collapsed with `"; "`, instead of dropped. Data frames are skipped --
#'   array sections go through [.cbbd_rows_tbl()].
#' @keywords internal
#' @noRd
.cbbd_flatten_scalars <- function(x, prefix = "") {
  out <- list()
  if (is.null(x) || !length(x)) return(out)
  for (nm in names(x)) {
    v <- x[[nm]]
    key <- if (nzchar(prefix)) paste0(prefix, "_", nm) else nm
    if (is.null(v) || !length(v)) {
      out[[key]] <- NA
    } else if (is.atomic(v)) {
      out[[key]] <- if (length(v) == 1L) v else paste(v, collapse = "; ")
    } else if (is.list(v) && !is.data.frame(v) && !is.null(names(v))) {
      out <- c(out, .cbbd_flatten_scalars(v, key))
    }
  }
  out
}

#' One-row tibble from a nested CBD record; 0 columns when empty
#' @keywords internal
#' @noRd
.cbbd_record_tbl <- function(x) {
  flat <- .cbbd_flatten_scalars(x)
  if (!length(flat)) return(dplyr::tibble())
  .cbbd_clean_names(dplyr::as_tibble(flat))
}

#' Tibble from a CBD array of objects; 0 columns when empty
#' @keywords internal
#' @noRd
.cbbd_rows_tbl <- function(x) {
  if (!is.data.frame(x) || !nrow(x)) return(dplyr::tibble())
  # .cbbd_get() already parses with fromJSON(flatten = TRUE)
  .cbbd_clean_names(dplyr::as_tibble(x))
}

#' clean_names() that also splits a digit from the capital after it
#'
#' @description `janitor::clean_names()` keeps the two together
#'   (`team1Id` -> `team1id`), so split them first: `team1Id` -> `team1_id`.
#' @keywords internal
#' @noRd
.cbbd_clean_names <- function(x) {
  names(x) <- gsub("([0-9])([A-Z])", "\\1_\\2", names(x))
  janitor::clean_names(x)
}

#' Drop every empty array from a nested CBD record
#'
#' @description A filled array of objects never becomes a column of the
#'   record's one-row tibble, but [.cbbd_flatten_scalars()] turns an empty one
#'   into an `NA` column. Dropping them first keeps the columns the same
#'   whether or not a section has rows.
#' @keywords internal
#' @noRd
.cbbd_drop_empty_arrays <- function(x) {
  if (!is.list(x) || is.data.frame(x)) return(x)
  x <- lapply(x, .cbbd_drop_empty_arrays)
  x[!vapply(x, function(v) is.list(v) && !is.data.frame(v) && !length(v), logical(1))]
}

#' Give a group that upstream sent as `null` its documented columns
#'
#' @description When a whole nested object is `null` (`market`, on a date with
#'   no betting lines), the response has nothing to flatten and the table gets
#'   one `NA` column named after the object. Replace it, in place, with the
#'   `<group>_*` columns that `return_columns` lists, as typed `NA`s, so a
#'   table has the same columns whether or not the object was sent.
#' @param df A tibble from [.cbbd_record_tbl()] or [.cbbd_rows_tbl()].
#' @param fn,component The function and component names in `return_columns`.
#' @keywords internal
#' @noRd
.cbbd_fill_null_groups <- function(df, fn, component = NA_character_) {
  doc <- hoopR::return_columns
  doc <- doc[doc$fn == fn & doc$component %in% component, c("col_name", "type")]
  empty <- list(character = NA_character_, integer = NA_integer_, double = NA_real_, logical = NA)
  for (group in setdiff(names(df), doc$col_name)) {
    if (!is.logical(df[[group]]) || !all(is.na(df[[group]]))) next
    new <- doc[startsWith(doc$col_name, paste0(group, "_")) & doc$type %in% names(empty), ]
    new <- new[!new$col_name %in% names(df), ]
    if (!nrow(new)) next
    cols <- lapply(new$type, function(type) rep(empty[[type]], nrow(df)))
    names(cols) <- new$col_name
    at <- match(group, names(df))
    df <- dplyr::bind_cols(df[seq_len(at - 1L)], dplyr::as_tibble(cols), df[-seq_len(at)])
  }
  df
}
