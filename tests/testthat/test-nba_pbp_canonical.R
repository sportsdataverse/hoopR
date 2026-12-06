## nba_pbp_canonical() against sportsdataverse-py's nba_pbp_canonical() on the same release rows
## (fixtures/pbp_canonical/README.md).

.read_canonical_nba <- function(file) {
  as.data.frame(arrow::read_parquet(testthat::test_path("fixtures", "pbp_canonical", file)))
}

test_that("nba_pbp_canonical() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  for (league in c("nba_pbp", "wnba_pbp")) {
    pbp <- .read_canonical_nba(paste0(league, ".parquet"))
    want <- .read_canonical_nba(paste0("expected_nba_pbp_canonical_", league, ".parquet"))
    got <- nba_pbp_canonical(pbp)
    added <- setdiff(names(want), c("game_id", "order_index"))
    expect_identical(names(got), c(names(pbp), added), label = paste("columns", league))
    expect_identical(as.numeric(got$order_index), as.numeric(want$order_index))
    for (col in added) {
      a <- got[[col]]
      b <- want[[col]]
      if (is.numeric(b) || inherits(b, "integer64")) {
        a <- as.numeric(a)
        b <- as.numeric(b)
      }
      expect_equal(a, b, label = paste(league, col), expected.label = "sportsdataverse-py")
    }
  }
})

test_that("nba_pbp_canonical() keeps the input, runs twice and checks its columns", {
  skip_if_not_installed("arrow")
  pbp <- .read_canonical_nba("nba_pbp.parquet")
  got <- nba_pbp_canonical(pbp)
  expect_identical(got[names(pbp)], pbp)
  expect_identical(nba_pbp_canonical(got), got)
  expect_error(nba_pbp_canonical(pbp[setdiff(names(pbp), "score_home")]), "score_home")
  bare <- pbp[setdiff(names(pbp), c(paste0("off_player_", 1:5), paste0("def_player_", 1:5)))]
  expect_false("home_1_player_id" %in% names(nba_pbp_canonical(bare)))
})

test_that("nba_pbp_canonical() takes a data.table and an empty play-by-play", {
  skip_if_not_installed("arrow")
  pbp <- .read_canonical_nba("nba_pbp.parquet")
  got <- nba_pbp_canonical(pbp)
  expect_equal(as.data.frame(nba_pbp_canonical(data.table::as.data.table(pbp))), got)
  expect_no_warning(empty <- nba_pbp_canonical(pbp[0, ]))
  expect_identical(names(empty), names(got))
  expect_identical(nrow(empty), 0L)
})

test_that(".nba_mode_by() takes the most frequent team, the smaller id of a tie", {
  dt <- data.table::data.table(
    game_id = c(rep("a", 5), rep("b", 4)),
    location = "h",
    team_id = c(30L, 30L, 30L, 10L, 20L, 20L, 20L, 10L, 10L)
  )
  got <- .nba_mode_by(dt, c("game_id", "location"))
  expect_identical(got$team_id[got$game_id == "a"], 30L) # a majority beats a smaller id
  expect_identical(got$team_id[got$game_id == "b"], 10L) # 2-2: the smaller id
})

test_that(".nba_id reads a number as its text would", {
  # a double just off a whole number rounds as the 15-digit text does, not down
  expect_identical(.nba_id(c(1610612737 - 1e-6, 2 - 2e-16, 203501, NA)), c(1610612737L, 2L, 203501L, NA))
  expect_identical(.nba_id(c("203501.0", "", NA)), c(203501L, NA, NA))
  expect_identical(.nba_id(factor(c("12", "7"))), c(12L, 7L))
})
