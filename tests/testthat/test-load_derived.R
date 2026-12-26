# The derived season tables of hoopR-mbb-data and hoopR-nba-data. Every fixture is a slice of the
# released season-2026 .rds (fixtures/derived/README.md).

.derived <- list(
  load_mbb_rolling_windows = "espn_mens_college_basketball_rolling_windows/rolling_windows_%d.rds",
  load_ncaa_mbb_metric_curves = "ncaa_mbb_metric_curves/metric_curves_%d.rds",
  load_ncaa_mbb_blended_rating = "ncaa_mbb_blended_rating/ncaa_mbb_blended_rating_%d.rds",
  load_mbb_percentiles = "espn_mens_college_basketball_percentiles/percentiles_%d.rds",
  load_nba_percentiles = "espn_nba_percentiles/percentiles_%d.rds"
)
.derived_floor <- c(
  load_mbb_rolling_windows = 2006, load_ncaa_mbb_metric_curves = 2019,
  load_ncaa_mbb_blended_rating = 2013,
  load_mbb_percentiles = 2005, load_nba_percentiles = 1994
)
.released <- function(fn) {
  readRDS(test_path("fixtures", "derived", paste0(dirname(.derived[[fn]]), ".rds")))
}

test_that("each derived loader reads its asset, columns and types as documented", {
  for (fn in names(.derived)) {
    released <- .released(fn)
    urls <- character()
    local_mocked_bindings(
      rds_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::copy(released)
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "hoopR")(2026)
    expect_s3_class(out, "hoopR_data")
    expect_identical(sub(".*/download/", "", urls), sprintf(.derived[[fn]], 2026), info = fn)
    expect_identical(nrow(out), nrow(released), info = fn)

    doc <- hoopR::return_columns
    doc <- doc[doc$fn == fn, ]
    expect_identical(names(out), doc$col_name, info = fn)
    expect_identical(unname(vapply(out, function(x) class(x)[1], "")), doc$type, info = fn)

    ids <- intersect(c("entity_id", "player_id", "team_id"), names(released))
    for (id in ids) {
      expect_type(out[[id]], "integer")
      expect_identical(out[[id]], as.integer(released[[id]]), info = paste(fn, id))
    }
    rest <- setdiff(names(released), ids)
    expect_identical(lapply(out, identity)[rest], lapply(released, identity)[rest], info = fn)
  }
})

test_that("percentiles are 99 rungs, each column rising with the percentile", {
  for (fn in c("load_mbb_percentiles", "load_nba_percentiles")) {
    released <- .released(fn)
    expect_equal(released$pctile, (1:99) / 100, info = fn)
    for (col in setdiff(names(released), c("season", "pctile"))) {
      v <- released[[col]][!is.na(released[[col]])]
      expect_false(is.unsorted(v), info = paste(fn, col))
    }
  }
})

test_that("season floors match the first season each tag publishes", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.derived_floor)) {
    floor <- .derived_floor[[fn]]
    expect_error(getFromNamespace(fn, "hoopR")(floor - 1),
                 paste0("Published seasons: ", floor, "-"), info = fn)
  }
})

test_that("the first published season is accepted", {
  for (fn in names(.derived_floor)) {
    released <- .released(fn)
    local_mocked_bindings(
      rds_from_url = function(url) data.table::copy(released),
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "hoopR")(.derived_floor[[fn]])
    expect_identical(nrow(out), nrow(released), info = fn)
  }
})

# The opponent-adjustment ledger is published as Parquet only.
.ledger <- function() {
  skip_if_not_installed("arrow")
  file <- test_path("fixtures", "derived", "mbb_team_adjustment_ledger.parquet")
  as.data.frame(arrow::read_parquet(file))
}

test_that("load_mbb_team_adjustment_ledger() reads its asset, columns and types as documented", {
  released <- .ledger()
  urls <- character()
  local_mocked_bindings(
    parquet_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::as.data.table(released)
    },
    .release_asset_exists = function(url) TRUE
  )
  out <- load_mbb_team_adjustment_ledger(2026)
  expect_s3_class(out, "hoopR_data")
  expect_identical(sub(".*/download/", "", urls), "mbb_team_adjustment_ledger/mbb_team_adjustment_ledger_2026.parquet")
  expect_identical(names(out), names(released))
  expect_identical(nrow(out), nrow(released))

  doc <- hoopR::return_columns
  doc <- doc[doc$fn == "load_mbb_team_adjustment_ledger", ]
  expect_identical(names(out), doc$col_name)
  expect_identical(unname(vapply(out, function(x) class(x)[1], "")), doc$type)

  ids <- c("game_id", "team_id", "opp_team_id")
  for (id in ids) expect_identical(out[[id]], as.integer(released[[id]]), info = id)
  rest <- setdiff(names(released), ids)
  expect_identical(lapply(out, identity)[rest], lapply(released, identity)[rest])
})

test_that("each game's share in the ledger adds up to the team's season rating", {
  released <- .ledger()
  local_mocked_bindings(
    parquet_from_url = function(url) data.table::as.data.table(released),
    .release_asset_exists = function(url) TRUE
  )
  out <- load_mbb_team_adjustment_ledger(2026)
  expect_equal(out$game_adj_em, out$game_adj_o - out$game_adj_d)
  expect_equal(out$weight, 1 / out$games)
  for (d in split(out, out$team_id)) {
    expect_equal(nrow(d), d$games[1])
    expect_equal(sum(d$contribution_o), d$adj_o[1])
    expect_equal(sum(d$contribution_d), d$adj_d[1])
    expect_equal(sum(d$contribution_em), d$adj_em[1])
  }
  # A team with one game has no rating without it.
  expect_identical(is.na(out$loo_influence), out$games == 1L)
})

test_that("load_mbb_team_adjustment_ledger() starts at the first published season", {
  released <- .ledger()
  local_mocked_bindings(
    parquet_from_url = function(url) data.table::as.data.table(released),
    .release_asset_exists = function(url) TRUE
  )
  expect_error(load_mbb_team_adjustment_ledger(2004), "Published seasons: 2005")
  expect_identical(nrow(load_mbb_team_adjustment_ledger(2005)), nrow(released))
})

test_that("load_mbb_team_adjustment_ledger() writes the ledger to a database", {
  skip_if_not_installed("RSQLite")
  released <- .ledger()
  local_mocked_bindings(
    parquet_from_url = function(url) data.table::as.data.table(released),
    .release_asset_exists = function(url) TRUE
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  load_mbb_team_adjustment_ledger(2026, dbConnection = con, tablename = "ledger")
  expect_identical(DBI::dbReadTable(con, "ledger")$game_id, as.integer(released$game_id))
})
