### Parity oracle for sportsdataverse-py's basketball game story:
###   sportsdataverse/nba/nba_game_story.py (adapter) +
###   sportsdataverse/_common/game_story.py (core) -> nba_game_story(), mbb_game_story()
###
### Inputs are real released NBA and men's college games (and the same games
### edited one way per case); the oracles are sdv-py's output, one parquet per
### frame, keyed by `case` and `league` (fixtures/game_story/README.md and
### data-raw/parity_game_story_oracle.py).

skip_on_cran()

gs_path <- function(...) testthat::test_path("fixtures", "game_story", ...)

# the play id as load_mbb_pbp() hands it over: character
gs_read <- function(file) {
  x <- as.data.frame(arrow::read_parquet(gs_path(file)))
  for (col in names(x)) {
    if (inherits(x[[col]], "integer64")) x[[col]] <- bit64::as.character.integer64(x[[col]])
  }
  x
}

gs_frames <- c("summary", "edges", "moment", "periods", "runs", "performers")

gs_expect_frame <- function(r, o, info) {
  expect_identical(names(r), names(o), info = info)
  expect_equal(nrow(r), nrow(o), info = info)
  if (nrow(r) != nrow(o)) return(invisible())
  for (col in names(o)) {
    i <- paste(info, col)
    if (is.double(r[[col]])) {
      # float sums: the two engines add in different orders
      expect_equal(r[[col]], as.double(o[[col]]), tolerance = 1e-9, info = i)
    } else {
      expect_identical(as.character(r[[col]]), as.character(o[[col]]), info = i)
    }
  }
}

gs_story <- function(case, league, inputs) {
  pick <- lapply(inputs, function(x) {
    x <- x[x$case == case & x$league == league, , drop = FALSE]
    x[, !names(x) %in% c("case", "league"), drop = FALSE]
  })
  f <- if (league == "nba") nba_game_story else mbb_game_story
  f(pick$pbp, pick$team_box, pick$player_box)
}

test_that("nba_game_story and mbb_game_story match sdv-py on every frame, row and column", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- list(
    pbp = gs_read("game_story_pbp.parquet"),
    team_box = gs_read("game_story_team_box.parquet"),
    player_box = gs_read("game_story_player_box.parquet")
  )
  oracle <- lapply(stats::setNames(gs_frames, gs_frames), function(f) {
    gs_read(paste0("game_story_", f, "_oracle.parquet"))
  })
  cases <- unique(inputs$pbp$case)
  expect_setequal(cases, c("scored", "no_wp", "null_game_id", "one_side_count", "no_splits", "tie", "loser_only_split"))
  for (case in cases) {
    for (league in c("nba", "mbb")) {
      # the edited rows are NBA rows: three plays of 401810169 and one player row
      story <- NULL
      if (case == "null_game_id" && league == "nba") {
        expect_warning(story <- gs_story(case, league, inputs), "dropped rows without a.*3 pbp, 1 player_box")
      } else {
        expect_no_warning(story <- gs_story(case, league, inputs))
      }
      for (f in gs_frames) {
        o <- oracle[[f]]
        o <- o[o$case == case & o$league == league, setdiff(names(o), c("case", "league")), drop = FALSE]
        gs_expect_frame(story[[f]], o, paste(case, league, f))
      }
    }
  }
})

# every warning `expr` raises, muffled, beside its value
gs_warnings <- function(expr) {
  w <- character()
  value <- withCallingHandlers(expr, warning = function(cnd) {
    w <<- c(w, conditionMessage(cnd))
    invokeRestart("muffleWarning")
  })
  list(value = value, warnings = w)
}

test_that("a blank, whitespace-only, non-numeric or NaN game_id counts as missing, with one warning", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- list(
    pbp = gs_read("game_story_pbp.parquet"),
    team_box = gs_read("game_story_team_box.parquet"),
    player_box = gs_read("game_story_player_box.parquet")
  )
  pick <- lapply(inputs, function(x) {
    x <- x[x$case == "null_game_id" & x$league == "nba", , drop = FALSE]
    x[, !names(x) %in% c("case", "league"), drop = FALSE]
  })
  f <- get("nba_game_story")
  ref <- suppressWarnings(f(pick$pbp, pick$team_box, pick$player_box))
  na_pbp <- which(is.na(pick$pbp$game_id))
  na_player <- which(is.na(pick$player_box$game_id))
  expect_length(na_pbp, 3L)
  expect_length(na_player, 1L)
  # character ids: blank and whitespace-only strings (and a non-numeric one) in place of NA
  chr <- pick
  chr$pbp$game_id[na_pbp] <- c("", "  ", "n/a")
  chr$player_box$game_id[na_player] <- " "
  got <- gs_warnings(f(chr$pbp, chr$team_box, chr$player_box))
  expect_length(got$warnings, 1L)
  expect_match(got$warnings, "dropped rows without a.*3 pbp, 1 player_box")
  for (fr in gs_frames) gs_expect_frame(got$value[[fr]], ref[[fr]], paste("character", fr))
  # double ids (a frame built from pandas keeps NaN): NaN in place of NA
  dbl <- pick
  for (k in names(dbl)) dbl[[k]]$game_id <- as.double(dbl[[k]]$game_id)
  dbl$pbp$game_id[na_pbp] <- NaN
  dbl$player_box$game_id[na_player] <- NaN
  got <- gs_warnings(f(dbl$pbp, dbl$team_box, dbl$player_box))
  expect_length(got$warnings, 1L)
  expect_match(got$warnings, "dropped rows without a.*3 pbp, 1 player_box")
  for (fr in gs_frames) gs_expect_frame(got$value[[fr]], ref[[fr]], paste("double", fr))
})

