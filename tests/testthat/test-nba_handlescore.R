test_that("NBA Handle Score", {
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_test()

  x <- nba_handlescore(season = "2025-26")
  if (length(x) == 0 || !is.data.frame(x$HandleScore) || nrow(x$HandleScore) == 0) {
    skip("No rows returned from endpoint at test time")
  }

  cols <- c(
    "game_id", "game_date", "period", "possession", "start_game_clock",
    "end_game_clock", "player_id", "player_name", "team_id", "handle_score",
    "dribbles", "total_maneuvers", "max_speed", "defender_on_ground",
    "video_data_guid", "video_data_duration", "video_data_playlist"
  )
  expect_in(sort(cols), sort(colnames(x$HandleScore)))
  expect_s3_class(x$HandleScore, "hoopR_data")
  # VIDEO_DATA is flattened: every column is an atomic character vector
  expect_true(all(vapply(x$HandleScore, is.character, logical(1))))

  Sys.sleep(3)
})
