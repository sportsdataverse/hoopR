## ncaa_pbp_canonical() against sportsdataverse-py's ncaa_pbp_canonical() on the same release rows
## (fixtures/pbp_canonical/README.md).

.canonical_fixture <- function(file) {
  testthat::test_path("fixtures", "pbp_canonical", file)
}

.read_canonical <- function(file) {
  as.data.frame(arrow::read_parquet(.canonical_fixture(file)))
}

test_that("ncaa_pbp_canonical() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  for (year in c(2015, 2026, 2027)) {
    pbp <- .read_canonical(paste0("ncaa_mbb_pbp_", year, ".parquet"))
    want <- .read_canonical(paste0("expected_ncaa_pbp_canonical_", year, ".parquet"))
    got <- ncaa_pbp_canonical(pbp)
    added <- setdiff(names(want), "contest_id")
    expect_identical(names(got), c(names(pbp), added), label = paste("columns", year))
    expect_identical(nrow(got), nrow(pbp))
    for (col in added) {
      a <- got[[col]]
      b <- want[[col]]
      if (is.numeric(b) || inherits(b, "integer64")) {
        a <- as.numeric(a)
        b <- as.numeric(b)
      }
      expect_equal(a, b, label = paste(year, col), expected.label = "sportsdataverse-py")
    }
  }
})

test_that("ncaa_pbp_canonical() keeps the input, runs twice and checks its columns", {
  skip_if_not_installed("arrow")
  pbp <- .read_canonical("ncaa_mbb_pbp_2027.parquet")
  got <- ncaa_pbp_canonical(pbp)
  expect_identical(got[names(pbp)], pbp)
  expect_identical(ncaa_pbp_canonical(got), got)
  expect_error(ncaa_pbp_canonical(pbp[setdiff(names(pbp), "poss_team")]), "poss_team")
  empty <- ncaa_pbp_canonical(pbp[0, ])
  expect_identical(nrow(empty), 0L)
  expect_true(all(c("order_index", "is_timeout") %in% names(empty)))
})
