# Internal helpers for ESPN basketball injury endpoints.
# Both MBB (mens-college-basketball) and NBA share the same JSON shape;
# the only difference is the league slug in the URL.

#' Internal helper: fetch league-wide ESPN basketball injuries
#'
#' Fetches the `injuries` array from
#' `https://site.api.espn.com/apis/site/v2/sports/basketball/{league}/injuries`
#' and returns a flat tibble. The `season` parameter is informational only
#' (ESPN's injury endpoint does not accept a `?season=` query parameter) but is
#' attached as a constant column on the output for downstream joins.
#'
#' @param league character(1). One of `"nba"` or
#'   `"mens-college-basketball"`.
#' @param season numeric or character. The season year (e.g. `2025`). Attached
#'   as a constant column; not sent as a query parameter.
#' @param ... Currently unused. Reserved for future argument threading.
#'
#' @return A `hoopR_data` tibble (or `NULL` on error). Columns depend on the
#'   ESPN response; expected columns include `team_id`, `athlete_id`,
#'   `athlete_name`, `position`, `status`, `date`, `type`, `side`,
#'   `returns_at`, `short_comment`, `long_comment`. Returns an empty tibble
#'   when ESPN's `injuries` array is empty (common for MBB).
#'
#' @noRd
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows mutate
#' @importFrom janitor clean_names
.espn_basketball_league_injuries <- function(league, season, ...) {
  stopifnot(league %in% c("nba", "mens-college-basketball"))

  .args <- list(league = league, season = season)

  injuries_df <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Injury Information from ESPN.com"))

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_league_injuries", {
      url <- paste0(
        "https://site.api.espn.com/apis/site/v2/sports/basketball/",
        league,
        "/injuries"
      )

      res <- .retry_request(url)
      check_status(res)
      resp <- res %>% .resp_text()

      raw <- jsonlite::fromJSON(resp, simplifyVector = FALSE)
      injuries_raw <- raw[["injuries"]]

      if (is.null(injuries_raw) || length(injuries_raw) == 0L) {
        injuries_df <- data.frame(stringsAsFactors = FALSE) %>%
          dplyr::as_tibble() %>%
          make_hoopR_data(
            paste0("ESPN ", toupper(league), " Injury Information from ESPN.com"),
            Sys.time()
          )
        return(invisible(injuries_df))
      }

      # ESPN serves the current report only, whatever season was asked for
      season <- raw[["season"]][["year"]] %||% season

      injuries_df <- .espn_injury_rows(injuries_raw) %>%
        dplyr::mutate(season = as.integer(season)) %>%
        janitor::clean_names() %>%
        make_hoopR_data(
          paste0("ESPN ", toupper(league), " Injury Information from ESPN.com"),
          Sys.time()
        )
    }),
    error = function(e) {
      .report_api_error(
        e,
        hint = "Invalid arguments or no injury data available for {league} season {season}!",
        args = .args
      )
    },
    finally = {}
  )

  return(injuries_df)
}


# Rows of a league's injury report: one entry per team, each with its own list
# of injured players.
.espn_injury_rows <- function(injuries_raw) {
  rows <- lapply(injuries_raw, function(team) {
    dplyr::bind_rows(lapply(team[["injuries"]], function(entry) {
      athlete <- entry[["athlete"]] %||% list()
      details <- entry[["details"]] %||% list()
      # the athlete carries no id; the player-card link does
      href <- unlist(lapply(athlete[["links"]], `[[`, "href"))

      data.frame(
        team_id       = team[["id"]]                            %||% NA_character_,
        athlete_id    = stringr::str_match(href[1] %||% NA_character_, "/id/(\\d+)")[, 2],
        athlete_name  = athlete[["displayName"]]                %||% NA_character_,
        position      = athlete[["position"]][["abbreviation"]] %||% NA_character_,
        status        = entry[["status"]]                       %||% NA_character_,
        date          = entry[["date"]]                         %||% NA_character_,
        type          = details[["type"]]                       %||% NA_character_,
        side          = details[["side"]]                       %||% NA_character_,
        returns_at    = details[["returnDate"]]                 %||% NA_character_,
        short_comment = entry[["shortComment"]]                 %||% NA_character_,
        long_comment  = entry[["longComment"]]                  %||% NA_character_,
        stringsAsFactors = FALSE
      )
    }))
  })
  dplyr::as_tibble(dplyr::bind_rows(rows))
}


#' Internal helper: fetch team-scoped ESPN basketball injuries
#'
#' Fetches the league's injury report,
#' `https://site.api.espn.com/apis/site/v2/sports/basketball/{league}/injuries`,
#' and returns the team's rows. ESPN's own `/teams/{team_id}/injuries` answers
#' `{}` for every team.
#'
#' @param league character(1). One of `"nba"` or
#'   `"mens-college-basketball"`.
#' @param team_id character or numeric. ESPN team identifier (passed as-is;
#'   no zero-padding applied).
#' @param ... Currently unused. Reserved for future argument threading.
#'
#' @return A `hoopR_data` tibble (or `NULL` on error). Expected columns
#'   include `team_id`, `athlete_id`, `athlete_name`, `position`, `status`,
#'   `date`, `type`, `side`, `returns_at`, `short_comment`, `long_comment`.
#'
#' @noRd
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows
#' @importFrom janitor clean_names
.espn_basketball_team_injuries <- function(league, team_id, ...) {
  stopifnot(league %in% c("nba", "mens-college-basketball"))

  .args <- list(league = league, team_id = team_id)

  injuries_df <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Team Injury Information from ESPN.com"))

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_team_injuries", {
      url <- paste0(
        "https://site.api.espn.com/apis/site/v2/sports/basketball/",
        league,
        "/injuries"
      )

      res <- .retry_request(url)
      check_status(res)
      resp <- res %>% .resp_text()

      raw <- jsonlite::fromJSON(resp, simplifyVector = FALSE)
      injuries_raw <- raw[["injuries"]]

      if (is.null(injuries_raw) || length(injuries_raw) == 0L) {
        injuries_df <- data.frame(stringsAsFactors = FALSE) %>%
          dplyr::as_tibble() %>%
          make_hoopR_data(
            paste0("ESPN ", toupper(league), " Team Injury Information from ESPN.com"),
            Sys.time()
          )
        return(invisible(injuries_df))
      }

      injuries_df <- .espn_injury_rows(injuries_raw)
      if (nrow(injuries_df) > 0L) {
        injuries_df <- dplyr::filter(injuries_df, .data$team_id == as.character(.env$team_id))
      }
      injuries_df <- injuries_df %>%
        janitor::clean_names() %>%
        make_hoopR_data(
          paste0("ESPN ", toupper(league), " Team Injury Information from ESPN.com"),
          Sys.time()
        )
    }),
    error = function(e) {
      .report_api_error(
        e,
        hint = "Invalid arguments or no injury data available for team {team_id} in {league}!",
        args = .args
      )
    },
    finally = {}
  )

  return(injuries_df)
}
