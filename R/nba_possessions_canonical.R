.nba_pc_needed <- c(
  "game_id", "period", "start_order_index", "end_order_index", "start_seconds_remaining", "end_seconds_remaining",
  "offense_team_id"
)
.nba_pc_added <- c(
  "home_team_id", "away_team_id", "is_home_offense", "start_score_off", "start_score_def", "duration_seconds",
  "is_assisted", "first_shot_type"
)
.nba_pc_lineup <- c(paste0("off_player_", 1:5, "_id"), paste0("def_player_", 1:5, "_id"))

## a field-goal attempt's `sub_type` in the classes the current (2025+) NCAA release gives `first_shot_type`: every
## alley-oop and tip dunk a Dunk, a tip-in (a "Tip Shot" to 2016) a Layup; NA on other rows, a Heave among them
.nba_shot_class <- function(action_type, sub_type, shot_value) {
  attempt <- trimws(as.character(action_type), whitespace = "[\\h\\v]") %in% c("Made Shot", "Missed Shot")
  kind <- tolower(as.character(sub_type))
  has <- function(pattern) grepl(pattern, kind) & !is.na(kind)
  value <- suppressWarnings(as.numeric(as.character(shot_value)))
  data.table::fcase(
    !attempt, NA_character_,
    has("dunk|alley oop"), "Dunk",
    has("hook"), "Hook",
    has("layup|finger roll|tip"), "Layup",
    value %in% 3, "Three Point Jumper",
    value %in% 2, "Two Point Jumper",
    default = NA_character_
  )
}

## per possession start: each side's score before its first row and whether the offense had an assisted basket;
## per game, its teams; per (game, period), its opening clock
.nba_possession_context <- function(possessions, pbp) {
  rows <- nba_pbp_canonical(as.data.frame(pbp)[.nba_canonical_needed])
  game <- as.character(rows$game_id)
  ord <- .nba_id(rows$order_index)
  o <- order(game, ord)
  # the score after the row before: the score before this one
  before <- function(col) {
    prev <- integer(length(o))
    prev[o] <- .ncaa_lag_by(as.integer(rows[[col]][o]), game[o])
    prev[is.na(prev)] <- 0L
    prev
  }
  assisted <- trimws(as.character(rows$action_type), whitespace = "[\\h\\v]") %in% "Made Shot" & !is.na(rows$assist_player_name)
  start <- .nba_id(possessions$start_order_index)
  end <- .nba_id(possessions$end_order_index)
  lengths <- ifelse(is.na(start) | is.na(end) | end < start, 0L, end - start + 1L)
  idx <- rep(seq_along(start), lengths)
  cover <- data.table::data.table(
    game_id = as.character(possessions$game_id)[idx],
    poss = start[idx],
    offense = .nba_id(possessions$offense_team_id)[idx],
    order_index = as.integer(unlist(Map(function(s, n) seq.int(s, length.out = n), start[lengths > 0],
                                        lengths[lengths > 0])))
  )
  if (anyDuplicated(cover[, c("game_id", "order_index")])) {
    cli::cli_abort("nba_possessions_canonical: two possessions of a game cover the same order_index")
  }
  at <- match(paste(cover$game_id, cover$order_index), paste(game, ord))
  cover <- cover[!is.na(at)]
  at <- at[!is.na(at)]
  # plain assignment: codetools checks a multi-argument `:=` call against rlang's two-argument `:=`, imported in
  # R/utils.R (an R CMD check NOTE)
  cover$ord <- ord[at]
  cover$h <- before("home_score")[at]
  cover$a <- before("away_score")[at]
  own <- (.nba_id(rows$team_id)[at] == cover$offense) %in% TRUE
  cover$assisted <- assisted[at] & (.nba_id(rows$team_id)[at] == cover$offense)
  # the offense's first field-goal attempt (an NBA range can run one row onto the defense's next shot)
  cover$shot <- data.table::fifelse(own, .nba_shot_class(rows$action_type, rows$sub_type, rows$shot_value)[at],
                                    NA_character_)
  ctx <- cover[order(ord), list(h0 = h[1], a0 = a[1], is_assisted = any(assisted, na.rm = TRUE),
                                first_shot_type = shot[!is.na(shot)][1]),
               by = c("game_id", "poss")]
  teams <- data.table::data.table(game_id = game, home = rows$home_team_id, away = rows$away_team_id)[
    , list(home = home[!is.na(home)][1], away = away[!is.na(away)][1]), by = "game_id"]
  opens <- data.table::data.table(
    game_id = as.character(pbp$game_id), period = .nba_id(pbp$period),
    open = suppressWarnings(as.numeric(pbp$seconds_remaining))
  )[, list(open = if (all(is.na(open))) NA_real_ else max(open, na.rm = TRUE)), by = c("game_id", "period")]
  list(ctx = ctx, teams = teams, opens = opens)
}

