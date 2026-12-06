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
