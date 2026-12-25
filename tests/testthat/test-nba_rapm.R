## Tests for .build_rapm_design — RAPM sparse design matrix builder.
##
## All tests run offline (no network calls).  `.build_rapm_design` is an
## internal unexported function; access it after devtools::load_all() via
## hoopR:::.build_rapm_design().

# ---------------------------------------------------------------------------
# Helper: construct a possessions data.frame from a list of row specs
# ---------------------------------------------------------------------------

.poss_df <- function(rows) {
  d <- list()
  for (i in 1:5) {
    d[[paste0("off_player_", i)]] <- vapply(rows, function(r) r$off[i], integer(1))
  }
  for (i in 1:5) {
    d[[paste0("def_player_", i)]] <- vapply(rows, function(r) r$def[i], integer(1))
  }
  d[["points"]] <- vapply(rows, function(r) r$pts, numeric(1))
  as.data.frame(d)
}

# ---------------------------------------------------------------------------
# Core encoding test — mirrors Python test_design_matrix_encoding
# ---------------------------------------------------------------------------

test_that(".build_rapm_design encodes offense/defense indicators correctly", {
  skip_if_not_installed("Matrix")
  skip_on_cran()
  rows <- list(
    list(off = c(1L, 2L, 3L, 4L, 5L),    def = c(11L, 12L, 13L, 14L, 15L), pts = 2),
    list(off = c(11L, 12L, 13L, 14L, 15L), def = c(1L,  2L,  3L,  4L,  5L),  pts = 0)
  )
  des <- .build_rapm_design(.poss_df(rows))

  # player_ids: sorted distinct across all 10 lineup cols → c(1:5, 11:15), P=10
  expect_equal(des$player_ids, c(1L, 2L, 3L, 4L, 5L, 11L, 12L, 13L, 14L, 15L))
  P <- length(des$player_ids)
  expect_equal(P, 10L)

  # Matrix dimensions: 2 possessions × 2P columns
  expect_equal(dim(des$X), c(2L, 2L * P))

  # Convert to dense for hand-checking
  Xd <- as.matrix(des$X)

  # Named index: player_id -> column (1-based)
  idx <- setNames(seq_along(des$player_ids), as.character(des$player_ids))

  # Possession 1: players 1-5 on OFFENSE (cols 1..P), players 11-15 on DEFENSE (cols P+1..2P)
  for (p in as.character(1:5)) {
    expect_equal(Xd[1, idx[[p]]],       1,
                 label = paste0("poss1 offense player ", p, " col=", idx[[p]]))
  }
  for (p in as.character(11:15)) {
    expect_equal(Xd[1, P + idx[[p]]],   1,
                 label = paste0("poss1 defense player ", p, " col=", P + idx[[p]]))
  }

  # Possession 1: exactly 10 ones (5 offense + 5 defense), no bleed into wrong half
  expect_equal(sum(Xd[1, ]),            10)
  expect_equal(sum(Xd[1, 1:P]),          5)   # offense half
  expect_equal(sum(Xd[1, (P + 1):(2 * P)]), 5)  # defense half

  # Possession 2 (roles flipped): players 11-15 on offense, 1-5 on defense
  for (p in as.character(11:15)) {
    expect_equal(Xd[2, idx[[p]]],       1,
                 label = paste0("poss2 offense player ", p))
  }
  for (p in as.character(1:5)) {
    expect_equal(Xd[2, P + idx[[p]]],   1,
                 label = paste0("poss2 defense player ", p))
  }
  expect_equal(sum(Xd[2, ]), 10)

  # y vector
  expect_equal(des$y, c(2, 0))
})

# ---------------------------------------------------------------------------
# Empty input — never-raise, returns 0-by-0 matrix + empty player_ids
# ---------------------------------------------------------------------------

