# Offline tests for the euroleague_*() family: every fixture is parsed through
# the same parser the live path uses (the HTTP layer `.intl_response()` is
# mocked), and the frame is held to sdv-py's columns / rows / values on the
# same bytes (fixtures/euroleague/README.md).

efx <- testthat::test_path("fixtures", "euroleague")
egold <- jsonlite::fromJSON(file.path(efx, "columns.json"), simplifyVector = FALSE)

# Mock the HTTP layer: answer every request with `status` + the fixture bytes
# (or `body`), recording the url / params / headers the wrapper sent.
local_euroleague_response <- function(file = NULL, status = 200L, body = NULL, env = parent.frame()) {
  seen <- new.env()
  local_mocked_bindings(
    .intl_response = function(url, query = list(), headers = NULL, ...) {
      seen$url <- url
      seen$params <- Filter(Negate(is.null), query)
      seen$dots <- list(...)
      seen$headers <- headers
      seen$calls <- (if (is.null(seen$calls)) 0L else seen$calls) + 1L
      raw <- if (!is.null(file)) {
        readBin(file.path(efx, file), "raw", n = file.size(file.path(efx, file)))
      } else {
        charToRaw(if (is.null(body)) "" else body)
      }
      httr2::response(
        status_code = status, url = url,
        headers = list(`Content-Type` = "application/json"), body = raw
      )
    },
    .env = env
  )
  seen
}

# The call that reproduces each golden route on its fixture.
euro_calls <- list(
  competitions = quote(euroleague_competitions()),
  seasons = quote(euroleague_seasons("E")),
  rounds = quote(euroleague_rounds("E", "E2025")),
  clubs = quote(euroleague_clubs("E", "E2025")),
  people = quote(euroleague_people("E", "E2025")),
  games = quote(euroleague_games("E", "E2025")),
  game_stats = quote(euroleague_game_stats("E", "E2025", 1)),
  game_report = quote(euroleague_game_report("E", "E2025", 1)),
  standings__basicstandings = quote(euroleague_standings("E", "E2025", 1)),
  standings__calendarstandings = quote(euroleague_standings("E", "E2025", 1, kind = "calendarstandings")),
  standings__streaks = quote(euroleague_standings("E", "E2025", 1, kind = "streaks")),
  standings__aheadbehind = quote(euroleague_standings("E", "E2025", 1, kind = "aheadbehind")),
  player_stats__traditional = quote(euroleague_player_stats("E", season_code = "E2025", limit = 3)),
  player_stats__advanced = quote(euroleague_player_stats("E", mode = "advanced", season_code = "E2025", limit = 3)),
  team_stats__traditional = quote(euroleague_team_stats("E", season_code = "E2025", limit = 3)),
  team_stats__advanced = quote(euroleague_team_stats("E", mode = "advanced", season_code = "E2025", limit = 3)),
  game_points = quote(euroleague_game_points(1, "E2025")),
  game_points__U2025 = quote(euroleague_game_points(1, "U2025")),
  game_pbp = quote(euroleague_game_pbp(1, "E2025")),
  game_pbp__U2025 = quote(euroleague_game_pbp(1, "U2025")),
  game_boxscore = quote(euroleague_game_boxscore(1, "E2025")),
  game_header = quote(euroleague_game_header(1, "E2025"))
)

