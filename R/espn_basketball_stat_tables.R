# ESPN sends a player's statistics as one vector of stat names for the whole
# response and, for every game, split or season, a vector of values in the same
# order. These helpers turn that pair into one numeric column per statistic.

# Column names for ESPN's stat names. A name can hold two statistics:
# "fieldGoalsMade-fieldGoalsAttempted" goes with values such as "9-21".
.espn_stat_columns <- function(stat_names) {
  lapply(as.character(stat_names), function(stat) {
    # the one pair that ESPN's splits feed spells out in words
    if (stat == "Free Throws Made-Attempted Per Game") {
      stat <- "avgFreeThrowsMade-avgFreeThrowsAttempted"
    }
    janitor::make_clean_names(strsplit(stat, "-", fixed = TRUE)[[1]])
  })
}

# One row per element of `stats` (or per row, when jsonlite read the vectors as
# a matrix), one numeric column per statistic. A value ESPN leaves out is NA.
.espn_stat_table <- function(stat_names, stats) {
  if (is.matrix(stats)) stats <- lapply(seq_len(nrow(stats)), function(i) stats[i, ])
  as_number <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))

  cols <- .espn_stat_columns(stat_names)
  values <- lapply(seq_along(cols), function(i) {
    cell <- vapply(stats, function(row) as.character(row)[i], character(1))
    if (length(cols[[i]]) == 1L) return(list(as_number(cell)))
    pair <- stringr::str_split_fixed(cell, "-", 2)
    list(as_number(pair[, 1]), as_number(pair[, 2]))
  })
  values <- unlist(values, recursive = FALSE)
  if (is.null(values)) return(dplyr::tibble(.rows = length(stats)))
  names(values) <- janitor::make_clean_names(unlist(cols))
  dplyr::as_tibble(values)
}

# One row per game from a game log's `events`, an object keyed by event id:
# the game's own fields, then the team's and the opponent's.
.espn_gamelog_games <- function(events) {
  scalars <- function(x) {
    x <- Filter(function(v) length(v) == 1L && !is.list(v), x)
    lapply(x, as.character)
  }
  rows <- lapply(seq_along(events), function(i) {
    event <- events[[i]]
    row <- scalars(event)
    for (side in c("team", "opponent")) {
      fields <- scalars(event[[side]])
      if (length(fields)) row <- c(row, stats::setNames(fields, paste0(side, "_", names(fields))))
    }
    row[["event_id"]] <- as.character(event[["id"]] %||% names(events)[i])
    dplyr::as_tibble(row)
  })
  dplyr::bind_rows(rows) %>% janitor::clean_names()
}

# One row per game from a game log's `seasonTypes`: the part of the season
# ("2024-25 Regular Season", "2024-25 Postseason") and the player's statistics.
.espn_gamelog_stats <- function(season_types, stat_names) {
  if (!is.data.frame(season_types)) return(dplyr::tibble(event_id = character(0)))
  rows <- lapply(seq_len(nrow(season_types)), function(i) {
    # a category is a month of games, or a total with no `events`
    games <- Filter(is.data.frame, as.list(season_types[["categories"]][[i]][["events"]]))
    dplyr::bind_rows(lapply(games, function(game) {
      dplyr::bind_cols(
        dplyr::tibble(
          event_id         = as.character(game[["eventId"]]),
          season_type_name = as.character(season_types[["displayName"]][i])
        ),
        .espn_stat_table(stat_names, game[["stats"]] %||% vector("list", nrow(game)))
      )
    }))
  })
  rows <- dplyr::bind_rows(rows)
  if (nrow(rows) == 0L) return(dplyr::tibble(event_id = character(0)))
  dplyr::distinct(rows, .data$event_id, .keep_all = TRUE)
}

# ESPN's core API lists many things only as `$ref` links. Fetch each distinct
# link once and return the parsed answers, named by link. A link that fails is
# NULL, and the failures are reported once, with their causes.
.espn_fetch_refs <- function(refs, what) {
  refs <- unique(refs[!is.na(refs)])
  causes <- character(0)
  found <- lapply(refs, function(ref) {
    tryCatch(
      {
        res <- .retry_request(sub("^http://", "https://", ref))
        check_status(res)
        jsonlite::fromJSON(.resp_text(res), simplifyVector = FALSE)
      },
      error = function(e) {
        causes <<- c(causes, conditionMessage(e))
        NULL
      }
    )
  })
  if (length(causes) > 0L) {
    shown <- paste(utils::head(unique(causes), 3L), collapse = "; ")
    cli::cli_alert_warning("{Sys.time()}: {length(causes)} of {length(refs)} {what} lookups failed, so their details are NA: {shown}")
  }
  stats::setNames(found, refs)
}

# One text field from the answers of .espn_fetch_refs(), in the order of `refs`.
.espn_ref_field <- function(found, refs, field) {
  vapply(refs, function(ref) {
    as.character((if (is.na(ref)) NULL else purrr::pluck(found, ref, !!!field)) %||% NA_character_)
  }, character(1), USE.NAMES = FALSE)
}

# Names of a team's players in one season, by ESPN athlete id, from the team's
# statistics page. NA for every player, with one alert, when the page fails.
.espn_team_athlete_names <- function(league, team_id, season) {
  url <- paste0(
    "https://site.web.api.espn.com/apis/site/v2/sports/basketball/", league,
    "/teams/", team_id, "/athletes/statistics?season=", season
  )
  raw <- tryCatch(
    {
      res <- .retry_request(url)
      check_status(res)
      jsonlite::fromJSON(.resp_text(res), simplifyVector = FALSE)
    },
    error = function(e) {
      cli::cli_alert_warning("{Sys.time()}: player names could not be read, so they are NA: {conditionMessage(e)}")
      NULL
    }
  )
  athletes <- lapply(raw[["results"]], function(result) {
    lapply(result[["leaders"]], `[[`, "athlete")
  })
  athletes <- unlist(athletes, recursive = FALSE)
  stats::setNames(
    vapply(athletes, function(x) as.character(x[["displayName"]] %||% NA_character_), character(1)),
    vapply(athletes, function(x) as.character(x[["id"]] %||% NA_character_), character(1))
  )
}

# A pro league's conferences from ESPN's core API: its scoreboard list of
# conferences is empty.
.espn_core_conferences <- function(league, season) {
  res <- .retry_request(paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/", league,
    "/seasons/", season, "/types/2/groups?limit=200"
  ))
  check_status(res)
  items <- jsonlite::fromJSON(.resp_text(res), simplifyVector = FALSE)[["items"]]
  refs <- vapply(items, function(x) as.character(x[["$ref"]] %||% NA_character_), character(1))
  found <- .espn_fetch_refs(refs, "conference")
  dplyr::tibble(
    group_id              = as.integer(.espn_ref_id(refs, "groups")),
    conference_short_name = .espn_ref_field(found, refs, "abbreviation"),
    conference_uid        = .espn_ref_field(found, refs, "uid"),
    conference_name       = .espn_ref_field(found, refs, "name"),
    conference_logo       = NA_character_,
    parent_group_id       = as.integer(.espn_ref_id(.espn_ref_field(found, refs, c("parent", "$ref")), "groups")),
    conference_id         = as.integer(.espn_ref_id(refs, "groups"))
  )
}

# Whether a section of an ESPN payload holds any rows: an empty one is `[]`,
# which parses to a list.
.espn_has_rows <- function(x) is.data.frame(x) && nrow(x) > 0L
