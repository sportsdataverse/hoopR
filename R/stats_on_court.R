# On-court players from the `gamerotation` stints, for the version 3 play-by-play.
#
# This file is the same in hoopR and wehoop: change both. It ports the rotation path of
# sportsdataverse-py's `nba/nba_lineups.py`, which settles the rows that share their clock
# time with a substitution.
#
# A stint boundary only says that a team changed players at a clock time. Rows at that
# same time (the foul, the timeout, the free throws) come before or after the change, and
# the order of the rows says which:
# * a row before the team's first substitution at that time has the lineup before the change;
# * a row after it has the lineup after the change, except that a player whose own
#   substitution is still to come, and who still has a play of his own there, stays on for
#   it in place of the player who replaces him.
# A substitution the scorer typed between two free throws of a trip, but which is listed
# after the trip, came before the last one (`.oncourt_event_order()`).
# The other team's substitutions never decide it. A `Substitution` row itself has the
# lineup after the change.

# Regulation periods and seconds in each, by league and season. The first two digits of a
# stats.nba.com / stats.wnba.com game id are the league, the fourth and fifth the season.
.oncourt_regulation <- function(game_id) {
  game_id <- as.character(game_id)
  game_id <- paste0(strrep("0", pmax(0, 10 - nchar(game_id))), game_id)
  league <- substr(game_id, 1, 2)
  if (league == "10") {
    yy <- suppressWarnings(as.integer(substr(game_id, 4, 5)))
    # the WNBA played two 20-minute halves until 2005
    if (!is.na(yy) && (yy >= 97 || yy <= 5)) {
      return(list(periods = 2, seconds = 1200))
    }
    return(list(periods = 4, seconds = 600))
  }
  # NBA Summer League ("15") plays 10-minute quarters
  list(periods = 4, seconds = if (league == "15") 600 else 720)
}

# Seconds left in the period from a version 3 clock ("PT05M12.30S")
.oncourt_seconds_left <- function(clock) {
  parts <- stringr::str_match(clock, "^PT(\\d+)M([\\d.]+)S$")
  as.numeric(parts[, 2]) * 60 + as.numeric(parts[, 3])
}

# Tenths of a second since tip-off, the unit of IN_TIME_REAL and OUT_TIME_REAL
.oncourt_elapsed <- function(period, seconds_left, regulation) {
  n <- regulation$periods
  len <- regulation$seconds
  round(ifelse(
    period <= n,
    (period - 1) * len + (len - seconds_left),
    n * len + (period - n - 1) * 300 + (300 - seconds_left)
  ) * 10)
}

# Whether a rotation covers the game: each team has five players on for all of it, so its
# stints add up to five times the game's length. A payload that repeats stints, drops them
# or has a negative clock (most WNBA games before 2006, a few since) would fill every
# column with the wrong players.
.oncourt_rotation_covers_game <- function(rotation, tolerance = 0.02) {
  stints <- lapply(list(rotation$HomeTeam, rotation$AwayTeam), function(x) {
    data.frame(on = as.numeric(x$IN_TIME_REAL), off = as.numeric(x$OUT_TIME_REAL))
  })
  every <- rbind(stints[[1]], stints[[2]])
  if (nrow(every) == 0 || anyNA(every) || any(every$on < 0) || any(every$off < every$on)) {
    return(FALSE)
  }
  end <- max(every$off)
  end > 0 && all(vapply(stints, function(x) abs(sum(x$off - x$on) / (5 * end) - 1), numeric(1)) <= tolerance)
}

# The spelling names are compared in: a SUB row writes "Vucevic", the rotation "Vučević"
.oncourt_fold_name <- function(x) {
  x <- stringr::str_squish(tolower(stringi::stri_trans_general(as.character(x), "Latin-ASCII")))
  x[is.na(x)] <- ""
  x
}

.oncourt_drop_suffix <- function(x) {
  stringr::str_remove(x, "\\s+(jr|sr|ii|iii|iv|v)\\.?$")
}

# Who comes on, from "SUB: X FOR Y" ("" on any other row)
.oncourt_sub_in <- function(description) {
  .oncourt_fold_name(stringr::str_match(description, "(?i)SUB:\\s*(.+?)\\s+FOR\\s+")[, 2])
}

