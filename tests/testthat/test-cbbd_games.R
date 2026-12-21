test_that("CBD - Games", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games(season = 2024, team = "Duke")
  if (!is.data.frame(x) || nrow(x) == 0) skip("No games returned at test time")

  cols <- c("id", "season", "start_date", "home_team", "away_team", "venue")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Game Media", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games_media(season = 2024, team = "Duke")
  if (!is.data.frame(x) || nrow(x) == 0) skip("No game media returned at test time")

  cols <- c("game_id", "season", "home_team", "away_team")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Team Box Scores", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games_teams(season = 2024, team = "Duke")
  if (!is.data.frame(x) || nrow(x) == 0) skip("No team box scores returned at test time")

  cols <- c("game_id", "season", "team_id", "team", "opponent")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Player Box Scores", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games_players(season = 2024, team = "Duke")
  if (!is.data.frame(x) || nrow(x) == 0) skip("No player box scores returned at test time")

  cols <- c("game_id", "season", "team_id", "team", "players")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Scoreboard", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  # The scoreboard only returns live / same-day games, so it is empty in the
  # off-season -- skip rather than fail when there are no current games.
  x <- cbbd_scoreboard(conference = "ACC")
  if (!is.data.frame(x) || nrow(x) == 0) skip("No current scoreboard games at test time")

  cols <- c("id", "start_date", "status", "venue")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Team Records", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_records(season = 2025, team = "Duke")
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0L) skip("CBD rate-limited or returned no rows")

  cols <- c("season", "team_id", "team", "conference", "total_wins", "total_losses", "complete")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Team Records parses a captured payload offline", {
  skip_on_cran()
  seen <- local_cbbd_fixture("records_duke_2025.json.gz")
  x <- cbbd_records(season = 2025, team = "Duke")

  expect_equal(seen$url, "https://api.collegebasketballdata.com/records")
  expect_equal(seen$params$season, 2025)
  expect_equal(seen$params$team, "Duke")
  expect_null(seen$params$conference)
  expect_null(seen$params$teamId)
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), 1L)
  expect_in(sort(return_columns$col_name[return_columns$fn == "cbbd_records"]), sort(colnames(x)))
  expect_equal(x$team_id, 72L)
  expect_identical(x$team, "Duke")
  expect_identical(x$conference, "ACC")
  expect_type(x$complete, "logical")
  expect_equal(c(x$total_games, x$total_wins, x$total_losses), c(39L, 35L, 4L))
  expect_equal(c(x$home_games_wins, x$away_games_wins, x$neutral_site_games_wins), c(17L, 10L, 8L))
  expect_equal(x$regular_season_wins + x$postseason_wins, x$total_wins)
})

test_that("CBD - Team Records passes team_id as teamId and no default season", {
  skip_on_cran()
  seen <- local_cbbd_fixture("records_duke_2025.json.gz")
  cbbd_records(season = NULL, team_id = 72)
  expect_equal(seen$params$teamId, 72)
  expect_null(seen$params$season)
  expect_false("team_id" %in% names(seen$params))
})

test_that("CBD - Team Records returns an empty hoopR_data tibble for an empty payload", {
  skip_on_cran()
  local_mocked_bindings(.cbbd_get = function(...) jsonlite::fromJSON("[]", flatten = TRUE))
  x <- cbbd_records(season = 2025, team = "Nobody")
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), 0L)
})

test_that("CBD - Pregame Features", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games_pregame_features(season = 2025, team_id = 72)
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0L) skip("CBD rate-limited or returned no rows")

  cols <- c("game_id", "team_id", "opponent_id", "season", "season_type", "is_home", "team_name")
  expect_in(cols, colnames(x))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Game Schedule", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games_schedule(date = "2025-03-20")
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0L) skip("CBD rate-limited or returned no rows")

  cols <- c("game_id", "season", "season_type", "status", "neutral_site", "home_school", "away_school")
  expect_in(cols, colnames(x))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Game Preview", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_games_preview(game_id = 5881)
  if (!is.list(x) || !length(x) || nrow(x$game) == 0L) skip("CBD rate-limited or returned no rows")

  expect_type(x, "list")
  expect_in(c("game", "analysis", "teams", "recent_results", "meetings", "shooting",
              "leaders", "broadcasts", "issues"), names(x))
  expect_in(c("game_id", "season", "status", "home_school", "away_school"), colnames(x$game))

  Sys.sleep(1)
})

test_that("CBD - Player Box Scores passes athlete_id as athleteId", {
  skip_on_cran()
  seen <- new.env()
  local_mocked_bindings(.cbbd_get = function(path, query = list()) {
    seen$query <- query
    jsonlite::fromJSON("[]", flatten = TRUE)
  })
  cbbd_games_players(season = 2025, athlete_id = 123)
  expect_equal(seen$query$athleteId, 123)
  expect_false("athlete_id" %in% names(seen$query))
})
