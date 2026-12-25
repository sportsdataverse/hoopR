# espn_nba_groups.R
# espn_nba_conferences() -- mirrors espn_mbb_conferences() using the NBA
# core API's season groups: its scoreboard-conferences list is empty.

#' **Get ESPN NBA Conferences**
#' @rdname espn_mbb_conferences
#' @name espn_nba_conferences
NULL
#' @title
#' **Get ESPN NBA Conferences**
#' @rdname espn_mbb_conferences
#' @author Saiem Gilani
#' @eval .returns_rd("espn_nba_conferences", unit = "conference")
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr select filter mutate rename
#' @import rvest
#' @export
#' @keywords NBA Conferences
#' @concept ESPN NBA Functions
#' @seealso [family_espn_nba] lists every function in this family.
#' @examples
#' \donttest{
#'   try(espn_nba_conferences())
#' }
espn_nba_conferences <- function() {
  .args <- .capture_args()
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))

  conferences <- .empty_hoopR_data(
    "ESPN NBA Conferences Information from ESPN.com",
    cols = c(
      "group_id", "conference_short_name", "conference_uid",
      "conference_name", "conference_logo", "parent_group_id",
      "conference_id"
    )
  )

  tryCatch(
    expr = .hoopR_with_warnings("espn_nba_conferences", {
      conferences <- .espn_core_conferences("nba", most_recent_nba_season()) %>%
        make_hoopR_data(
          "ESPN NBA Conferences Information from ESPN.com",
          Sys.time()
        )
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no conferences info available!",
      args = .args
    ),
    finally = {}
  )
  return(conferences)
}
