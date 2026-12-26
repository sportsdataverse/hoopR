# Offline tests of the shared international basketball transport
# (R/intl_basketball_runtime.R). Every request is mocked; sleeps are recorded,
# never slept.

# a fake clock: .intl_sleep() records the wait and advances .intl_now()
local_intl <- function(env = parent.frame()) {
  sleeps <- new.env()
  sleeps$s <- numeric()
  sleeps$now <- 1000
  local_intl_clock(env)
  local_mocked_bindings(
    .intl_sleep = function(seconds) {
      sleeps$s <- c(sleeps$s, seconds)
      sleeps$now <- sleeps$now + seconds
    },
    .intl_now = function() sleeps$now,
    .env = env
  )
  sleeps
}

# a mock answering `statuses` in turn (the last one repeats), counting calls
seq_mock <- function(statuses, headers = list(), body = charToRaw("{}")) {
  calls <- new.env()
  calls$n <- 0L
  calls$fn <- function(req) {
    calls$n <- calls$n + 1L
    calls$req <- req
    st <- statuses[[min(calls$n, length(statuses))]]
    httr2::response(st, headers = headers, body = body)
  }
  calls
}

url <- "https://api.example.org/v1/games?key=abc"

test_that("2xx returns the body text; 404/400/422/other map to the classed conditions", {
  local_intl()
  httr2::local_mocked_responses(function(req) httr2::response(200, body = charToRaw('{"a":1}')))
  expect_identical(.intl_get(url), '{"a":1}')

  for (case in list(list(404L, "hoopR_no_data"), list(400L, "hoopR_bad_request"),
                    list(422L, "hoopR_bad_request"), list(403L, "hoopR_asset_fetch"),
                    list(302L, "hoopR_asset_fetch"))) {
    m <- seq_mock(case[[1]])
    httr2::local_mocked_responses(m$fn)
    cnd <- expect_error(.intl_get(url), class = case[[2]])
    expect_s3_class(cnd, "hoopR_error")
    expect_identical(cnd$status, case[[1]])
    expect_identical(m$n, 1L)
    expect_false(grepl("key=abc", conditionMessage(cnd), fixed = TRUE)) # never the query string
  }
  cnd <- tryCatch(.intl_get(url), hoopR_asset_fetch = function(e) e)
  expect_false(cnd$transient) # a 3xx / 403 is a definitive refusal
})

test_that("408/429/502/503/504 are retried 3 times and end transient", {
  for (st in c(408L, 429L, 502L, 503L, 504L)) {
    local_intl()
    m <- seq_mock(st)
    httr2::local_mocked_responses(m$fn)
    cnd <- expect_error(.intl_get(url), class = "hoopR_asset_fetch")
    expect_true(cnd$transient)
    expect_identical(m$n, 3L)
  }
})

test_that("a bot-check page is refused at once under any status", {
  page <- "<html><head><TITLE>Just a moment...</title></head></html>"
  for (st in c(200L, 403L, 429L, 503L)) {
    for (marked in c(TRUE, FALSE)) {
      local_intl()
      n <- 0L
      httr2::local_mocked_responses(function(req) {
        n <<- n + 1L
        httr2::response(st, url = url, headers = if (marked) list(`cf-mitigated` = "challenge") else list(),
                        body = charToRaw(if (marked) "x" else page))
      })
      expect_error(.intl_get(url), "bot-check", class = "hoopR_asset_fetch")
      expect_identical(n, 1L)
    }
  }
})

test_that("a bot-check refusal passes through the readers that wrap the transport", {
  fetch <- list(function() .feb_fetch(url), function() .cebl_fetch(url), function() .cba_fetch("season/getAllList"))
  for (f in fetch) {
    local_intl()
    n <- 0L
    httr2::local_mocked_responses(function(req) {
      n <<- n + 1L
      httr2::response(403, url = req$url, headers = list(`cf-mitigated` = "challenge"), body = charToRaw("x"))
    })
    err <- expect_error(f(), "bot-check", class = "hoopR_asset_fetch")
    expect_false(err$transient)
    expect_identical(list(n, err$status), list(1L, 403L))
  }
})

