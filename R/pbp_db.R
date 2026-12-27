# The play-by-play database builders behind update_mbb_db() and update_nba_db().
#
# What a table should hold comes from the releases themselves: the seasons the
# play-by-play tag publishes, and the games each season's schedule file marks
# `PBP`, which are exactly the games in that season's play-by-play file. The
# single-file games lists are not used, because they are not kept current.

# Every game with published play-by-play, as (season, game_id). A season whose
# schedule cannot be read stops here, before any table is changed: a short index
# would read as "nothing is missing".
.pbp_games_index <- function(seasons, schedule_url) {
  one <- function(s) {
    url <- schedule_url(s)
    why <- character()
    out <- withCallingHandlers(
      rds_from_url(url),
      warning = function(w) {
        why <<- c(why, conditionMessage(w))
        invokeRestart("muffleWarning")
      }
    )
    if (!NROW(out) || !all(c("season", "game_id", "PBP") %in% names(out))) {
      cli::cli_abort(c(
        "Could not read the {s} schedule {.url {url}}.",
        "i" = "No database table was changed. Try again later.",
        "x" = if (length(why)) "{why}" else "The file has no rows, or no {.field season}, {.field game_id} or {.field PBP} column."
      ), call = NULL, class = "hoopR_games_index_failed")
    }
    keep <- out[["PBP"]] %in% TRUE
    data.frame(season = as.integer(out[["season"]][keep]), game_id = as.integer(out[["game_id"]][keep]))
  }
  do.call(rbind, lapply(seasons, one))
}

# Create, rebuild or update table `tbl`. `games` is .pbp_games_index()'s answer
# and `load_pbp(season)` returns one season's plays.
.update_pbp_table <- function(con, tbl, force_rebuild, games, load_pbp) {
  seasons <- sort(unique(games$season))
  if (!DBI::dbExistsTable(con, tbl)) {
    cli::cli_alert_info("{my_time()} | Can't find the data table {.val {tbl}} in your database. Will load the play by play data from scratch.")
    .load_pbp_seasons(con, tbl, seasons, load_pbp)
  } else if (isTRUE(force_rebuild)) {
    cli::cli_ul("{my_time()} | Purging the complete data table {.val {tbl}} in your connected database...")
    DBI::dbRemoveTable(con, tbl)
    .load_pbp_seasons(con, tbl, seasons, load_pbp)
  } else if (is.numeric(force_rebuild)) {
    if (all(force_rebuild %in% seasons)) {
      .load_pbp_seasons(con, tbl, sort(unique(force_rebuild)), load_pbp)
    } else {
      cli::cli_alert_danger("{my_time()} | No play by play is published for {.arg force_rebuild} season{?s} {setdiff(force_rebuild, seasons)}, so nothing was rebuilt.")
    }
  }
  if (!DBI::dbExistsTable(con, tbl)) {
    cli::cli_abort("No play by play season could be read, so the data table {.val {tbl}} does not exist. Try again later.", call = NULL)
  }

  user_message("Checking for missing completed games...", "todo")
  missing <- .missing_pbp_games(games, con, tbl)
  if (nrow(missing)) {
    .load_pbp_seasons(con, tbl, sort(unique(missing$season)), load_pbp)
    .missing_pbp_games(games, con, tbl)
  }
  invisible(TRUE)
}

# Load seasons into `tbl` one at a time: a full table is tens of millions of
# rows, more than fits in memory at once. A season's old rows go only once its
# new ones are in hand, so a failed download never loses them.
.load_pbp_seasons <- function(con, tbl, seasons, load_pbp) {
  cli::cli_ul("{my_time()} | Starting download of {length(seasons)} season{?s} between {min(seasons)} and {max(seasons)}...")
  for (s in as.integer(seasons)) {
    pbp <- load_pbp(s)
    if (!NROW(pbp)) {
      cli::cli_warn("Season {s} could not be read, so the data table {.val {tbl}} keeps what it had for it.")
      next
    }
    .db_append_pbp(con, tbl, pbp, replace_season = s)
    cli::cli_alert_info("{my_time()} | Season {s}: {nrow(pbp)} plays written.")
  }
  invisible()
}

# Append plays to `tbl`, first adding any column it lacks: the published columns
# differ from season to season. With `replace_season`, that season's rows are
# replaced, in one transaction.
.db_append_pbp <- function(con, tbl, pbp, ..., replace_season = NULL) {
  class(pbp) <- "data.frame"
  if (DBI::dbExistsTable(con, tbl)) {
    .db_add_play_id(con, tbl)
    q <- DBI::dbQuoteIdentifier(con, tbl)
    for (col in setdiff(names(pbp), DBI::dbListFields(con, tbl))) {
      DBI::dbExecute(con, paste(
        "ALTER TABLE", q, "ADD COLUMN", DBI::dbQuoteIdentifier(con, col), DBI::dbDataType(con, pbp[[col]])
      ))
    }
    if (!is.null(replace_season)) {
      return(DBI::dbWithTransaction(con, {
        DBI::dbExecute(con, paste("DELETE FROM", q, "WHERE season =", as.integer(replace_season)))
        DBI::dbWriteTable(con, tbl, pbp, append = TRUE, ...)
      }))
    }
  }
  DBI::dbWriteTable(con, tbl, pbp, append = TRUE, ...)
}

# The rows of `games` whose game is not in `tbl`.
.missing_pbp_games <- function(games, con, tbl) {
  # Plain DBI: dplyr::tbl() on a connection needs dbplyr, which hoopR does not declare.
  ids <- DBI::dbGetQuery(con, paste("SELECT DISTINCT game_id FROM", DBI::dbQuoteIdentifier(con, tbl)))[["game_id"]]
  missing <- games[!games$game_id %in% ids, ]
  cli::cli_alert_info("{my_time()} | You have {length(ids)} games and are missing {nrow(missing)}.")
  missing
}
