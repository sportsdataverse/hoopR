.nba_poss_needed <- c("offense_team_id", "defense_team_id", "is_transition", "is_garbage_time", "period", "tov")
.nba_poss_added <- c(
  "offense_team_id", "defense_team_id", "is_transition", "is_garbage_time", "is_second_chance", "is_from_turnover"
)

## forward-fill `x` within each `group`, in `ord` order (the input order kept)
.nba_ffill_by <- function(x, group, ord) {
  o <- order(group, ord)
  v <- as.integer(x[o])
  filled <- data.table::data.table(g = group[o], v = v)[, v := data.table::nafill(v, type = "locf"), by = "g"]$v
  out <- integer(length(x))
  out[o] <- filled
  out
}

## one row per (game_id, order_index) a possession covers, with its offense, defense and flags
.nba_possession_cover <- function(possessions, number) {
  start <- .nba_id(possessions$start_order_index)
  end <- .nba_id(possessions$end_order_index)
  width <- end - start
  if (length(width) && any(!is.na(width)) && (min(width, na.rm = TRUE) < 0 || max(width, na.rm = TRUE) > 2000)) {
    cli::cli_abort("nba_pbp_possession_flags: a possession's order range is invalid")
  }
  offense <- .nba_id(possessions$offense_team_id)
  period <- .nba_id(possessions$period)
  tov <- .nba_id(possessions$tov)
  tov[is.na(tov)] <- 0L
  # a possession right after one that ended on the other side's turnover, in the same period
  o <- order(as.character(possessions$game_id), period, start)
  same <- c(FALSE, (as.character(possessions$game_id)[o][-1] == as.character(possessions$game_id)[o][-length(o)]) &
                     (period[o][-1] == period[o][-length(o)]) %in% TRUE)
  prev_tov <- c(FALSE, (tov[o] > 0)[-length(o)])
  prev_off <- c(NA, offense[o][-length(o)])
  after <- (same & prev_tov & prev_off != offense[o]) %in% TRUE
  after_tov <- logical(length(o))
  after_tov[o] <- after
  lengths <- ifelse(is.na(width), 0L, width + 1L)
  idx <- rep(seq_along(start), lengths)
  cover <- data.table::data.table(
    game_id = as.character(possessions$game_id)[idx],
    order_index = as.integer(unlist(Map(function(s, n) if (n > 0) seq.int(s, length.out = n) else integer(0), start, lengths))),
    offense_team_id = offense[idx],
    defense_team_id = .nba_id(possessions$defense_team_id)[idx],
    is_transition = as.logical(possessions$is_transition)[idx],
    is_garbage_time = as.logical(possessions$is_garbage_time)[idx],
    poss = start[idx],
    after_tov = after_tov[idx]
  )
  if (number) cover$number <- .nba_id(possessions$possession_number)[idx]
  if (anyDuplicated(cover[, c("game_id", "order_index")])) {
    cli::cli_abort("nba_pbp_possession_flags: two possessions of a game cover the same order_index")
  }
  cover
}

