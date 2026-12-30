# Offline: the multi-file and single-file NBA release loaders in
# R/load_nba_stats_extra.R (+ load_nba_depthcharts() / load_nba_current_impact()).
# Every reader is mocked, so nothing here touches the network.

# Reader stand-in: records each url and serves a one-row table (or nothing for
# urls matching `absent`).
.mock_reader <- function(env, absent = "^$", rows = function(url) data.table::data.table(x = 1L)) {
  function(url) {
    env$urls <- c(env$urls, url)
    if (grepl(absent, url)) {
      warning("cannot open URL '", url, "': HTTP status was '404 Not Found'")
      return(data.table::data.table())
    }
    rows(url)
  }
}

.local_release <- function(env, ..., .env = parent.frame()) {
  reader <- .mock_reader(env, ...)
  local_mocked_bindings(parquet_from_url = reader, rds_from_url = reader,
                        .release_asset_exists = function(url) TRUE, .env = .env)
}

test_that("synergy reads every published split of a season, keyed by the END year", {
  env <- new.env()
  .local_release(env)
  out <- load_nba_stats_synergy(seasons = 2024)
  expect_length(env$urls, 72)
  expect_true(all(grepl("/nba_stats_synergy/.*_2025[.]parquet$", env$urls)))
  expect_false(any(grepl("_cut_defensive_", env$urls)))
  expect_s3_class(out, "hoopR_data")
  expect_setequal(unique(out$season_type), c("regular-season", "playoffs"))
  expect_setequal(unique(out$per_mode), c("pergame", "totals"))
  expect_identical(unique(out$season), 2025L)

  env$urls <- NULL
  load_nba_stats_synergy(seasons = 2024, season_type = "playoffs", per_mode = "totals",
                         play_type = "isolation")
  expect_identical(basename(env$urls), c("playoffs_isolation_offensive_totals_2025.parquet",
                                         "playoffs_isolation_defensive_totals_2025.parquet"))
})

test_that("synergy validates its selectors", {
  local_mocked_bindings(.release_asset_exists = function(url) TRUE)
  expect_error(load_nba_stats_synergy(2024, per_mode = "per100"), "per_mode")
  expect_error(load_nba_stats_synergy(2024, play_type = "lob"), "play_type")
  expect_error(load_nba_stats_synergy(2024, type_grouping = "defensive", play_type = "cut"),
               "No .* split is published")
  env <- new.env()
  .local_release(env)
  expect_warning(load_nba_stats_synergy(2024, type_grouping = c("offensive", "defensive"),
                                        play_type = "cut", per_mode = "totals",
                                        season_type = "playoffs"),
                 "cut/defensive")
  expect_identical(basename(env$urls), "playoffs_cut_offensive_totals_2025.parquet")
})

test_that("hustle, matchups and draft-combine loaders build the published file names", {
  env <- new.env()
  .local_release(env)
  load_nba_stats_hustle_player(2023, season_type = "regular-season")
  load_nba_stats_hustle_team(2023, per_mode = "pergame")
  expect_identical(basename(env$urls), c(
    "leaguehustlestatsplayer_regular-season_pergame_2024.parquet",
    "leaguehustlestatsplayer_regular-season_totals_2024.parquet",
    "leaguehustlestatsteam_regular-season_pergame_2024.parquet",
    "leaguehustlestatsteam_playoffs_pergame_2024.parquet"
  ))
  env$urls <- NULL
  load_nba_stats_matchups(2023)
  load_nba_stats_matchups_rollup(2023, season_type = "playoffs", per_mode = "totals")
  expect_identical(basename(env$urls), c(
    "leagueseasonmatchups_regular-season_pergame_2024.parquet",
    "leagueseasonmatchups_regular-season_totals_2024.parquet",
    "matchupsrollup_playoffs_totals_2024.parquet"
  ))
  env$urls <- NULL
  load_nba_stats_matchups(2023, per_mode = "totals", season_type = "playoffs")
  load_nba_stats_matchups(2023, per_mode = "totals", season_type = NULL)
  load_nba_stats_matchups(2023, per_mode = "totals", season_type = c("playoffs", "regular-season"))
  # the whole choice vector is the default (match.arg()): the regular season only
  load_nba_stats_matchups(2023, per_mode = "totals", season_type = c("regular-season", "playoffs"))
  expect_identical(basename(env$urls), c(
    "leagueseasonmatchups_playoffs_totals_2024.parquet",
    "leagueseasonmatchups_regular-season_totals_2024.parquet",
    "leagueseasonmatchups_playoffs_totals_2024.parquet",
    "leagueseasonmatchups_playoffs_totals_2024.parquet",
    "leagueseasonmatchups_regular-season_totals_2024.parquet",
    "leagueseasonmatchups_regular-season_totals_2024.parquet"
  ))
  expect_error(load_nba_stats_matchups(2023, season_type = "preseason"), "season_type")
  env$urls <- NULL
  load_nba_stats_draft_combine_stats(2024)
  load_nba_stats_draft_combine_anthro(2024)
  load_nba_stats_draft_combine_drills(2024)
  load_nba_stats_draft_combine_spot_shooting(2024)
  load_nba_stats_draft_combine_nonstationary_shooting(2024)
  expect_identical(basename(env$urls), paste0(c(
    "draftcombinestats", "draftcombineplayeranthro", "draftcombinedrillresults",
    "draftcombinespotshooting", "draftcombinenonstationaryshooting"
  ), "_2025.parquet"))
})

