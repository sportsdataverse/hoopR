# The NBA G League tables hoopR-nba-stats-data builds (nbagl_stats_*). Every fixture is three rows
# of a released season-2026 file (fixtures/derived/README.md).

.nbagl <- c(
  load_nbagl_stats_schedule = "nbagl_stats_schedules/nbagl_schedule_%d.rds",
  load_nbagl_stats_pbp = "nbagl_stats_pbp/nbagl_play_by_play_%d.rds",
  load_nbagl_stats_possessions = "nbagl_stats_possessions/nbagl_possessions_%d.rds",
  load_nbagl_stats_lineups = "nbagl_stats_lineups/nbagl_lineups_%d.rds"
)

test_that("each loader reads the END year's asset with its columns and types", {
  for (fn in names(.nbagl)) {
    released <- readRDS(test_path("fixtures", "derived", paste0(dirname(.nbagl[[fn]]), ".rds")))
    urls <- character()
    local_mocked_bindings(
      rds_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::as.data.table(released)
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "hoopR")(2025)
    expect_s3_class(out, "hoopR_data")
    expect_identical(sub(".*/download/", "", urls), sprintf(.nbagl[[fn]], 2026), info = fn)
    expect_identical(unique(as.integer(out$season)), 2026L, info = fn)
    expect_identical(lapply(out, identity), lapply(released, identity), info = fn)

    doc <- hoopR::return_columns
    doc <- doc[doc$fn == fn, ]
    expect_identical(names(out), doc$col_name, info = fn)
    expect_identical(unname(vapply(out, function(x) class(x)[1], "")), doc$type, info = fn)
  }
})

test_that("seasons before 2009-10 and the two unpublished ones are refused without a download", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.nbagl)) {
    expect_error(getFromNamespace(fn, "hoopR")(2008), "Published seasons: 2009", info = fn)
    expect_error(getFromNamespace(fn, "hoopR")(2012), "You requested: 2012", info = fn)
    expect_error(getFromNamespace(fn, "hoopR")(2014), "You requested: 2014", info = fn)
  }
})
