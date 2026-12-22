#' **Get ESPN Women's College Basketball Injuries**
#' @name espn_mbb_injuries
NULL
#' @title
#' **Get ESPN Women's College Basketball Injuries**
#' @rdname espn_mbb_injuries
#' @author Saiem Gilani
#' @param season Numeric or character season year (e.g. `2025`). ESPN serves
#'   today's report whatever season is asked for, so the `season` column is that
#'   report's own season; this value is used only if ESPN names none.
#'   Defaults to `most_recent_mbb_season()`.
#' @param ... Currently unused; reserved for future argument threading.
#' @eval .returns_rd("espn_mbb_injuries")
#' @return ESPN's MBB injury data is typically sparse.
#'   An empty tibble (zero rows) when no injuries are reported.
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows mutate
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_injuries()
#' }
espn_mbb_injuries <- function(season = most_recent_mbb_season(), ...) {
  .espn_basketball_league_injuries(
    league = "mens-college-basketball",
    season = season,
    ...
  )
}


#' **Get ESPN Women's College Basketball Team Injuries**
#' @name espn_mbb_team_injuries
NULL
#' @title
#' **Get ESPN Women's College Basketball Team Injuries**
#' @rdname espn_mbb_team_injuries
#' @author Saiem Gilani
#' @param team_id ESPN team identifier (character or numeric; passed as-is).
#'   Use `espn_mbb_teams()` to look up team IDs. Example: `"2509"` (UConn).
#' @param ... Currently unused; reserved for future argument threading.
#' @eval .returns_rd("espn_mbb_team_injuries")
#' @return An empty tibble (zero rows) when no injuries are reported.
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_team_injuries(team_id = "150")
#' }
espn_mbb_team_injuries <- function(team_id, ...) {
  .espn_basketball_team_injuries(
    league  = "mens-college-basketball",
    team_id = team_id,
    ...
  )
}
