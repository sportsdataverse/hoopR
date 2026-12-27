# Offline: update_nba_stats_db() with the release loaders mocked, on an in-memory
# SQLite db. The play-by-play builders are in test-pbp_db.R.

local_db <- function(env = parent.frame()) {
  skip_if_not_installed("DBI")
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con), envir = env)
  con
}

test_that("update_nba_stats_db() writes each dataset and reports a failing one", {
  skip_on_cran()
  con <- local_db()
  local_mocked_bindings(
    load_nba_stats_coaches = function(seasons, dbConnection, tablename, ...) {
      DBI::dbWriteTable(dbConnection, tablename, data.frame(coach_id = 1:2), append = TRUE)
    },
    load_nba_stats_draft = function(...) stop("release asset missing")
  )
  expect_true(suppressMessages(update_nba_stats_db(datasets = c("coaches", "draft"), db_connection = con)))
  expect_true(DBI::dbExistsTable(con, "nba_stats_coaches"))
  expect_false(DBI::dbExistsTable(con, "nba_stats_draft"))
})
