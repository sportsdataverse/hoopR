# The loaders for nba.com's "Inside the Game" releases (R/load_nba_stats_extra.R)
# and ESPN's team power index (R/load_models.R). Offline tests mock the release
# readers onto fixtures/inside_the_game (three real rows of each asset). The live
# test checks the shapes sportsdataverse-py's loaders returned on 2026-12-23.

# fn -> release tag, asset stem, extension, first `seasons` value, offset from
# `seasons` to the asset's END year, columns, and the rows of finished seasons
# (named by `seasons`).
.itg_releases <- list(
  load_nba_stats_dunk_scores = list("nba_stats_dunk_scores", "dunk_scores", "rds", 2024, 1, 57,
                                    c("2024" = 11533, "2025" = 12308)),
  load_nba_stats_handle_scores = list("nba_stats_handle_scores", "handle_scores", "rds", 2025, 1, 51,
                                      c("2025" = 2642)),
  load_nba_stats_shot_quality = list("nba_stats_shot_quality", "shot_quality", "rds", 2025, 1, 62,
                                     c("2025" = 196)),
  load_nba_stats_zone_defense = list("nba_stats_zone_defense", "zone_defense", "rds", 2025, 1, 48,
                                     c("2025" = 92)),
  load_nba_stats_game_report_moments = list("nba_stats_game_report_moments", "game_report_moments", "rds",
                                            2026, 1, 22, NULL),
  load_nba_stats_game_report_shots = list("nba_stats_game_report_shots", "game_report_shots", "rds",
                                          2026, 1, 37, NULL),
  load_nba_stats_game_report_spotlights = list("nba_stats_game_report_spotlights", "game_report_spotlights",
                                               "rds", 2026, 1, 40, NULL),
  load_nba_team_power_index = list("espn_nba_team_power_index", "team_power_index", "parquet", 2017, 0, 36,
                                   c("2017" = 30, "2020" = 30, "2022" = 30, "2026" = 30))
)

.itg_schema <- function(out, fn) {
  rc <- hoopR::return_columns
  doc <- rc[rc$fn == fn & is.na(rc$component), c("col_name", "type")]
  expect_identical(names(out), doc$col_name, label = paste(fn, "columns"))
  expect_identical(vapply(out, function(x) class(x)[1], ""), stats::setNames(doc$type, doc$col_name),
                   label = paste(fn, "types"))
}

# Serve the committed rows and record the urls asked for.
.itg_local <- function(env, .env = parent.frame()) {
  path <- function(url) {
    env$urls <- c(env$urls, url)
    test_path("fixtures", "inside_the_game", basename(url))
  }
  local_mocked_bindings(
    .release_asset_exists = function(url) TRUE,
    rds_from_url = function(url) data.table::setDT(readRDS(path(url))),
    parquet_from_url = function(url) data.table::setDT(arrow::read_parquet(path(url))),
    .env = .env
  )
}

test_that("each loader reads its tag's END-year asset and returns the documented columns", {
  skip_if_not_installed("arrow")
  env <- new.env()
  .itg_local(env)
  for (fn in names(.itg_releases)) {
    m <- .itg_releases[[fn]]
    env$urls <- NULL
    out <- getExportedValue("hoopR", fn)(seasons = 2027 - m[[5]])
    expect_identical(sub(".*/download/", "", env$urls), paste0(m[[1]], "/", m[[2]], "_2027.", m[[3]]))
    expect_s3_class(out, "hoopR_data")
    expect_identical(dim(out), c(3L, as.integer(m[[6]])), label = paste(fn, "shape"))
    .itg_schema(out, fn)
    expect_identical(unique(out$season), 2027L)
  }
})

test_that("the values are the release file's own", {
  skip_if_not_installed("arrow")
  env <- new.env()
  .itg_local(env)
  for (fn in names(.itg_releases)) {
    m <- .itg_releases[[fn]]
    out <- getExportedValue("hoopR", fn)(seasons = 2027 - m[[5]])
    file <- test_path("fixtures", "inside_the_game", paste0(m[[2]], "_2027.", m[[3]]))
    raw <- as.data.frame(if (m[[3]] == "rds") readRDS(file) else arrow::read_parquet(file))
    for (k in names(out)) {
      expect_equal(as.character(out[[k]]), as.character(raw[[k]]), label = paste(fn, k))
    }
  }
})

test_that("a spotlight row fills only its own module's columns", {
  env <- new.env()
  .itg_local(env)
  out <- load_nba_stats_game_report_spotlights(seasons = 2026)
  expect_identical(out$module, c("gravity", "leverage", "defensive"))
  expect_identical(is.na(out$leverage_overall), c(TRUE, FALSE, TRUE))
})

test_that("power index seasons skip 2021, which ESPN never published", {
  skip_if_not_installed("arrow")
  env <- new.env()
  .itg_local(env)
  expect_error(load_nba_team_power_index(seasons = 2021), "2021")
  expect_length(env$urls, 0)
  out <- load_nba_team_power_index(seasons = c(2020, 2027))
  expect_identical(out$season, rep(c(2020L, 2027L), each = 3))
  expect_true(all(is.na(out$bpirank[out$season == 2020])))
  .itg_schema(out, "load_nba_team_power_index")

  local_mocked_bindings(parquet_from_url = function(url) {
    env$all <- c(env$all, basename(url))
    data.table::setDT(arrow::read_parquet(test_path("fixtures", "inside_the_game", "team_power_index_2027.parquet")))
  })
  load_nba_team_power_index(seasons = TRUE)
  expect_identical(env$all, paste0("team_power_index_", setdiff(2017:most_recent_nba_season(), 2021), ".parquet"))
})

test_that("season floors match the first season each tag publishes", {
  local_mocked_bindings(.release_asset_exists = function(url) TRUE)
  for (fn in names(.itg_releases)) {
    first <- .itg_releases[[fn]][[4]]
    expect_error(getExportedValue("hoopR", fn)(seasons = first - 1), paste0("Published seasons: ", first))
  }
})

test_that("a load that reads no file returns the documented columns with zero rows", {
  empty <- function(url) data.table::data.table()
  local_mocked_bindings(.release_asset_exists = function(url) TRUE,
                        parquet_from_url = empty, rds_from_url = empty)
  for (fn in names(.itg_releases)) {
    out <- suppressWarnings(getExportedValue("hoopR", fn)(seasons = 2027 - .itg_releases[[fn]][[5]]))
    expect_identical(nrow(out), 0L)
    .itg_schema(out, fn)
  }
})

test_that("the live loaders keep the 2026-12-23 shapes", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()
  for (fn in names(.itg_releases)) {
    m <- .itg_releases[[fn]]
    load <- getExportedValue("hoopR", fn)
    for (s in names(m[[7]])) {
      out <- load(seasons = as.integer(s))
      expect_identical(dim(out), as.integer(c(m[[7]][[s]], m[[6]])), label = paste(fn, s))
      .itg_schema(out, fn)
      expect_identical(unique(out$season), as.integer(s) + as.integer(m[[5]]))
    }
    # 2026-27 grows every day: check the schema only.
    now <- load(seasons = 2027 - m[[5]])
    expect_gt(nrow(now), 0)
    .itg_schema(now, fn)
  }
})
