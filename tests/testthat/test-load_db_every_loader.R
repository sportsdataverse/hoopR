# Every loader that documents `dbConnection` / `tablename`, offline: the reader is mocked
# to hand back a real release table (fixtures/release_ids), so what runs is the loader's own
# code: the seasons it asks for, the table it writes and what it returns.

db_loaders <- function() {
  fns <- sort(grep("^load_", getNamespaceExports("hoopR"), value = TRUE))
  fns[vapply(fns, function(fn) all(c("dbConnection", "tablename") %in% names(formals(fn))), TRUE)]
}

# what a loader needs besides its defaults
needs <- function(fn) {
  switch(fn,
         load_nba_stats_leaguedash = list(table = "player_master"),
         load_nba_stats_shooting = list(table = "team_shot_locations"),
         list())
}

local_release_reader <- function(env = parent.frame()) {
  skip_if_not(file.exists(testthat::test_path("fixtures", "release_ids", "ncaa_mbb_team_box_2026.rds")))
  table <- as.data.frame(readRDS(testthat::test_path("fixtures", "release_ids", "ncaa_mbb_team_box_2026.rds")))
  log <- new.env()
  log$urls <- character()
  log$table <- table
  read <- function(url, ...) {
    log$urls <- c(log$urls, url)
    data.table::as.data.table(table)
  }
  testthat::local_mocked_bindings(rds_from_url = read, parquet_from_url = read, csv_from_url = read,
                                  .release_asset_exists = function(...) TRUE,
                                  .package = "hoopR", .env = env)
  log
}

test_that("every loader appends what it read to the table it is given and returns NULL", {
  skip_if_not_installed("DBI")
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  loaders <- db_loaders()
  expect_gt(length(loaders), 50L)
  for (fn in loaders) {
    log <- local_release_reader()
    out <- suppressMessages(suppressWarnings(do.call(fn, c(needs(fn), list(dbConnection = con, tablename = fn)))))
    expect_null(out, label = fn)
    expect_identical(DBI::dbGetQuery(con, paste("select count(*) as n from", fn))$n,
                     nrow(log$table) * length(log$urls), label = fn)
    expect_true(all(grepl("^https://github.com/sportsdataverse/", log$urls)), label = fn)
  }
})

test_that("seasons = TRUE asks for every season, once each and up to the latest", {
  # one file holds every season of these
  whole <- c("load_mbb_team_group_seasons", "load_nba_team_group_seasons")
  # published for one season so far, so there is no second file to ask for
  one_season <- c("load_nba_depthcharts", "load_nba_injuries", "load_nba_stats_game_report_moments",
                  "load_nba_stats_game_report_shots", "load_nba_stats_game_report_spotlights",
                  "load_ncaa_mbb_linescore", "load_ncaa_mbb_team_stats", "load_ncaa_mbb_officials")
  by_season <- Filter(function(fn) "seasons" %in% names(formals(fn)), db_loaders())
  for (fn in setdiff(by_season, whole)) {
    log <- local_release_reader()
    suppressMessages(suppressWarnings(do.call(fn, needs(fn))))
    latest <- log$urls
    log$urls <- character()
    out <- suppressMessages(suppressWarnings(do.call(fn, c(needs(fn), seasons = TRUE))))
    expect_s3_class(out, "data.frame")
    if (!fn %in% one_season) expect_gt(length(log$urls), length(latest), label = fn)
    expect_identical(anyDuplicated(log$urls), 0L, label = fn)
    expect_true(all(latest %in% log$urls), label = fn)
  }
})
