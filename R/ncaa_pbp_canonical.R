.ncaa_canonical_slots <- 1:5
.ncaa_canonical_rebounds <- c("Offensive Rebound", "Defensive Rebound", "Deadball Rebound")
.ncaa_canonical_subs <- c("Enters Game", "Leaves Game")
.ncaa_canonical_needed <- c(
  "contest_id", "clock", "poss_num", "poss_team", "home", "away",
  "home_espn_team_id", "away_espn_team_id", "event_type", "event_result",
  paste0("home_", .ncaa_canonical_slots, "_player_id"),
  paste0("away_", .ncaa_canonical_slots, "_player_id")
)

#' **Add the canonical cross-league columns to NCAA men's play-by-play**
#'
#' @description
#' Adds, without touching an existing column, the names the NBA play-by-play already uses, so one consumer
#' reads both leagues. This is the R port of `sportsdataverse-py`'s `ncaa_pbp_canonical()`, and gives the same
#' values on the same rows.
#'
#' The offense is the possession team (`poss_team`), so a defensive rebound belongs to the possession it
#' ends; a row with no `poss_team` has no offense, defense or player slots. A shot is a row with a `made` /
#' `missed` result that is not a free throw. `is_foul` marks the fouler's row (`Commits Foul`), not the fouled
#' player's `Draw Foul` row, so a foul counts once. The release already carries the play-description tags
#' (`is_fastbreak`, `is_paint`, `assist_player`, ...), so they are left as they are.
#'
#' @param pbp A data frame of [load_ncaa_mbb_pbp()] rows: whole contests in the release's row order
#'   (`order_index` numbers the rows as given).
#' @eval .returns_rd("ncaa_pbp_canonical", class = "data frame")
#' @return The input's own columns come first, unchanged; the table lists the columns appended after them (a
#'   column of the same name is replaced in place).
#' @export
#' @family canonical play-by-play functions
#' @examplesIf interactive()
#' # Downloads a season of play-by-play.
#' pbp <- load_ncaa_mbb_pbp(2026)
#' pbp <- ncaa_pbp_canonical(pbp[pbp$contest_id == pbp$contest_id[1], ])
#' table(pbp$is_field_goal, pbp$is_home_offense)
ncaa_pbp_canonical <- function(pbp) {
  missing <- setdiff(.ncaa_canonical_needed, names(pbp))
  if (length(missing) > 0) {
    cli::cli_abort("ncaa_pbp_canonical: missing column(s) {.val {missing}}")
  }
  added <- .ncaa_canonical_columns(pbp)
  out <- pbp
  for (name in names(added)) out[[name]] <- added[[name]]
  out
}

## the columns ncaa_pbp_canonical() appends, as a named list; `slots = FALSE` leaves out the ten player slots, which
## the possession box does not read
.ncaa_canonical_columns <- function(pbp, slots = TRUE) {
  etype <- as.character(pbp$event_type)
  result <- as.character(pbp$event_result)
  home_off <- as.character(pbp$poss_team) == as.character(pbp$home)
  home_ball <- home_off %in% TRUE
  away_ball <- home_off %in% FALSE
  home_id <- suppressWarnings(as.integer(as.character(pbp$home_espn_team_id)))
  away_id <- suppressWarnings(as.integer(as.character(pbp$away_espn_team_id)))
  # a season repeats a few thousand clocks and a few dozen event types: each distinct string is read once
  clock <- as.character(pbp$clock)
  clocks <- unique(clock)
  mins <- suppressWarnings(as.numeric(stringr::str_match(clocks, "^(\\d+):")[, 2]))
  secs <- suppressWarnings(as.numeric(stringr::str_match(clocks, ":(\\d+(?:\\.\\d+)?)$")[, 2]))
  etypes <- unique(etype)
  type_has <- function(pattern) (stringr::str_detect(etypes, pattern) %in% TRUE)[match(etype, etypes)]
  is_fg <- result %in% c("made", "missed") & !(etype %in% "Free Throw")
  pick <- function(when_home, when_away) {
    out <- rep(NA, length(home_off))
    out[home_ball] <- when_home[home_ball]
    out[away_ball] <- when_away[away_ball]
    out
  }
  added <- list(
    order_index = data.table::rowid(as.character(pbp$contest_id)),
    possession_number = as.integer(pbp$poss_num),
    seconds_remaining = (mins * 60 + secs)[match(clock, clocks)],
    home_team_id = home_id,
    away_team_id = away_id,
    offense_team_id = as.integer(pick(home_id, away_id)),
    defense_team_id = as.integer(pick(away_id, home_id)),
    is_home_offense = home_off
  )
  for (role in if (slots) c("off", "def")) {
    own <- if (role == "off") "home" else "away"
    other <- if (role == "off") "away" else "home"
    for (n in .ncaa_canonical_slots) {
      added[[paste0(role, "_player_", n, "_id")]] <- as.character(pick(
        as.character(pbp[[paste0(own, "_", n, "_player_id")]]),
        as.character(pbp[[paste0(other, "_", n, "_player_id")]])
      ))
    }
  }
  c(added, list(
    is_field_goal = is_fg,
    is_made_shot = is_fg & result %in% "made",
    is_missed_shot = is_fg & result %in% "missed",
    is_free_throw = etype %in% "Free Throw",
    is_rebound = etype %in% .ncaa_canonical_rebounds,
    is_turnover = etype %in% "Turnover",
    is_foul = etype %in% "Commits Foul",
    is_substitution = etype %in% .ncaa_canonical_subs,
    is_jump_ball = type_has(stringr::regex("jumpball", ignore_case = TRUE)),
    is_timeout = type_has("Timeout")
  ))
}
