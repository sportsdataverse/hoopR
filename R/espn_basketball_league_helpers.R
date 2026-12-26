# espn_basketball_league_helpers.R
# Internal helpers shared by MBB and NBA league-wide catalog wrappers.
# Each helper accepts `league = "nba"` or `league = "mens-college-basketball"`.
# None of these functions are exported.

# ---------------------------------------------------------------------------
# Validation helper
# ---------------------------------------------------------------------------

.espn_bball_validate_league_cat <- function(league) {
  valid <- c("nba", "mens-college-basketball")
  if (!league %in% valid) {
    cli::cli_abort(
      "league must be one of {.val {valid}}, not {.val {league}}."
    )
  }
}

# ---------------------------------------------------------------------------
# .espn_basketball_leaders
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball league-wide statistical leaders
#'
#' Fetches `site.web.api.espn.com/apis/common/v3/sports/basketball/{league}/statistics/byathlete`
#' for the given season and season type and returns a flat tibble of leaders
#' (one row per category-athlete pair).
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param season numeric. Season year.
#' @param season_type integer. 1 = preseason, 2 = regular (default), 3 = postseason.
#' @param ... Unused; reserved for forward compatibility.
#' @return A `hoopR_data` tibble, or `NULL` on error.
#' @noRd
.espn_basketball_leaders <- function(league, season, season_type = 2, ...) {
  .espn_bball_validate_league_cat(league)
  .args <- list(league = league, season = season, season_type = season_type)

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Leaders from ESPN.com"))

  # core-v2 leaders endpoint. The web-common-v3 statistics/byathlete URL the
  # gist documents does not exist for NBA / MBB basketball -- it 404s. The
  # core-v2 path is shape-compatible (categories[] -> leaders[] with athlete
  # and team as $ref URLs) and is what ESPN's own UI calls.
  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league,
    "/seasons/", season,
    "/types/", season_type,
    "/leaders"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_leaders", {
      res <- .retry_request(url)
      check_status(res)
      raw <- jsonlite::fromJSON(.resp_text(res), simplifyVector = FALSE)
      text <- function(leaders, ...) {
        vapply(leaders, function(x) as.character(purrr::pluck(x, ...) %||% NA_character_), character(1))
      }

      # one row per category and athlete; the athlete and team are links
      rows <- dplyr::bind_rows(lapply(raw[["categories"]], function(category) {
        leaders <- category[["leaders"]]
        if (length(leaders) == 0L) return(NULL)
        data.frame(
          season        = as.integer(season),
          season_type   = as.integer(season_type),
          category      = as.character(category[["name"]] %||% NA_character_),
          abbreviation  = as.character(category[["abbreviation"]] %||% NA_character_),
          athlete_ref   = text(leaders, "athlete", "$ref"),
          team_ref      = text(leaders, "team", "$ref"),
          value         = vapply(leaders, function(x) as.numeric(x[["value"]] %||% NA_real_), numeric(1)),
          rank          = dplyr::coalesce(as.integer(text(leaders, "rank")), seq_along(leaders)),
          display_value = text(leaders, "displayValue"),
          stringsAsFactors = FALSE
        )
      }))

      if (nrow(rows) > 0L) {
        athletes <- .espn_fetch_refs(rows$athlete_ref, "athlete")
        teams    <- .espn_fetch_refs(rows$team_ref, "team")
        rows <- data.frame(
          rows[c("season", "season_type", "category", "abbreviation")],
          athlete_id   = .espn_ref_id(rows$athlete_ref, "athletes"),
          athlete_name = .espn_ref_field(athletes, rows$athlete_ref, "displayName"),
          team_id      = .espn_ref_id(rows$team_ref, "teams"),
          team_abbrev  = .espn_ref_field(teams, rows$team_ref, "abbreviation"),
          rows[c("value", "rank", "display_value")],
          stringsAsFactors = FALSE
        )
      }
      result <- rows %>%
        dplyr::as_tibble() %>%
        make_hoopR_data(paste0("ESPN ", toupper(league), " Leaders from ESPN.com"), Sys.time())
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} leaders for season={season}",
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_venues
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball venues catalog
#'
#' Reads the links in `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/venues`
#' and then each venue, ten at a time.
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param ... Unused; reserved for forward compatibility.
#' @return A `hoopR_data` tibble, or `NULL` on error.
#' @noRd
.espn_basketball_venues <- function(league, ...) {
  .espn_bball_validate_league_cat(league)
  .args <- list(league = league)

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Venues from ESPN.com"))

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league, "/venues"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_venues", {
      links <- .espn_core_links(url)
      found <- .espn_fetch_refs(links, "venue")
      field <- function(...) .espn_ref_field(found, links, list(...))
      full_name <- field("fullName")

      result <- data.frame(
        venue_id      = .espn_ref_id(links, "venues"),
        # ESPN sends a short name for some venues only
        name          = dplyr::coalesce(field("shortName"), full_name),
        full_name     = full_name,
        address_city  = field("address", "city"),
        address_state = field("address", "state"),
        capacity      = as.integer(field("capacity")),
        indoor        = as.logical(field("indoor")),
        grass         = as.logical(field("grass")),
        images_url    = field("images", 1L, "href"),
        stringsAsFactors = FALSE
      ) %>%
        dplyr::as_tibble() %>%
        make_hoopR_data(paste0("ESPN ", toupper(league), " Venues from ESPN.com"), Sys.time())
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} venues",
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_coaches
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball coaches catalog
#'
#' Reads the links in `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/seasons/{year}/coaches`
#' and then each coach, ten at a time.
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param season numeric. Season year.
#' @param ... Unused; reserved for forward compatibility.
#' @return A `hoopR_data` tibble, or `NULL` on error.
#' @noRd
.espn_basketball_coaches <- function(league, season, ...) {
  .espn_bball_validate_league_cat(league)
  .args <- list(league = league, season = season)

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Coaches from ESPN.com"))

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league, "/seasons/", season, "/coaches"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_coaches", {
      links <- .espn_core_links(url)
      found <- .espn_fetch_refs(links, "coach")
      field <- function(...) .espn_ref_field(found, links, list(...))
      first_name <- field("firstName")
      last_name  <- field("lastName")

      result <- data.frame(
        coach_id   = .espn_ref_id(links, "coaches"),
        first_name = first_name,
        last_name  = last_name,
        full_name  = dplyr::if_else(
          is.na(first_name) | is.na(last_name),
          dplyr::coalesce(first_name, last_name),
          paste(first_name, last_name)
        ),
        experience = as.integer(field("experience")),
        team_id    = .espn_ref_id(field("team", "$ref"), "teams"),
        stringsAsFactors = FALSE
      ) %>%
        dplyr::as_tibble() %>%
        make_hoopR_data(paste0("ESPN ", toupper(league), " Coaches from ESPN.com"), Sys.time())
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} coaches for season={season}",
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athletes_index
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athletes index
#'
#' Reads the links in `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/seasons/{year}/athletes`
#' and then each athlete, ten at a time. A full college season is thousands of
#' athletes and takes about a minute; `limit` reads fewer.
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param season numeric. Season year.
#' @param active logical. Return only active athletes when `TRUE`.
#' @param limit integer. Maximum number of rows to return.
#' @param ... Unused; reserved for forward compatibility.
#' @return A `hoopR_data` tibble, or `NULL` on error.
#' @noRd
.espn_basketball_athletes_index <- function(league, season, active = TRUE,
                                             limit = 25000L, ...) {
  .espn_bball_validate_league_cat(league)
  .args <- list(
    league = league, season = season, active = active, limit = limit
  )

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Athletes Index from ESPN.com"))

  # ESPN's season list has no `active` filter (it answers 400), so `active` is
  # accepted but not used; each athlete's `status` says it.
  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league, "/seasons/", season, "/athletes"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_athletes_index", {
      links <- .espn_core_links(url, limit = limit)
      cli::cli_inform("Fetching {length(links)} athlete{?s} for {league} (season={season})...")
      found <- .espn_fetch_refs(links, "athlete")
      field <- function(...) .espn_ref_field(found, links, list(...))

      result <- data.frame(
        athlete_id = .espn_ref_id(links, "athletes"),
        full_name  = field("fullName"),
        jersey     = field("jersey"),
        position   = field("position", "abbreviation"),
        team_id    = .espn_ref_id(field("team", "$ref"), "teams"),
        headshot   = field("headshot", "href"),
        status     = field("status", "type"),
        link       = .espn_player_page(found, links),
        ref_url    = links,
        stringsAsFactors = FALSE
      ) %>%
        dplyr::as_tibble() %>%
        make_hoopR_data(paste0("ESPN ", toupper(league), " Athletes Index from ESPN.com"), Sys.time())
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} athletes for season={season}",
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_seasons
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball seasons catalog
#'
#' Reads the links in `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/seasons`
#' and then each season, ten at a time.
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param ... Unused; reserved for forward compatibility.
#' @return A `hoopR_data` tibble, or `NULL` on error.
#' @noRd
.espn_basketball_seasons <- function(league, ...) {
  .espn_bball_validate_league_cat(league)
  .args <- list(league = league)

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Seasons from ESPN.com"))

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league, "/seasons"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_seasons", {
      links <- .espn_core_links(url)
      found <- .espn_fetch_refs(links, "season")
      field <- function(...) .espn_ref_field(found, links, list(...))

      result <- data.frame(
        season            = as.integer(.espn_ref_id(links, "seasons")),
        start_date        = field("startDate"),
        end_date          = field("endDate"),
        display_name      = field("displayName"),
        season_type_count = as.integer(field("types", "count")),
        stringsAsFactors  = FALSE
      ) %>%
        dplyr::as_tibble() %>%
        make_hoopR_data(paste0("ESPN ", toupper(league), " Seasons from ESPN.com"), Sys.time())
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} seasons",
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_season_info
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball single-season info
#'
#' Fetches `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/seasons/{year}`
#' and returns a named list with components `Info`, `Types`, `Athletes`,
#' `Coaches`, `Teams`, and `Awards`. Components that contain only `$ref`
#' URLs are returned as character vectors -- they are NOT auto-resolved.
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param season numeric. Season year.
#' @param ... Unused; reserved for forward compatibility.
#' @return Named list of tibbles/data frames, or an empty list on error.
#' @noRd
.espn_basketball_season_info <- function(league, season, ...) {
  .espn_bball_validate_league_cat(league)
  .args <- list(league = league, season = season)

  result <- list()

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league,
    "/seasons/",
    season
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_season_info", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      # ---------- Info ----------
      info_keep <- c("year", "startDate", "endDate", "displayName", "type")
      info_vals <- raw[intersect(info_keep, names(raw))]
      # type may be nested
      if (!is.null(raw[["type"]])) {
        t <- raw[["type"]]
        if (is.list(t) && !is.data.frame(t)) {
          info_vals[["type_id"]]   <- as.character(t[["id"]] %||% NA_character_)
          info_vals[["type_name"]] <- as.character(t[["name"]] %||% NA_character_)
          info_vals[["type"]]      <- NULL
        }
      }
      result[["Info"]] <- data.frame(info_vals, stringsAsFactors = FALSE) %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_hoopR_data(
          paste0("ESPN ", toupper(league), " Season Info from ESPN.com"),
          Sys.time()
        )

      # Helper to build a ref-summary tibble for a list component
      .parse_ref_block <- function(block, label) {
        if (is.null(block)) {
          return(
            data.frame(stringsAsFactors = FALSE) %>%
              dplyr::as_tibble() %>%
              make_hoopR_data(
                paste0("ESPN ", toupper(league), " Season ", label, " from ESPN.com"),
                Sys.time()
              )
          )
        }
        cnt <- as.integer(block[["count"]] %||% NA_integer_)
        ref <- as.character(block[["$ref"]] %||% NA_character_)
        data.frame(
          count = cnt,
          ref   = ref,
          stringsAsFactors = FALSE
        ) %>%
          dplyr::as_tibble() %>%
          make_hoopR_data(
            paste0("ESPN ", toupper(league), " Season ", label, " from ESPN.com"),
            Sys.time()
          )
      }

      # ---------- Types ----------
      result[["Types"]] <- .parse_ref_block(raw[["types"]], "Types")

      # ---------- Athletes ----------
      result[["Athletes"]] <- .parse_ref_block(raw[["athletes"]], "Athletes")

      # ---------- Coaches ----------
      result[["Coaches"]] <- .parse_ref_block(raw[["coaches"]], "Coaches")

      # ---------- Teams ----------
      result[["Teams"]] <- .parse_ref_block(raw[["teams"]], "Teams")

      # ---------- Awards ----------
      result[["Awards"]] <- .parse_ref_block(raw[["awards"]], "Awards")
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} season info for season={season}",
      args = .args
    ),
    finally = {}
  )
  return(result)
}


# ESPN's core API lists many things as links only ({"$ref": ".../venues/14?lang=en"}).
# The number after `part` in each link, as text; NA where there is none.
.espn_ref_id <- function(ref, part) {
  if (is.null(ref)) return(NA_character_)
  stringr::str_match(ref, paste0("/", part, "/(\\d+)"))[, 2]
}

# jsonlite reads a one-element array of objects as a list holding a data frame.
.espn_first_frame <- function(x) {
  if (is.list(x) && !is.data.frame(x) && length(x) == 1L) x[[1]] else x
}

# Address of each player's page on ESPN.com, in the order of `refs`. A player's
# `links` hold several pages (statistics, news, ...); the main one is the "player
# card", or the "overview" for a player without a card. Both have one address.
.espn_player_page <- function(found, refs) {
  vapply(found[match(refs, names(found))], function(answer) {
    page <- purrr::detect(answer[["links"]], function(link) {
      rel <- unlist(link[["rel"]])
      "desktop" %in% rel && any(c("playercard", "overview") %in% rel)
    })
    as.character(page[["href"]] %||% NA_character_)
  }, character(1), USE.NAMES = FALSE)
}