test_that("single-file loaders read the rds asset of the right tag and year", {
  env <- new.env()
  .local_release(env)
  load_nba_stats_game_matchups(2024)
  load_nba_stats_injury_report(2024)
  load_nba_stats_l2m(2018)
  load_nba_stats_referee_assignments(2015)
  load_nba_stats_metric_curves(1996)
  load_nba_stats_rolling_windows(2024)
  load_nba_stats_team_strength(2026)
  load_nba_current_impact(2026)
  load_nba_stats_game_rotations(2015)
  load_nba_stats_game_hustle(2024)
  expect_identical(sub(".*/download/", "", env$urls), c(
    "nba_stats_game_matchups/game_matchups_2025.rds",
    "nba_stats_injury_report/injury_report_2025.rds",
    "nba_stats_l2m/l2m_2019.rds",
    "nba_stats_referee_assignments/referee_assignments_2016.rds",
    "nba_stats_metric_curves/metric_curves_1997.rds",
    "nba_stats_rolling_windows/rolling_windows_2025.rds",
    "nba_stats_team_strength/team_strength_2027.rds",
    "nba_current_impact/nba_current_impact_2026.rds",
    "nba_stats_game_rotations/game_rotations_2016.rds",
    "nba_stats_game_hustle/game_hustle_2025.rds"
  ))
  env$urls <- NULL
  load_nba_depthcharts(2027)
  load_nba_injuries(2027)
  expect_identical(sub(".*/download/", "", env$urls), c(
    "espn_nba_depthcharts/depthcharts_2027.parquet",
    "espn_nba_injuries/injuries_2027.parquet"
  ))
})

test_that("season floors match the first season each tag publishes", {
  local_mocked_bindings(.release_asset_exists = function(url) TRUE)
  expect_error(load_nba_stats_synergy(2014), "Published seasons: 2015-")
  expect_error(load_nba_stats_hustle_player(2014), "Published seasons: 2015-")
  expect_error(load_nba_stats_hustle_team(2014), "Published seasons: 2015-")
  expect_error(load_nba_stats_matchups(2016), "Published seasons: 2017-")
  expect_error(load_nba_stats_matchups_rollup(2016), "Published seasons: 2017-")
  expect_error(load_nba_stats_game_matchups(2016), "Published seasons: 2017-")
  expect_error(load_nba_stats_injury_report(2017), "Published seasons: 2018-")
  expect_error(load_nba_stats_l2m(2017), "Published seasons: 2018-")
  expect_error(load_nba_stats_referee_assignments(2014), "Published seasons: 2015-")
  expect_error(load_nba_stats_draft_combine_stats(1999), "Published seasons: 2000-")
  expect_error(load_nba_stats_metric_curves(1995), "Published seasons: 1996-")
  expect_error(load_nba_stats_rolling_windows(1995), "Published seasons: 1996-")
  expect_error(load_nba_stats_team_strength(1995), "Published seasons: 1996-")
  expect_error(load_nba_current_impact(2006), "Published seasons: 2007-")
  expect_error(load_nba_depthcharts(2026), "Published seasons: 2027")
  expect_error(load_nba_injuries(2026), "Published seasons: 2027")
  expect_error(load_nba_stats_game_rotations(2014), "Published seasons: 2015-")
  expect_error(load_nba_stats_game_hustle(2014), "Published seasons: 2015-")
  expect_error(load_nba_stats_synergy(most_recent_nba_stats_season() + 1))
})