# Strict cell parity against the sdv-py golden CSV (polars write_csv, null -> "NA"):
# every column is compared with the class sdv-py gave it -- logical / integer /
# numeric read back as that class, character compared verbatim (NA is NA, "" is
# ""). The one documented difference, JSON-encoded list cells (Python's ", " / ": "
# separators and unicode escapes), is compared by parsing both sides, never by
# editing the strings.
.expect_euro_gold <- function(got, key) {
  gold <- utils::read.csv(file.path(efx, paste0("gold__", key, ".csv")), colClasses = "character",
                          na.strings = "NA", check.names = FALSE, encoding = "UTF-8")
  expect_identical(names(got), names(gold))
  expect_equal(nrow(got), nrow(gold))
  for (col in names(gold)) {
    g <- got[[col]]
    e <- gold[[col]]
    if (is.logical(g)) {
      expect_identical(g, as.logical(e), info = paste(key, col))
    } else if (is.integer(g)) {
      expect_identical(g, as.integer(e), info = paste(key, col))
    } else if (is.numeric(g)) {
      expect_identical(g, as.numeric(e), info = paste(key, col))
    } else {
      json <- !is.na(g) & grepl("^[\\[{]", g)
      expect_identical(g[!json], e[!json], info = paste(key, col))
      for (i in which(json)) {
        expect_identical(jsonlite::parse_json(g[i]), jsonlite::parse_json(e[i]), info = paste(key, col, "row", i))
      }
    }
  }
}

for (key in names(egold)) {
  test_that(paste0("euroleague_* parity with sdv-py on the fixture: ", key), {
    g <- egold[[key]]
    local_euroleague_response(g$fixture)
    df <- eval(euro_calls[[key]])
    expect_s3_class(df, "hoopR_data")
    expect_identical(names(df), unlist(g$columns))
    expect_equal(nrow(df), g$nrow)
    # per-column class parity: sdv-py Utf8 -> character, Int64 -> integer, Float64 -> numeric, Boolean -> logical
    expect_identical(unname(vapply(df, function(v) class(v)[1], character(1))), unlist(g$types))
    .expect_euro_gold(df, key)
  })
}

test_that("api-live gets Accept: application/json; the live API gets no Accept header", {
  seen <- local_euroleague_response("clubs.json")
  euroleague_clubs("E", "E2025")
  expect_equal(seen$url, "https://api-live.euroleague.net/v2/competitions/E/seasons/E2025/clubs")
  expect_equal(seen$headers[["Accept"]], "application/json")

  seen <- local_euroleague_response("standings__streaks.json")
  euroleague_standings("E", "E2025", 1, kind = "streaks")
  expect_equal(seen$url, "https://api-live.euroleague.net/v3/competitions/E/seasons/E2025/rounds/1/streaks")
  expect_equal(seen$headers[["Accept"]], "application/json")

  seen <- local_euroleague_response("game_points.json")
  euroleague_game_points(1, "E2025")
  expect_equal(seen$url, "https://live.euroleague.net/api/Points")
  expect_null(seen$headers)
  expect_equal(seen$params, list(gamecode = 1, seasoncode = "E2025"))
})

test_that("query params use the API's keys and NULL paging is dropped", {
  seen <- local_euroleague_response("player_stats__advanced.json")
  euroleague_player_stats("E", mode = "advanced", season_code = "E2025")
  expect_equal(seen$url, "https://api-live.euroleague.net/v3/competitions/E/statistics/players/advanced")
  expect_equal(seen$params, list(SeasonMode = "Single", SeasonCode = "E2025", statisticMode = "PerGame"))

  seen <- local_euroleague_response("games.json")
  euroleague_games("E", "E2025", limit = 10, offset = 20)
  expect_equal(seen$params, list(limit = 10, offset = 20))
  seen <- local_euroleague_response("games.json")
  euroleague_games("E", "E2025")
  expect_length(seen$params, 0L)
})

test_that("an invalid kind / mode errors before any request", {
  seen <- local_euroleague_response(body = "{}")
  expect_error(euroleague_standings("E", "E2025", 1, kind = "marginsstandings"), "must be one of")
  expect_error(euroleague_player_stats("E", mode = "basic"), "must be one of")
  expect_error(euroleague_team_stats("E", mode = "basic"), "must be one of")
  # exact matching, as in sdv-py: a prefix is not a value
  expect_error(euroleague_standings("E", "E2025", 1, kind = "basic"), "must be one of")
  expect_error(euroleague_standings("E", "E2025", 1, kind = "calendar"), "must be one of")
  expect_error(euroleague_player_stats("E", mode = "trad"), "must be one of")
  expect_null(seen$calls)
})