test_that("an HTTP 204 or 205 is a frame with zero rows in every reader that checks its own answer", {
  local_intl()
  withr::defer(rm(list = ls(.feb_tok), envir = .feb_tok))
  withr::defer(rm(list = ls(.sportpress_state), envir = .sportpress_state))
  .sportpress_state$key <- strrep("a", 36)
  for (code in c(204L, 205L)) {
    httr2::local_mocked_responses(function(req) httr2::response(code, url = req$url))
    .feb_tok$value <- "x"
    .feb_tok$exp <- as.numeric(Sys.time()) + 3600
    frames <- list(
      feb_pbp(1),
      feb_schedule(4, 2026),
      genius_pbp(1),
      nbl_rosetta_match_pbp("b217a699-4bef-11f0-bc08-933162362355"),
      ibba_games(2026),
      ibba_segev_pbp(1),
      sportpress_schedule(2026)
    )
    expect_identical(vapply(frames, nrow, 0L), integer(7))
    expect_true(all(lengths(frames) > 5L))
    # the page that holds the FEB token must have content
    rm(list = ls(.feb_tok), envir = .feb_tok)
    expect_error(feb_pbp(1), class = "hoopR_asset_fetch")
  }
  # the finished-game check cannot be answered by an empty body
  .sportpress_state$finished <- NULL
  expect_error(sportpress_game_leaders(1), class = "hoopR_asset_fetch")
})

test_that("a retried status that recovers returns the body", {
  local_intl()
  m <- seq_mock(c(503L, 200L))
  httr2::local_mocked_responses(m$fn)
  expect_identical(.intl_get(url), "{}")
  expect_identical(m$n, 2L)
})

test_that("HTTP 500 is not retried by default, and is with retry_500 = TRUE", {
  local_intl()
  m <- seq_mock(500L)
  httr2::local_mocked_responses(m$fn)
  cnd <- expect_error(.intl_get(url), class = "hoopR_asset_fetch")
  expect_identical(m$n, 1L)
  expect_true(cnd$transient)

  local_intl()
  m <- seq_mock(c(500L, 500L, 200L))
  httr2::local_mocked_responses(m$fn)
  expect_identical(.intl_get(url, retry_500 = TRUE), "{}")
  expect_identical(m$n, 3L)
})

test_that("extra retry statuses come from `statuses`; the default does not retry them", {
  local_intl()
  m <- seq_mock(403L)
  httr2::local_mocked_responses(m$fn)
  expect_error(.intl_get(url), class = "hoopR_asset_fetch")
  expect_identical(m$n, 1L)

  local_intl()
  m <- seq_mock(c(403L, 403L, 200L))
  httr2::local_mocked_responses(m$fn)
  expect_identical(.intl_get(url, statuses = 403L), "{}")
  expect_identical(m$n, 3L)

  local_intl()
  m <- seq_mock(403L)
  httr2::local_mocked_responses(m$fn)
  expect_error(.intl_get(url, statuses = 403L), class = "hoopR_asset_fetch")
  expect_identical(m$n, 3L)
})

test_that("a raw 0xA0 byte in a header keeps every header and warns nothing", {
  local_intl()
  # basket.co.il: `SameSite=None;<0xA0>Secure`
  raw_headers <- c(
    charToRaw("HTTP/1.1 200 OK\r\nContent-Type: application/json; charset=utf-8\r\nSet-Cookie: a=b; SameSite=None;"),
    as.raw(0xA0), charToRaw("Secure\r\n\r\n")
  )
  httr2::local_mocked_responses(function(req) httr2::response(200, headers = raw_headers, body = charToRaw('{"a":1}')))
  resp <- expect_no_warning(.intl_response(url))
  expect_identical(httr2::resp_header(resp, "content-type"), "application/json; charset=utf-8")
  cookie <- httr2::resp_header(resp, "set-cookie")
  expect_true(validUTF8(cookie))
  expect_identical(cookie, "a=b; SameSite=None;\u00a0Secure")
  expect_identical(expect_no_warning(.intl_get(url)), '{"a":1}')
})

test_that("Retry-After is honoured (capped at 120 s) and backoff grows", {
  sl <- local_intl()
  m <- seq_mock(c(429L, 200L), headers = list("Retry-After" = "7"))
  httr2::local_mocked_responses(m$fn)
  .intl_get(url)
  expect_length(sl$s, 1L)
  expect_identical(sl$s, 7)

  sl <- local_intl()
  m <- seq_mock(429L, headers = list("Retry-After" = "9999"))
  httr2::local_mocked_responses(m$fn)
  expect_error(.intl_get(url), class = "hoopR_asset_fetch")
  expect_identical(sl$s, c(120, 120))

  sl <- local_intl()
  m <- seq_mock(503L)
  httr2::local_mocked_responses(m$fn)
  expect_error(.intl_get(url), class = "hoopR_asset_fetch")
  expect_identical(sl$s, c(1, 2)) # waits before attempts 2 and 3
})

