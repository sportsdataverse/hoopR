# espn_mbb_athletes.R
# Public MBB shims for ESPN athlete endpoints.
# These are thin wrappers over the internal helpers in
# espn_basketball_athlete_helpers.R.

# ---------------------------------------------------------------------------
# espn_mbb_player_info
# ---------------------------------------------------------------------------

#' **Get ESPN Women's College Basketball Athlete Info**
#' @name espn_mbb_player_info
NULL
#' @title
#' **Get ESPN Women's College Basketball Athlete Info**
#' @rdname espn_mbb_player_info
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused but retained for
#'   forward compatibility. Proxy configuration should use
#'   `options(hoopR.proxy = ...)` -- see `?hoopR` for details.
#' @eval .returns_rd("espn_mbb_player_info")
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_info(athlete_id = "4593919")
#' }
espn_mbb_player_info <- function(athlete_id, ...) {
  .espn_basketball_athlete_info(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_overview
# ---------------------------------------------------------------------------

#' **Get ESPN Women's College Basketball Athlete Overview**
#' @name espn_mbb_player_overview
NULL
#' @title
#' **Get ESPN Women's College Basketball Athlete Overview**
#' @rdname espn_mbb_player_overview
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent MBB season.
#' @param ... Additional arguments; currently unused.
#' @eval .returns_rd("espn_mbb_player_overview")
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_overview(athlete_id = "4593919", season = 2025)
#' }
espn_mbb_player_overview <- function(athlete_id,
                                      season = most_recent_mbb_season(),
                                      ...) {
  .espn_basketball_athlete_overview(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_stats_v3
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN Women's College Basketball Athlete Stats**
#' @rdname espn_mbb_player_overview
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @return A named list of tibbles, one per category ESPN sends, under ESPN's
#'   name for it: `Regular Season Averages`, `Regular Season Totals` and
#'   `Regular Season Misc Totals`. Each has one row per season
#'   and team (`season`, `team_id`, `team_slug`, `position`) for the player's
#'   whole career, and one numeric column per statistic; a made-attempted pair
#'   is two columns. The list also keeps the elements `General`, `Offensive`,
#'   `Defensive`, `Rebounding`, `Shooting` and `Misc`, which are empty unless
#'   ESPN sends a category of that name.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of bind_rows
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_stats_v3(athlete_id = "4593919", season = 2025)
#' }
espn_mbb_player_stats_v3 <- function(athlete_id,
                                   season = most_recent_mbb_season(),
                                   ...) {
  .espn_basketball_athlete_stats(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_gamelog
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN Women's College Basketball Athlete Gamelog**
#' @rdname espn_mbb_player_overview
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @return A single tibble with one row per game, newest first as ESPN lists
#'   them: the game (`event_id`, `game_date`, `score`, `game_result`), the
#'   player's team (`team_*`), the opponent (`opponent_*`), the part of the
#'   season (`season_type_name`), and one numeric column per statistic, such as
#'   `minutes`, `points` and `field_goals_made`. A made-attempted pair is two
#'   columns. The statistics are the ones ESPN lists for the season.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_gamelog(athlete_id = "4593919", season = 2025)
#' }
espn_mbb_player_gamelog <- function(athlete_id,
                                     season = most_recent_mbb_season(),
                                     ...) {
  .espn_basketball_athlete_gamelog(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_splits
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN Women's College Basketball Athlete Splits**
#' @rdname espn_mbb_player_overview
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @return A single tibble with one row per split: `category` (the kind of split,
#'   such as Month or Opponent), `split_name`, `split_abbreviation`, and one
#'   numeric column per statistic, such as `avg_points`. A made-attempted pair is
#'   two columns.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_splits(athlete_id = "4593919", season = 2025)
#' }
espn_mbb_player_splits <- function(athlete_id,
                                    season = most_recent_mbb_season(),
                                    ...) {
  .espn_basketball_athlete_splits(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_eventlog
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN Women's College Basketball Athlete Eventlog**
#' @rdname espn_mbb_player_overview
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @eval .returns_rd("espn_mbb_player_eventlog", unit = "event appearance")
#' @return Per-event `statistics.$ref` URLs from the ESPN core-v2 API are returned as
#'   the character column `statistics_ref` and are NOT resolved. Similarly,
#'   `event_ref`, `competition_ref`, and `team_ref` are returned as character columns.
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_eventlog(athlete_id = "4593919", season = 2025)
#' }
espn_mbb_player_eventlog <- function(athlete_id,
                                      season = most_recent_mbb_season(),
                                      ...) {
  .espn_basketball_athlete_eventlog(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_awards
# ---------------------------------------------------------------------------

#' **Get ESPN Women's College Basketball Athlete Awards**
#' @name espn_mbb_player_awards
NULL
#' @title
#' **Get ESPN Women's College Basketball Athlete Awards**
#' @rdname espn_mbb_player_awards
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @eval .returns_rd("espn_mbb_player_awards", unit = "award")
#' @return An athlete with no awards gives an empty tibble with the same columns.
#'   `name` and `description` take one more request per distinct award.
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_awards(athlete_id = "4593919")
#' }
espn_mbb_player_awards <- function(athlete_id, ...) {
  .espn_basketball_athlete_awards(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_mbb_player_statisticslog
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN Women's College Basketball Athlete Statisticslog**
#' @rdname espn_mbb_player_overview
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @eval .returns_rd("espn_mbb_player_statisticslog", unit = "statistics entry")
#' @return The player's whole career, whatever the `season`: each season has a
#'   `total` row and one row per team played for. `statistics_ref` is a link to
#'   the statistics, which are not fetched.
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN MBB Functions
#' @seealso [family_espn_mbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_mbb_player_statisticslog(athlete_id = "4593919", season = 2025)
#' }
espn_mbb_player_statisticslog <- function(athlete_id,
                                           season = most_recent_mbb_season(),
                                           ...) {
  .espn_basketball_athlete_statisticslog(
    league     = "mens-college-basketball",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}