#' **Add each play's possession offense, defense and flags to NBA Stats play-by-play**
#'
#' @description
#' The NCAA play-by-play carries its possession team, `is_transition` and `is_garbage_time` on every row; the NBA
#' and WNBA releases keep them on [load_nba_stats_possessions()]. This gives each play-by-play row the possession
#' whose `start_order_index`..`end_order_index` holds its `order_index`, and the NCAA's event-level scoring tags.
#' It is the R port of `sportsdataverse-py`'s `nba_pbp_possession_flags()`, and gives the same values on the same
#' rows.
#'
#' * `is_second_chance`: the offense's shot or free throw after a rebound by the offense earlier in the same
#'   possession. A team rebound counts, on the side its `location` names; a rebound after a free throw that leaves
#'   the ball dead (not the last of its trip, or technical or flagrant) does not.
#' * `is_from_turnover`: the offense's shot or free throw in a possession that follows the other side's possession
#'   ending on a turnover, in the same period.
#'
#' A row no possession covers (period rows, and a few replay, substitution, timeout and foul rows) gets `NA`.
#'
#' @param pbp A data frame of [load_nba_stats_pbp()] rows, every row of each game.
#' @param possessions A data frame of [load_nba_stats_possessions()] rows of the same games and build: a pbp from
#'   one rebuild and possessions from another assign rows to the wrong possessions, which the NBA's
#'   `possession_number` catches (an error).
#' @eval .returns_rd("nba_pbp_possession_flags", class = "data frame")
#' @return The input's own columns come first, unchanged; the table lists the columns appended after them (a
#'   column of the same name is replaced).
#' @export
#' @family canonical play-by-play functions
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and of possessions.
#' pbp <- load_nba_stats_pbp(2025)
#' poss <- load_nba_stats_possessions(2025)
#' game <- pbp$game_id[1]
#' pbp <- nba_pbp_possession_flags(pbp[pbp$game_id == game, ], poss[poss$game_id == game, ])
#' table(pbp$is_second_chance, pbp$is_transition)
nba_pbp_possession_flags <- function(pbp, possessions) {
  checks <- list(
    pbp = list(pbp, c("game_id", "order_index", "action_type", "team_id", "location", "sub_type")),
    possessions = list(possessions, c("game_id", "start_order_index", "end_order_index", .nba_poss_needed))
  )
  for (label in names(checks)) {
    missing <- setdiff(checks[[label]][[2]], names(checks[[label]][[1]]))
    if (length(missing)) cli::cli_abort("nba_pbp_possession_flags: {label} is missing column(s) {.val {missing}}")
  }
  if (!identical(class(pbp$game_id), class(possessions$game_id))) {
    cli::cli_abort(paste(
      "nba_pbp_possession_flags: game_id types differ, pbp {.cls {class(pbp$game_id)}}",
      "vs possessions {.cls {class(possessions$game_id)}}"
    ))
  }
  number <- "possession_number" %in% names(pbp) && "possession_number" %in% names(possessions)
  cover <- .nba_possession_cover(possessions, number)
  game <- as.character(pbp$game_id)
  ord <- .nba_id(pbp$order_index)
  at_row <- match(paste(game, ord), paste(cover$game_id, cover$order_index))
  if (number) {
    crossed <- sum(!is.na(at_row) & cover$number[at_row] != .nba_id(pbp$possession_number), na.rm = TRUE)
    if (crossed > 0) {
      cli::cli_abort(paste(
        "nba_pbp_possession_flags: {crossed} rows fall in another possession's order range than their",
        "possession_number; pbp and possessions look like different builds"
      ))
    }
  }
  offense <- cover$offense_team_id[at_row]
  poss <- cover$poss[at_row]
  covered <- !is.na(offense)
  at <- trimws(as.character(pbp$action_type), whitespace = "[\\h\\v]")
  team <- .nba_id(pbp$team_id)
  scoring <- covered & at %in% c("Made Shot", "Missed Shot", "Free Throw") & (team == offense) %in% TRUE
  sub <- as.character(pbp$sub_type)
  sub[is.na(sub)] <- ""
  trip <- stringr::str_match(sub, "(\\d+)\\s+of\\s+(\\d+)")
  last <- (trip[, 2] == trip[, 3]) %in% TRUE | grepl("Free Throw \\d+\\s*PT\\b", sub, perl = TRUE)
  dead_after <- at %in% "Free Throw" & (!last | grepl("flagrant|technical", sub, ignore.case = TRUE))
  shot_or_ft <- at %in% c("Made Shot", "Missed Shot", "Free Throw")
  after_dead <- .nba_ffill_by(ifelse(shot_or_ft, dead_after, NA), game, ord) %in% 1L
  sides <- .nba_home_away(pbp)
  side_at <- match(pbp$game_id, sides$game_id)
  location <- as.character(pbp$location)
  rebounder <- ifelse(!is.na(team) & team != 0, team,
                      ifelse(location %in% "h", sides$home_team_id[side_at],
                             ifelse(location %in% "v", sides$away_team_id[side_at], NA)))
  oreb <- (at %in% "Rebound" & (rebounder == offense) %in% TRUE & !after_dead)
  # the offense's rebounds so far in its possession (a rebound row is never a scoring row)
  o <- order(game, poss, ord)
  counts <- data.table::data.table(g = game[o], p = poss[o], r = as.integer(oreb[o]))[, r := cumsum(r), by = c("g", "p")]$r
  before <- logical(length(o))
  before[o] <- counts > 0
  added <- list(
    offense_team_id = offense,
    defense_team_id = cover$defense_team_id[at_row],
    is_transition = cover$is_transition[at_row],
    is_garbage_time = cover$is_garbage_time[at_row],
    is_second_chance = ifelse(covered, scoring & before, NA),
    is_from_turnover = ifelse(covered, scoring & cover$after_tov[at_row] %in% TRUE, NA)
  )
  .nba_append(pbp, added)
}