test_that("the live API's empty 200 body is a zero-row tibble with the documented columns", {
  for (key in c("game_points", "game_pbp", "game_boxscore", "game_header")) {
    local_euroleague_response(body = "")
    df <- eval(euro_calls[[key]])
    expect_s3_class(df, "hoopR_data")
    expect_equal(nrow(df), 0L)
    expect_identical(names(df), unlist(egold[[key]]$columns))
    expect_identical(unname(vapply(df, function(v) class(v)[1], character(1))), unlist(egold[[key]]$types))
  }
})

test_that("HTTP statuses map to the classed error vocabulary", {
  local_euroleague_response(body = "", status = 404L)
  expect_error(euroleague_clubs("E", "E9999"), class = "hoopR_no_data")
  expect_error(euroleague_game_points(1, "E2025"), class = "hoopR_no_data")
  local_euroleague_response(body = "", status = 400L)
  expect_error(euroleague_clubs("E", "E2025"), class = "hoopR_invalid_request")
  local_euroleague_response(body = "", status = 422L)
  expect_error(euroleague_games("E", "E2025"), class = "hoopR_invalid_request")
  local_euroleague_response(body = "", status = 500L)
  expect_error(euroleague_rounds("E", "E2025"), class = "hoopR_fetch_error")
  local_euroleague_response(body = "", status = 403L)
  expect_error(euroleague_game_header(1, "E2025"), class = "hoopR_fetch_error")
  # an error in the caller's own arguments is no fetch error
  local_euroleague_response("game_header.json")
  expect_error(euroleague_game_header(season_code = "E2025"), "\"game_code\" is missing", inherit = FALSE)
  none <- function() rlang::abort("none", class = "hoopR_no_data")
  expect_error(euroleague_game_header(none(), "E2025"), class = "hoopR_no_data", inherit = FALSE)
  # every class inherits hoopR_error
  local_euroleague_response(body = "", status = 404L)
  expect_error(euroleague_seasons("E"), class = "hoopR_error")
})

test_that("a non-JSON or empty api-live 200 body is a fetch error (XML without the Accept header)", {
  local_euroleague_response(body = "<?xml version=\"1.0\"?><competitions/>")
  expect_error(euroleague_competitions(), class = "hoopR_fetch_error")
  local_euroleague_response(body = "")
  expect_error(euroleague_competitions(), class = "hoopR_fetch_error")
})

test_that("a transport error is a fetch error", {
  local_mocked_bindings(.intl_response = function(...) stop("Could not resolve host"))
  expect_error(euroleague_competitions(), class = "hoopR_fetch_error")
})

test_that("all-null api-live columns are character, not logical", {
  local_euroleague_response("seasons.json")
  seasons <- euroleague_seasons("E")
  expect_type(seasons$winner, "character")
  local_euroleague_response("games.json")
  games <- euroleague_games("E", "E2025")
  expect_type(games$referee4, "character")
  expect_type(games$venue_images_medium, "character")
  local_euroleague_response("people.json")
  expect_type(euroleague_people("E", "E2025")$position_name, "character")
})

test_that("a parsed box score and the empty-200 frame agree on every column class", {
  local_euroleague_response("game_boxscore.json")
  box <- euroleague_game_boxscore(1, "E2025")
  expect_type(box$plusminus, "integer")
  expect_identical(unname(vapply(box, function(v) class(v)[1], character(1))),
                   unname(.euroleague_live_schemas$game_boxscore))
})

test_that("ids and codes are character join keys, never a float suffix", {
  local_euroleague_response("games.json")
  games <- euroleague_games("E", "E2025")
  expect_type(games$game_code, "character")
  expect_identical(games$game_code[1], "406")
  expect_identical(.euroleague_pin_character(data.frame(x_id = c(406, NA, 12345678901)), "_id$")$x_id,
                   c("406", NA, "12345678901"))
  expect_type(games$local_club_code, "character")
  expect_type(games$played, "logical")
  expect_type(games$round, "integer")
})

