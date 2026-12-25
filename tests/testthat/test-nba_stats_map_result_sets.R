# stats.nba.com answers some retired V2 endpoints with `{}`. That is no result
# sets, not two empty ones (1:length(NULL) used to iterate over c(1, 0)).

test_that("nba_stats_map_result_sets() maps `{}` to an empty list", {
  expect_identical(nba_stats_map_result_sets(jsonlite::fromJSON("{}")), list())
  expect_identical(nba_stats_map_result_sets(jsonlite::fromJSON('{"resultSets":[]}')), list())
})

test_that("nba_stats_map_result_sets() still names and fills each result set", {
  resp <- jsonlite::fromJSON(paste0(
    '{"resultSets":[{"name":"A","headers":["X","Y"],"rowSet":[[1,"a"],[2,"b"]]},',
    '{"name":"B","headers":["Z"],"rowSet":[]}]}'
  ))
  x <- nba_stats_map_result_sets(resp)
  expect_named(x, c("A", "B"))
  expect_equal(nrow(x$A), 2L)
  expect_named(x$A, c("X", "Y"))
  expect_equal(nrow(x$B), 0L)
})

test_that("a wrapper given `{}` returns an empty list without an error", {
  skip_on_cran()
  requested <- character()
  httr2::local_mocked_responses(function(req) {
    requested <<- c(requested, req$url)
    httr2::response(status_code = 200L, url = req$url,
                    headers = list(`Content-Type` = "application/json"), body = charToRaw("{}"))
  })
  msgs <- character()
  x <- withCallingHandlers(nba_leagueleaders(season = "2024-25"), message = function(m) {
    msgs <<- c(msgs, conditionMessage(m))
    invokeRestart("muffleMessage")
  })
  expect_length(requested, 1)
  expect_match(requested, "https://stats.nba.com/stats/leagueleaders?", fixed = TRUE)
  expect_identical(x, list())
  expect_length(msgs, 0)
  expect_identical(nba_bind_sets(x), dplyr::tibble())
})

# A set with headers and no rows keeps its columns (it used to map to a 0x0
# tibble). `resultSet` (one set object: vector headers, matrix rowSet) maps
# the same way as `resultSets`.
test_that("a headers-only result set maps to a 0-row tibble with its columns", {
  plural <- jsonlite::fromJSON(
    '{"resultSets":[{"name":"A","headers":["X","Y"],"rowSet":[]}]}'
  )
  single <- jsonlite::fromJSON(
    '{"resultSet":{"name":"A","headers":["X","Y"],"rowSet":[]}}'
  )
  want <- list(A = dplyr::tibble(X = character(), Y = character()))
  expect_identical(nba_stats_map_result_sets(plural), want)
  expect_identical(nba_stats_map_result_sets(single), want)
})

test_that("a filled `resultSet` object maps every row and column", {
  x <- nba_stats_map_result_sets(jsonlite::fromJSON(
    '{"resultSet":{"name":"A","headers":["X","Y"],"rowSet":[[1,"a"],[2,"b"]]}}'
  ))
  expect_identical(x, list(A = dplyr::tibble(X = c("1", "2"), Y = c("a", "b"))))
})

test_that("wrappers keep the columns of a headers-only result set", {
  skip_on_cran()
  body <- NULL
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = 200L, url = req$url,
                    headers = list(`Content-Type` = "application/json"),
                    body = charToRaw(body))
  })
  want <- list(A = dplyr::tibble(X = character(), Y = character()))
  body <- '{"resultSet":{"name":"A","headers":["X","Y"],"rowSet":[]}}'
  expect_identical(nba_leagueleaders(season = "2024-25"), want)
  expect_identical(nba_teamestimatedmetrics(season = "2024-25"), want)
  expect_identical(nba_playerestimatedmetrics(season = "2024-25"), want)
  body <- '{"resultSets":[{"name":"A","headers":["X","Y"],"rowSet":[]}]}'
  expect_identical(nba_gamerotation(game_id = "0022200021"), want)
  expect_identical(nba_leaguedashplayerptshot(season = "2024-25"), want)
})

