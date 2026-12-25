base <- "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/"

test_that("load_nba_stats_shooting reads the named table by END year (offline)", {
  urls <- character()
  local_mocked_bindings(
    .release_asset_exists = function(...) TRUE,
    parquet_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::data.table(season = as.integer(sub(".*_(\\d{4})[.]parquet$", "\\1", url)),
                             corner_3_fga = 1, team_id = 1L)
    }
  )
  x <- load_nba_stats_shooting(c(1996, 2024), table = "team_shot_locations")
  expect_equal(urls, paste0(base, "nba_stats_shooting/team_shot_locations_", c(1997, 2025), ".parquet"))
  expect_s3_class(x, "hoopR_data")
  expect_equal(names(x), c("team_id", "corner_3_fga", "season"))
  expect_equal(x$season, c(1997L, 2025L))
})

test_that("load_nba_stats_shooting checks the table and its first season before reading", {
  local_mocked_bindings(.release_asset_exists = function(...) TRUE,
                        parquet_from_url = function(url) stop("read a file"))
  expect_error(load_nba_stats_shooting(2024), "table")
  expect_error(load_nba_stats_shooting(2024, table = "shots"), "exactly one")
  expect_error(load_nba_stats_shooting(2024, table = c("team_shots", "opp_shots")), "exactly one")
  expect_error(load_nba_stats_shooting(1995, table = "team_shot_locations"), "Published seasons: 1996-")
  expect_error(load_nba_stats_shooting(2012, table = "team_shots"), "Published seasons: 2013-")
})

test_that("the season-less NBA career loaders read their release files (offline)", {
  urls <- character()
  local_mocked_bindings(rds_from_url = function(url) {
    urls <<- c(urls, url)
    data.table::data.table(player_name = "Tim Duncan")
  })
  for (f in c(load_nba_best_stretches, load_nba_players_from_college, load_nba_college_seasons)) {
    x <- f()
    expect_s3_class(x, "hoopR_data")
    expect_false(inherits(x, "data.table"))
  }
  expect_equal(urls, paste0(base, c("nba_best_stretches/nba_best_stretches.rds",
                                    "nba_college_to_pro/nba_players_from_college.rds",
                                    "nba_college_to_pro/mens_college_seasons_to_nba.rds")))
})

test_that("the published files hold the documented columns and types", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  documented <- function(fn) {
    d <- hoopR::return_columns
    d <- d[d$fn == fn, ]
    stats::setNames(d$type, d$col_name)
  }
  type_of <- function(df) vapply(df, function(v) if (is.integer(v)) "integer" else class(v)[1], "")

  for (fn in c("load_nba_best_stretches", "load_nba_players_from_college", "load_nba_college_seasons")) {
    x <- getExportedValue("hoopR", fn)()
    expect_identical(type_of(x), documented(fn), label = fn)
    expect_gt(nrow(x), 2000)
  }
  want <- documented("load_nba_stats_shooting")
  seen <- character()
  key <- c("season", "season_type", "per_mode")
  for (tab in names(.nba_stats_shooting_tables)) {
    cols <- NULL
    for (s in c(.nba_stats_shooting_tables[[tab]], 2024)) {
      x <- load_nba_stats_shooting(s, table = tab)
      # every season of a table has the same columns, the ones to filter on included
      expect_in(c(key, if (grepl("defense", tab)) "defense_category"), names(x))
      if (!is.null(cols)) expect_identical(names(x), cols, label = tab)
      cols <- names(x)
      expect_identical(type_of(x), want[names(want) %in% names(x)], label = tab)
      expect_equal(unique(x$season), s + 1)
    }
    seen <- union(seen, names(x))
  }
  expect_setequal(seen, names(want))
})
