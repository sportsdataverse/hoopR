## nba_pbp_possession_flags() against sportsdataverse-py's nba_pbp_possession_flags() on the same release rows
## (fixtures/pbp_canonical/README.md).

.read_flags_fixture <- function(file) {
  as.data.frame(arrow::read_parquet(testthat::test_path("fixtures", "pbp_canonical", file)))
}

test_that("nba_pbp_possession_flags() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  for (league in c("nba", "wnba")) {
    pbp <- .read_flags_fixture(paste0(league, "_pbp.parquet"))
    poss <- .read_flags_fixture(paste0(league, "_possessions.parquet"))
    want <- .read_flags_fixture(paste0("expected_nba_pbp_possession_flags_", league, ".parquet"))
    got <- nba_pbp_possession_flags(pbp, poss)
    added <- setdiff(names(want), c("game_id", "order_index"))
    expect_identical(names(got), c(names(pbp), added), label = paste("columns", league))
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

test_that("nba_pbp_possession_flags() keeps the input and rejects mixed builds", {
  skip_if_not_installed("arrow")
  pbp <- .read_flags_fixture("nba_pbp.parquet")
  poss <- .read_flags_fixture("nba_possessions.parquet")
  got <- nba_pbp_possession_flags(pbp, poss)
  expect_identical(got[names(pbp)], pbp)
  expect_identical(nba_pbp_possession_flags(got, poss), got)
  withr::local_seed(1)
  shuffled <- nba_pbp_possession_flags(pbp[sample(nrow(pbp)), ], poss)
  key <- paste(got$game_id, got$order_index)
  expect_equal(shuffled$is_second_chance[match(key, paste(shuffled$game_id, shuffled$order_index))],
               got$is_second_chance)
  bad <- pbp
  bad$possession_number <- bad$possession_number + 1
  expect_error(nba_pbp_possession_flags(bad, poss), "different\\s+builds")
  expect_error(nba_pbp_possession_flags(pbp[setdiff(names(pbp), "location")], poss), "location")
})

test_that("nba_pbp_possession_flags() takes a data.table and empty inputs", {
  skip_if_not_installed("arrow")
  pbp <- .read_flags_fixture("nba_pbp.parquet")
  poss <- .read_flags_fixture("nba_possessions.parquet")
  got <- nba_pbp_possession_flags(pbp, poss)
  expect_equal(as.data.frame(nba_pbp_possession_flags(data.table::as.data.table(pbp), poss)), got)
  expect_no_warning(empty <- nba_pbp_possession_flags(pbp[0, ], poss))
  expect_identical(names(empty), names(got))
  # no possessions: no row is covered, so every added column is NA
  uncovered <- nba_pbp_possession_flags(pbp, poss[0, ])
  expect_identical(names(uncovered), names(got))
  expect_true(all(is.na(uncovered$is_second_chance)) && all(is.na(uncovered$offense_team_id)))
})

test_that("nba_pbp_possession_flags() refuses game_ids of different types and reads Unicode-padded types", {
  skip_if_not_installed("arrow")
  pbp <- .read_flags_fixture("nba_pbp.parquet")
  poss <- .read_flags_fixture("nba_possessions.parquet")
  wrong <- poss
  wrong$game_id <- as.integer(wrong$game_id)
  expect_error(nba_pbp_possession_flags(pbp, wrong), "types\\s+differ")
  got <- nba_pbp_possession_flags(pbp, poss)
  padded <- pbp
  padded$action_type <- paste0(padded$action_type, " ")
  expect_identical(nba_pbp_possession_flags(padded, poss)$is_second_chance, got$is_second_chance)
})