test_that("the throttle spaces requests to one host by at least 1 s, not other hosts", {
  sl <- local_intl()
  httr2::local_mocked_responses(function(req) httr2::response(200, body = charToRaw("ok")))
  .intl_get("https://a.example.org/x")
  .intl_get("https://b.example.org/x")
  expect_length(sl$s, 0L)
  .intl_get("https://a.example.org/y")
  expect_identical(sl$s, 1)
})

test_that("a transport failure after retries is a transient asset_fetch", {
  local_intl()
  n <- 0L
  httr2::local_mocked_responses(function(req) {
    n <<- n + 1L
    stop("Could not resolve host: api.example.org")
  })
  cnd <- expect_error(.intl_get(url), class = "hoopR_asset_fetch")
  expect_true(cnd$transient)
  expect_identical(n, 3L)
  expect_match(conditionMessage(cnd), "Could not resolve host", fixed = TRUE)
})

test_that("form and JSON bodies are POSTed; a body without a type is refused", {
  local_intl()
  seen <- list()
  httr2::local_mocked_responses(function(req) {
    seen[[length(seen) + 1L]] <<- list(method = httr2::req_get_method(req), type = httr2::req_get_body_type(req))
    httr2::response(200, body = charToRaw("{}"))
  })
  .intl_get(url, body = list(a = 1), body_type = "form")
  .intl_get(url, body = list(a = 1), body_type = "json")
  .intl_get(url)
  expect_identical(seen[[1]], list(method = "POST", type = "form"))
  expect_identical(seen[[2]], list(method = "POST", type = "json"))
  expect_identical(seen[[3]]$method, "GET")
  expect_error(.intl_get(url, body = list(a = 1)), class = "hoopR_bad_request")
})

test_that("query NULLs are dropped and vectors repeat the key", {
  local_intl()
  got <- NULL
  httr2::local_mocked_responses(function(req) {
    got <<- req$url
    httr2::response(200, body = charToRaw("{}"))
  })
  .intl_get("https://api.example.org/q", query = list(a = 1, b = NULL, c = c("x", "y")))
  expect_identical(got, "https://api.example.org/q?a=1&c=x&c=y")
})

test_that("the body is read as UTF-8 when no charset is declared", {
  local_intl()
  txt <- "\u00c9quipe \u0395\u03bb\u03bb\u03ac\u03b4\u03b1 \u5317\u4eac"
  httr2::local_mocked_responses(function(req) {
    httr2::response(200, headers = list("Content-Type" = "text/html"), body = charToRaw(enc2utf8(txt)))
  })
  out <- .intl_get(url)
  expect_identical(out, enc2utf8(txt))
  expect_identical(Encoding(out), "UTF-8")

  # a declared charset is honoured
  latin <- iconv("Soci\u00e9t\u00e9", from = "UTF-8", to = "latin1", toRaw = TRUE)[[1]]
  httr2::local_mocked_responses(function(req) {
    httr2::response(200, headers = list("Content-Type" = "text/html; charset=ISO-8859-1"), body = latin)
  })
  expect_identical(.intl_get(url), enc2utf8("Soci\u00e9t\u00e9"))

  # bytes that are not UTF-8, with no charset, fall back to ISO-8859-1
  httr2::local_mocked_responses(function(req) {
    httr2::response(200, headers = list("Content-Type" = "text/html"), body = latin)
  })
  expect_identical(.intl_get(url), enc2utf8("Soci\u00e9t\u00e9"))

  httr2::local_mocked_responses(function(req) httr2::response(204))
  expect_identical(.intl_get(url), structure("", no_content = TRUE)) # told apart from an empty 200
})

