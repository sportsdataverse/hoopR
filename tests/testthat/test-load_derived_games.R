# The basketball tables sportsdataverse-data builds itself (data-raw/basketball_derived), and the
# lineup tables hoopR-nba-stats-data builds (nba_game_*). Every fixture is three rows of a
# season-2026 file (fixtures/derived/README.md).

.games <- list(
  load_nba_official_seasons = "espn_nba_official_seasons/official_seasons_%d.rds",
  load_nba_game_team_splits = "espn_nba_game_team_splits/game_team_splits_%d.rds",
  load_nba_game_player_splits = "espn_nba_game_player_splits/game_player_splits_%d.rds",
  load_nba_shot_lineups = "nba_shot_lineups/shot_lineups_%d.rds",
  load_nba_game_on_off = "nba_game_on_off/nba_game_on_off_%d.rds",
  load_nba_game_stints = "nba_game_stints/nba_game_stints_%d.rds",
  load_nba_game_units = "nba_game_units/nba_game_units_%d.rds",
  load_mbb_official_seasons = "espn_mens_college_basketball_official_seasons/official_seasons_%d.rds",
  load_mbb_game_team_splits = "espn_mens_college_basketball_game_team_splits/game_team_splits_%d.rds",
  load_mbb_game_player_splits = "espn_mens_college_basketball_game_player_splits/game_player_splits_%d.rds"
)
.games_released <- function(fn) {
  readRDS(test_path("fixtures", "derived", paste0(dirname(.games[[fn]]), ".rds")))
}
.games_floor <- c(
  load_nba_official_seasons = 2000,
  load_nba_game_team_splits = 2007,
  load_nba_game_player_splits = 2007,
  load_nba_shot_lineups = 1997,
  load_nba_game_on_off = 1997,
  load_nba_game_stints = 1997,
  load_nba_game_units = 1997,
  load_mbb_official_seasons = 2005,
  load_mbb_game_team_splits = 2011,
  load_mbb_game_player_splits = 2011
)

test_that("each loader reads its asset with its columns and types", {
  for (fn in names(.games)) {
    released <- .games_released(fn)
    urls <- character()
    local_mocked_bindings(
      rds_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::as.data.table(released)
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "hoopR")(2026)
    expect_s3_class(out, "hoopR_data")
    expect_identical(sub(".*/download/", "", urls), sprintf(.games[[fn]], 2026), info = fn)
    expect_identical(nrow(out), 3L, info = fn)
    expect_identical(lapply(out, identity), lapply(released, identity), info = fn)

    doc <- hoopR::return_columns
    doc <- doc[doc$fn == fn, ]
    expect_identical(names(out), doc$col_name, info = fn)
    expect_identical(unname(vapply(out, function(x) class(x)[1], "")), doc$type, info = fn)
  }
})

test_that("only published seasons are accepted", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.games_floor)) {
    floor <- .games_floor[[fn]]
    expect_error(getFromNamespace(fn, "hoopR")(floor - 1),
                 paste0("Published seasons: ", floor), info = fn)
  }
  expect_error(load_nba_game_team_splits(2016), "You requested: 2016")
  expect_error(load_nba_game_player_splits(2016), "You requested: 2016")
  expect_error(load_mbb_official_seasons(2009), "You requested: 2009")
  expect_error(load_mbb_official_seasons(2010), "You requested: 2010")
})
