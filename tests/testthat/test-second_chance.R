### Parity oracle for sportsdataverse-py's second-chance stats:
###   sportsdataverse/nba/nba_second_chance.py -> nba_/mbb_second_chance_plays(),
###   nba_/mbb_team_second_chance_box(), nba_/mbb_player_second_chance_box(),
###   nba_/mbb_team_second_chance_season(), nba_/mbb_player_second_chance_season()
###
### Inputs are real released NBA and men's college games (one parquet per
### league; each case below is one edit of it, the same edit the generator
### makes); the oracles are sdv-py's output, keyed by `case` and `league`
### (fixtures/second_chance/README.md and data-raw/parity_second_chance_oracle.py).

skip_on_cran()

sc_path <- function(...) testthat::test_path("fixtures", "second_chance", ...)

# an input as arrow hands it over (the fixtures' ids are 32-bit; an integer64
# input is checked against these below)
sc_read <- function(file) as.data.frame(arrow::read_parquet(sc_path(file)))

# an oracle with its 64-bit integers as R integers (every count and id fits)
sc_oracle <- function(name) {
  x <- sc_read(paste0("second_chance_", name, "_oracle.parquet"))
  for (col in names(x)) {
    if (inherits(x[[col]], "integer64")) x[[col]] <- bit64::as.integer.integer64(x[[col]])
  }
  x
}

sc_leagues <- c("nba", "mbb")
sc_tags <- c(
  "possession_number", "offense_team_id", "chance_number",
  "is_second_chance_possession", "is_second_chance_play", "sc_play_pts"
)
sc_cases <- c(
  "scored", "no_points_attempted", "no_assist_passer", "null_game_id", "midgame",
  "nulls", "coordinates", "two_clocks", "heave"
)
# the generator's NULL_COLS, in its order
sc_null_cols <- c(
  "period_number", "home_score", "away_score", "type_text", "text", "shooting_play",
  "scoring_play", "team_id", "start_quarter_seconds_remaining", "start_period_seconds_remaining",
  "athlete_id_1", "athlete_id_2", "points_attempted", "game_play_number"
)

sc_inputs <- function(league) {
  list(
    pbp = sc_read(paste0("second_chance_pbp_", league, ".parquet")),
    team_box = sc_read(paste0("second_chance_team_box_", league, ".parquet")),
    player_box = sc_read(paste0("second_chance_player_box_", league, ".parquet"))
  )
}

# the generator's edit for each case
sc_case <- function(case, pbp) {
  gid <- as.numeric(as.character(pbp$game_id))
  gpn <- as.numeric(pbp$game_play_number)
  switch(case,
    scored = pbp,
    no_points_attempted = pbp[, setdiff(names(pbp), "points_attempted"), drop = FALSE],
    no_assist_passer = pbp[, setdiff(names(pbp), "athlete_id_2"), drop = FALSE],
    null_game_id = {
      hit <- gid == min(gid) & gpn %in% c(5, 6, 7)
      pbp$game_id[hit] <- NA
      pbp
    },
    midgame = {
      mid <- (stats::ave(gpn, gid, FUN = min) + stats::ave(gpn, gid, FUN = max)) %/% 2
      pbp[gpn <= mid, , drop = FALSE]
    },
    nulls = {
      i <- seq_len(nrow(pbp)) - 1L
      for (j in seq_along(sc_null_cols)) {
        col <- sc_null_cols[j]
        hit <- (i + 7L * (j - 1L)) %% 23L == 0L | i %% 41L == 40L
        if (col %in% names(pbp)) pbp[[col]][hit] <- NA
      }
      pbp
    },
    coordinates = {
      i <- seq_len(nrow(pbp)) - 1L
      pbp <- pbp[, setdiff(names(pbp), "points_attempted"), drop = FALSE]
      pbp$x_legacy <- ifelse(i %% 11L == 0L, NA, ifelse(i %% 5L == 0L, 230, ifelse(i %% 7L == 0L, 150, 0)))
      pbp$y_legacy <- ifelse(i %% 7L == 0L, 200, 10)
      pbp
    },
    two_clocks = {
      i <- seq_len(nrow(pbp)) - 1L
      sq <- "start_quarter_seconds_remaining"
      sp <- "start_period_seconds_remaining"
      have <- if (sq %in% names(pbp)) sq else sp
      pbp[[have]] <- as.double(pbp[[have]])
      pbp[[setdiff(c(sq, sp), have)]] <- pbp[[have]] + 1
      pbp[[sq]][i %% 3L == 0L] <- NA
      pbp[[sp]][i %% 5L == 0L] <- NA
      pbp
    },
    heave = {
      i <- seq_len(nrow(pbp)) - 1L
      shot <- pbp$shooting_play %in% TRUE & !grepl("free ?throw", pbp$type_text, ignore.case = TRUE)
      missed <- shot & pbp$scoring_play %in% FALSE
      txt <- ifelse(is.na(pbp$text), "", pbp$text)
      add <- ifelse(missed & i %% 4L == 0L, " heave",
        ifelse(missed & i %% 4L == 1L, " Heaven",
          ifelse(missed & i %% 4L == 2L, " \u00c9heave",
            ifelse(shot & pbp$scoring_play %in% TRUE & i %% 4L == 3L, " heave", NA)
          )
        )
      )
      pbp$text <- ifelse(is.na(add), pbp$text, paste0(txt, add))
      pbp
    }
  )
}