test_that("an absent file inside a season is skipped; a season with no file warns", {
  env <- new.env()
  .local_release(env, absent = "playoffs")
  expect_no_warning(out <- load_nba_stats_hustle_player(2024))
  expect_identical(unique(out$season_type), "regular-season")

  env <- new.env()
  .local_release(env, absent = "_2025[.]")
  expect_warning(out <- load_nba_stats_hustle_team(c(2023, 2024)), "no data for season 2024")
  expect_identical(unique(out$season), 2024L)
})

test_that("a failed read is reported as one, not as a season with no data", {
  failed <- "downloaded length 14045 != reported length 20480"
  real <- .read_release_asset
  env <- new.env()
  .local_release(env)
  # The real retry helper reports the failure; only the download is mocked.
  reader <- function(url) {
    out <- if (grepl("_2025[.]", url)) {
      real(url, function(url) stop(failed), tries = 1L)
    } else {
      data.table::data.table(x = 1L)
    }
    if (inherits(out, "try-error")) data.table::data.table() else out
  }
  local_mocked_bindings(parquet_from_url = reader, rds_from_url = reader)
  warns <- character()
  out <- withCallingHandlers(
    load_nba_stats_hustle_team(c(2023, 2024), season_type = "regular-season"),
    warning = function(w) {
      warns <<- c(warns, conditionMessage(w))
      invokeRestart("muffleWarning")
    }
  )
  expect_identical(unique(out$season), 2024L)
  expect_true(any(grepl("Failed to read", warns)) && any(grepl(failed, warns, fixed = TRUE)))
  expect_false(any(grepl("no data for season", warns)))
})

test_that("nothing is written to a database when no file was read", {
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  env <- new.env()
  .local_release(env, absent = "_2025[.]")
  suppressWarnings(
    expect_null(load_nba_stats_hustle_team(2024, dbConnection = con, tablename = "hustle"))
  )
  expect_false(DBI::dbExistsTable(con, "hustle"))
  expect_null(load_nba_stats_hustle_team(2023, dbConnection = con, tablename = "hustle"))
  expect_gt(nrow(DBI::dbReadTable(con, "hustle")), 0)
})

test_that("stamps never overwrite a column the file carries; all-null columns bind", {
  env <- new.env()
  rows <- function(url) {
    if (grepl("_2024[.]", url)) {
      data.table::data.table(season = 1L, per_mode = "kept",
                             z = structure(NA, class = "vctrs_unspecified"))
    } else {
      data.table::data.table(z = 2.5)
    }
  }
  .local_release(env, rows = rows)
  out <- load_nba_stats_matchups(c(2023, 2024), per_mode = "totals")
  expect_identical(out$season, c(1L, 2025L))
  expect_identical(out$per_mode, c("kept", "totals"))
  expect_identical(out$z, c(NA, 2.5))
})

test_that("columns come back in the documented order whatever the first file's order", {
  # Column orders of the published nba_stats_hustle files
  # leaguehustlestatsplayer_regular-season_{totals,pergame}_2025 (parquet footers
  # read 2026-12-15): the totals files put box_outs after box_out_player_rebs.
  head <- c("player_id", "player_name", "team_id", "team_abbreviation", "age", "g", "min",
            "contested_shots", "contested_shots_2_pt", "contested_shots_3_pt", "deflections",
            "charges_drawn", "screen_assists", "screen_ast_pts", "off_loose_balls_recovered",
            "def_loose_balls_recovered", "loose_balls_recovered", "pct_loose_balls_recovered_off",
            "pct_loose_balls_recovered_def", "off_boxouts", "def_boxouts")
  tail <- c("pct_box_outs_off", "pct_box_outs_def", "pct_box_outs_team_reb", "pct_box_outs_reb",
            "season", "season_type", "per_mode")
  totals <- c(head, "box_out_player_team_rebs", "box_out_player_rebs", "box_outs", tail)
  pergame <- c(head, "box_outs", "box_out_player_team_rebs", "box_out_player_rebs", tail)
  one_row <- function(cols, pm) {
    out <- data.table::as.data.table(stats::setNames(as.list(rep(1L, length(cols))), cols))
    data.table::set(out, j = c("player_name", "team_abbreviation", "season_type", "per_mode"),
                    value = list("A", "B", "regular-season", pm))
    data.table::set(out, j = "season", value = 2025L)
    out
  }
  env <- new.env()
  rows <- function(url) {
    if (grepl("_totals_", url)) one_row(totals, "totals") else one_row(pergame, "pergame")
  }
  .local_release(env, rows = rows)
  doc <- hoopR::return_columns
  doc <- doc$col_name[doc$fn == "load_nba_stats_hustle_player" & is.na(doc$component)]
  expect_identical(doc, pergame)
  for (pm in list("totals", NULL)) {
    out <- load_nba_stats_hustle_player(2024, season_type = "regular-season", per_mode = pm)
    expect_identical(names(out), pergame)
  }
})