test_that("the proxy resolves argument > option > env, and is never printed", {
  local_intl()
  secret <- "http://user:s3cr3t@proxy.example.net:8080"
  withr::local_envvar(INTL_TEST_PROXY = secret)
  withr::local_options(hoopR.proxy = NULL)
  used <- NULL
  httr2::local_mocked_responses(function(req) {
    used <<- req$options$proxy
    stop(paste("Failed to connect to proxy.example.net port 8080 via", secret))
  })
  cnd <- expect_error(.intl_get(url, proxy_env = "INTL_TEST_PROXY"), class = "hoopR_asset_fetch")
  expect_identical(used, secret)
  expect_true(cnd$transient)
  printed <- paste(conditionMessage(cnd), paste(format(cnd), collapse = "\n"),
                   paste(utils::capture.output(print(cnd)), collapse = "\n"))
  expect_false(grepl("s3cr3t", printed, fixed = TRUE))
  expect_false(grepl("proxy.example.net", printed, fixed = TRUE))
  expect_match(conditionMessage(cnd), "INTL_TEST_PROXY", fixed = TRUE) # names the variable only
  expect_null(cnd$parent)

  withr::local_options(hoopR.proxy = "http://opt.example.net:1")
  expect_identical(.intl_proxy(proxy_env = "INTL_TEST_PROXY")$value, "http://opt.example.net:1")
  expect_identical(.intl_proxy("http://arg.example.net:2", "INTL_TEST_PROXY")$value, "http://arg.example.net:2")
  withr::local_options(hoopR.proxy = NULL)
  withr::local_envvar(INTL_TEST_PROXY = " ")
  expect_null(.intl_proxy(proxy_env = "INTL_TEST_PROXY"))
})

test_that(".intl_json parses, and refuses an empty or non-JSON body", {
  expect_identical(.intl_json('{"a":[1,2]}'), list(a = list(1L, 2L)))
  expect_error(.intl_json("  "), class = "hoopR_asset_fetch")
  expect_error(.intl_json("<html>blocked</html>"), class = "hoopR_asset_fetch")
})

test_that(".intl_json refuses an error answer or a bare value sent with HTTP 200, and only those", {
  body <- function(code) sprintf('{"code":%s,"message":"nothing here"}', code)
  expect_error(.intl_json(body(404), "x.y/z"), class = "hoopR_no_data", regexp = "x.y/z \\(a 2xx error envelope\\)")
  expect_error(.intl_json(body(422)), class = "hoopR_bad_request")
  expect_error(.intl_json(body(500)), class = "hoopR_asset_fetch", regexp = "nothing here")
  expect_error(.intl_json('{"message":null,"code":403}'), class = "hoopR_asset_fetch")
  for (value in c("null", "5", "true", '"maintenance"')) {
    expect_error(.intl_json(value), class = "hoopR_asset_fetch", regexp = "not an object or array")
  }
  # a business code, a code beside data, or a code that is not a number is data
  for (data in c(body(1001), body(200), body('"404"'), body("null"), body("true"), '{"code":404}',
                 '{"code":404,"message":"x","rows":[]}', '[{"code":404,"message":"x"}]')) {
    expect_identical(.intl_json(data), jsonlite::parse_json(data))
  }
})

test_that("the abort helpers carry their classes and the transient field", {
  expect_error(.abort_no_data("x"), class = "hoopR_no_data")
  expect_error(.abort_bad_request("x"), class = "hoopR_bad_request")
  cnd <- expect_error(.abort_asset_fetch("x"), class = "hoopR_asset_fetch")
  expect_false(cnd$transient)
  cnd <- expect_error(.abort_asset_fetch("x", transient = TRUE), class = "hoopR_error")
  expect_true(cnd$transient)
})

test_that(".empty_tibble builds a zero-row tibble with the documented types", {
  x <- .empty_tibble(c(game_id = "integer", team = "character", pts = "double", home = "logical",
                       date = "Date", tip = "POSIXct"))
  expect_s3_class(x, "tbl_df")
  expect_identical(nrow(x), 0L)
  expect_identical(names(x), c("game_id", "team", "pts", "home", "date", "tip"))
  expect_identical(unname(vapply(x, function(c) class(c)[[1]], "")),
                   c("integer", "character", "numeric", "logical", "Date", "POSIXct"))
  expect_error(.empty_tibble(c(a = "int64")), class = "hoopR_bad_request")
})

test_that(".intl_clean_names is sdv-py's underscore()", {
  expect_identical(.intl_clean_names(c("DeviceType", "IOError", "playerID2", "kebab-case", "already_snake")),
                   c("device_type", "io_error", "player_id2", "kebab_case", "already_snake"))
  # one name at a time goes through the memo; a second call reads it back unchanged
  expect_identical(.intl_clean_names("IOError"), "io_error")
  expect_identical(.intl_clean_names("IOError"), "io_error")
  expect_identical(.intl_clean_names(""), "")
  expect_identical(.intl_clean_names(NA_character_), NA_character_)
  expect_identical(.intl_clean_names(character()), character())
})

test_that("the competition registry keeps this package's genders only", {
  reg <- .intl_basketball_competitions
  expect_named(reg, c("fiba", "genius", "atrium"))
  for (eng in reg) {
    for (e in eng) {
      expect_true(all(c("key", "prefix", "label", "ids", "gender", "season_rule") %in% names(e)))
      expect_true(e$gender %in% c("men", "both"))
    }
  }
  expect_identical(lengths(reg), c(fiba = 9L, genius = 6L, atrium = 5L))
})

