.ncaa_poss_needed <- c(
  "contest_id", "period", "poss_num", "poss_team", "home", "away", "home_espn_team_id", "away_espn_team_id",
  "is_assisted", "is_transition", "is_garbage_time", "first_shot_time", "last_event_time",
  paste0("home_", 1:5, "_player_id"), paste0("away_", 1:5, "_player_id")
)
.ncaa_poss_pbp_needed <- c("event_team", "shot_value", "home_score", "away_score", "period")
.ncaa_poss_added <- c(
  "game_id", "possession_number", "number_in_period", "home_team_id", "away_team_id", "offense_team_id",
  "defense_team_id", "is_home_offense", paste0("off_player_", 1:5, "_id"), paste0("def_player_", 1:5, "_id"),
  "start_order_index", "end_order_index", "start_seconds_remaining", "end_seconds_remaining", "duration_seconds",
  "seconds_to_first_shot", "start_score_off", "start_score_def", "points", "fg2a", "fg2m", "fg3a", "fg3m", "fta",
  "ftm", "oreb", "dreb", "tov", "is_second_chance", "is_transition", "is_garbage_time", "is_assisted"
)

## `x` shifted one row down within each group, the rows taken in the order given
.ncaa_lag_by <- function(x, group) {
  if (!length(x)) return(x)
  out <- c(x[1][NA], x[-length(x)])
  out[c(TRUE, group[-1] != group[-length(group)])] <- x[1][NA]
  out
}

## the last non-NA value so far within each group, the rows taken in the order given
.ncaa_locf_by <- function(x, group) {
  dt <- data.table::data.table(g = group, i = seq_along(x), v = x)
  if (is.character(x)) {
    idx <- ifelse(is.na(x), NA_integer_, seq_along(x))
    dt$v <- idx
    filled <- dt[, v := data.table::nafill(v, type = "locf"), by = "g"]$v
    return(x[filled])
  }
  dt[, v := data.table::nafill(as.numeric(v), type = "locf"), by = "g"]$v
}

## the rebounds of column `col` the next possession's rows hold that end or extend this possession (0 otherwise): the
## next possession must be the other team's, in the same period and numbered next, and this one must have a miss to
## end or extend and no defensive rebound of its own. `box` is sorted by (contest_id, poss_num)
.ncaa_filed_next_credit <- function(box, col = "dreb_next") {
  following <- function(x) rev(.ncaa_lag_by(rev(x), rev(box$contest_id)))
  ok <- (following(box$poss_team_first) != box$poss_team_first) %in% TRUE &
    (following(box$period) == box$period) %in% TRUE &
    (following(box$poss_num) - box$poss_num == 1) %in% TRUE & box$missed %in% TRUE & box$dreb %in% 0L
  data.table::fifelse(ok, data.table::fcoalesce(following(box[[col]]), 0L), 0L)
}