#' **Add the NCAA possessions view's remaining columns to NBA Stats possessions**
#'
#' @description
#' The NBA and WNBA possessions releases ([load_nba_stats_possessions()]) already carry most of the canonical
#' possession columns: the offense and defense ids, the order range and clock, the offense's box,
#' `is_second_chance` and `number_in_period`. [ncaa_possessions_canonical()] gives the NCAA release the same names,
#' and this adds the rest, so one consumer reads every league under one set of names. It is the R port of
#' `sportsdataverse-py`'s `nba_possessions_canonical()`, and gives the same values on the same rows.
#'
#' * `home_team_id` / `away_team_id` and `is_home_offense`.
#' * `start_score_off` / `start_score_def`: each side's score before the possession's first row (the release's
#'   running score, carried forward by [nba_pbp_canonical()]).
#' * `duration_seconds`: the clock from the change of possession (the previous possession's end, or the period's
#'   start for its first) to its end, as the NCAA's `last_event_time`. `start_seconds_remaining` is the first row's
#'   clock, which can come later.
#' * `is_assisted`: a basket by the offense with an assister.
#' * `first_shot_type`: the offense's first field-goal attempt, in the classes the current NCAA release gives its
#'   own `first_shot_type` (`Three Point Jumper`, `Two Point Jumper`, `Layup`, `Dunk`, `Hook`; an alley-oop is a
#'   `Dunk`, a tip-in a `Layup`; a `Heave`, as in the release's `fg3a`, and a jumper without a `shot_value` are not
#'   counted, so the next attempt is the first); `NA` when the offense has no counted attempt.
#' * When the possessions carry the release's `off_player_n` / `def_player_n` slots, the same ids as
#'   `off_player_n_id` / `def_player_n_id`.
#'
#' The WNBA release has no `seconds_to_first_shot`, `is_transition` or `is_garbage_time`; they come as `NA`. The
#' player ids are integers here and characters in the NCAA view, so convert them before binding leagues.
#' `is_second_chance` is the release's own flag, which also needs the offensive rebound to extend the possession: it
#' is `FALSE` on a few possessions with `oreb > 0`, where the NCAA view's `oreb > 0` is `TRUE`.
#'
#' @param possessions A data frame of [load_nba_stats_possessions()] rows.
#' @param pbp A data frame of [load_nba_stats_pbp()] rows of the same games and build, every row of each game: the
#'   order range joins the two, as in [nba_pbp_possession_flags()].
#' @eval .returns_rd("nba_possessions_canonical", class = "data frame")
#' @return The input's own columns come first, in its row order; the table lists the columns appended after them (a
#'   column of the same name is replaced). A possession whose range holds no play-by-play row has `NA` scores,
#'   `is_assisted` and `first_shot_type`; one whose side neither team id decides has `NA` `is_home_offense` and scores.
#' @export
#' @family canonical play-by-play functions
#' @examplesIf interactive()
#' # Downloads a season of possessions and of play-by-play.
#' poss <- load_nba_stats_possessions(2025)
#' pbp <- load_nba_stats_pbp(2025)
#' game <- poss$game_id[1]
#' poss <- nba_possessions_canonical(poss[poss$game_id == game, ], pbp[pbp$game_id == game, ])
#' tapply(poss$points, poss$is_home_offense, mean)
nba_possessions_canonical <- function(possessions, pbp) {
  checks <- list(
    possessions = list(possessions, .nba_pc_needed),
    pbp = list(pbp, c(.nba_canonical_needed, "period", "seconds_remaining"))
  )
  for (label in names(checks)) {
    missing <- setdiff(checks[[label]][[2]], names(checks[[label]][[1]]))
    if (length(missing)) cli::cli_abort("nba_possessions_canonical: {label} is missing column(s) {.val {missing}}")
  }
  if (!identical(class(possessions$game_id), class(pbp$game_id))) {
    cli::cli_abort(paste(
      "nba_possessions_canonical: game_id types differ, possessions {.cls {class(possessions$game_id)}}",
      "vs pbp {.cls {class(pbp$game_id)}}"
    ))
  }
  lineups <- all(c(.nba_canonical_off, .nba_canonical_def) %in% names(possessions))
  context <- .nba_possession_context(possessions, pbp)
  game <- as.character(possessions$game_id)
  poss <- .nba_id(possessions$start_order_index)
  period <- .nba_id(possessions$period)
  at <- match(paste(game, poss), paste(context$ctx$game_id, context$ctx$poss))
  team_at <- match(game, context$teams$game_id)
  home_id <- context$teams$home[team_at]
  away_id <- context$teams$away[team_at]
  offense <- .nba_id(possessions$offense_team_id)
  # the side either team id decides; NA only when neither does
  home_off <- ifelse((offense == home_id) %in% TRUE, TRUE, ifelse((offense == away_id) %in% TRUE, FALSE, NA))
  h0 <- context$ctx$h0[at]
  a0 <- context$ctx$a0[at]
  # from the change of possession: the previous possession's end in the period, or the period's opening clock
  end_clock <- as.numeric(possessions$end_seconds_remaining)
  o <- order(game, period, poss)
  group <- paste(game, period)[o]
  prev_end <- numeric(length(o))
  prev_end[o] <- .ncaa_lag_by(end_clock[o], group)
  # a null period has no opening clock (a polars join never matches a null key)
  opening <- context$opens$open[match(paste(game, period), paste(context$opens$game_id, context$opens$period))]
  opening[is.na(period)] <- NA_real_
  added <- list(
    home_team_id = home_id,
    away_team_id = away_id,
    is_home_offense = home_off,
    # NA where the side is unknown, never the other side's score
    start_score_off = data.table::fifelse(home_off, h0, a0),
    start_score_def = data.table::fifelse(home_off, a0, h0),
    # none without a start (sorted last, such a possession is no other one's previous)
    duration_seconds = data.table::fifelse(
      is.na(poss), NA_real_, data.table::fifelse(is.na(prev_end), opening, prev_end) - end_clock
    ),
    is_assisted = context$ctx$is_assisted[at],
    first_shot_type = context$ctx$first_shot_type[at]
  )
  if (lineups) {
    for (slot in c(.nba_canonical_off, .nba_canonical_def)) added[[paste0(slot, "_id")]] <- .nba_id(possessions[[slot]])
  }
  fill <- list(seconds_to_first_shot = NA_real_, is_transition = NA, is_garbage_time = NA)
  fill <- lapply(fill[setdiff(names(fill), names(possessions))], rep, length.out = nrow(possessions))
  .nba_append(possessions, c(fill, added))
}
