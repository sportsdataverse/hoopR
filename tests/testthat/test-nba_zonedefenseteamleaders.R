test_that("NBA Team Zone Defense Leaders", {
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_test()

  cols <- c(
    "team_id", "team_abbreviation", "gp", "poss", "poss_zone",
    "pct_poss_zone", "poss_zone_pts", "pts_per_poss_zone",
    "pts_per_poss_no_zone", "fg_pct_zone", "pct_poss_zone_rank"
  )
  for (side in c("defense", "offense")) {
    x <- nba_zonedefenseteamleaders(season = "2025-26", type = side)
    if (length(x) == 0 || !is.data.frame(x$TeamZoneDefense) || nrow(x$TeamZoneDefense) == 0) {
      skip("No rows returned from endpoint at test time")
    }
    expect_in(sort(cols), sort(colnames(x$TeamZoneDefense)))
    expect_s3_class(x$TeamZoneDefense, "hoopR_data")
    expect_equal(nrow(x$TeamZoneDefense), 30L)
    Sys.sleep(3)
  }
})

test_that("nba_zonedefenseteamleaders() rejects an unknown type before any request", {
  expect_error(nba_zonedefenseteamleaders(type = "zone"), "should be one of")
})