test_that(".build_rapm_design handles empty possessions without raising", {
  skip_if_not_installed("Matrix")
  skip_on_cran()
  empty <- data.frame(
    off_player_1 = integer(0), off_player_2 = integer(0),
    off_player_3 = integer(0), off_player_4 = integer(0),
    off_player_5 = integer(0),
    def_player_1 = integer(0), def_player_2 = integer(0),
    def_player_3 = integer(0), def_player_4 = integer(0),
    def_player_5 = integer(0),
    points       = numeric(0)
  )

  des <- .build_rapm_design(empty)

  # Never raises
  expect_true(is.list(des))

  # player_ids empty
  expect_equal(length(des$player_ids), 0L)

  # y empty
  expect_equal(length(des$y), 0L)

  # X: 0 rows (Matrix sparseMatrix with 0×0 dims)
  expect_equal(nrow(des$X), 0L)
  expect_equal(ncol(des$X), 0L)
})

# ---------------------------------------------------------------------------
# NA lineup drop — possessions with any NA in the 10 lineup cols are dropped
# ---------------------------------------------------------------------------

test_that(".build_rapm_design drops possessions with NA lineup cells (never-raise)", {
  skip_if_not_installed("Matrix")
  skip_on_cran()
  # Two possessions: first has NA in off_player_3; second is fully valid
  df <- data.frame(
    off_player_1 = c(NA_integer_, 1L),
    off_player_2 = c(2L,         2L),
    off_player_3 = c(3L,         3L),
    off_player_4 = c(4L,         4L),
    off_player_5 = c(5L,         5L),
    def_player_1 = c(11L,        11L),
    def_player_2 = c(12L,        12L),
    def_player_3 = c(13L,        13L),
    def_player_4 = c(14L,        14L),
    def_player_5 = c(15L,        15L),
    points       = c(2,           0)
  )

  des <- .build_rapm_design(df)

  # Only the fully-valid possession survives → 1 row
  expect_equal(nrow(des$X), 1L)
  expect_equal(length(des$y), 1L)

  # Points of the surviving possession = 0 (the second row)
  expect_equal(des$y, 0)

  # NA points are dropped too (the intercept fit cannot take them)
  df_na_pts <- df
  df_na_pts$off_player_1 <- 1L
  df_na_pts$points <- c(NA_real_, 0)
  expect_equal(.build_rapm_design(df_na_pts)$y, 0)

  # A missing points column is a caller error, not an empty result
  expect_error(.build_rapm_design(df[, names(df) != "points"]), "points")

  # All-NA rows → empty result (never-raise)
  df_all_na <- data.frame(
    off_player_1 = NA_integer_, off_player_2 = NA_integer_,
    off_player_3 = NA_integer_, off_player_4 = NA_integer_,
    off_player_5 = NA_integer_,
    def_player_1 = NA_integer_, def_player_2 = NA_integer_,
    def_player_3 = NA_integer_, def_player_4 = NA_integer_,
    def_player_5 = NA_integer_,
    points       = NA_real_
  )
  des2 <- .build_rapm_design(df_all_na)
  expect_equal(length(des2$player_ids), 0L)
  expect_equal(nrow(des2$X), 0L)
})

# ===========================================================================
# nba_rapm() — ridge fit + synthetic-recovery gate
# ===========================================================================

# ---------------------------------------------------------------------------
# Schema / sign / possession-counts test — tiny hand frame
# ---------------------------------------------------------------------------

test_that("nba_rapm returns correct schema on a tiny hand frame", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  # 6 players: 1,2,3 = offense; 4,5,6 = defense; 4 possessions
  rows <- list(
    list(off = c(1L, 2L, 3L, 7L, 8L), def = c(4L, 5L, 6L, 9L, 10L), pts = 2),
    list(off = c(1L, 2L, 3L, 7L, 8L), def = c(4L, 5L, 6L, 9L, 10L), pts = 1),
    list(off = c(4L, 5L, 6L, 9L, 10L), def = c(1L, 2L, 3L, 7L, 8L), pts = 0),
    list(off = c(4L, 5L, 6L, 9L, 10L), def = c(1L, 2L, 3L, 7L, 8L), pts = 3)
  )
  df  <- .poss_df(rows)
  out <- suppressWarnings(nba_rapm(df))

  # 6-column schema
  expect_true(is.data.frame(out))
  expect_true(all(c("player_id", "o_rapm", "d_rapm", "rapm",
                     "off_poss", "def_poss") %in% names(out)))

  # Types
  expect_true(is.integer(out$player_id))
  expect_true(is.numeric(out$o_rapm))
  expect_true(is.numeric(out$d_rapm))
  expect_true(is.numeric(out$rapm))
  expect_true(is.integer(out$off_poss))
  expect_true(is.integer(out$def_poss))

  # rapm == o_rapm + d_rapm (exactly, not just tolerance)
  expect_equal(out$rapm, out$o_rapm + out$d_rapm)

  # All 10 players present
  expect_equal(nrow(out), 10L)

  # Sorted by player_id
  expect_equal(out$player_id, sort(out$player_id))

  # Possession counts: each player appears on offense in 2 possessions
  # and on defense in 2 possessions (symmetrically split)
  poss_per_player <- 2L
  expect_true(all(out$off_poss == poss_per_player),
              label = "all players have 2 offensive possessions")
  expect_true(all(out$def_poss == poss_per_player),
              label = "all players have 2 defensive possessions")
})