# SeasonHighs / CareerHighs ship STATS_VALUE (and no GAME_ID) in their older
# layout and STAT_VALUE otherwise; the mapper gives STAT_VALUE either way.
test_that("STATS_VALUE is renamed to STAT_VALUE unless the set sends both", {
  x <- nba_stats_map_result_sets(jsonlite::fromJSON(paste0(
    '{"resultSets":[',
    '{"name":"A","headers":["STAT","STATS_VALUE"],"rowSet":[["PTS",30]]},',
    '{"name":"B","headers":["STAT","STAT_VALUE","STATS_VALUE"],"rowSet":[["PTS",30,31]]},',
    '{"name":"C","headers":["STATS_VALUE"],"rowSet":[]}]}'
  )))
  expect_identical(x$A, dplyr::tibble(STAT = "PTS", STAT_VALUE = "30"))
  expect_named(x$B, c("STAT", "STAT_VALUE", "STATS_VALUE"))
  expect_identical(x$B$STATS_VALUE, "31")
  expect_identical(x$C, dplyr::tibble(STAT_VALUE = character()))
})

test_that("nba_playerprofilev2() asks for LeagueID 00 by default", {
  skip_on_cran()
  requested <- character()
  httr2::local_mocked_responses(function(req) {
    requested <<- c(requested, req$url)
    httr2::response(status_code = 200L, url = req$url,
                    headers = list(`Content-Type` = "application/json"),
                    body = charToRaw('{"resultSets":[]}'))
  })
  nba_playerprofilev2(player_id = "2544")
  expect_match(requested, "LeagueID=00", fixed = TRUE)
})

# The shot-location endpoints ship two header rows (zone, then stat). The player
# set has six identity columns and the team set two, so the names must follow the
# header's own length: a fixed length gave an empty team set a column the API never
# sends. The headers are a saved response's; only its rows are removed.
test_that("shot-location wrappers give an empty set the columns of a filled one", {
  skip_on_cran()
  skip_if_not(file.exists(test_path("fixtures", "nba_stats", "index.json")), "fixtures not in the built package")
  index <- http_fixture_index("nba_stats")
  replay <- function(endpoint, empty, call) {
    entry <- index[[grep(paste0("/", endpoint, "?"), names(index), fixed = TRUE)[1]]]
    file <- test_path("fixtures", "nba_stats", entry$file)
    body <- jsonlite::parse_json(rawToChar(memDecompress(readBin(file, "raw", file.size(file)), "gzip")))
    if (empty) body$resultSets$rowSet <- list()
    body <- charToRaw(as.character(jsonlite::toJSON(body, auto_unbox = TRUE, null = "null")))
    httr2::local_mocked_responses(function(req) {
      httr2::response(status_code = 200L, url = req$url,
                      headers = list(`Content-Type` = "application/json"), body = body)
    })
    call()$ShotLocations
  }
  wrappers <- list(
    leaguedashplayershotlocations = nba_leaguedashplayershotlocations,
    leaguedashteamshotlocations = nba_leaguedashteamshotlocations
  )
  n_id <- c(leaguedashplayershotlocations = 6L, leaguedashteamshotlocations = 2L)
  for (endpoint in names(wrappers)) {
    call <- function() wrappers[[endpoint]](season = "2024-25")
    filled <- replay(endpoint, empty = FALSE, call)
    empty <- replay(endpoint, empty = TRUE, call)
    expect_gt(nrow(filled), 0)
    expect_equal(nrow(empty), 0)
    expect_identical(names(empty), names(filled))
    # every column after the ids is a zone's FGM, FGA and FG_PCT
    expect_match(names(filled)[-seq_len(n_id[[endpoint]])], "_(FGM|FGA|FG_PCT)$")
  }
})