# The person ids a name can mean among `people` (`id`, `first` and `last`, folded): the last
# name as the source writes it first ("jackson jr."), then without a suffix, each alone or
# after the start of a first name ("j. williams", "je. green", "mark morris").
.oncourt_match_name <- function(name, people, ids = people$id) {
  if (is.na(name) || !nzchar(name)) {
    return(numeric(0))
  }
  hit <- function(last, key) {
    initial <- stringr::str_match(key, "^(\\w+)(?:\\.\\s*|\\s+)(.+)$")
    abbreviated <- !is.na(initial[3]) & last == initial[3] & startsWith(people$first, as.character(initial[2]))
    people$id[last == key | abbreviated]
  }
  exact <- intersect(hit(people$last, name), ids)
  if (length(exact) > 0) {
    return(exact)
  }
  intersect(hit(.oncourt_drop_suffix(people$last), .oncourt_drop_suffix(name)), ids)
}

# The box score roster as the frame `.oncourt_match_name()` reads, one row per name a player
# goes by. The feed can keep a name the box score has changed since (Enes Kanter Freedom), so
# the names on his own rows count too. The roster's rows come first, in its order.
.oncourt_people <- function(player_roster, pbp_data) {
  people <- data.frame(
    id = as.numeric(player_roster$person_id),
    team = as.numeric(player_roster$team_id),
    first = .oncourt_fold_name(player_roster$first_name),
    last = .oncourt_fold_name(player_roster$family_name)
  )
  feed <- unique(data.frame(id = as.numeric(pbp_data$person_id), last = .oncourt_fold_name(pbp_data$player_name)))
  feed <- feed[feed$id %in% people$id & nzchar(feed$last), ]
  feed <- feed[!paste(feed$id, feed$last) %in% paste(people$id, people$last), ]
  alias <- people[match(feed$id, people$id), ]
  alias$last <- feed$last
  rbind(people, alias)
}

# One team's players on court at each row, a matrix of five columns.
#
# `stints` is the team's data frame from the gamerotation wrapper. `rows` is a data frame
# in the order they happened, with `time` (tenths of a second since tip-off), `period_start`,
# `person_id`, `is_sub` and `own_sub` (a substitution by this team) and `sub_in` (the
# folded name of the player coming on).
.oncourt_team_lineups <- function(stints, rows) {
  on <- round(as.numeric(stints$IN_TIME_REAL))
  off <- round(as.numeric(stints$OUT_TIME_REAL))
  stints <- data.frame(
    id = as.numeric(stints$PERSON_ID),
    first = .oncourt_fold_name(stints$PLAYER_FIRST),
    last = .oncourt_fold_name(stints$PLAYER_LAST)
  )
  five <- function(active) sort(unique(stints$id[active]))[1:5]

  # The lineup between each pair of boundaries, then the one that ended the game
  bounds <- sort(unique(c(on, off)))
  last <- length(bounds)
  middle <- (bounds[-last] + bounds[-1]) / 2
  lineups <- lapply(middle, function(at) five(on <= at & off > at))
  lineups[[last]] <- five(off >= bounds[last])

  after <- pmax(findInterval(rows$time, bounds), 1)
  before <- pmax(findInterval(rows$time, bounds, left.open = TRUE), 1)
  out <- lineups[after]

  tied <- which(rows$time %in% bounds & !rows$period_start)
  for (tick in split(tied, rows$time[tied])) {
    subs <- tick[rows$own_sub[tick]]
    pre <- lineups[[before[tick[1]]]]
    post <- lineups[[after[tick[1]]]]
    for (i in tick) {
      if (length(subs) == 0 || i < subs[1]) {
        out[[i]] <- pre
        next
      }
      now <- post
      for (s in .oncourt_pending_subs(i, tick, subs, rows, stints)) {
        leaving <- rows$person_id[s]
        entering <- .oncourt_match_name(rows$sub_in[s], stints, setdiff(now, pre))
        if (leaving %in% setdiff(pre, now) && length(entering) == 1) {
          now <- sort(c(setdiff(now, entering), leaving))[1:5]
        }
      }
      out[[i]] <- now
    }
  }
  do.call(rbind, out)
}

# The team's substitutions after row `i`, at the same clock time, whose outgoing player is
# still on court for it: he has a play of his own from row `i` up to his substitution, and
# no earlier substitution at that time took him off.
.oncourt_pending_subs <- function(i, tick, subs, rows, stints) {
  later <- subs[subs > i & !is.na(rows$person_id[subs])]
  # only his next substitution after the row counts
  later <- later[!duplicated(rows$person_id[later])]
  Filter(function(s) {
    id <- rows$person_id[s]
    so_far <- subs[subs <= i]
    moves <- so_far[vapply(so_far, function(x) {
      rows$person_id[x] %in% id || identical(as.numeric(.oncourt_match_name(rows$sub_in[x], stints)), id)
    }, logical(1))]
    if (length(moves) > 0 && rows$person_id[max(moves)] %in% id) {
      return(FALSE)
    }
    own <- tick[tick >= i & tick < s & !rows$is_sub[tick]]
    any(rows$person_id[own] %in% id)
  }, later)
}

