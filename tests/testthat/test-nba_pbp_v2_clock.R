# The clock columns of `nba_pbp(version = "v2")` on real saved rows (game
# 2022500137). Offline: see fixtures/nba_stats_saved/README.md.

test_that("the v2 clock columns count down with the game clock", {
  local_http_fixtures(dir = "nba_stats_saved")
  x <- suppressMessages(nba_pbp(game_id = "2022500137", version = "v2", on_court = FALSE))
  x <- as.data.frame(x)
  expect_gt(nrow(x), 0)

  clock <- strsplit(as.character(x$time_quarter), ":", fixed = TRUE)
  left <- vapply(clock, function(p) as.numeric(p[1]) + as.numeric(p[2]) / 60, numeric(1))
  period <- as.numeric(x$period)
  expect_true(all(period == 1))
  expect_equal(x$minute_game, round(12 - left, 2))
  expect_equal(x$time_remaining, round(36 + left, 2))
  expect_equal(range(x$time_remaining + x$minute_game), c(48, 48))
  # 11:47 left in the first quarter
  row <- which(x$time_quarter == "11:47")[1]
  expect_equal(x$time_remaining[row], 47.78)
  expect_equal(x$minute_game[row], 0.22)
})