test_that("load_nba_stats_team_strength() returns the released table, columns as documented", {
  # nba_stats_team_strength/team_strength_2027.rds as released, read 2026-12-22.
  released <- readRDS(test_path("fixtures", "nba_stats_team_strength", "team_strength_2027.rds"))
  local_mocked_bindings(
    rds_from_url = function(url) data.table::copy(released),
    .release_asset_exists = function(url) TRUE
  )
  out <- load_nba_stats_team_strength(2026)
  expect_s3_class(out, "hoopR_data")
  expect_identical(lapply(out, identity), lapply(released, identity))
  expect_false(anyDuplicated(out$team_id) > 0)
  expect_equal(out$adj_net_rtg, out$adj_off_rtg - out$adj_def_rtg)
  best <- which.max(out$adj_net_rtg)
  expect_identical(out$adj_net_rtg_rank[best], 1)
  doc <- hoopR::return_columns
  doc <- doc[doc$fn == "load_nba_stats_team_strength", ]
  expect_identical(doc$col_name, names(released))
  expect_identical(doc$type, unname(vapply(released, function(x) class(x)[1], "")))
})

test_that("rotations, hustle and injuries return the released rows, columns as documented", {
  # Three rows of each released file (fixtures/derived/README.md).
  slice <- function(file) test_path("fixtures", "derived", file)
  expect_released <- function(fn, out, released) {
    expect_s3_class(out, "hoopR_data")
    expect_identical(lapply(out, identity), lapply(released, identity), info = fn)
    doc <- hoopR::return_columns
    doc <- doc[doc$fn == fn, ]
    expect_identical(names(out), doc$col_name, info = fn)
    expect_identical(unname(vapply(out, function(x) class(x)[1], "")), doc$type, info = fn)
  }
  local_mocked_bindings(.release_asset_exists = function(url) TRUE)
  for (tag in c("nba_stats_game_rotations", "nba_stats_game_hustle")) {
    released <- readRDS(slice(paste0(tag, ".rds")))
    local_mocked_bindings(rds_from_url = function(url) data.table::as.data.table(released))
    fn <- paste0("load_", tag)
    expect_released(fn, getFromNamespace(fn, "hoopR")(2025), released)
  }

  skip_if_not_installed("arrow")
  released <- as.data.frame(arrow::read_parquet(slice("espn_nba_injuries.parquet")))
  local_mocked_bindings(parquet_from_url = function(url) data.table::as.data.table(released))
  out <- load_nba_injuries(2027)
  expect_released("load_nba_injuries", out, released)
  # a player still on the list repeats on the next snapshot date
  expect_identical(out$athlete_id[1], out$athlete_id[2])
  expect_false(out$as_of_date[1] == out$as_of_date[2])
})

test_that("the new loaders return published rows", {
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_load_test()

  df <- load_nba_stats_hustle_player(seasons = 2024, season_type = "regular-season", per_mode = "totals")
  if (nrow(df) == 0) skip("No rows returned at test time")
  expect_s3_class(df, "hoopR_data")
  expect_in(c("player_id", "team_id", "deflections", "season", "season_type", "per_mode"), colnames(df))
  expect_identical(unique(df$season), 2025L)

  df <- load_nba_stats_synergy(seasons = 2024, play_type = "isolation", per_mode = "totals")
  if (nrow(df) == 0) skip("No rows returned at test time")
  expect_in(c("player_id", "play_type", "type_grouping", "ppp", "poss"), colnames(df))
})

