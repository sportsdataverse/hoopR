# Running-score rebuild shared by helper_espn_nba_pbp() and helper_espn_mbb_pbp().
# Same code as wehoop (R/espn_basketball_running_score.R); R mirror of
# sportsdataverse-py's wbb_play_by_play._repair_running_score. Change all three together.
#
# ESPN writes each play's homeScore/awayScore from the live scoreboard when the row
# is keyed. A play keyed late (a technical free throw entered after play resumed)
# gets the right score on its own row, but rows already written are never re-based,
# so the feed runs backwards and can end short of the final (NBA 401766458: 119-95
# against 120-95). NBA/WNBA 2013-2019 feeds ship made free throws with scoreValue 0,
# and college neutral-site feeds can carry the away team's score in homeScore for a
# whole game (MBB 401829457).
#
# score_value itself is set to 1 on those free throws first (.fill_free_throw_value()), so summing it over
# scoring plays gives the team's points.
#
# The rebuild sums each scoring play's points in ESPN's array order (never re-sorted:
# sequence_number is not chronological), crediting the header's home or away team by
# team_id. A made free throw with scoreValue 0 counts 1. The rebuilt pair replaces
# ESPN's on every row when its last row equals the header final ("rebuilt"). When it
# ends short of the final, the feed is missing scoring plays: if ESPN's score then dips
# somewhere but still ends on the final, the missing points are added where ESPN's score
# shows them ("patched", .fill_missing_points()). Every other game keeps ESPN's values
# ("espn"). score_source (appended last) records which.
.repair_running_score <- function(plays, home_id, away_id, home_final, away_final) {
  plays <- .fill_free_throw_value(plays)
  plays$score_source <- "espn"
  needed <- c("scoring_play", "score_value", "team_id", "type_text", "home_score", "away_score")
  ids <- suppressWarnings(as.integer(c(home_id, away_id)))
  final <- suppressWarnings(as.integer(c(home_final, away_final)))
  if (length(ids) != 2L || length(final) != 2L || anyNA(ids) || anyNA(final) ||
      nrow(plays) == 0L || !all(needed %in% names(plays))) {
    return(plays)
  }
  value <- suppressWarnings(as.integer(plays$score_value))
  points <- ifelse(
    !(plays$scoring_play %in% TRUE), 0L,
    ifelse(
      !is.na(value) & value > 0L, value,
      ifelse(grepl("free[ _]?throw", plays$type_text, ignore.case = TRUE), 1L, 0L)
    )
  )
  team <- suppressWarnings(as.integer(plays$team_id))
  home <- cumsum(ifelse(team %in% ids[[1L]], points, 0L))
  away <- cumsum(ifelse(team %in% ids[[2L]], points, 0L))
  ends <- c(home[[length(home)]], away[[length(away)]])
  if (all(ends == final)) {
    plays$home_score <- home
    plays$away_score <- away
    plays$score_source <- "rebuilt"
    return(plays)
  }
  posted_home <- suppressWarnings(as.integer(plays$home_score))
  posted_away <- suppressWarnings(as.integer(plays$away_score))
  if (any(ends > final) || anyNA(posted_home) || anyNA(posted_away) ||
      posted_home[[length(posted_home)]] != final[[1L]] || posted_away[[length(posted_away)]] != final[[2L]] ||
      !(any(diff(posted_home) < 0L) || any(diff(posted_away) < 0L))) {
    return(plays)
  }
  plays$home_score <- .fill_missing_points(posted_home, home, final[[1L]])
  plays$away_score <- .fill_missing_points(posted_away, away, final[[2L]])
  plays$score_source <- "patched"
  plays
}

# One side's running score when the feed is missing some of its scoring plays. `summed` ends short of `final`,
# so the true score is `summed` plus the points missed so far: a count that starts at 0 or more, never falls and
# ends at that shortfall. The count returned has the smallest total absolute difference from `posted - summed`;
# on a tie the later, larger count wins. Mirror of sportsdataverse-py's wbb_play_by_play._fill_missing_points.
.fill_missing_points <- function(posted, summed, final) {
  rows <- length(summed)
  levels <- 0:(final - summed[[rows]])
  gap <- posted - summed
  best <- numeric(length(levels))
  cost <- matrix(0, nrow = rows, ncol = length(levels))
  for (row in seq_len(rows)) {
    best <- cummin(best) + abs(levels - gap[[row]])
    cost[row, ] <- best
  }
  missed <- integer(rows)
  level <- length(levels)
  missed[[rows]] <- levels[[level]]
  for (row in rev(seq_len(rows - 1L))) {
    level <- level - which.min(cost[row, level:1]) + 1L
    missed[[row]] <- levels[[level]]
  }
  summed + missed
}

# score_value 1 on a made free throw ESPN shipped with scoreValue 0: NBA and WNBA 2013-2019, part of WNBA 2012
# and of NBA 2020. Mirror of sportsdataverse-py's wbb_play_by_play._fill_free_throw_value.
.fill_free_throw_value <- function(plays) {
  if (!all(c("scoring_play", "score_value", "type_text") %in% names(plays))) {
    return(plays)
  }
  value <- suppressWarnings(as.integer(plays$score_value))
  unset <- plays$scoring_play %in% TRUE & (is.na(value) | value == 0L) &
    grepl("free[ _]?throw", plays$type_text, ignore.case = TRUE)
  plays$score_value[unset] <- 1L
  plays
}