sc_fn <- function(league, what) get(paste0(league, "_", what))

sc_pick <- function(o, case, league) {
  o <- o[o$case == case & o$league == league, setdiff(names(o), c("case", "league")), drop = FALSE]
  rownames(o) <- NULL
  o
}

# `typed`: the columns the function makes, whose R type must be the oracle's
# (Int32 / Int64 integer, Float64 double, Boolean logical)
sc_expect_frame <- function(r, o, info, typed = names(o)) {
  r <- as.data.frame(r)
  for (col in intersect(typed, names(r))) {
    expect_identical(typeof(r[[col]]), typeof(o[[col]]), info = paste(info, col, "type"))
  }
  expect_identical(names(r), names(o), info = info)
  expect_equal(nrow(r), nrow(o), info = info)
  if (nrow(r) != nrow(o) || !identical(names(r), names(o))) return(invisible())
  for (col in names(o)) {
    i <- paste(info, col)
    if (is.double(o[[col]]) && !inherits(r[[col]], "integer64")) {
      expect_equal(as.double(r[[col]]), o[[col]], tolerance = 1e-12, info = i)
    } else {
      expect_identical(as.character(r[[col]]), as.character(o[[col]]), info = i)
    }
  }
}

# run `expr`, expecting the missing-game_id warning only for the null_game_id case
sc_run <- function(case, expr) {
  if (case == "null_game_id") {
    expect_warning(value <- expr, "left out 3 plays without a numeric game_id")
  } else {
    expect_no_warning(value <- expr)
  }
  value
}

test_that("the second-chance plays, team box and player box match sdv-py on every case, row and column", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  oracle <- lapply(
    stats::setNames(nm = c("plays", "team_box", "player_box", "player_box_nobox")),
    sc_oracle
  )
  expect_setequal(unique(oracle$plays$case), sc_cases)
  for (league in sc_leagues) {
    inputs <- sc_inputs(league)
    for (case in sc_cases) {
      pbp <- sc_case(case, inputs$pbp)
      info <- paste(league, case)
      plays <- sc_run(case, sc_fn(league, "second_chance_plays")(pbp))
      o <- sc_pick(oracle$plays, case, league)
      # the oracle stacks every case: keep this case's input columns, then the six tags
      o <- o[, c(setdiff(names(pbp), sc_tags), sc_tags), drop = FALSE]
      if (case == "null_game_id") {
        # a play without a game_id belongs to no game here, kept with no tags
        # (sdv-py drops it, with a warning)
        none <- is.na(pbp$game_id)
        expect_equal(sum(none), 3L, info = info)
        expect_false(anyNA(o$game_id), info = info)
        expect_true(all(is.na(plays$possession_number[none])), info = info)
        expect_true(all(plays$sc_play_pts[none] == 0L), info = info)
        plays <- plays[!none, , drop = FALSE]
      }
      sc_expect_frame(plays, o, paste(info, "plays"), typed = sc_tags)
      keep <- function(x) x[!is.na(x$game_id), , drop = FALSE]
      team <- sc_run(case, sc_fn(league, "team_second_chance_box")(pbp))
      sc_expect_frame(team, keep(sc_pick(oracle$team_box, case, league)), paste(info, "team_box"))
      if ("athlete_id_2" %in% names(pbp)) {
        f <- sc_fn(league, "player_second_chance_box")
        boxed <- sc_run(case, f(pbp, inputs$player_box))
        sc_expect_frame(boxed, keep(sc_pick(oracle$player_box, case, league)), paste(info, "player_box"))
        nobox <- sc_run(case, f(pbp))
        sc_expect_frame(nobox, keep(sc_pick(oracle$player_box_nobox, case, league)), paste(info, "player_box_nobox"))
      } else {
        expect_error(sc_fn(league, "player_second_chance_box")(pbp), "athlete_id_2")
      }
    }
  }
})

