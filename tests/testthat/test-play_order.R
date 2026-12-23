### The corrected play order: nba_/mbb_game_story() and the second-chance count
### read a game in `order_index` order where every play has a distinct one, else
### in `game_play_number` order (sportsdataverse-py's _sort_in_play_order).
###
### Inputs are real released games whose running score steps back in ESPN's
### order; the oracles are sdv-py's output, keyed by `case` and `league`
### (fixtures/play_order/README.md and data-raw/parity_play_order_oracle.py).

test_that("the index key: whole, partial, repeated, text and one-play games", {
  key <- hoopR:::.bb_index_key
  expect_identical(key(NULL, c(1L, 1L)), c(NA_real_, NA_real_))
  expect_identical(key(c(2, 1, 5), c(1L, 1L, 2L)), c(2, 1, 5))
  expect_identical(key(c(2, NA, 5), c(1L, 1L, 2L)), c(NA, NA, 5))
  expect_identical(key(c(3, 1, 3, 3), c(1L, 1L, 1L, 2L)), c(NA, NA, NA, 3))
  expect_identical(key(factor(c("10", "2")), c(1L, 1L)), c(10, 2))
  expect_identical(key(numeric(), integer()), numeric())
})

skip_on_cran()
skip_if_not_installed("arrow")
skip_if_not_installed("bit64")

po_path <- function(file) testthat::test_path("fixtures", "play_order", paste0("play_order_", file, ".parquet"))

# 64-bit integers as character, exact (college play ids pass 2^53)
po_read <- function(file) {
  x <- as.data.frame(arrow::read_parquet(po_path(file)))
  for (col in names(x)) {
    if (inherits(x[[col]], "integer64")) x[[col]] <- bit64::as.character.integer64(x[[col]])
  }
  x
}

po_inputs <- function(league) {
  lapply(c(pbp = "pbp", team_box = "team_box", player_box = "player_box"), function(f) {
    x <- po_read(f)
    x <- x[x$league == league, setdiff(names(x), "league"), drop = FALSE]
    rownames(x) <- NULL
    x
  })
}

po_cases <- c("released", "one_null", "repeated", "no_index", "shuffled", "no_wp", "no_wp_no_index")

# the generator's edit for each case
po_case <- function(case, pbp) {
  idx <- switch(case,
    one_null = pbp$order_index_one_null,
    repeated = pbp$order_index_repeated,
    pbp$order_index
  )
  pbp$order_index <- idx
  pbp <- pbp[, setdiff(names(pbp), c("order_index_one_null", "order_index_repeated")), drop = FALSE]
  if (startsWith(case, "no_wp")) pbp$wp_delta <- NA_real_
  if (endsWith(case, "no_index")) pbp$order_index <- NULL
  if (case == "shuffled") {
    pbp$order_index <- as.character(pbp$order_index)
    pbp <- pbp[rev(seq_len(nrow(pbp))), , drop = FALSE]
  }
  pbp
}

po_expect <- function(r, o, info) {
  expect_identical(names(r), names(o), info = info)
  expect_equal(nrow(r), nrow(o), info = info)
  if (nrow(r) != nrow(o)) return(invisible())
  for (col in names(o)) {
    if (is.double(r[[col]])) {
      expect_equal(r[[col]], as.double(o[[col]]), tolerance = 1e-9, info = paste(info, col))
    } else {
      expect_identical(as.character(r[[col]]), as.character(o[[col]]), info = paste(info, col))
    }
  }
}

po_fn <- function(league, what) get(paste0(league, "_", what), envir = asNamespace("hoopR"))

# every frame both functions return for one case
po_run <- function(league, case, inp = po_inputs(league)) {
  pbp <- po_case(case, inp$pbp)
  plays <- as.data.frame(po_fn(league, "second_chance_plays")(pbp))
  flags <- c(
    "game_id", "game_play_number", "possession_number", "offense_team_id", "chance_number",
    "is_second_chance_possession", "is_second_chance_play", "sc_play_pts"
  )
  plays <- plays[order(as.numeric(plays$game_id), plays$game_play_number), flags, drop = FALSE]
  c(
    po_fn(league, "game_story")(pbp, inp$team_box, inp$player_box),
    list(
      sc_plays = plays,
      sc_team_box = po_fn(league, "team_second_chance_box")(pbp),
      sc_player_box = po_fn(league, "player_second_chance_box")(pbp, inp$player_box)
    )
  )
}

po_frames <- c(
  "summary", "edges", "moment", "periods", "runs", "performers", "sc_plays", "sc_team_box", "sc_player_box"
)

test_that("a game is read in order_index order where it is whole, else in game_play_number order, as sdv-py does", {
  oracle <- lapply(stats::setNames(po_frames, po_frames), function(f) po_read(paste0(f, "_oracle")))
  for (league in c("nba", "mbb")) {
    inp <- po_inputs(league)
    for (case in po_cases) {
      got <- po_run(league, case, inp)
      for (f in po_frames) {
        o <- oracle[[f]]
        o <- o[o$case == case & o$league == league, setdiff(names(o), c("case", "league")), drop = FALSE]
        po_expect(got[[f]], o, paste(league, case, f))
      }
    }
  }
})

test_that("the corrected order keeps the running score from stepping back, and changes the story", {
  steps_back <- function(pbp, by) {
    o <- order(as.numeric(pbp$game_id), as.numeric(pbp[[by]]))
    same <- diff(as.numeric(pbp$game_id[o])) == 0
    sum(same & (diff(pbp$home_score[o]) < 0 | diff(pbp$away_score[o]) < 0))
  }
  for (league in c("nba", "mbb")) {
    pbp <- po_inputs(league)$pbp
    expect_gt(steps_back(pbp, "game_play_number"), steps_back(pbp, "order_index"))
    a <- po_run(league, "released")
    b <- po_run(league, "no_index")
    expect_false(isTRUE(all.equal(a$runs, b$runs)), info = league)
    expect_false(isTRUE(all.equal(a$sc_team_box, b$sc_team_box)), info = league)
  }
})

test_that("a column whose name only starts with order_index is not read as the index", {
  inp <- po_inputs("nba")
  pbp <- po_case("no_index", inp$pbp)
  pbp$order_index_raw <- rev(seq_len(nrow(pbp)))
  expect_identical(
    nba_game_story(pbp, inp$team_box, inp$player_box)$runs, po_run("nba", "no_index", inp)$runs
  )
  expect_identical(nba_team_second_chance_box(pbp), po_run("nba", "no_index", inp)$sc_team_box)
})
