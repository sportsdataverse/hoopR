.ncaa_shot_added <- c("shot_x", "shot_y", "shot_distance", "shot_zone", "shot_match")
.ncaa_shot_pbp <- c("contest_id", "period", "clock", "shot_value", "event_result", "player_1_id")
.ncaa_shot_shots <- c(
  "contest_id", "period", "sec_left", "made", "point_value", "shooter_player_id", "shot_x", "shot_y", "dist_ft",
  "shot_zone"
)

## the n-th left row of each key paired with the n-th right row, both in their own row order; a key with an NA in
## it pairs nothing (as a polars join). Returns the matched right row for each left row, NA where none.
.ncaa_nth_pairs <- function(left, right) {
  nth <- function(key) {
    ok <- !is.na(key)
    n <- integer(length(key))
    n[ok] <- stats::ave(seq_along(key)[ok], key[ok], FUN = seq_along)
    ifelse(ok, paste(key, n, sep = "\r"), NA_character_)
  }
  l <- nth(left)
  r <- nth(right)
  at <- match(l, r, incomparables = NA)
  at
}

## a key from several columns, NA when any part is NA
.ncaa_key <- function(...) {
  parts <- list(...)
  key <- do.call(paste, c(lapply(parts, as.character), sep = "\t"))
  key[Reduce(`|`, lapply(parts, is.na))] <- NA_character_
  key
}

#' **Add the shot chart's location to each field goal of the NCAA play-by-play**
#'
#' @description
#' Each two- or three-point attempt of [load_ncaa_mbb_pbp()] (`shot_value` 2 or 3, `made` or `missed`) is paired
#' with one shot of [load_ncaa_mbb_shots()], in two passes. It is the R port of `sportsdataverse-py`'s
#' `ncaa_pbp_shot_locations()`, and gives the same values on the same rows.
#'
#' 1. **time**: the same contest, period, seconds left (from the play-by-play's `clock`), result and point value;
#'    the n-th such attempt goes with the n-th such shot. A pair whose two shooter ids disagree is dropped.
#' 2. **sequence**, for what pass 1 left: the same contest, shooter, result and point value, in game order. It is
#'    the only pass for the seasons whose shots carry no timing (2019-2026 as released).
#'
#' Of the field goals in contests the chart covers, 2027 (timed) pairs 99.9%; 2019-2026, by sequence alone,
#' 91.8-95.5%. Under a minute the chart keeps tenths of a second and the play-by-play clock whole seconds, so the
#' time key is the chart's floor. Free throws, other plays and unpaired field goals get `NA`.
#'
#' @param pbp A data frame of [load_ncaa_mbb_pbp()] rows: whole contests, in the release's row order (game order). A
#'   contest missing some of its field goals shifts the n-th pairing onto the wrong attempts.
#' @param shots A data frame of [load_ncaa_mbb_shots()] rows: every charted shot of the same contests. Timed shots
#'   are put in game order by period and seconds left; untimed ones are taken in the order given, which in the
#'   release is game order.
#' @eval .returns_rd("ncaa_pbp_shot_locations", class = "data frame")
#' @return The input's own columns come first, in its row order; the table lists the columns appended after them (a
#'   column of the same name is replaced, so the function can run twice).
#' @export
#' @family canonical play-by-play functions
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and of shots.
#' pbp <- load_ncaa_mbb_pbp(2026)
#' shots <- load_ncaa_mbb_shots(2026)
#' game <- pbp$contest_id[1]
#' pbp <- ncaa_pbp_shot_locations(pbp[pbp$contest_id == game, ], shots[shots$contest_id == game, ])
#' table(pbp$shot_zone, pbp$shot_match)
ncaa_pbp_shot_locations <- function(pbp, shots) {
  checks <- list(pbp = list(pbp, .ncaa_shot_pbp), shots = list(shots, .ncaa_shot_shots))
  for (label in names(checks)) {
    missing <- setdiff(checks[[label]][[2]], names(checks[[label]][[1]]))
    if (length(missing)) cli::cli_abort("ncaa_pbp_shot_locations: {label} is missing column(s) {.val {missing}}")
  }
  # the play-by-play's field goals, on the chart's key names
  value <- suppressWarnings(as.integer(pbp$shot_value))
  result <- as.character(pbp$event_result)
  fg <- which(value %in% c(2L, 3L) & result %in% c("made", "missed"))
  clock <- strsplit(as.character(pbp$clock[fg]), ":", fixed = TRUE)
  part <- function(i) suppressWarnings(as.numeric(vapply(clock, function(p) if (length(p) >= i) p[i] else NA_character_, "")))
  minutes <- part(1)
  minutes[minutes != floor(minutes)] <- NA
  f <- list(
    contest = as.character(pbp$contest_id[fg]), period = suppressWarnings(as.integer(pbp$period[fg])),
    sec = minutes * 60 + part(2), made = result[fg] == "made", value = value[fg],
    shooter = as.character(pbp$player_1_id[fg])
  )
  # the chart in game order: timed shots by period and seconds left (tenths included, ties as given), untimed last
  sec_left <- suppressWarnings(as.numeric(shots$sec_left))
  period <- suppressWarnings(as.integer(shots$period))
  so <- order(as.character(shots$contest_id), period, -sec_left, na.last = TRUE, method = "radix")
  s <- list(
    contest = as.character(shots$contest_id)[so], period = period[so], sec = floor(sec_left[so]),
    made = as.logical(shots$made)[so], value = suppressWarnings(as.integer(shots$point_value))[so],
    shooter = as.character(shots$shooter_player_id)[so]
  )
  # pass 1: time
  timed_s <- ifelse(is.na(s$sec), NA_character_, .ncaa_key(s$contest, s$period, s$sec, s$made, s$value))
  timed <- .ncaa_nth_pairs(.ncaa_key(f$contest, f$period, f$sec, f$made, f$value), timed_s)
  disagree <- !is.na(timed) & (f$shooter != s$shooter[timed]) %in% TRUE
  timed[disagree] <- NA
  # pass 2: sequence, over what pass 1 left on both sides
  left_key <- .ncaa_key(f$contest, f$shooter, f$made, f$value)
  left_key[!is.na(timed)] <- NA
  right_key <- .ncaa_key(s$contest, s$shooter, s$made, s$value)
  right_key[seq_along(right_key) %in% timed] <- NA
  seq_pair <- .ncaa_nth_pairs(left_key, right_key)
  pair <- ifelse(is.na(timed), seq_pair, timed)
  n <- nrow(pbp)
  row_of <- function(x, type) {
    out <- rep(type, n)
    out[fg] <- x[so][pair]
    out
  }
  match_kind <- rep(NA_character_, n)
  match_kind[fg] <- ifelse(!is.na(timed), "time", ifelse(!is.na(seq_pair), "sequence", NA_character_))
  added <- list(
    shot_x = row_of(as.numeric(shots$shot_x), NA_real_),
    shot_y = row_of(as.numeric(shots$shot_y), NA_real_),
    shot_distance = row_of(as.numeric(shots$dist_ft), NA_real_),
    shot_zone = row_of(as.character(shots$shot_zone), NA_character_),
    shot_match = match_kind
  )
  .nba_append(pbp, added)
}
