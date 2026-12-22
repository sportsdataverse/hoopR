#' @title
#' **CBD Player Search**
#' @description
#' **Search players by name, with roster history, from the CollegeBasketballData API.**
#'
#' Returns up to 100 players. A player's `id` is the `athlete_id` of the game
#' and season statistics functions.
#' @param search_term (*character* required): A full or partial name with at
#'   least three letters or digits.
#' @param season (*integer* optional): Only players on a roster in this season.
#' @param team (*character* optional): Team name filter.
#' @param position (*character* optional): Position abbreviation filter.
#' @eval .returns_rd("cbbd_players_search", inline = FALSE, unit = "player")
#' @keywords CBD Players
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr as_tibble
#' @family CBD Players Functions
#' @export
#' @examples
#' \donttest{
#'   try(cbbd_players_search(search_term = "Flagg"))
#' }
cbbd_players_search <- function(search_term, season = NULL, team = NULL, position = NULL) {
  .args <- .capture_args()

  df <- data.frame()

  tryCatch(
    expr = .hoopR_with_warnings("cbbd_players_search", {
      data <- .cbbd_get("/player/search", query = list(
        searchTerm = search_term, season = season, team = team, position = position))
      df <- janitor::clean_names(dplyr::as_tibble(data))
      df <- make_hoopR_data(df, "CBD Player Search from collegebasketballdata.com", Sys.time())
    }),
    error = function(e) {
      .report_api_error(e, hint = "Invalid arguments or no matching players available!", args = .args)
    },
    finally = {
    }
  )
  return(df)
}