test_that("the team and player season summaries match sdv-py", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  for (league in sc_leagues) {
    inputs <- sc_inputs(league)
    team <- sc_fn(league, "team_second_chance_box")(inputs$pbp)
    tb <- inputs$team_box
    seasons <- data.frame(
      game_id = as.integer(as.character(tb$game_id)), team_id = as.integer(as.character(tb$team_id)),
      season = tb$season, season_type = tb$season_type, points = tb$team_score
    )
    games <- merge(team, seasons, by = c("game_id", "team_id"), sort = FALSE)
    f <- sc_fn(league, "team_second_chance_season")
    sc_expect_frame(f(games), sc_pick(sc_oracle("team_season"), "scored", league), paste(league, "team_season"))
    sc_expect_frame(
      f(games[, setdiff(names(games), "points")]),
      sc_pick(sc_oracle("team_season_no_points"), "scored", league),
      paste(league, "team_season_no_points")
    )
    players <- sc_fn(league, "player_second_chance_box")(inputs$pbp, inputs$player_box)
    pb <- inputs$player_box
    ids <- unique(data.frame(
      game_id = as.integer(as.character(pb$game_id)), athlete_id = as.integer(as.character(pb$athlete_id)),
      team_id = as.integer(as.character(pb$team_id)), season = pb$season, season_type = pb$season_type
    ))
    pgames <- merge(players, ids, by = c("game_id", "athlete_id", "team_id"), sort = FALSE)
    sc_expect_frame(
      sc_fn(league, "player_second_chance_season")(pgames),
      sc_pick(sc_oracle("player_season"), "scored", league),
      paste(league, "player_season")
    )
  }
})

test_that("the four spec games match sdv-py's reference counts, team and player", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  hand <- sc_read("second_chance_hand_counts.parquet")
  event <- c("sc_fga", "sc_fgm", "sc_fg3a", "sc_fg3m", "sc_fta", "sc_ftm", "sc_fg_pts", "sc_ft_pts", "sc_ast")
  for (league in sc_leagues) {
    pbp <- sc_inputs(league)$pbp
    h <- hand[hand$league == league, , drop = FALSE]
    for (gid in unique(h$game_id)) {
      g <- pbp[as.integer(as.character(pbp$game_id)) == gid, , drop = FALSE]
      want <- h[h$game_id == gid, , drop = FALSE]
      team <- as.data.frame(sc_fn(league, "team_second_chance_box")(g))
      tw <- want[is.na(want$athlete_id), , drop = FALSE]
      expect_setequal(team$team_id, unique(tw$team_id))
      for (i in seq_len(nrow(tw))) {
        got <- team[[tw$stat[i]]][team$team_id == tw$team_id[i]]
        expect_identical(got, tw$value[i], info = paste(gid, tw$team_id[i], tw$stat[i]))
      }
      # every player with a count, and only those, with exactly the reference counts
      players <- as.data.frame(sc_fn(league, "player_second_chance_box")(g))
      players <- players[rowSums(players[event] != 0L) > 0L, , drop = FALSE]
      pw <- want[!is.na(want$athlete_id), , drop = FALSE]
      expect_setequal(
        paste(players$team_id, players$athlete_id),
        unique(paste(pw$team_id, pw$athlete_id))
      )
      for (k in seq_len(nrow(players))) {
        mine <- pw[pw$team_id == players$team_id[k] & pw$athlete_id == players$athlete_id[k], , drop = FALSE]
        ref <- stats::setNames(rep(0L, length(event)), event)
        ref[mine$stat] <- mine$value
        expect_identical(unlist(players[k, event]), ref, info = paste(gid, players$athlete_id[k]))
      }
    }
  }
})

