test_that("NBA Leverage Leaders", {
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_test()

  x <- nba_leverageleaders(season = "2025-26")
  if (length(x) == 0 || !is.data.frame(x$LeverageLeaders) || nrow(x$LeverageLeaders) == 0) {
    skip("No rows returned from endpoint at test time")
  }

  cols <- c(
    "playerid", "firstname", "lastname", "teamid", "teamabbreviation",
    "offense", "defense", "full", "shooting", "turnovers", "rebounds",
    "creation", "onballdef", "gamesplayed", "minutes", "pts", "reb", "ast"
  )
  expect_in(sort(cols), sort(colnames(x$LeverageLeaders)))
  expect_s3_class(x$LeverageLeaders, "hoopR_data")

  Sys.sleep(3)
})