## per (contest_id, poss_num): the order range, the clock, the score before it and the offense's box
.ncaa_possession_box <- function(pbp) {
  # only the columns read below, not the whole frame (about 140 columns a row)
  rows <- .ncaa_canonical_columns(pbp, slots = FALSE)
  own <- intersect(c("event_type", "event_team", "poss_team", "shot_value", "event_result", "home_score", "away_score",
                     "home", "period", "ft_number", "ft_attempts"), names(pbp))
  rows[own] <- lapply(own, function(col) pbp[[col]])
  contest <- as.character(pbp$contest_id)
  # the C locale's order: which contest comes first does not matter, and collating a season of ids is slow
  o <- order(contest, rows$order_index, method = "radix")
  if (is.unsorted(o)) {
    rows <- lapply(rows, function(x) x[o])
    contest <- contest[o]
  }
  et <- as.character(rows$event_type)
  event_team <- as.character(rows$event_team)
  poss_team <- as.character(rows$poss_team)
  offense <- (event_team == poss_team) %in% TRUE
  defense <- (event_team != poss_team) %in% TRUE
  value <- suppressWarnings(as.integer(rows$shot_value))
  made <- as.character(rows$event_result) %in% "made"
  # the score after the row before, carried past any scoreless row
  before <- function(col) {
    carried <- .ncaa_locf_by(as.numeric(rows[[col]]), contest)
    prev <- .ncaa_lag_by(carried, contest)
    prev[is.na(prev)] <- 0
    prev
  }
  h0 <- before("home_score")
  a0 <- before("away_score")
  home_off <- poss_team == as.character(rows$home)
  # a team rebound the shooting team takes after its own missed shot (looking past substitutions, timeouts,
  # blocks, steals and fouls), not at the period's buzzer
  aside <- rows$is_substitution | rows$is_timeout | rows$is_foul | et %in% c("Blocked Shot", "Steal", "Draw Foul")
  missed_by <- ifelse(aside, NA_character_, ifelse(rows$is_missed_shot, event_team, ""))
  last_missed_by <- .ncaa_locf_by(.ncaa_lag_by(missed_by, contest), contest)
  buzzer <- (rows$seconds_remaining == 0) %in% TRUE
  deadball <- et %in% "Deadball Rebound" & !buzzer
  deadball_oreb <- deadball & (last_missed_by == event_team) %in% TRUE
  # the other team's after that miss is a defensive rebound, as the NBA builder credits team rebounds to both sides
  deadball_dreb <- deadball & (last_missed_by != event_team) %in% TRUE & (last_missed_by != "") %in% TRUE
  # a missed field goal or free throw (a free throw with no result is no miss, as polars' null comparison); a live
  # one is one a rebound can take: not a free throw with another to come (a dead ball). With no free-throw numbers
  # (the releases before 2016) every miss is live
  miss <- (rows$is_missed_shot | (rows$is_free_throw & !made & !is.na(rows$event_result))) %in% TRUE
  live_miss <- miss
  if (all(c("ft_number", "ft_attempts") %in% names(rows))) {
    ft_n <- suppressWarnings(as.integer(as.character(rows$ft_number)))
    ft_of <- suppressWarnings(as.integer(as.character(rows$ft_attempts)))
    live_miss <- miss & !(rows$is_free_throw & ft_n < ft_of) %in% TRUE
  }
  # the team of the last live miss before the row (an offensive rebound rebounds its own); a miss with no team,
  # live or not, breaks the chain
  miss_team <- ifelse(miss & is.na(event_team), "", ifelse(live_miss, event_team, NA_character_))
  last_miss_team <- .ncaa_locf_by(.ncaa_lag_by(miss_team, contest), contest)
  dt <- data.table::data.table(
    contest_id = contest,
    poss_num = rows$possession_number,
    period = suppressWarnings(as.integer(rows$period)),
    order_index = rows$order_index,
    seconds_remaining = rows$seconds_remaining,
    off_before = ifelse(home_off %in% TRUE, h0, ifelse(home_off %in% FALSE, a0, NA)),
    def_before = ifelse(home_off %in% TRUE, a0, ifelse(home_off %in% FALSE, h0, NA)),
    fg2m = rows$is_made_shot & value %in% 2L & offense,
    fg2a = rows$is_field_goal & value %in% 2L & offense,
    fg3m = rows$is_made_shot & value %in% 3L & offense,
    fg3a = rows$is_field_goal & value %in% 3L & offense,
    ftm = rows$is_free_throw & made & offense,
    fta = rows$is_free_throw & offense,
    oreb = (et %in% "Offensive Rebound" | deadball_oreb) & offense,
    dreb = (et %in% "Defensive Rebound" | deadball_dreb) & defense,
    # a defensive rebound filed under the rebounder's own (new) possession ended the one before it
    dreb_next = et %in% "Defensive Rebound" & offense,
    # an offensive rebound filed under the other team's possession, after the rebounder's own live miss, extended
    # the one before it
    oreb_next = et %in% "Offensive Rebound" & defense & (last_miss_team == event_team) %in% TRUE,
    # a missed field goal or free throw by the offense: a rebound has a miss to end
    missed = miss & offense,
    live_missed = live_miss & offense,
    poss_team_first = poss_team,
    tov = rows$is_turnover & offense,
    # the offense's own plays, a field goal with no shot_value included: the onward move needs none
    acts = (rows$is_field_goal | rows$is_free_throw | rows$is_turnover) %in% TRUE & offense
  )
  # every column is one plain first, last or sum of a column, which data.table computes over all groups at once
  if (anyNA(dt$poss_num)) dt <- dt[!is.na(dt$poss_num)]
  box <- dt[, list(
    period = period[1],
    start_order_index = order_index[1],
    end_order_index = data.table::last(order_index),
    start_seconds_remaining = seconds_remaining[1],
    end_seconds_remaining = data.table::last(seconds_remaining),
    start_score_off = off_before[1],
    start_score_def = def_before[1],
    fg2m = sum(fg2m), fg2a = sum(fg2a), fg3m = sum(fg3m), fg3a = sum(fg3a),
    ftm = sum(ftm), fta = sum(fta), oreb = sum(oreb), dreb = sum(dreb), dreb_next = sum(dreb_next),
    oreb_next = sum(oreb_next), tov = sum(tov), acts = sum(acts),
    poss_team_first = poss_team_first[1], missed = sum(missed), nmiss = sum(live_missed)
  ), by = c("contest_id", "poss_num")]
  box$start_score_off <- as.integer(box$start_score_off)
  box$start_score_def <- as.integer(box$start_score_def)
  box$missed <- box$missed > 0L
  box <- box[order(box$contest_id, box$poss_num, method = "radix")]
  # both credits read the box before either is added (a possession can have both, each filed late)
  dreb_credit <- .ncaa_filed_next_credit(box)
  # an offensive rebound needs a live miss of this possession left to rebound: at most its unrebounded live misses
  oreb_credit <- pmin(.ncaa_filed_next_credit(box, "oreb_next"), pmax(box$nmiss - box$oreb, 0L))
  # when the next possession has no shot, free throw or turnover of its own (the release splitting the rebounder's
  # possession in three around the rebound row) and the one after it is the rebounder's, in the same period and
  # numbered next, the offensive rebound goes on to that one, where its second chance is played
  ahead <- function(x, k) {
    for (i in seq_len(k)) x <- rev(.ncaa_lag_by(rev(x), rev(box$contest_id)))
    x
  }
  behind <- function(x, k) {
    for (i in seq_len(k)) x <- .ncaa_lag_by(x, box$contest_id)
    x
  }
  acts <- box$acts
  onward <- oreb_credit > 0 & (ahead(acts, 1) == 0) %in% TRUE &
    (ahead(box$poss_team_first, 2) == box$poss_team_first) %in% TRUE & (ahead(box$period, 2) == box$period) %in% TRUE &
    (ahead(box$poss_num, 2) - box$poss_num == 2) %in% TRUE
  moved <- data.table::fifelse(onward, oreb_credit, 0L)
  box$dreb <- box$dreb + dreb_credit
  box$oreb <- box$oreb + oreb_credit - moved + data.table::fcoalesce(behind(moved, 2), 0L)
  box$dreb_next <- NULL
  box$oreb_next <- NULL
  box$nmiss <- NULL
  box$acts <- NULL
  box$poss_team_first <- NULL
  box$missed <- NULL
  # the possession's place in its period, from the whole contest's play-by-play (not the possessions given)
  # (the box is in possession order, one row each)
  box$number_in_period <- data.table::rowid(box$contest_id, box$period)
  box
}