test_that("the fixtures cover every edge case, each ruled as the spec says", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cover <- sc_read("second_chance_coverage.parquet")
  expect_true(all(c(
    "putback_or_tip_make", "and_one_ft", "ft_by_offensive_rebounder", "missed_last_ft_oreb",
    "team_oreb", "two_or_more_orebs", "assisted_sc_make", "sc_play_in_ot",
    "dead_ball_reb_between_fts", "reb_at_zero"
  ) %in% cover$edge))
  for (league in sc_leagues) {
    plays <- sc_fn(league, "second_chance_plays")(sc_inputs(league)$pbp)
    plays$gid <- as.integer(as.character(plays$game_id))
    plays$gpn <- as.integer(plays$game_play_number)
    plays <- plays[order(plays$gid, plays$gpn), , drop = FALSE]
    cv <- cover[cover$league == league, , drop = FALSE]
    for (i in seq_len(nrow(cv))) {
      at <- which(plays$gid == cv$game_id[i] & plays$gpn == cv$game_play_number[i])[1]
      row <- plays[at, ]
      nxt <- plays[at + 1L, ]
      info <- paste(league, cv$game_id[i], cv$edge[i], cv$game_play_number[i])
      same_poss <- nxt$gid == row$gid & identical(nxt$possession_number, row$possession_number)
      switch(cv$edge[i],
        # an offensive rebound: the plays after it are one chance further on
        two_or_more_orebs = ,
        team_oreb = ,
        missed_last_ft_oreb = {
          expect_true(same_poss, info = info)
          expect_identical(nxt$chance_number, row$chance_number + 1L, info = info)
        },
        # a rebound that opens no window: the possession's chance number stays
        dead_ball_reb_between_fts = ,
        reb_at_zero = {
          if (same_poss) expect_identical(nxt$chance_number, row$chance_number, info = info)
        },
        and_one_ft = {
          expect_true(row$is_second_chance_play, info = info)
          expect_identical(row$sc_play_pts, 1L, info = info)
        },
        putback_or_tip_make = ,
        assisted_sc_make = {
          expect_true(row$is_second_chance_play, info = info)
          expect_true(row$sc_play_pts >= 2L, info = info)
        },
        expect_true(row$is_second_chance_play, info = info)
      )
    }
  }
  # a technical free throw the offense shoots in a window counts (the owner's ruling)
  nba <- nba_second_chance_plays(sc_inputs("nba")$pbp)
  tech <- nba$is_second_chance_play %in% TRUE &
    grepl("technical", nba$type_text, ignore.case = TRUE) &
    grepl("free throw", nba$type_text, ignore.case = TRUE) &
    as.integer(as.character(nba$team_id)) == nba$offense_team_id
  expect_true(any(tech))
  expect_true(any(nba$sc_play_pts[tech] == 1L))
  # men's college free throws the feed marks as no shot still count (401700233)
  mbb <- mbb_second_chance_plays(sc_inputs("mbb")$pbp)
  ft <- as.integer(as.character(mbb$game_id)) == 401700233L &
    grepl("free ?throw", mbb$type_text, ignore.case = TRUE) & mbb$sc_play_pts == 1L
  expect_true(any(ft))
  expect_false(any(mbb$shooting_play[ft] %in% TRUE))
})

test_that("a free throw names the offense by its play type, and a possession ends with its period", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  # MBB 401700233 marks every free throw shooting_play false: the dead-ball team
  # rebound between two free throws (play 119) opens no window, so 2348's free
  # throws at 126 and 232 do not count; those after a real offensive rebound
  # (360, 361) do
  pbp <- sc_inputs("mbb")$pbp
  g <- pbp[as.integer(as.character(pbp$game_id)) == 401700233L, , drop = FALSE]
  plays <- mbb_second_chance_plays(g)
  gpn <- as.integer(plays$game_play_number)
  pts <- plays$sc_play_pts[match(c(126L, 232L, 360L, 361L), gpn)]
  expect_identical(pts, c(0L, 0L, 1L, 1L))
  expect_identical(plays$chance_number[gpn %in% 120:126], rep(1L, 7L))
  team <- as.data.frame(mbb_team_second_chance_box(g))
  expect_identical(team$sc_ftm[team$team_id == 2348L], 2L)
  # no possession spans two periods (the plays before a period's first play that
  # names an offense used to carry the last period's possession)
  for (league in sc_leagues) {
    p <- as.data.frame(sc_fn(league, "second_chance_plays")(sc_inputs(league)$pbp))
    p <- p[!is.na(p$possession_number) & !is.na(p$period_number), , drop = FALSE]
    periods <- tapply(p$period_number, paste(p$game_id, p$possession_number), function(x) length(unique(x)))
    expect_true(all(periods == 1L), info = league)
  }
})

