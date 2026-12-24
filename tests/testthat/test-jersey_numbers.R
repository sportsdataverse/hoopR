test_that("Basketball Reference roster preserves Robert Parish's double zero", {
  path <- test_path("fixtures", "jerseys", "BOS_1986_roster.html.gz")
  con <- gzfile(path, "rt", encoding = "UTF-8")
  html <- tryCatch(paste(readLines(con, warn = FALSE), collapse = "\n"),
                   finally = close(con))
  local_mocked_bindings(.bref_text = function(path) html)
  roster <- bref_team_roster("BOS", season = 1986)
  expect_identical(roster$number[roster$player == "Robert Parish"], "00")
  expect_identical(roster$number[roster$player == "Danny Ainge"], "44")
  expect_true(is.numeric(roster$weight))
})

test_that("Torvik reads jersey numbers as distinct labels before type inference", {
  path <- test_path("fixtures", "jerseys", "2025_getadvstats_jersey_00.csv")
  txt <- paste(readLines(path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  local_mocked_bindings(.torvik_text = function(path) txt)
  players <- torvik_player_stats(year = 2025)
  expect_identical(players$number, rep(c("0", "00"), c(4, 8)))
  expect_identical(players$number[players$player_name == "Otega Oweh"], "00")
  expect_true(is.numeric(players$games))
})
