# Serve a captured CBD payload (see fixtures/cbbd/README.md) and record the request,
# so the wrappers run offline and in CI; every live cbbd test is skip_on_ci().
# Shared by test-cbbd_teams.R and test-cbbd_games.R.
local_cbbd_fixture <- function(file, env = parent.frame()) {
  seen <- new.env()
  testthat::local_mocked_bindings(
    check_cbbd_key = function() invisible(TRUE),
    cbbd_key = function() "fixture-key",
    .retry_request = function(url, params = list(), headers = NULL, ...) {
      seen$url <- url
      seen$params <- params
      con <- gzfile(testthat::test_path("fixtures", "cbbd", file), "rb")
      on.exit(close(con))
      httr2::response(
        status_code = 200L,
        url = url,
        headers = list(`Content-Type` = "application/json"),
        body = readBin(con, "raw", n = 1e7)
      )
    },
    .env = env,
    .package = "hoopR"
  )
  seen
}