test_that("a supplied player box with no rows is an empty roster, and a fractional season key stops", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- sc_inputs("nba")
  ids <- unique(as.integer(as.character(inputs$pbp$game_id)))
  one <- inputs$pbp[as.integer(as.character(inputs$pbp$game_id)) == ids[1], , drop = FALSE]
  other_box <- inputs$player_box[as.integer(as.character(inputs$player_box$game_id)) != ids[1], , drop = FALSE]
  expect_identical(nrow(nba_player_second_chance_box(one, inputs$player_box[0, , drop = FALSE])), 0L)
  expect_identical(nrow(nba_player_second_chance_box(one, other_box)), 0L)
  expect_gt(nrow(nba_player_second_chance_box(one)), 0L)
  team <- nba_team_second_chance_box(inputs$pbp)
  games <- cbind(team, season = 2025, season_type = 2)
  expect_identical(nrow(nba_team_second_chance_season(games)), nrow(nba_team_second_chance_season(
    cbind(team, season = 2025L, season_type = 2L)
  )))
  games$season_type[1] <- 2.5
  expect_error(nba_team_second_chance_season(games), "season_type.*whole number")
  games$season_type <- "2.5"
  expect_error(nba_team_second_chance_season(games), "season_type.*whole number")
  games$season_type <- NaN
  expect_error(nba_team_second_chance_season(games), "season_type.*whole number")
  games$season_type <- "2.0"
  expect_identical(nrow(nba_team_second_chance_season(games)), nrow(nba_team_second_chance_season(
    cbind(team, season = 2025L, season_type = 2L)
  )))
  players <- nba_player_second_chance_box(inputs$pbp, inputs$player_box)
  expect_error(
    nba_player_second_chance_season(cbind(players, season = 2024.5, season_type = 2L)),
    "season.*whole number"
  )
})

test_that("many games in any row order give each game's own counts and tags, rows back in input order", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- sc_inputs("nba")
  pbp <- inputs$pbp
  shuffled <- withr::with_seed(20261130, pbp[sample(nrow(pbp)), , drop = FALSE])
  every <- as.data.frame(nba_team_second_chance_box(shuffled))
  one <- do.call(rbind, lapply(split(pbp, as.character(pbp$game_id)), nba_team_second_chance_box))
  one <- as.data.frame(one[order(one$game_id), ])
  rownames(one) <- NULL
  expect_identical(every, one)
  # each shuffled row keeps the tags of the same row in play order
  sorted <- nba_second_chance_plays(pbp)
  flagged <- nba_second_chance_plays(shuffled)
  expect_identical(flagged$text, shuffled$text)
  back <- match(seq_len(nrow(pbp)), as.integer(rownames(shuffled)))
  expect_identical(as.data.frame(flagged[back, sc_tags]), as.data.frame(sorted[, sc_tags]))
  # a data.table, character ids or integer64 ids give the same answer
  dt <- data.table::as.data.table(pbp)
  for (col in c("game_id", "team_id", "home_team_id", "away_team_id")) dt[[col]] <- as.character(dt[[col]])
  expect_identical(nba_team_second_chance_box(dt), nba_team_second_chance_box(pbp))
  expect_identical(
    nba_player_second_chance_box(dt, inputs$player_box),
    nba_player_second_chance_box(pbp, inputs$player_box)
  )
  wide <- pbp
  for (col in c("game_id", "team_id", "home_team_id", "away_team_id", "athlete_id_1", "athlete_id_2")) {
    wide[[col]] <- bit64::as.integer64(wide[[col]])
  }
  expect_identical(nba_team_second_chance_box(wide), nba_team_second_chance_box(pbp))
  expect_identical(nba_player_second_chance_box(wide), nba_player_second_chance_box(pbp))
})