test_that("season_type = 'playoffs' reads the published 2024-25 playoff matchups", {
  skip_on_cran()
  skip_on_ci()
  skip_nba_stats_load_test()

  # leagueseasonmatchups_playoffs_totals_2025.parquet, read 2026-12-15: 4,262 pairs,
  # equal column for column to sportsdataverse-py's
  # load_nba_stats_matchups(2024, per_mode="totals", season_type="playoffs").
  df <- load_nba_stats_matchups(2024, per_mode = "totals", season_type = "playoffs")
  if (nrow(df) == 0) skip("No rows returned at test time")
  expect_identical(nrow(df), 4262L)
  expect_identical(unique(df$season_id), "42024")
  expect_identical(unique(df$season_type), "playoffs")
  expect_identical(unique(df$season), 2025L)
  expect_false(anyDuplicated(df[, c("off_player_id", "def_player_id")]) > 0)
})

test_that("the newest season counts as published when any requested file is", {
  last <- most_recent_nba_stats_season()
  newest <- paste0("_", last + 1, "[.]parquet$")
  # newest season: regular-season files only, no playoffs file yet
  probed <- character()
  local_mocked_bindings(.release_asset_exists = function(url) {
    probed <<- c(probed, url)
    !(grepl("playoffs", url) && grepl(newest, url))
  })
  env <- new.env()
  reader <- .mock_reader(env, absent = paste0("playoffs.*", newest))
  local_mocked_bindings(parquet_from_url = reader, rds_from_url = reader)

  out <- load_nba_stats_hustle_player(seasons = TRUE, season_type = c("playoffs", "regular-season"))
  expect_true(as.integer(last + 1) %in% out$season)
  # the probe stopped at the first published file of the newest season
  expect_true(any(grepl(paste0("regular-season.*", newest), probed)))

  expect_no_message(out <- load_nba_stats_hustle_player(season_type = c("playoffs", "regular-season")))
  expect_identical(unique(out$season), as.integer(last + 1))
  expect_identical(unique(out$season_type), "regular-season")

  # with no requested file published, the default still falls back a season
  expect_message(load_nba_stats_hustle_player(season_type = "playoffs"), "not published yet")
})

test_that(".loader_seasons accepts several urls per season", {
  local_mocked_bindings(.release_asset_exists = function(url) grepl("b_2027", url))
  url_for <- function(s) paste0("https://example.invalid/tag/", c("a", "b"), "_", s, ".parquet")
  expect_no_message(out <- .loader_seasons(2027, 2004, 2027, fn = "load_x", url_for = url_for, default = TRUE))
  expect_equal(out, 2027)
  expect_equal(.loader_seasons(TRUE, 2025, 2027, fn = "load_x", url_for = url_for), 2025:2027)
})

test_that("metric curves and rolling windows return integer NBA Stats ids", {
  # The release files publish entity_id / team_id as character. The 2024-25
  # stand-in has no team_id, so rbindlist() fills it with integer NA.
  env <- new.env()
  .local_release(env, rows = function(url) {
    if (grepl("_2025[.]rds$", url)) {
      return(data.table::data.table(season = 2025L, entity_id = "203999"))
    }
    data.table::data.table(season = 2026L, entity_id = c(NA, "1610612744", "201939"),
                           team_id = c(NA, "1610612744", "1610612744"))
  })
  for (f in list(load_nba_stats_metric_curves, load_nba_stats_rolling_windows)) {
    out <- f(seasons = 2024:2025)
    expect_type(out$entity_id, "integer")
    expect_type(out$team_id, "integer")
    expect_identical(out$entity_id, c(203999L, NA, 1610612744L, 201939L))
    expect_identical(out$team_id, c(NA, NA, 1610612744L, 1610612744L))
  }
})

test_that(".ids_as_integer turns non-whole ids into NA with a warning", {
  df <- data.table::data.table(a = c("1", "1.5", NA, "", "x"), b = c(2, 2.5, 3, NA, 4), c = 1:5)
  w <- testthat::capture_warnings(out <- .ids_as_integer(df, c("a", "b", "c", "missing")))
  expect_length(w, 2)
  expect_match(w[1], "2 values could not be read")
  expect_match(w[2], "1 value could not be read")
  expect_identical(out$a, c(1L, NA, NA, NA, NA))
  expect_identical(out$b, c(2L, NA, 3L, NA, 4L))
  expect_identical(out$c, 1:5)
  expect_no_warning(.ids_as_integer(data.table::data.table(a = c("7", NA)), "a"))
})
