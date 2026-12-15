# The NBA model-release loaders in R/load_models.R (shot value, tracking
# value, play type, play context). Offline tests mock the parquet reader onto
# fixtures/model_release_loaders (three real rows of each 2026 asset); the
# live tests compare against the sportsdataverse-py loaders' output.

# fn -> release tag, asset stem, first published season, and the sdv-py
# loader's shape for 2026 and for the first season (read 2026-12-14).
.nba_model_releases <- list(
  load_nba_shot_value = list("nba_shot_value", "nba_shot_value", 1997, c(477, 13), c(370, 13)),
  load_nba_shot_xfg = list("nba_shot_value", "nba_shot_xfg", 1997, c(234876, 17), c(199538, 17)),
  load_nba_tracking_value = list("nba_tracking_value", "nba_tracking_value", 2014, c(582, 52), c(482, 52)),
  load_nba_playtype = list("nba_playtype", "nba_playtype", 2016, c(30, 39), c(30, 39)),
  load_nba_play_context_team = list("nba_play_context", "nba_play_context_team", 1997, c(30, 15), c(29, 15)),
  load_nba_play_context_lineup = list("nba_play_context", "nba_play_context_lineup", 1997, c(678, 21), c(699, 21)),
  load_nba_play_context_player = list("nba_play_context", "nba_play_context_player", 1997, c(645, 21), c(503, 21)),
  load_nba_play_context_shots = list("nba_play_context", "nba_play_context_shots", 1997, c(219159, 14), c(188589, 14))
)

# The documented columns of `fn`, in order, and their R classes.
.documented <- function(fn) {
  rc <- hoopR::return_columns
  rc[rc$fn == fn & is.na(rc$component), c("col_name", "type")]
}

.expect_documented_schema <- function(out, fn) {
  doc <- .documented(fn)
  expect_identical(names(out), doc$col_name)
  expect_identical(vapply(out, function(x) class(x)[1], ""), stats::setNames(doc$type, doc$col_name))
}

test_that("each loader reads its tag's END-year parquet and returns the documented columns", {
  skip_if_not_installed("arrow")
  urls <- character()
  local_mocked_bindings(
    .release_asset_exists = function(url) TRUE,
    parquet_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::setDT(arrow::read_parquet(test_path("fixtures", "model_release_loaders", basename(url))))
    }
  )
  for (fn in names(.nba_model_releases)) {
    m <- .nba_model_releases[[fn]]
    out <- getExportedValue("hoopR", fn)(seasons = 2026)
    expect_identical(sub(".*/download/", "", utils::tail(urls, 1)), paste0(m[[1]], "/", m[[2]], "_2026.parquet"))
    expect_s3_class(out, "hoopR_data")
    expect_identical(nrow(out), 3L)
    .expect_documented_schema(out, fn)
    expect_identical(unique(out$season), 2026L)
  }
})

test_that("season floors match the first season each tag publishes", {
  local_mocked_bindings(.release_asset_exists = function(url) TRUE)
  for (fn in names(.nba_model_releases)) {
    first <- .nba_model_releases[[fn]][[3]]
    expect_error(getExportedValue("hoopR", fn)(seasons = first - 1),
                 paste0("Published seasons: ", first, "-"))
    expect_error(getExportedValue("hoopR", fn)(seasons = most_recent_nba_season() + 1))
  }
})

test_that("the live loaders match the sportsdataverse-py loaders for 2026 and the first season", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  for (fn in names(.nba_model_releases)) {
    m <- .nba_model_releases[[fn]]
    for (k in 1:2) {
      season <- c(2026, m[[3]])[k]
      df <- getExportedValue("hoopR", fn)(seasons = season)
      if (nrow(df) == 0) skip(paste(fn, season, "returned no rows at test time"))
      expect_s3_class(df, "hoopR_data")
      expect_identical(dim(df), as.integer(m[[3 + k]]), label = paste(fn, season, "dim"))
      .expect_documented_schema(df, fn)
      expect_identical(unique(df$season), as.integer(season))
    }
  }
})
