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

  # An upcoming game, because a finished one can come without an analysis
  games <- cbbd_games_schedule()
  if (!is.data.frame(games) || !"status" %in% names(games)) skip("CBD rate-limited or returned no rows")
  games <- games[games$status == "scheduled", ]
  if (nrow(games) == 0L) skip("No upcoming games at test time")
  x <- cbbd_games_preview(game_id = games$game_id[[1]])
  if (!is.list(x) || !length(x) || nrow(x$game) == 0L) skip("CBD rate-limited or returned no rows")

  expect_type(x, "list")
  expect_in(c("game", "analysis", "teams", "recent_results", "meetings", "shooting",
              "leaders", "broadcasts", "issues"), names(x))
  expect_in(c("game_id", "season", "status", "home_school", "away_school"), colnames(x$game))
  if (nrow(x$teams) > 0L) {
    expect_setequal(x$teams$side, c("home", "away"))
    expect_in(c("cutoff_at", "provisional", "series_team1_wins"), colnames(x$analysis))
  }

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

# The payloads below are hand-written fragments that check how the wrappers reshape
# a response. They are not captures and say nothing about what the API returns.
local_cbbd_json <- function(json, env = parent.frame()) {
  local_mocked_bindings(.cbbd_get = function(...) jsonlite::fromJSON(json, flatten = TRUE), .env = env)
}

test_that("CBD - Game Preview splits the sections and keeps their columns when a side has no rows", {
  skip_on_cran()
  local_cbbd_json('{
    "assembledAt": "2025-01-01T00:00:00Z",
    "game": {"gameId": 1, "status": "scheduled", "home": {"teamId": 10}, "away": {"teamId": 20}},
    "analysis": {
      "provisional": true,
      "series": {"team1Wins": 3, "team2Wins": 1, "meetings": []},
      "broadcasts": [],
      "home": {
        "recentResults": [{"gameId": 9, "team1Id": 10, "team2Id": 30, "team1Score": 70, "team2Score": 60}],
        "shooting": {"trackedAttempts": 5, "buckets": [{"bucket": "dunks", "attempts": 5}]},
        "opponentShooting": {"trackedAttempts": 4, "buckets": [{"bucket": "layups", "attempts": 4}]},
        "leaders": {"usage": [{"athleteId": 1}], "scorers": [{"athleteId": 2}]}
      },
      "away": {
        "recentResults": [],
        "shooting": {"trackedAttempts": 0, "buckets": []},
        "opponentShooting": {"trackedAttempts": 0, "buckets": []},
        "leaders": {"usage": [], "scorers": []}
      }
    },
    "issues": []
  }')
  x <- cbbd_games_preview(game_id = 1)

  for (nm in names(x)) expect_s3_class(x[[nm]], "hoopR_data")
  expect_named(x$game, c("assembled_at", "game_id", "status", "home_team_id", "away_team_id"))
  expect_named(x$analysis, c("provisional", "series_team1_wins", "series_team2_wins"))
  expect_named(x$teams, c("side", "shooting_tracked_attempts", "opponent_shooting_tracked_attempts"))
  expect_equal(x$teams$side, c("home", "away"))
  expect_named(x$recent_results, c("side", "game_id", "team1_id", "team2_id", "team1_score", "team2_score"))
  expect_equal(x$recent_results$side, "home")
  expect_equal(x$shooting$kind, c("shooting", "opponent_shooting"))
  expect_equal(x$leaders$category, c("usage", "scorers"))
  expect_equal(x$leaders$athlete_id, c(1L, 2L))
  expect_equal(c(nrow(x$meetings), nrow(x$broadcasts), nrow(x$issues)), c(0L, 0L, 0L))
})

test_that("CBD - Game Preview without an analysis returns empty tibbles", {
  skip_on_cran()
  local_cbbd_json('{"game": {"gameId": 1, "detailReason": "final"}, "analysis": null, "issues": []}')
  x <- cbbd_games_preview(game_id = 1)

  expect_equal(x$game$detail_reason, "final")
  for (nm in setdiff(names(x), "game")) {
    expect_s3_class(x[[nm]], "hoopR_data")
    expect_equal(dim(x[[nm]]), c(0L, 0L))
  }
})

test_that("CBD - Pregame Features and Game Schedule carry the page fields as attributes", {
  skip_on_cran()
  local_cbbd_json('{"season": 2025, "availability": "available", "reason": null, "nextCursor": "abc",
                    "rows": [{"gameId": 1, "teamId": 10, "record": {"games": 2}}]}')
  x <- cbbd_games_pregame_features(season = 2025)
  expect_s3_class(x, "hoopR_data")
  expect_named(x, c("game_id", "team_id", "record_games"))
  expect_equal(attr(x, "season"), 2025L)
  expect_equal(attr(x, "availability"), "available")
  expect_equal(attr(x, "next_cursor"), "abc")

  local_cbbd_json('{"selection": "next", "date": "2025-01-02", "nextDate": "2025-01-03",
                    "assembledAt": "2025-01-01T00:00:00Z", "coverage": {"state": "available"},
                    "nextCursor": null, "games": [{"gameId": 1, "home": {"school": "Duke"}}]}')
  x <- cbbd_games_schedule()
  expect_s3_class(x, "hoopR_data")
  expect_named(x, c("game_id", "home_school"))
  expect_equal(attr(x, "selection"), "next")
  expect_equal(attr(x, "next_date"), "2025-01-03")
  expect_equal(attr(x, "coverage"), list(state = "available"))
  expect_null(attr(x, "next_cursor"))
})

test_that("CBD - a failed page is told apart from the last page", {
  skip_on_cran()
  local_mocked_bindings(.cbbd_get = function(...) stop("HTTP 500"))
  expect_message(x <- cbbd_games_pregame_features(season = 2025, cursor = "abc"), "HTTP 500")
  expect_false(inherits(x, "hoopR_data"))
})

test_that("CBD - a null market group keeps its documented columns, in place", {
  skip_on_cran()
  market <- c("market_quote_at", "market_away_moneyline", "market_home_moneyline", "market_total",
              "market_home_spread", "market_provider", "market_provider_id")
  local_cbbd_json('{"games": [{"gameId": 1, "tournament": null, "market": null, "status": "final"},
                              {"gameId": 2, "tournament": null, "market": null, "status": "final"}]}')
  x <- cbbd_games_schedule()
  expect_named(x, c("game_id", "tournament", market, "status"))
  expect_equal(nrow(x), 2L)

  local_cbbd_json('{"game": {"gameId": 1}, "analysis": {"provisional": true, "market": null}}')
  x <- cbbd_games_preview(1)
  expect_named(x$analysis, c("provisional", market))
  expect_s3_class(x$analysis, "hoopR_data")
})