test_that("nba_rapm warns and uses a fixed lambda when cross-validation fails", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  local_mocked_bindings(cv.glmnet = function(...) stop("bad {lambda} path"), .package = "glmnet")
  rows <- list(
    list(off = c(1L, 2L, 3L, 7L, 8L), def = c(4L, 5L, 6L, 9L, 10L), pts = 0),
    list(off = c(1L, 2L, 3L, 7L, 8L), def = c(4L, 5L, 6L, 9L, 10L), pts = 2),
    list(off = c(4L, 5L, 6L, 9L, 10L), def = c(1L, 2L, 3L, 7L, 8L), pts = 1)
  )
  expect_warning(out <- nba_rapm(.poss_df(rows)), "bad \\{lambda\\} path")
  expect_equal(nrow(out), 10L)
  expect_true(all(is.finite(out$rapm)))
})

test_that("nba_rapm returns all-average players on constant points (never-raise)", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  # glmnet refuses a constant response once an intercept is fitted.
  same <- list(off = c(1L, 2L, 3L, 7L, 8L), def = c(4L, 5L, 6L, 9L, 10L), pts = 1)
  for (rows in list(rep(list(same), 30L), list(same))) {
    out <- nba_rapm(.poss_df(rows))
    expect_equal(nrow(out), 10L)
    expect_true(all(out$o_rapm == 0 & out$d_rapm == 0 & out$rapm == 0))
  }
})

test_that("nba_rapm returns all-average players when one lineup plays every possession", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  # Every predictor has zero variance; glmnet 4.1-1 refuses that design.
  a <- list(off = c(1L, 2L, 3L, 7L, 8L), def = c(4L, 5L, 6L, 9L, 10L), pts = 0)
  b <- a
  b$pts <- 2
  local_mocked_bindings(glmnet = function(...) stop("zero variance"),
                        cv.glmnet = function(...) stop("zero variance"), .package = "glmnet")
  for (rows in list(list(a, b), rep(list(a, b), 10L))) {
    expect_no_warning(out <- nba_rapm(.poss_df(rows)))
    expect_equal(nrow(out), 10L)
    expect_true(all(out$o_rapm == 0 & out$d_rapm == 0 & out$rapm == 0))
  }
})

# ---------------------------------------------------------------------------
# Empty input — never-raise, returns 0-row frame with correct schema
# ---------------------------------------------------------------------------

test_that("nba_rapm returns 0-row schema frame on empty input (never-raise)", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  empty <- data.frame(
    off_player_1 = integer(0), off_player_2 = integer(0),
    off_player_3 = integer(0), off_player_4 = integer(0),
    off_player_5 = integer(0),
    def_player_1 = integer(0), def_player_2 = integer(0),
    def_player_3 = integer(0), def_player_4 = integer(0),
    def_player_5 = integer(0),
    points       = numeric(0)
  )

  out <- nba_rapm(empty)

  # Never raises
  expect_true(is.data.frame(out))

  # 0 rows
  expect_equal(nrow(out), 0L)

  # 6-column schema present
  expect_true(all(c("player_id", "o_rapm", "d_rapm", "rapm",
                     "off_poss", "def_poss") %in% names(out)))

  # Correct types even on empty frame
  expect_true(is.integer(out$player_id))
  expect_true(is.numeric(out$o_rapm))
  expect_true(is.numeric(out$d_rapm))
  expect_true(is.numeric(out$rapm))
  expect_true(is.integer(out$off_poss))
  expect_true(is.integer(out$def_poss))
})

