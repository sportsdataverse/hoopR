# ---------------------------------------------------------------------------
# NBA shot-zone classification
#
# R port of sportsdataverse-py sportsdataverse/nba/nba_shot_zones.py::add_shot_zones.
# Classifies every field-goal attempt in a hoopR V3 PBP frame into one of five
# NBA shot zones, mirroring the pbpstats-core convention used by sportsdataverse-py.
# ---------------------------------------------------------------------------

# ---------------------------------------------------------------------------
# .add_shot_zones — internal classifier
# ---------------------------------------------------------------------------

#' @importFrom dplyr mutate case_when
#' @noRd
.add_shot_zones <- function(pbp) {
  # Never-raise on empty input
  if (nrow(pbp) == 0L) {
    pbp$shot_zone <- character(0L)
    return(pbp)
  }

  # the shared rim (R/shot_rim.R): the type text decides a shot with no location. A whole-frame vector, so the
  # frame is ungrouped first (a grouped frame would recycle it per group)
  pbp <- dplyr::ungroup(pbp)
  rim <- .is_rim(.rim_distance_ft(pbp), if ("sub_type" %in% names(pbp)) pbp$sub_type)
  # a field goal by the V3 `is_field_goal` flag, which the release rows carry too: their `event_type` is a name
  # ("made_shot"), not nba_pbp()'s V2 code, the fallback where the flag is absent
  field_goal <- if ("is_field_goal" %in% names(pbp)) {
    as.numeric(pbp$is_field_goal) %in% 1
  } else {
    pbp$event_type %in% c("1", "2")
  }
  pbp <- dplyr::mutate(
    pbp,
    shot_zone = dplyr::case_when(
      # Rule 1: non-FG rows → NA
      !.env$field_goal ~ NA_character_,
      # Rule 2: corner 3 — abs(x) >= 220 AND y <= 87.5
      .data$shot_value == 3L & abs(.data$x_legacy) >= 220 & .data$y_legacy <= 87.5 ~ "corner_3",
      # Rule 3: any other 3-pointer
      .data$shot_value == 3L ~ "above_the_break_3",
      # Rule 4: restricted area — at the rim (under 4 ft; see R/shot_rim.R)
      .env$rim ~ "restricted_area",
      # Rule 5: paint (non-RA) — distance < 8 ft AND close to the lane
      .data$shot_distance < 8 & abs(.data$x_legacy) <= 80 ~ "in_the_paint_non_ra",
      # Rule 6: everything else
      TRUE ~ "mid_range"
    )
  )

  pbp
}


# ---------------------------------------------------------------------------
# nba_shot_zones — public API
# ---------------------------------------------------------------------------

#' **Fetch NBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**
#' @name nba_shot_zones
NULL
#' @title
#' **Fetch NBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**
#' @rdname nba_shot_zones
#' @author Saiem Gilani
#' @param game_id A length-1 character string - the ten-character NBA Stats
#'   game identifier (e.g. \code{"0022200001"} for the first game of the
#'   2022-23 regular season).
#' @param ... Reserved for future keyword arguments (currently ignored).
#' @eval .returns_rd("nba_shot_zones", unit = "play-by-play event")
#' @return The table lists the shot columns; all other columns from the V3 PBP schema
#'   ([nba_pbp()]) are also present. Returns a 0-row frame when the game cannot be
#'   fetched (never-raise).
#'
#'   **Shot zone definitions (pbpstats-core aligned):**
#'   * `"corner_3"` - three-point attempt with `abs(x_legacy) >= 220` and
#'     `y_legacy <= 87.5` (baseline corner area).
#'   * `"above_the_break_3"` - all other three-point attempts.
#'   * `"restricted_area"` - two-point attempt at the rim: under 4 ft by the whole-foot
#'     `shot_distance` where it reads 3 or under or 5 or over, else by the exact
#'     `x_legacy`/`y_legacy` distance; with no location, a dunk, layup, tip-in or
#'     finger roll `sub_type` (sportsdataverse-py's shared rim).
#'   * `"in_the_paint_non_ra"` - two-point attempt 4-8 ft from the basket and
#'     within 80 legacy units of the paint center (`abs(x_legacy) <= 80`).
#'   * `"mid_range"` - all remaining two-point attempts.
#' @keywords NBA Lineup Functions
#' @family NBA Lineup Functions
#' @export
#' @details
#' ```r
#'  df <- nba_shot_zones(game_id = "0022200001")
#'  print(table(df$shot_zone, useNA = "ifany"))
#' ```
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#' \donttest{
#'   try({
#'     df <- nba_shot_zones(game_id = "0022200001")
#'     print(df[!is.na(df$shot_zone), c("shot_distance", "shot_zone")])
#'   })
#' }
nba_shot_zones <- function(game_id, ...) {
  game_id <- pad_id(game_id)
  pbp <- nba_pbp(game_id = game_id, on_court = FALSE, version = "v3")
  .add_shot_zones(pbp) |>
    dplyr::as_tibble() |>
    janitor::clean_names() |>
    make_hoopR_data("NBA Shot Zones", Sys.time())
}
