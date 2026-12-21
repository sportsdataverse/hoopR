test_that("CBD - Player Search", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_players_search(search_term = "Flagg")
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0L) skip("CBD rate-limited or returned no rows")

  cols <- c("id", "name", "team_id", "team", "active_start_season", "team_stints")
  expect_in(cols, colnames(x))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})
