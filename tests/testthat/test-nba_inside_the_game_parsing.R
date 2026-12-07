# Offline: request_with_proxy() is mocked, so these run everywhere.

test_that("Inside the Game wrappers return an empty named tibble for an empty rows array", {
  cases <- list(
    list(fn = nba_shotqualityleaders, key = "shots", name = "ShotQualityLeaders"),
    list(fn = nba_leverageleaders, key = "leaders", name = "LeverageLeaders"),
    list(fn = nba_zonedefenseteamleaders, key = "teamZoneDefense", name = "TeamZoneDefense"),
    list(fn = nba_handlescore, key = "handleScores", name = "HandleScore")
  )
  for (case in cases) {
    body <- jsonlite::fromJSON(sprintf('{"%s": []}', case$key))
    local_mocked_bindings(request_with_proxy = function(...) body, .package = "hoopR")
    x <- case$fn()
    expect_named(x, case$name)
    expect_s3_class(x[[1]], "tbl_df")
    expect_equal(nrow(x[[1]]), 0L)
  }
})

test_that("nba_handlescore() flattens VIDEO_DATA into video_data_* columns", {
  body <- jsonlite::fromJSON(paste0(
    '{"handleScores": [',
    '{"GAME_ID": "0022500001", "HANDLE_SCORE": 65.7, "DEFENDER_ON_GROUND": false,',
    ' "VIDEO_DATA": {"GUID": "a", "DURATION": 13797}},',
    '{"GAME_ID": "0022500002", "HANDLE_SCORE": 61.2, "DEFENDER_ON_GROUND": true,',
    ' "VIDEO_DATA": null}]}'
  ))
  local_mocked_bindings(request_with_proxy = function(...) body, .package = "hoopR")
  x <- nba_handlescore()$HandleScore
  expect_s3_class(x, "hoopR_data")
  expect_in(c("game_id", "handle_score", "video_data_guid", "video_data_duration"), colnames(x))
  expect_true(all(vapply(x, is.character, logical(1))))
  expect_equal(x$video_data_guid, c("a", NA))
})

test_that("nba_handlescore() keeps the video_data_* columns when every VIDEO_DATA is null", {
  body <- jsonlite::fromJSON(paste0(
    '{"handleScores": [',
    '{"GAME_ID": "0022500001", "HANDLE_SCORE": 65.7, "VIDEO_DATA": null},',
    '{"GAME_ID": "0022500002", "HANDLE_SCORE": 61.2, "VIDEO_DATA": null}]}'
  ))
  local_mocked_bindings(request_with_proxy = function(...) body, .package = "hoopR")
  x <- nba_handlescore()$HandleScore
  expect_false("video_data" %in% colnames(x))
  expect_equal(sum(startsWith(colnames(x), "video_data_")), 15L)
  expect_equal(x$video_data_guid, c(NA_character_, NA_character_))
})

test_that("nba_shotqualityleaders() sends TeamID 0 for an empty team_id", {
  sent <- NULL
  local_mocked_bindings(
    request_with_proxy = function(url, params, ...) {
      sent <<- params
      list(shots = list(), leaders = list())
    },
    .package = "hoopR"
  )
  nba_shotqualityleaders(team_id = "")
  expect_equal(sent$TeamID, "0")
  nba_gravityleaders()
  expect_null(sent$TeamID)
})