# ---------------------------------------------------------------------------
# Synthetic-recovery gate — the binding model-correctness test
# ---------------------------------------------------------------------------

test_that("nba_rapm recovers planted player effects (synthetic recovery)", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  set.seed(42)
  P         <- 40L
  true_off  <- rnorm(P, 0, 0.06)
  true_def  <- rnorm(P, 0, 0.06)
  players   <- seq_len(P)
  M         <- 8000L

  rows <- vector("list", M)
  for (m in seq_len(M)) {
    pick <- sample(players, 10L)
    off5 <- pick[1:5]
    def5 <- pick[6:10]
    pts  <- 1.05 +
              sum(true_off[off5]) -
              sum(true_def[def5]) +
              rnorm(1L, 0, 0.4)
    pts  <- max(0, round(pts))
    rows[[m]] <- list(
      off = as.integer(off5),
      def = as.integer(def5),
      pts = pts
    )
  }

  df  <- .poss_df(rows)
  out <- nba_rapm(df)
  out <- out[order(out$player_id), ]

  corr_off <- cor(out$o_rapm, true_off[out$player_id])
  corr_def <- cor(out$d_rapm, true_def[out$player_id])

  message(sprintf("Synthetic recovery: corr_off=%.4f  corr_def=%.4f",
                  corr_off, corr_def))

  # Ridge shrinks magnitude but must RECOVER the structure
  expect_gt(corr_off, 0.7)
  expect_gt(corr_def, 0.7)

  # Centred: the intercept absorbs the ~1.05 pts/poss mean, so the
  # possession-weighted means sit near 0 while the spread stays non-trivial.
  expect_gt(sd(out$o_rapm), 1)
  expect_lt(abs(stats::weighted.mean(out$o_rapm, out$off_poss)), 0.5)
  expect_lt(abs(stats::weighted.mean(out$d_rapm, out$def_poss)), 0.5)
  # Identified invariant (intercept + equal penalty): each block sums to 0,
  # up to glmnet's convergence tolerance.
  expect_lt(abs(mean(out$o_rapm)), 0.01 * sd(out$o_rapm))
  expect_lt(abs(mean(out$d_rapm)), 0.01 * sd(out$d_rapm))

  # Determinism: second call on same data gives identical rapm
  out2 <- nba_rapm(df)
  out2 <- out2[order(out2$player_id), ]
  expect_equal(out$rapm, out2$rapm)
})

# ===========================================================================
# End-to-end smoke — real fixture (offline)
# ===========================================================================

test_that("nba_rapm runs end-to-end on a real game (offline smoke)", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  pbp  <- readRDS(test_path("fixtures", "nba_engine", "pbp_0022200001.rds"))
  poss <- .attach_possession_lineups(.build_possessions(pbp), pbp)

  out  <- nba_rapm(poss)

  # Basic shape
  expect_true(is.data.frame(out))
  expect_true(nrow(out) > 0)
  expect_named(out, c("player_id", "o_rapm", "d_rapm", "rapm", "off_poss", "def_poss"))

  # All RAPM values finite (ridge never produces Inf/NaN)
  expect_true(all(is.finite(out$rapm)))

  # Mean absolute RAPM is loosely bounded — 1 game is noisy but not explosive
  expect_true(abs(mean(out$rapm)) < 50)

  # Deterministic by construction (fixed CV folds): a second call on the same
  # possessions returns identical output with NO set.seed() between calls.
  out2 <- nba_rapm(poss)
  expect_equal(
    out[order(out$player_id), ]$rapm,
    out2[order(out2$player_id), ]$rapm
  )
})

