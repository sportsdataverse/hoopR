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

# A hand-written fragment, not a capture: it checks the query and the reshaping only.
test_that("CBD - Player Search sends searchTerm and keeps team_stints nested", {
  skip_on_cran()
  seen <- new.env()
  local_mocked_bindings(.cbbd_get = function(path, query = list()) {
    seen$path <- path
    seen$query <- query
    jsonlite::fromJSON('[{"id": 1, "name": "A Player", "teamStints": [{"teamId": 10}, {"teamId": 20}]}]',
      flatten = TRUE)
  })
  x <- cbbd_players_search(search_term = "Player")
  expect_equal(seen$path, "/player/search")
  expect_equal(seen$query$searchTerm, "Player")
  expect_s3_class(x, "hoopR_data")
  expect_named(x, c("id", "name", "team_stints"))
  expect_equal(nrow(x$team_stints[[1]]), 2L)
})
