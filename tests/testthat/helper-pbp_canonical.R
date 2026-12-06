## Shared by the canonical play-by-play parity tests (fixtures/pbp_canonical/README.md).

.read_pbp_canonical <- function(file) {
  as.data.frame(arrow::read_parquet(testthat::test_path("fixtures", "pbp_canonical", paste0(file, ".parquet"))))
}

## each `cols` column of `got` equals sportsdataverse-py's in `want`, numbers compared as doubles
.expect_like_py <- function(got, want, cols, label) {
  for (col in cols) {
    a <- got[[col]]
    b <- want[[col]]
    if (is.numeric(b) || inherits(b, "integer64")) {
      a <- as.numeric(a)
      b <- as.numeric(b)
    }
    testthat::expect_equal(a, b, label = paste(label, col), expected.label = "sportsdataverse-py")
  }
}
