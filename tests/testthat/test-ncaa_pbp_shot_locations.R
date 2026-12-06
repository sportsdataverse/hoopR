## ncaa_pbp_shot_locations() against sportsdataverse-py's ncaa_pbp_shot_locations() on the same release rows
## (fixtures/pbp_canonical/README.md).

.shot_cases <- list(
  mbb_2026 = c("ncaa_mbb_pbp_2026", "ncaa_mbb_shots_2026"),
  mbb_2027 = c("ncaa_mbb_pbp_2027", "ncaa_mbb_shots_2027"),
  join_mbb_2027 = c("shot_join_mbb_2027_pbp", "shot_join_mbb_2027_shots"),
  join_wbb_2027 = c("shot_join_wbb_2027_pbp", "shot_join_wbb_2027_shots")
)

test_that("ncaa_pbp_shot_locations() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  for (case in names(.shot_cases)) {
    pbp <- .read_pbp_canonical(.shot_cases[[case]][1])
    shots <- .read_pbp_canonical(.shot_cases[[case]][2])
    want <- .read_pbp_canonical(paste0("expected_ncaa_pbp_shot_locations_", case))
    got <- ncaa_pbp_shot_locations(pbp, shots)
    expect_identical(names(got), c(names(pbp), names(want)), label = paste("columns", case))
    .expect_like_py(got, want, names(want), case)
  }
})

test_that("ncaa_pbp_shot_locations() runs twice, takes shuffled shots and checks its columns", {
  skip_if_not_installed("arrow")
  pbp <- .read_pbp_canonical("shot_join_mbb_2027_pbp")
  shots <- .read_pbp_canonical("shot_join_mbb_2027_shots")
  got <- ncaa_pbp_shot_locations(pbp, shots)
  expect_identical(got[names(pbp)], pbp)
  expect_identical(ncaa_pbp_shot_locations(got, shots), got)
  # timed shots are put in game order whatever the order given
  withr::local_seed(1)
  expect_identical(ncaa_pbp_shot_locations(pbp, shots[sample(nrow(shots)), ]), got)
  expect_equal(as.data.frame(ncaa_pbp_shot_locations(data.table::as.data.table(pbp), shots)), got)
  expect_error(ncaa_pbp_shot_locations(pbp[setdiff(names(pbp), "clock")], shots), "clock")
  expect_error(ncaa_pbp_shot_locations(pbp, shots[setdiff(names(shots), "dist_ft")]), "dist_ft")
  expect_no_warning(empty <- ncaa_pbp_shot_locations(pbp[0, ], shots[0, ]))
  expect_identical(names(empty), names(got))
})

test_that("ncaa_pbp_shot_locations() drops a time pair whose shooters disagree", {
  skip_if_not_installed("arrow")
  pbp <- .read_pbp_canonical("shot_join_mbb_2027_pbp")
  shots <- .read_pbp_canonical("shot_join_mbb_2027_shots")
  got <- ncaa_pbp_shot_locations(pbp, shots)
  # every charted shooter id changed: a time pair keeps only where an id is missing, and no sequence pair forms
  shots$shooter_player_id <- ifelse(is.na(shots$shooter_player_id), NA, paste0(shots$shooter_player_id, "x"))
  moved <- ncaa_pbp_shot_locations(pbp, shots)
  expect_lt(sum(moved$shot_match %in% "time"), sum(got$shot_match %in% "time"))
  expect_false(any(moved$shot_match %in% "sequence"))
})

test_that("ncaa_pbp_shot_locations() returns a data.table the caller can still update by reference", {
  skip_if_not_installed("arrow")
  pbp <- data.table::as.data.table(.read_pbp_canonical("shot_join_mbb_2027_pbp"))
  got <- ncaa_pbp_shot_locations(pbp, .read_pbp_canonical("shot_join_mbb_2027_shots"))
  expect_no_warning(got[, extra := 1L])
})