test_that("with no play that names an offense, and on bad input: the empty schema, or a clear error", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- sc_inputs("nba")
  pbp <- inputs$pbp
  full_team <- nba_team_second_chance_box(pbp)
  full_player <- nba_player_second_chance_box(pbp, inputs$player_box)
  types <- function(x) vapply(x, typeof, "")
  expect_empty_like <- function(x, like) {
    expect_identical(nrow(x), 0L)
    expect_identical(types(x), types(like))
  }
  # no rows; rows but no play that names an offense (fouls, substitutions, timeouts)
  pregame <- pbp[!grepl("(?i)shot|layup|dunk|jump|throw|turnover|rebound|tip|hook|bank|alley|traveling",
    pbp$type_text, perl = TRUE) & !(pbp$shooting_play %in% TRUE), , drop = FALSE]
  expect_gt(nrow(pregame), 0L)
  for (none in list(pbp[0, , drop = FALSE], pregame)) {
    expect_empty_like(nba_team_second_chance_box(none), full_team)
    expect_empty_like(nba_player_second_chance_box(none, inputs$player_box), full_player)
    expect_empty_like(nba_player_second_chance_box(none), full_player)
    plays <- nba_second_chance_plays(none)
    expect_identical(nrow(plays), nrow(none))
    expect_true(all(is.na(plays$possession_number)))
    expect_true(all(plays$sc_play_pts == 0L))
  }
  # every game_id missing: no game, one warning
  blank <- pbp
  blank$game_id <- NA
  expect_warning(team <- nba_team_second_chance_box(blank), "without a numeric game_id")
  expect_warning(blank_plays <- nba_second_chance_plays(blank), "without a numeric game_id")
  expect_identical(nrow(blank_plays), nrow(blank))
  expect_true(all(is.na(blank_plays$possession_number)))
  expect_empty_like(team, full_team)
  # the season sums of nothing
  season <- nba_team_second_chance_season(cbind(full_team[0, ], season = integer(), season_type = integer()))
  expect_identical(nrow(season), 0L)
  expect_identical(names(season)[1:4], c("season", "season_type", "team_id", "games"))
  pseason <- nba_player_second_chance_season(cbind(full_player[0, ], season = integer(), season_type = integer()))
  expect_identical(nrow(pseason), 0L)
  expect_identical(names(pseason)[1:5], c("season", "season_type", "athlete_id", "team_id", "games"))
  # missing columns and bad values
  expect_error(nba_team_second_chance_box(pbp[, setdiff(names(pbp), "type_text")]), "type_text")
  no_clock <- pbp[, setdiff(names(pbp), c("start_quarter_seconds_remaining", "start_period_seconds_remaining"))]
  expect_error(nba_team_second_chance_box(no_clock), "period clock")
  expect_error(nba_player_second_chance_box(pbp, inputs$player_box[, c("game_id", "team_id")]), "athlete_id")
  expect_error(nba_player_second_chance_box(pbp, list(game_id = 1)), "data frame")
  expect_error(nba_team_second_chance_season(full_team[, c("game_id", "team_id")]), "season")
  bad <- cbind(full_team, season = 2025L, season_type = "regular")
  expect_error(nba_team_second_chance_season(bad), "season_type")
  expect_error(nba_second_chance_plays(list(a = 1)), "data frame")
})

# the documented divergences from sdv-py (inputs the releases never carry):
# no oracle, so each is checked against the unedited input
test_that("a game whose first play lacks its team ids takes them from a later play", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- sc_inputs("nba")
  pbp <- inputs$pbp
  first <- !duplicated(as.character(pbp$game_id))
  edited <- pbp
  edited$home_team_id[first] <- NA
  edited$away_team_id[first] <- NA
  expect_identical(nba_team_second_chance_box(edited), nba_team_second_chance_box(pbp))
  expect_identical(
    nba_player_second_chance_box(edited, inputs$player_box),
    nba_player_second_chance_box(pbp, inputs$player_box)
  )
})

test_that("a NaN number reads as missing", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  pbp <- sc_inputs("nba")$pbp
  rows <- seq(3L, nrow(pbp), by = 17L)
  with_na <- with_nan <- pbp
  for (col in c("start_quarter_seconds_remaining", "home_score", "away_score")) {
    with_na[[col]] <- as.double(with_na[[col]])
    with_nan[[col]] <- as.double(with_nan[[col]])
    with_na[[col]][rows] <- NA_real_
    with_nan[[col]][rows] <- NaN
  }
  expect_identical(nba_team_second_chance_box(with_nan), nba_team_second_chance_box(with_na))
  sc <- c("possession_number", "chance_number", "is_second_chance_play", "sc_play_pts")
  expect_identical(nba_second_chance_plays(with_nan)[sc], nba_second_chance_plays(with_na)[sc])
})