test_that("live API strings are stripped of their space padding", {
  local_euroleague_response("game_points.json")
  shots <- euroleague_game_points(1, "E2025")
  expect_identical(shots$team[1], "IST")
  expect_identical(shots$id_player[1], "P014102")
  expect_type(shots$coord_x, "integer")
  rounds <- lapply(list("1", " 12 ", "1.5", "1e2", "0x10", "", "PO"), function(r) .euroleague_header(list(Round = r))$round)
  expect_identical(rounds, list(1L, 12L, NA_integer_, NA_integer_, NA_integer_, NA_integer_, NA_integer_))
  local_euroleague_response("game_header.json")
  header <- euroleague_game_header(1, "E2025")
  expect_identical(header$hour, "19:45")
  expect_identical(header$im_a, "IST")
})

test_that("play-by-play unrolls the quarters in game order with the header repeated", {
  local_euroleague_response("game_pbp.json")
  pbp <- euroleague_game_pbp(1, "E2025")
  expect_identical(pbp$quarter, rep(1:4, each = 3L))
  expect_identical(unique(pbp$code_team_a), "IST")
  expect_identical(unique(pbp$code_team_b), "TEL")
  expect_type(pbp$points_a, "integer")
})

euro_full <- function(game) {
  con <- gzfile(file.path(efx, "full", paste0(game, ".json.gz")), "rb")
  on.exit(close(con))
  .euroleague_pbp(jsonlite::parse_json(rawToChar(readBin(con, "raw", 1e6)), simplifyVector = FALSE))
}

test_that("each overtime is its own period, and the end-game row stays in the last one", {
  extra <- euro_full("E2025_168")
  extra <- extra[extra$quarter > 4L, ]
  expect_identical(extra$quarter, rep(5:7, c(4L, 3L, 4L)))
  expect_identical(extra$quarter[extra$playtype == "EP"], 5:7)
  expect_identical(extra$playtype[nrow(extra)], "EG")
})

test_that("the clock equals sdv-py's on whole games, faulty prints included", {
  gold <- utils::read.csv(file.path(efx, "gold__clock.csv"), colClasses = c("character", "integer", "character", "integer"))
  for (game in unique(gold$game)) {
    got <- euro_full(game)
    want <- gold[gold$game == game, ]
    for (col in c("quarter", "clock", "clock_seconds")) expect_identical(got[[col]], want[[col]], info = paste(game, col))
  }
  expect_true(all(is.na(euro_full("U2010_1")$clock_seconds))) # recorded without seconds
  frozen <- euro_full("U2013_61") # MARKERTIME reads 10:ss or 11:00 in periods 2-4
  expect_setequal(substr(frozen$markertime[frozen$quarter == 3L & nzchar(frozen$markertime)], 1, 2), c("10", "11"))
  expect_true(min(frozen$clock_seconds[frozen$quarter == 3L], na.rm = TRUE) < 60L)
})

