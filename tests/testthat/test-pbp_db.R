# The play-by-play database builders on real release rows (two seasons a league,
# trimmed by data-raw/pbp_db_fixtures.R; no network). The published columns differ
# between the two seasons of three of the four leagues.

# Serve the release files from the fixture; `broken` names files that fail, and
# the returned environment logs every file read.
local_pbp_releases <- function(lg, broken = character(), env = parent.frame()) {
  fx <- readRDS(test_path("fixtures", "pbp_db", paste0(lg, ".rds")))
  log <- new.env()
  log$broken <- broken
  log$read <- character()
  read <- function(url) {
    file <- sub("[.](rds|parquet)$", "", basename(url))
    log$read <- c(log$read, file)
    out <- fx[[if (grepl("schedule", file)) "schedule" else "pbp"]][[sub(".*_", "", file)]]
    if (is.null(out) || file %in% log$broken) {
      warning("Failed to read ", url)
      return(data.table::data.table())
    }
    data.table::as.data.table(out)
  }
  local_mocked_bindings(
    rds_from_url = read, parquet_from_url = read, .release_asset_exists = function(url) TRUE,
    .loader_seasons = function(seasons, ...) if (isTRUE(seasons)) as.integer(names(fx$pbp)) else seasons,
    .env = env
  )
  log$fx <- fx
  log
}

local_con <- function(env = parent.frame()) {
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con), envir = env)
  con
}

plays <- function(con, where = "") {
  DBI::dbGetQuery(con, paste("SELECT season, game_id, id FROM pbp", where, "ORDER BY season, game_id, id"))
}

for (lg in c("mbb", "nba")) {
  update <- get(paste0("update_", lg, "_db"))
  run <- function(...) suppressMessages(update(tblname = "pbp", ...))

  test_that(paste0("update_", lg, "_db() builds every published season, whatever its columns"), {
    skip_if_not_installed("RSQLite")
    skip_if_not_installed("bit64")
    rel <- local_pbp_releases(lg)
    con <- local_con()
    expect_true(run(db_connection = con))
    want <- do.call(rbind, lapply(rel$fx$pbp, function(x) {
      data.frame(season = x$season, game_id = x$game_id, id = as.character(x$id))
    }))
    want <- want[order(want$season, want$game_id, want$id), ]
    rownames(want) <- NULL
    expect_equal(plays(con), want)
    expect_setequal(setdiff(DBI::dbListFields(con, "pbp"), "play_id"), unique(unlist(lapply(rel$fx$pbp, names))))
    # nothing is missing now, so the next run reads the schedules only
    rel$read <- character()
    run(db_connection = con)
    expect_true(all(grepl("schedule", rel$read)))
  })

  test_that(paste0("update_", lg, "_db() adds a season, or one game, that an existing table lacks"), {
    skip_if_not_installed("RSQLite")
    skip_if_not_installed("bit64")
    rel <- local_pbp_releases(lg)
    con <- local_con()
    run(db_connection = con)
    full <- plays(con)
    newest <- max(full$season)
    DBI::dbExecute(con, paste("DELETE FROM pbp WHERE season =", newest))
    run(db_connection = con)
    expect_equal(plays(con), full)
    DBI::dbExecute(con, paste("DELETE FROM pbp WHERE game_id =", max(full$game_id)))
    rel$read <- character()
    run(db_connection = con)
    expect_equal(plays(con), full)
    # only that game's season was downloaded
    expect_identical(grep("play_by_play", rel$read, value = TRUE), paste0("play_by_play_", newest))
  })

  test_that(paste0("update_", lg, "_db(force_rebuild =) rebuilds the table, or the named seasons"), {
    skip_if_not_installed("RSQLite")
    skip_if_not_installed("bit64")
    rel <- local_pbp_releases(lg)
    con <- local_con()
    run(db_connection = con)
    full <- plays(con)
    DBI::dbExecute(con, "UPDATE pbp SET id = 'old'")
    first <- min(full$season)
    run(db_connection = con, force_rebuild = first)
    expect_equal(plays(con, paste("WHERE season =", first)), full[full$season == first, ])
    expect_setequal(plays(con, paste("WHERE season <>", first))$id, "old")
    run(db_connection = con, force_rebuild = TRUE)
    expect_equal(plays(con), full)
    messages <- testthat::capture_messages(update(tblname = "pbp", db_connection = con, force_rebuild = 1990))
    expect_match(messages, "1990", all = FALSE)
    expect_equal(plays(con), full)
    expect_error(run(db_connection = con, force_rebuild = "NEW"), "internal")
    expect_error(run(db_connection = con, force_rebuild = "x"), "either logical")
  })

  test_that(paste0("update_", lg, "_db() keeps a season's rows when its download fails"), {
    skip_if_not_installed("RSQLite")
    skip_if_not_installed("bit64")
    rel <- local_pbp_releases(lg)
    con <- local_con()
    run(db_connection = con)
    full <- plays(con)
    newest <- max(full$season)
    rel$broken <- paste0("play_by_play_", newest)
    expect_warning(
      suppressWarnings(run(db_connection = con, force_rebuild = newest), classes = "simpleWarning"),
      "keeps what it had"
    )
    expect_equal(plays(con), full)
    # with no season readable there is no table to report on
    rel$broken <- paste0("play_by_play_", unique(full$season))
    expect_error(suppressWarnings(run(db_connection = local_con())), "No play by play season could be read")
  })

  test_that(paste0("update_", lg, "_db() changes nothing when a schedule cannot be read"), {
    skip_if_not_installed("RSQLite")
    skip_if_not_installed("bit64")
    rel <- local_pbp_releases(lg)
    con <- local_con()
    run(db_connection = con)
    full <- plays(con)
    rel$broken <- paste0(lg, "_schedule_", max(full$season))
    expect_error(run(db_connection = con, force_rebuild = TRUE), rel$broken, class = "hoopR_games_index_failed")
    expect_equal(plays(con), full)
    # a connection the function opened itself is closed on the way out
    closed <- 0L
    disconnect <- DBI::dbDisconnect
    local_mocked_bindings(dbDisconnect = function(conn, ...) {
      closed <<- closed + 1L
      disconnect(conn, ...)
    }, .package = "DBI")
    expect_error(run(dbdir = file.path(withr::local_tempdir(), "new")), class = "hoopR_games_index_failed")
    expect_equal(closed, 1L)
  })
}
