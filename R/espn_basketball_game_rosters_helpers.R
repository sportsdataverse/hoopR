# Game rosters from ESPN's core API: espn_nba_game_rosters() and
# espn_mbb_game_rosters() are thin wrappers around .espn_basketball_game_rosters().
#
# ESPN leaves a field out of a player, a team or a roster entry when it has no
# value for it (a jersey, a birthplace, a team color, the statistics link). Every
# record is therefore flattened by field name, and a column ESPN did not send is
# filled with NA of its documented type.

# Flatten one parsed record (fromJSON(simplifyVector = FALSE)) to a named list of
# single values, named by full path ("birthPlace.city"). Empty objects give
# nothing. A `$ref` link is kept as "<path>_href" or, with refs = FALSE, dropped.
.espn_flatten_record <- function(x, refs = TRUE, prefix = "") {
  out <- list()
  for (key in names(x)) {
    value <- x[[key]]
    if (identical(key, "$ref")) {
      if (refs && nzchar(prefix)) out[[paste0(prefix, "_href")]] <- value
      next
    }
    name <- if (nzchar(prefix)) paste0(prefix, ".", key) else key
    if (is.list(value) && !is.null(names(value))) {
      out <- c(out, .espn_flatten_record(value, refs = refs, prefix = name))
    } else if (length(value) > 0L) {
      # an array of values stays one cell, so it cannot repeat the row
      out[[name]] <- if (length(value) == 1L) unlist(value) else paste(unlist(value), collapse = ",")
    }
  }
  out
}

# One row per record, with the columns of all of them, under snake_case names.
.espn_bind_records <- function(records) {
  df <- as.data.frame(data.table::rbindlist(records, use.names = TRUE, fill = TRUE))
  if (ncol(df) == 0L) return(df)
  janitor::clean_names(df)
}

.espn_rename_if_present <- function(df, new_names) {
  hit <- names(df) %in% names(new_names)
  names(df)[hit] <- unname(new_names[names(df)[hit]])
  df
}

# A team's logos as columns. The first is ESPN's default logo and the second the
# one for dark backgrounds; the rest keep numbered names.
.espn_game_roster_logos <- function(logos) {
  if (length(logos) == 0L) return(NULL)
  df <- as.data.frame(list(logos = as.data.frame(logos)))
  described <- c("width", "height", "alt", "lastUpdated", "rel..full.")
  drop <- c(
    paste0("logos.", rep(described, times = 4L), rep(c("", ".1", ".2", ".3"), each = length(described))),
    "logos.rel..default.", "logos.rel..dark.", "logos.rel..dark..1",
    "logos.rel..scoreboard.", "logos.rel..scoreboard..1", "logos.rel..scoreboard.2"
  )
  df <- janitor::clean_names(df[, setdiff(names(df), drop), drop = FALSE])
  .espn_rename_if_present(df, c(logos_href = "logo_href", logos_href_1 = "logo_dark_href"))
}

# One row for a team: its own fields under `team_` names, then its logos.
.espn_game_roster_team <- function(team, league) {
  team[c(
    "links", "injuries", "record", "athletes", "venue", "groups", "ranks", "statistics", "leaders", "notes",
    "franchise", "againstTheSpreadRecords", "oddsRecords", "college", "transactions", "depthCharts", "awards",
    "events"
  )] <- NULL
  logos <- .espn_game_roster_logos(team[["logos"]])
  team[["logos"]] <- NULL
  df <- .espn_bind_records(list(.espn_flatten_record(team, refs = FALSE)))
  df <- .espn_rename_if_present(df, c(alternate_ids_sdr = "sdr"))
  # the two flags have always carried a different prefix in each league
  unprefixed <- switch(league, nba = character(0), wnba = "is_all_star", c("is_active", "is_all_star"))
  prefixed <- !names(df) %in% unprefixed
  names(df)[prefixed] <- paste0("team_", names(df)[prefixed])
  if (is.null(logos)) df else cbind(df, logos)
}

# One row per athlete, named as the wrappers document them.
.espn_game_roster_athletes <- function(athletes, league) {
  records <- lapply(athletes, function(athlete) {
    athlete[c(
      "links", "injuries", "teams", "team", "college", "proAthlete", "statistics", "notes", "eventLog", "contracts"
    )] <- NULL
    .espn_flatten_record(athlete, refs = FALSE)
  })
  df <- .espn_bind_records(records)
  df <- .espn_rename_if_present(df, c(
    id = "athlete_id", uid = "athlete_uid", guid = "athlete_guid", type = "athlete_type",
    display_name = "athlete_display_name", jersey = "athlete_jersey_number", alternate_ids_sdr = "sdr",
    # three flags are documented under numbered names; always the same flag for each
    contract_active = "contract_active_2", contract_poison_pill_provision_active = "contract_active_1"
  ))
  if (league %in% c("nba", "wnba")) df <- .espn_rename_if_present(df, c(experience_years = "years"))
  if ("contract_base_year_compensation_active" %in% names(df)) {
    df[["contract_active"]] <- df[["contract_base_year_compensation_active"]]
  }
  # ESPN's "Not Available" position has the abbreviation "NA"
  unknown <- which(df[["position_abbreviation"]] == "NA")
  if (length(unknown)) df[["position_abbreviation"]][unknown] <- NA_character_
  df
}