# The order the rows happened in, as row numbers. It is the order they are listed in, but
# for a substitution typed (`action_number`) between the first and last free throw of a trip
# and listed after it: it goes just before the last one, when a player may enter. The
# shooter's own substitution stays where it is.
.oncourt_event_order <- function(pbp_data) {
  position <- as.numeric(seq_len(nrow(pbp_data)))
  typed <- pbp_data$action_number
  attempt <- stringr::str_match(pbp_data$sub_type, "^Free Throw (?:[A-Za-z][A-Za-z ]*? )?(\\d+) of (\\d+)$")
  number <- as.integer(attempt[, 2])
  of <- as.integer(attempt[, 3])
  is_attempt <- !is.na(of) & of >= 2 & !is.na(typed)
  is_sub <- pbp_data$action_type %in% "Substitution"

  tick <- paste(pbp_data$period, pbp_data$clock)
  for (same_time in split(which(is_attempt | is_sub), tick[is_attempt | is_sub])) {
    subs <- same_time[is_sub[same_time]]
    attempts <- same_time[is_attempt[same_time]]
    if (length(subs) == 0) next
    for (shots in split(attempts, pbp_data$person_id[attempts])) {
      shots <- shots[order(typed[shots])]
      # a trip starts where the attempt number does not rise or the trip's size changes
      starts <- c(TRUE, diff(number[shots]) <= 0 | diff(of[shots]) != 0)
      for (trip in split(shots, cumsum(starts))) {
        last <- trip[length(trip)]
        moved <- subs[
          subs > last & typed[subs] > typed[trip[1]] & typed[subs] < typed[last] &
            !pbp_data$person_id[subs] %in% pbp_data$person_id[last]
        ]
        position[moved] <- pmin(position[moved], last - 0.5)
      }
    }
  }
  order(position)
}

# Both teams' players on court for a version 3 play-by-play frame: a list of two matrices
.oncourt_from_rotation <- function(pbp_data, rotation) {
  event_order <- .oncourt_event_order(pbp_data)
  pbp_data <- pbp_data[event_order, ]
  regulation <- .oncourt_regulation(pbp_data$game_id[1])
  seconds_left <- .oncourt_seconds_left(pbp_data$clock)
  seconds_left[is.na(seconds_left)] <- 0
  is_sub <- pbp_data$action_type %in% "Substitution"
  rows <- data.frame(
    time = .oncourt_elapsed(pbp_data$period, seconds_left, regulation),
    period_start = seconds_left >= ifelse(pbp_data$period <= regulation$periods, regulation$seconds, 300),
    person_id = as.numeric(pbp_data$person_id),
    is_sub = is_sub,
    sub_in = .oncourt_sub_in(pbp_data$description)
  )
  lapply(list(away = rotation$AwayTeam, home = rotation$HomeTeam), function(stints) {
    rows$own_sub <- is_sub & pbp_data$team_id %in% as.numeric(stints$TEAM_ID[1])
    # back to the order the rows came in
    .oncourt_team_lineups(stints, rows)[order(event_order), , drop = FALSE]
  })
}

# ---- from the play-by-play's own substitutions ----------------------------------------
#
# For a game whose rotation is missing or does not cover it. Ports sportsdataverse-py's
# `players_on_court_from_pbp()`. The feed lists no substitutions between periods, so each
# period starts again from its own rows: a player who acts, or goes off, before he comes on
# was there at the start.

# Whether a row shows its player on court. A technical foul or an ejection can be a player's
# on the bench, or a coach's.
.oncourt_shows_player <- function(pbp_data) {
  technical <- stringr::str_detect(
    paste(pbp_data$sub_type, pbp_data$description), stringr::regex("technical|t\\.foul", ignore_case = TRUE)
  )
  !pbp_data$action_type %in% c("Substitution", "Ejection") & !(pbp_data$action_type %in% "Foul" & technical)
}

