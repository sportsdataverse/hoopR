test_that("NBA Shot Quality Leaders", {
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_test()

  x <- nba_shotqualityleaders(season = "2025-26")
  if (length(x) == 0 || !is.data.frame(x$ShotQualityLeaders) || nrow(x$ShotQualityLeaders) == 0) {
    skip("No rows returned from endpoint at test time")
  }

  cols <- c(
    "playerid", "firstname", "lastname", "teamid", "teamabbreviation",
    "avgshotquality", "minshotqualityonmake", "fgm", "fga", "fgpct",
    "fgpctaboveexpected", "fg3pct", "avgdefenderpressurescore",
    "avgshotquality_rank"
  )
  expect_in(sort(cols), sort(colnames(x$ShotQualityLeaders)))
  expect_s3_class(x$ShotQualityLeaders, "hoopR_data")

  Sys.sleep(3)
})