# Fetch the athletes ten at a time. ESPN lists the odd player whose profile page is
# gone (404): that player is left out with a warning, as sportsdataverse-py does,
# and any other failure stops the call.
.espn_game_roster_fetch_athletes <- function(refs) {
  answers <- .espn_perform_parallel(lapply(refs, .build_request))
  gone <- vapply(answers, function(answer) {
    !inherits(answer, "error") && httr2::resp_status(answer) == 404L
  }, logical(1))
  if (all(gone)) check_status(answers[[1]])
  athletes <- lapply(answers[!gone], function(answer) {
    if (inherits(answer, "error")) stop(answer)
    check_status(answer)
    jsonlite::fromJSON(.resp_text(answer), simplifyVector = FALSE)
  })
  if (any(gone)) {
    ids <- sub("^.*/athletes/([^/?]+).*$", "\\1", refs[gone])
    cli::cli_warn("Left out {sum(gone)} player{?s} without an ESPN profile (HTTP 404): {ids}.")
  }
  athletes
}

# The roster of a game, one row per athlete, for ESPN's league slug.
# `columns` is a named character vector: the documented columns and their types.
.espn_basketball_game_rosters <- function(league, game_id, columns) {
  get_json <- function(url) {
    res <- .retry_request(url)
    check_status(res)
    jsonlite::fromJSON(.resp_text(res), simplifyVector = FALSE)
  }
  base_url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/", league,
    "/events/", game_id, "/competitions/", game_id, "/competitors/"
  )

  competitors <- get_json(base_url)[["items"]]
  if (length(competitors) == 0L) stop("ESPN lists no teams for this game")
  teams <- lapply(competitors, function(competitor) {
    team <- .espn_game_roster_team(get_json(competitor[["team"]][["$ref"]]), league)
    team[["game_id"]] <- game_id
    team[["order"]] <- competitor[["order"]] %||% NA_integer_
    team[["home_away"]] <- competitor[["homeAway"]] %||% NA_character_
    team[["winner"]] <- competitor[["winner"]] %||% NA
    if ("roster_href" %in% names(columns)) {
      team[["roster_href"]] <- competitor[["roster"]][["$ref"]] %||% NA_character_
    }
    team
  })
  team_ids <- vapply(competitors, function(competitor) as.character(competitor[["id"]]), character(1))

  entries <- lapply(team_ids, function(id) get_json(paste0(base_url, id, "/roster"))[["entries"]])
  entry_team <- rep(seq_along(entries), lengths(entries))
  entries <- unlist(entries, recursive = FALSE)
  if (length(entries) == 0L) stop("ESPN lists no players for this game")
  refs <- unique(vapply(entries, function(entry) entry[["athlete"]][["$ref"]], character(1)))

  athletes <- .espn_game_roster_athletes(.espn_game_roster_fetch_athletes(refs), league)
  entries <- .espn_bind_records(lapply(entries, function(entry) {
    entry[c("period", "forPlayerId", "active", "athlete", "position", "statistics")] <- NULL
    .espn_flatten_record(entry)
  }))
  entries <- cbind(entries, data.table::rbindlist(teams, use.names = TRUE, fill = TRUE)[entry_team, ])

  athletes[["athlete_id"]] <- as.integer(athletes[["athlete_id"]])
  rosters <- dplyr::left_join(athletes, entries, by = c("athlete_id" = "player_id"))
  .espn_game_roster_as_documented(rosters, columns)
}

# The documented columns first, in their documented order, then whatever else ESPN
# sent. A documented column ESPN left out is all NA, of its documented type.
.espn_game_roster_as_documented <- function(df, columns) {
  empty <- list(character = NA_character_, integer = NA_integer_, numeric = NA_real_, logical = NA)
  for (column in names(columns)) {
    if (is.null(df[[column]]) || all(is.na(df[[column]]))) {
      df[[column]] <- rep(empty[[columns[[column]]]], nrow(df))
    } else if (columns[[column]] == "integer" && is.numeric(df[[column]]) && all(df[[column]] %% 1 == 0, na.rm = TRUE)) {
      df[[column]] <- as.integer(df[[column]]) # ESPN writes a weight as 215.0
    }
  }
  ids <- intersect(c("game_id", "athlete_id", "team_id", "position_id", "status_id", "sdr", "team_sdr"), names(df))
  df[ids] <- lapply(df[ids], as.integer)
  df[, c(names(columns), setdiff(names(df), names(columns))), drop = FALSE]
}

# The columns `return_columns` documents for a wrapper, as c(name = type).
.espn_game_roster_columns <- function(fn) {
  doc <- hoopR::return_columns
  doc <- doc[doc$fn == fn, ]
  stats::setNames(doc$type, doc$col_name)
}