#' **Add the NBA possessions release's columns to NCAA men's possessions**
#'
#' @description
#' The NBA release ([load_nba_stats_possessions()]) carries each possession's offense and defense, its order range
#' and clock, its box and Boolean flags; the NCAA one ([load_ncaa_mbb_possessions()]) has the possession team by
#' name, 0/1 flags and no box. This gives the NCAA rows the NBA names, from the possessions release and its
#' play-by-play. It is the R port of `sportsdataverse-py`'s `ncaa_possessions_canonical()`, and gives the same
#' values on the same rows.
#'
#' * The ids as ESPN team ids (`NA` for a non-Division I team, which has none) and the players by role.
#' * From the play-by-play: the order range and clock, each side's score before the possession, and the
#'   offense's box. `points` is the offense's own (`2 * fg2m + 3 * fg3m + ftm`); the release's `pts` also counts
#'   the few defense points its play-by-play files under the possession.
#' * `is_second_chance` is `oreb > 0`. A team rebound the shooting team takes after its own missed shot is logged
#'   `Deadball Rebound`; it counts, except at the period's buzzer or after a free throw. The defense's after the
#'   offense's missed field goal counts in `dreb`, and so does a defensive rebound filed under the rebounder's next
#'   possession, in the possession before (when that is the other team's, just before in the same period, with a miss
#'   and no defensive rebound of its own). An offensive rebound filed under the other team's next possession counts in
#'   `oreb` of the possession before, under the same conditions, when the last live miss (not a free throw with
#'   another to come) was the rebounder's and that possession has a live miss left to rebound; when the next
#'   possession has no shot, free throw or turnover of its own (a foul or substitution does not count) and the one
#'   after it is the rebounder's (same period, numbered next), it counts in that one, where the second chance is
#'   played. With no free-throw numbers (before 2016) every miss is live.
#' * `duration_seconds` and `seconds_to_first_shot` count from the change of possession; `start_seconds_remaining`
#'   is the first play-by-play row's clock, which can be later.
#'
#' @param possessions A data frame of [load_ncaa_mbb_possessions()] rows.
#' @param pbp A data frame of [load_ncaa_mbb_pbp()] rows of the same contests and build, whole contests in the
#'   release's row order.
#' @eval .returns_rd("ncaa_possessions_canonical", class = "data frame")
#' @return The input's own columns come first, unchanged (the 0/1 flags move to the end as logicals); the table
#'   lists the columns appended after them.
#' @export
#' @family canonical play-by-play functions
#' @examplesIf interactive()
#' # Downloads a season of possessions and of play-by-play.
#' poss <- load_ncaa_mbb_possessions(2026)
#' pbp <- load_ncaa_mbb_pbp(2026)
#' game <- poss$contest_id[1]
#' poss <- ncaa_possessions_canonical(poss[poss$contest_id == game, ], pbp[pbp$contest_id == game, ])
#' mean(poss$points)
ncaa_possessions_canonical <- function(possessions, pbp) {
  checks <- list(
    possessions = list(possessions, .ncaa_poss_needed),
    pbp = list(pbp, c(.ncaa_canonical_needed, .ncaa_poss_pbp_needed))
  )
  for (label in names(checks)) {
    missing <- setdiff(checks[[label]][[2]], names(checks[[label]][[1]]))
    if (length(missing)) cli::cli_abort("ncaa_possessions_canonical: {label} is missing column(s) {.val {missing}}")
  }
  if (!identical(class(possessions$contest_id), class(pbp$contest_id))) {
    cli::cli_abort(paste(
      "ncaa_possessions_canonical: contest_id types differ, possessions {.cls {class(possessions$contest_id)}}",
      "vs pbp {.cls {class(pbp$contest_id)}}"
    ))
  }
  box <- .ncaa_possession_box(pbp)
  at <- match(paste(as.character(possessions$contest_id), possessions$poss_num),
              paste(box$contest_id, box$poss_num))
  b <- function(col) box[[col]][at]
  home_off <- as.character(possessions$poss_team) == as.character(possessions$home)
  home_ball <- home_off %in% TRUE
  away_ball <- home_off %in% FALSE
  home_id <- suppressWarnings(as.integer(as.character(possessions$home_espn_team_id)))
  away_id <- suppressWarnings(as.integer(as.character(possessions$away_espn_team_id)))
  pick <- function(when_home, when_away) {
    out <- rep(NA, length(home_off))
    out[home_ball] <- when_home[home_ball]
    out[away_ball] <- when_away[away_ball]
    out
  }
  added <- list(
    game_id = as.character(possessions$contest_id),
    possession_number = as.integer(possessions$poss_num),
    number_in_period = b("number_in_period"),
    home_team_id = home_id,
    away_team_id = away_id,
    offense_team_id = as.integer(pick(home_id, away_id)),
    defense_team_id = as.integer(pick(away_id, home_id)),
    is_home_offense = home_off
  )
  for (role in c("off", "def")) {
    own <- if (role == "off") "home" else "away"
    other <- if (role == "off") "away" else "home"
    for (n in 1:5) {
      added[[paste0(role, "_player_", n, "_id")]] <- as.character(pick(
        as.character(possessions[[paste0(own, "_", n, "_player_id")]]),
        as.character(possessions[[paste0(other, "_", n, "_player_id")]])
      ))
    }
  }
  box_cols <- c("start_order_index", "end_order_index", "start_seconds_remaining", "end_seconds_remaining")
  for (col in box_cols) added[[col]] <- b(col)
  added$duration_seconds <- as.numeric(possessions$last_event_time)
  added$seconds_to_first_shot <- as.numeric(possessions$first_shot_time)
  added$start_score_off <- b("start_score_off")
  added$start_score_def <- b("start_score_def")
  added$points <- 2L * b("fg2m") + 3L * b("fg3m") + b("ftm")
  for (col in c("fg2a", "fg2m", "fg3a", "fg3m", "fta", "ftm", "oreb", "dreb", "tov")) added[[col]] <- b(col)
  added$is_second_chance <- b("oreb") > 0
  added$is_transition <- as.numeric(possessions$is_transition) > 0
  added$is_garbage_time <- as.numeric(possessions$is_garbage_time) > 0
  added$is_assisted <- as.numeric(possessions$is_assisted) > 0
  .nba_append(possessions, added[.ncaa_poss_added])
}