test_that("a clock the feed does not settle stays NA", {
  clock <- function(period, minute, mark) {
    plays <- Map(function(a, b) list(PLAYTYPE = "2FGM", MINUTE = a, MARKERTIME = b), minute, mark)
    .euroleague_pbp(stats::setNames(list(unname(plays)), period))$clock
  }
  one <- function(minute, mark) clock("FirstQuarter", list(minute, 5L), list(mark, "05:30"))[1]
  expect_identical(one(3L, "07:00"), "07:00") # agrees with MINUTE: kept as printed
  expect_identical(one(3L, "08:00"), NA_character_) # alone in its minute: 8:00 and 7:00 fit equally
  for (bad in list(list(31L, "10:15"), list(0L, "07:10"), list(11L, "00:10"), list(3L, "07:60"), list(3L, "ND"),
                   list(3L, NULL), list(NULL, "07:10"), list("3", "07:10"), list(TRUE, "07:10"))) {
    expect_identical(one(bad[[1]], bad[[2]]), NA_character_)
  }
  expect_identical(clock("ThirdQuarter", 24L, c("10:59", "10:58", "11:00", "10:58", "10:45")),
                   c("06:59", "06:58", NA, "06:58", "06:45"))
  expect_identical(clock("ExtraTime", c(42L, 43L, 43L, 43L, 43L), c("03:09", "02:00", "02:00", "02:58", "02:58")),
                   c("03:09", NA, NA, "02:58", "02:58"))
  expect_identical(clock("ForthQuarter", 31L, c("09:14", "09:00", "09:57")), c("09:14", "09:00", "09:57"))
  expect_identical(clock("FirstQuarter", 3L, "07:00"), NA_character_) # no timed play in the game
  expect_identical(clock("ExtraTime", 38L, "07:10"), NA_character_)
  own <- .euroleague_pbp(list(SecondQuarter = list(list(PLAYTYPE = "AS", MINUTE = 15L, MARKERTIME = "05:30", Quarter = "1"))))
  expect_identical(list(own$quarter, own$clock), list(2L, "05:30"))
})

test_that("requests are four seconds apart over both hosts, retries included; a 403 is not retried", {
  local_mocked_bindings(.intl_sleep = function(seconds) seen$slept <- c(seen$slept, seconds), .intl_now = function() 1000)
  rm(list = ls(.intl_clock), envir = .intl_clock)
  withr::defer(rm(list = ls(.intl_clock), envir = .intl_clock))
  seen <- new.env()
  status <- c(200L, 500L, 200L, 403L)
  httr2::local_mocked_responses(function(req) {
    seen$urls <- c(seen$urls, httr2::url_parse(req$url)$hostname)
    httr2::response(status[length(seen$urls)], headers = list(`Content-Type` = "application/json"), body = charToRaw("{}"))
  })
  euroleague_game_points(1, "E2025")
  euroleague_rounds("E", "E2025")
  expect_error(euroleague_rounds("E", "E2025"), "403", class = "hoopR_fetch_error")
  expect_identical(seen$urls, c("live.euroleague.net", rep("api-live.euroleague.net", 3L)))
  expect_equal(seen$slept, c(4, 8, 12)) # the mocked clock stands still, so the waits add up
})

test_that("an error envelope or a bare JSON value sent as HTTP 200 is refused", {
  answers <- list(hoopR_no_data = '{"code":404,"message":"no such season"}', hoopR_invalid_request = '{"code":400,"message":"x {y}"}',
                  hoopR_fetch_error = '{"code":500,"message":"x"}', hoopR_fetch_error = "null", hoopR_fetch_error = "3")
  for (i in seq_along(answers)) {
    local_euroleague_response(body = answers[[i]])
    expect_error(euroleague_competitions(), class = names(answers)[i])
    expect_error(euroleague_game_pbp(1, "E2025"), class = names(answers)[i])
  }
})

test_that("box score rows are players then the team and totals rows per side", {
  local_euroleague_response("game_boxscore.json")
  box <- euroleague_game_boxscore(1, "E2025")
  expect_identical(box$row_type, rep(c("player", "player", "player", "team", "total"), 2L))
  expect_identical(unique(box$attendance), "2110")
  expect_identical(box$by_quarter_q1[1], 21L)
  expect_identical(box$end_of_quarter_q4[box$row_type == "total"], c(85L, 78L))
  expect_type(box$is_starter, "integer")
})

test_that("the parsers never raise on a malformed body", {
  for (raw in list(NULL, list(), list(total = 0L, data = list()), "x", list(Rows = list()))) {
    expect_equal(nrow(.euroleague_frame(raw)), 0L)
    expect_equal(nrow(.euroleague_points(raw)), 0L)
    expect_equal(nrow(.euroleague_pbp(raw)), 0L)
    expect_equal(nrow(.euroleague_boxscore(raw)), 0L)
    expect_equal(nrow(.euroleague_header(raw)), 0L)
  }
})