test_that("nba_rapm O/D values are centred on a real game (intercept fitted)", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  pbp  <- readRDS(test_path("fixtures", "nba_engine", "pbp_0022200001.rds"))
  poss <- .attach_possession_lineups(.build_possessions(pbp), pbp)
  out  <- nba_rapm(poss)

  # Without an intercept the mean points per possession leaked into the
  # coefficients: weighted mean O-RAPM was ~ +10, D-RAPM ~ -10.
  expect_gt(sd(out$o_rapm), 0)
  expect_lt(abs(stats::weighted.mean(out$o_rapm, out$off_poss)), 0.5)
  expect_lt(abs(stats::weighted.mean(out$d_rapm, out$def_poss)), 0.5)
  # Identified invariant (intercept + equal penalty): each block sums to 0,
  # up to glmnet's convergence tolerance.
  expect_lt(abs(mean(out$o_rapm)), 0.01 * sd(out$o_rapm))
  expect_lt(abs(mean(out$d_rapm)), 0.01 * sd(out$d_rapm))

  # Adding a constant to every possession's points moves only the intercept,
  # never a player's rating. Fails without an intercept.
  poss_shift <- poss
  poss_shift$points <- poss_shift$points + 3
  out_shift <- nba_rapm(poss_shift)
  expect_equal(out_shift$o_rapm, out$o_rapm, tolerance = 1e-8)
  expect_equal(out_shift$d_rapm, out$d_rapm, tolerance = 1e-8)
})

# ===========================================================================
# Parity with sportsdataverse-py at a fixed penalty (offline)
# ===========================================================================

test_that("nba_rapm matches sportsdataverse-py at the same alpha", {
  skip_if_not_installed("Matrix")
  skip_on_cran()
  # rapm_sdvpy.csv: sportsdataverse-py's fit of these possessions, at its NBA
  # penalty and at a light one (data-raw/parity_rapm_oracle.py).
  gold <- utils::read.csv(test_path("fixtures", "nba_engine", "rapm_sdvpy.csv"))
  poss <- do.call(rbind, lapply(c("0022200001", "0022300001"), function(g) {
    pbp <- readRDS(test_path("fixtures", "nba_engine", paste0("pbp_", g, ".rds")))
    .attach_possession_lineups(.build_possessions(pbp), pbp)
  }))
  expect_length(unique(gold$alpha), 2L)

  for (alpha in unique(gold$alpha)) {
    want <- gold[gold$alpha == alpha, ]
    out  <- nba_rapm(poss, alpha = alpha)
    expect_equal(out$player_id, want$player_id)
    expect_equal(out$off_poss, want$off_poss)
    expect_equal(out$def_poss, want$def_poss)
    for (col in c("o_rapm", "d_rapm", "rapm")) {
      expect_lt(max(abs(out[[col]] - want[[col]])), 1e-8)
    }
  }
})

test_that("nba_rapm takes alpha as NULL or one positive number", {
  skip_if_not_installed("Matrix")
  for (bad in list(0, -1, NA_real_, Inf, c(1, 2), "100")) {
    expect_error(nba_rapm(data.frame(), alpha = bad), "single positive number")
  }
})

# ===========================================================================
# Gated live test
# ===========================================================================

test_that("nba_rapm works live end-to-end", {
  skip_if_not_installed("glmnet")
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_test()
  poss <- nba_possession_lineups(game_id = "0022200001")
  skip_if(nrow(poss) == 0, "nba_possession_lineups returned empty frame (live API unavailable)")
  out <- nba_rapm(poss)
  skip_if(nrow(out) == 0, "nba_rapm returned empty frame")
  expect_true(nrow(out) > 0)
  expect_true(all(is.finite(out$rapm)))
  Sys.sleep(3)
})

test_that("nba_rapm says when alpha is too small to matter", {
  skip_if_not_installed("Matrix")
  # two possessions, the same ten players with the sides swapped: singular unless the penalty counts
  poss <- as.data.frame(rbind(c(1:10, 2), c(6:10, 1:5, 0)))
  names(poss) <- c(paste0("off_player_", 1:5), paste0("def_player_", 1:5), "points")
  expect_error(nba_rapm(poss, alpha = 1e-20), "too small")
  expect_equal(nrow(nba_rapm(poss, alpha = 100)), 10L)
})
