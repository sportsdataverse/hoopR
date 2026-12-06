## ncaa_possessions_canonical() against sportsdataverse-py's ncaa_possessions_canonical() on the same release rows
## (fixtures/pbp_canonical/README.md).

test_that("ncaa_possessions_canonical() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  want <- .read_pbp_canonical("expected_ncaa_possessions_canonical")
  got <- ncaa_possessions_canonical(poss, pbp)
  added <- setdiff(names(want), c("contest_id", "poss_num"))
  expect_identical(names(got), c(setdiff(names(poss), added), added))
  expect_identical(as.character(got$contest_id), as.character(want$contest_id))
  expect_identical(as.numeric(got$poss_num), as.numeric(want$poss_num))
  .expect_like_py(got, want, added, "mbb")
  # the box is the offense's own, and every possession found its rows
  expect_true(all(!is.na(got$start_order_index)))
  expect_identical(got$points, 2L * got$fg2m + 3L * got$fg3m + got$ftm)
})

test_that("ncaa_possessions_canonical() runs twice, takes a data.table and checks its columns", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  got <- ncaa_possessions_canonical(poss, pbp)
  expect_identical(ncaa_possessions_canonical(got, pbp), got)
  expect_equal(as.data.frame(ncaa_possessions_canonical(data.table::as.data.table(poss), pbp)), got)
  expect_error(ncaa_possessions_canonical(poss[setdiff(names(poss), "poss_team")], pbp), "poss_team")
  expect_error(ncaa_possessions_canonical(poss, pbp[setdiff(names(pbp), "home_score")]), "home_score")
  wrong <- poss
  wrong$contest_id <- as.numeric(wrong$contest_id)
  expect_error(ncaa_possessions_canonical(wrong, pbp), "types\\s+differ")
  expect_no_warning(empty <- ncaa_possessions_canonical(poss[0, ], pbp[0, ]))
  expect_identical(names(empty), names(got))
})

test_that(".ncaa_filed_next_credit() credits only when every guard holds", {
  # A misses, B's defensive rebound filed under B's next possession: back to A; each guard alone stops it
  box_of <- function(team = "B", period = 1L, poss_num = 2L, missed = TRUE, dreb = 0L) {
    data.table::data.table(contest_id = c("c", "c"), poss_num = c(1L, poss_num), period = c(1L, period),
                           poss_team_first = c("A", team), missed = c(missed, FALSE), dreb = c(dreb, 0L), dreb_next = c(0L, 1L))
  }
  expect_identical(.ncaa_filed_next_credit(box_of()), c(1L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(team = "A")), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(period = 2L)), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(poss_num = 3L)), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(missed = FALSE)), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(dreb = 1L)), c(0L, 0L))
  # two rebounds credited at once; the last possession of a contest has no next one
  two <- box_of()
  two$dreb_next <- c(0L, 2L)
  expect_identical(.ncaa_filed_next_credit(two), c(2L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of()[1]), 0L)
})

test_that("ncaa_possessions_canonical() counts no miss for a free throw with no result", {
  skip_if_not_installed("arrow")
  # 6388905 possession 100: its missed free throw (pbp row 844) is the miss its defensive rebound ends; with no
  # result it is no miss (sportsdataverse-py compares the null result as not made), so the rebound counts nowhere
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  dreb_100 <- function(p) {
    got <- ncaa_possessions_canonical(poss, p)
    got$dreb[as.character(got$contest_id) == "6388905" & got$poss_num == 100]
  }
  expect_identical(dreb_100(pbp), 1L)
  expect_identical(c(as.character(pbp$contest_id[844]), pbp$event_type[844]), c("6388905", "Free Throw"))
  pbp$event_result[844] <- NA
  expect_identical(dreb_100(pbp), 0L)
})