test_that("the frames have their documented columns and types", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- list(
    pbp = gs_read("game_story_pbp.parquet"),
    team_box = gs_read("game_story_team_box.parquet"),
    player_box = gs_read("game_story_player_box.parquet")
  )
  story <- gs_story("scored", "nba", inputs)
  for (f in gs_frames) {
    expect_s3_class(story[[f]], "tbl_df")
    expect_identical(names(story[[f]]), names(hoopR:::.GS_SCHEMAS[[f]]), info = f)
    expect_identical(unname(vapply(story[[f]], typeof, "")), unname(hoopR:::.GS_SCHEMAS[[f]]), info = f)
  }
  s <- story$summary
  acct <- story$edges[story$edges$kind == "accounting", ]
  for (gid in s$game_id[s$decided]) {
    # the four accounting parts add up to the margin, exactly
    m <- s$margin[s$game_id == gid]
    expect_equal(sum(acct$points_worth[acct$game_id == gid]), m, tolerance = 1e-9)
  }
  expect_true(all(s$periods_agree))
})

test_that("without win probability the deciding score is the lead the winner keeps", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- list(
    pbp = gs_read("game_story_pbp.parquet"),
    team_box = gs_read("game_story_team_box.parquet"),
    player_box = gs_read("game_story_player_box.parquet")
  )
  pbp <- inputs$pbp[inputs$pbp$case == "scored" & inputs$pbp$game_id == 401616465, ]
  tb <- inputs$team_box[inputs$team_box$case == "scored" & inputs$team_box$game_id == 401616465, ]
  pb <- inputs$player_box[inputs$player_box$case == "scored" & inputs$player_box$game_id == 401616465, ]
  # no wp_delta column at all: hoopR does not score plays itself
  m <- nba_game_story(pbp[, names(pbp) != "wp_delta"], tb, pb)$moment
  expect_identical(m$rule, "deciding_score")
  # stale repeats of first-quarter plays dip the running score: Chicago trails 13-15 before this three
  expect_identical(m$order, 51L)
  expect_match(m$text, "^Torrey Craig makes 25-foot three")
})

test_that("missing columns abort and empty inputs give empty frames", {
  expect_error(nba_game_story(data.frame(game_id = 1L), data.frame(), data.frame()), "missing")
  pbp <- data.frame(
    game_id = integer(), id = character(), game_play_number = integer(), period_number = integer(),
    clock_display_value = character(), team_id = integer(), text = character(),
    home_score = integer(), away_score = integer()
  )
  tb <- data.frame(game_id = integer(), team_id = integer(), team_home_away = character(), team_score = integer())
  pb <- data.frame(
    game_id = integer(), team_id = integer(), athlete_id = integer(), athlete_display_name = character(),
    points = integer(), assists = integer(), rebounds = integer()
  )
  story <- mbb_game_story(pbp, tb, pb)
  expect_identical(names(story), gs_frames)
  expect_true(all(vapply(story, nrow, 0L) == 0L))
})

test_that("regulation_periods overrides the league rule and is checked", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  inputs <- list(
    pbp = gs_read("game_story_pbp.parquet"),
    team_box = gs_read("game_story_team_box.parquet"),
    player_box = gs_read("game_story_player_box.parquet")
  )
  pick <- lapply(inputs, function(x) {
    x <- x[x$case == "scored" & x$game_id == 401700176, , drop = FALSE]
    x[, !names(x) %in% c("case", "league"), drop = FALSE]
  })
  per <- mbb_game_story(pick$pbp, pick$team_box, pick$player_box)$periods
  expect_identical(per$period_label, c("H1", "H2"))
  per4 <- mbb_game_story(pick$pbp, pick$team_box, pick$player_box, regulation_periods = 4)$periods
  expect_identical(per4$period_label, c("Q1", "Q2"))
  expect_error(mbb_game_story(pick$pbp, pick$team_box, pick$player_box, regulation_periods = 3), "2 or 4")
  expect_error(mbb_game_story(pick$pbp, pick$team_box, pick$player_box, regulation_periods = c(2, 4)), "2 or 4")
  # a game with only one team row has no winner to explain: dropped
  one <- mbb_game_story(pick$pbp, pick$team_box[1, ], pick$player_box)
  expect_identical(nrow(one$summary), 0L)
})

test_that("the league rule: quarters in the NBA, halves in men's college basketball", {
  expect_identical(hoopR:::.bb_regulation("nba", c(1990L, NA)), c(4L, 4L))
  expect_identical(hoopR:::.bb_regulation("mbb", c(2015L, NA)), c(2L, 2L))
})