test_that("full-width digits read as ASCII, as sdv-py's \\d and int() do", {
  expect_identical(.intl_ascii_digits(c("\uff11\uff12", NA, "x")), c("12", NA, "x"))
  expect_identical(c(.genius_int("\uff11\uff12"), .genius_seconds("\uff11\uff12:\uff10\uff15"), .tbf_i("\uff11\uff12"), .tbf_score("3-\uff11\uff12", 2L)),
                   c(12L, 725L, 12L, 12L))
})

test_that("text from a page is shown in a message, never run", {
  withr::local_options(hoopR.ran = NULL)
  page <- "{options(hoopR.ran = TRUE)} {.val {options(hoopR.ran = TRUE)}}"
  for (abort in list(.abort_no_data, .abort_asset_fetch, .abort_bad_request)) {
    e <- expect_error(abort("the body says {page} and {.val {page}}"), class = "hoopR_error")
    expect_match(conditionMessage(e), "options(hoopR.ran", fixed = TRUE)
  }
  expect_warning(.intl_plain(list(1L, list(2L)), page), "options(hoopR.ran", fixed = TRUE)
  expect_warning(.intl_rows(stop(page), page), "options(hoopR.ran", fixed = TRUE)
  expect_null(getOption("hoopR.ran"))
})

test_that("a list among plain values is NA and shifts no other row", {
  col <- function(...) .fiba_frame(lapply(list(...), function(v) list(a = v)))$a
  expect_warning(x <- col(1L, list(7L, 8L), 3L), "a list or object in a")
  expect_identical(x, c(1L, NA, 3L))
  expect_warning(x <- col("a", list(), list(b = 1), "c"), "a list or object in a")
  expect_identical(x, c("a", NA, NA, "c"))
  expect_warning(x <- col("a", c("7", "8"), "c"), "a list or object in a") # a list made text before it gets here
  expect_identical(x, c("a", NA, "c"))
  # the warning names a game only when all rows are of that game
  expect_identical(.intl_page(list(list(game_id = 1e5), list(a = 1L), list(game_id = 1e5))), "game_id 100000: ")
  expect_identical(.intl_page(list(list(game_id = 1L), list(game_id = 2L))), "")
  expect_identical(.intl_page(list()), "")
  expect_no_warning(col(1L, NULL, 3L))
})

test_that("a body that can't be read is an empty table with a warning", {
  expect_warning(x <- .intl_rows(stop("odd"), "some_table"), "some_table: the body could not be read.*odd")
  expect_identical(x, list())
  local_mocked_bindings(.nbl_match_of = function(...) stop("odd"), .fiba_pbp_rows = function(...) stop("odd"))
  expect_warning(x <- .nbl_rosetta_parse(list(), "match_pbp"), "nbl_rosetta_match_pbp: the body")
  expect_identical(nrow(x), 0L)
  expect_warning(x <- .fiba_gamepage_parse("pbp", list()), "fiba_gamepage_pbp: the body")
  expect_identical(nrow(x), 0L)
  local_mocked_bindings(.fiba_gdap_shaper = function(...) stop("odd"), .tbf_row_builders = list(list = function(...) stop("odd")))
  expect_warning(x <- .fiba_gdap_parse("schedule", list()), "fiba_gdap_schedule: the body")
  expect_identical(nrow(x), 0L)
  expect_warning(x <- .tbf_parse("team_games", list()), "tbf_team_games: the body")
  expect_identical(nrow(x), 0L)
})

test_that("an ABA, ACB or BNXT body that can't be read is an empty table with a warning", {
  local_mocked_bindings(
    .aba_rows = function(...) stop("odd"), .ACB_EXTRACT = function() list(standings = function(...) stop("odd")),
    .SPORTPRESS_ITEMS = list(schedule = function(...) stop("odd"))
  )
  expect_warning(x <- .aba_parse("schedule", list()), "aba_schedule: the body could not be read.*odd")
  expect_identical(nrow(x), 0L)
  expect_warning(x <- .acb_parse("standings", list()), "acb_standings: the body could not be read.*odd")
  expect_identical(nrow(x), 0L)
  expect_warning(x <- .sportpress_parse("schedule", list(), "x"), "sportpress_schedule: the body could not be read.*odd")
  expect_identical(nrow(x), 0L)
})