# One team's players on court at each row of a game, a matrix of five columns. `rows` is
# the play-by-play in the order it happened, with `period`, `id` (the player a substitution
# takes off), `own_sub` and `sub_in`; `actors` is a matrix of the team's players each row
# shows on court; `roster` is the team's `.oncourt_people()`, `starters` its first five.
.oncourt_team_walk <- function(rows, actors, roster, starters) {
  shown <- function(i) stats::na.omit(unique(actors[i, ]))
  # Who comes on: of two players with one name, the one who is not on court
  incoming <- function(i, five) {
    ids <- .oncourt_match_name(rows$sub_in[i], roster)
    if (length(ids) > 1) ids <- setdiff(ids, five)
    if (length(ids) == 1) ids else NA_real_
  }
  seat <- function(five, id, came_on) {
    if (is.na(id) || id %in% c(came_on, five) || length(five) >= 5) five else c(five, id)
  }

  out <- matrix(NA_real_, nrow = nrow(rows), ncol = 5)
  # older WNBA box scores give every player a position, so they name no starters
  five <- if (length(starters) == 5) starters else numeric(0)
  for (p in unique(rows$period)) {
    in_period <- which(rows$period == p)
    if (p != rows$period[1] || length(five) != 5) {
      start <- came_on <- numeric(0)
      for (i in in_period) {
        for (id in if (rows$own_sub[i]) rows$id[i] else shown(i)) start <- seat(start, id, came_on)
        if (rows$own_sub[i]) came_on <- c(came_on, incoming(i, start))
      }
      for (id in five) start <- seat(start, id, came_on)
      five <- start[1:5]
    }
    # Who holds a place can stay unknown (NA) after a substitution whose incoming player fits
    # two names. The first player to act, or to go off, without a place held it all along.
    # 0 marks a place that opened because the walk had someone on court who was not.
    unknown <- function(five) match(TRUE, is.na(five) | five == 0)
    for (i in in_period) {
      acting <- if (rows$own_sub[i]) rows$id[i] else shown(i)
      for (id in setdiff(stats::na.omit(acting), five)) {
        place <- unknown(five)
        if (is.na(place)) next
        if (is.na(five[place])) {
          held <- in_period[in_period < i]
          held <- held[held > max(0, held[!is.na(out[held, place])])]
          out[held[rowSums(out[held, , drop = FALSE] == id, na.rm = TRUE) == 0], place] <- id
        }
        five[place] <- id
      }
      if (rows$own_sub[i]) {
        coming <- incoming(i, five)
        place <- match(rows$id[i], five)
        if (!is.na(place)) {
          five[place] <- if (!is.na(coming) && coming %in% five) 0 else coming
        } else if (!is.na(coming) && !coming %in% five) {
          five[unknown(five)] <- coming
        }
      }
      out[i, ] <- five[1:5]
    }
  }

  out[out %in% 0] <- NA_real_
  t(apply(out, 1, sort, na.last = TRUE))
}

# Both teams' players on court from the substitutions: a list of two matrices, or NULL
# without a box score to name the incoming players from
.oncourt_from_substitutions <- function(pbp_data, player_roster) {
  if (is.null(player_roster) || nrow(player_roster) == 0) {
    return(NULL)
  }
  event_order <- .oncourt_event_order(pbp_data)
  pbp_data <- pbp_data[event_order, ]
  action <- pbp_data$action_type
  person <- as.numeric(pbp_data$person_id)
  shows <- .oncourt_shows_player(pbp_data)
  # The row's player, the player who assisted or stole, and the one who blocked
  actors <- cbind(
    ifelse(shows, person, NA),
    ifelse(action %in% c("Made Shot", "Turnover"), as.numeric(pbp_data$player2_id), NA),
    ifelse(action %in% "Missed Shot", as.numeric(pbp_data$player3_id), NA)
  )
  people <- .oncourt_people(player_roster, pbp_data)
  starters <- player_roster$person_id[player_roster[["position"]] %in% c("G", "F", "C")]
  lapply(c(away = "v", home = "h"), function(side) {
    team <- as.numeric(pbp_data$team_id)
    team <- stats::na.omit(team[pbp_data$location %in% side & team > 0])[1]
    roster <- people[people$team %in% team, ]
    rows <- data.frame(
      period = pbp_data$period,
      id = person,
      own_sub = action %in% "Substitution" & pbp_data$team_id %in% team,
      sub_in = .oncourt_sub_in(pbp_data$description)
    )
    own <- actors
    own[!own %in% roster$id] <- NA
    .oncourt_team_walk(rows, own, roster, intersect(as.numeric(starters), roster$id))[order(event_order), , drop = FALSE]
  })
}
