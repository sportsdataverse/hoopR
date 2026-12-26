# Offline replay of recorded HTTP responses for the test-*_offline.R files.
#
# Fixtures are recorded by data-raw/http_fixtures/record_fixtures.R and listed in
# fixtures/http/index.json by URL. Inside a test, every httr2 request is answered
# from that index; a URL that was never recorded gets a 404, so the test fails
# instead of reaching the network.
#
# fixtures/http is .Rbuildignore'd to keep the CRAN tarball small, so the
# tests skip when it is absent and run in full from a git checkout (CI's
# test-coverage job runs from the source tree).

http_fixture_index <- local({
  index <- list()
  function(dir = "http") {
    if (is.null(index[[dir]])) {
      index[[dir]] <<- jsonlite::read_json(testthat::test_path("fixtures", dir, "index.json"))
    }
    index[[dir]]
  }
})

# `dir` picks the fixture set: "http" (record_fixtures.R) or "nba_stats"
# (record_nba_stats.R: the stats.nba.com responses).
local_http_fixtures <- function(env = parent.frame(), dir = "http") {
  testthat::skip_if_not(
    file.exists(testthat::test_path("fixtures", dir, "index.json")),
    paste0("tests/testthat/fixtures/", dir, " is not in the built tarball (.Rbuildignore)")
  )
  testthat::skip_if_not(
    exists("local_mocked_responses", envir = asNamespace("httr2")),
    "httr2 >= 1.1.0 is needed to replay recorded responses"
  )
  index <- http_fixture_index(dir)
  # replays test parsing; a soft-deprecated wrapper's lifecycle warning is noise here
  withr::local_options(lifecycle_verbosity = "quiet", .local_envir = env)
  dir <- testthat::test_path("fixtures", dir)
  # The international runtime spaces requests to one host >= 1 s apart; a replay
  # has nothing to be polite to, so its sleep is a no-op (and the clock is reset).
  local_intl_clock(env)
  # CollegeBasketballData sends its key in a header the fixtures do not carry;
  # any non-empty value passes the wrappers' key check.
  if (!nzchar(Sys.getenv("CBBD_API_KEY"))) withr::local_envvar(CBBD_API_KEY = "offline-replay", .local_envir = env)
  testthat::local_mocked_bindings(.intl_sleep = function(seconds) invisible(), .package = "hoopR", .env = env)
  # The recorded FEB site page carries a JWT that expired after recording; a
  # replay checks its exp against time 0 instead of now.
  feb_token <- get(".feb_token_from_page", envir = asNamespace("hoopR"))
  testthat::local_mocked_bindings(
    .feb_token_from_page = function(html, now, call = rlang::caller_env()) feb_token(html, now = 0, call = call),
    .package = "hoopR", .env = env
  )
  # The NBA Stats wrappers turn a failed request into an empty result, so a 404
  # alone would let a test of an empty payload pass on a URL that drifted. For
  # that set an unrecorded URL also fails the test when it ends (a failure raised
  # inside the mock would be caught by the wrapper's own error handler).
  strict <- !identical(basename(dir), "http")
  missed <- character()
  if (strict) {
    withr::defer(
      if (length(missed)) stop("No recorded response for: ", paste(missed, collapse = ", "), call. = FALSE),
      envir = env
    )
  }
  httr2::local_mocked_responses(function(req) {
    hit <- index[[req$url]]
    if (is.null(hit)) {
      missed <<- c(missed, req$url)
      return(httr2::response(status_code = 404L, url = req$url))
    }
    path <- file.path(dir, hit$file)
    httr2::response(
      status_code = hit$status, url = req$url,
      headers = list(`Content-Type` = hit$type),
      body = memDecompress(readBin(path, "raw", file.size(path)), "gzip")
    )
  }, env = env)
}

expect_recorded_data <- function(x) {
  testthat::expect_false(is.null(x))
  if (is.data.frame(x)) {
    testthat::expect_gt(nrow(x), 0)
  } else {
    testthat::expect_gt(length(x), 0)
  }
}
