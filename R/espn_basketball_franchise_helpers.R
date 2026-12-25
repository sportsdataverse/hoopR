# espn_basketball_franchise_helpers.R
# Internal helpers shared by MBB and NBA franchise wrappers.
# Each helper accepts `league = "nba"` or `league = "mens-college-basketball"`.
# None of these are exported.

# ---------------------------------------------------------------------------
# .espn_basketball_franchise
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball franchise detail
#'
#' Fetches the core-v2 franchise resource
#' `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/franchises/{franchise_id}`
#' and returns a single-row tibble. The franchise resource is stable across
#' relocations and rebrands - for example, the Charlotte Hornets and New
#' Orleans Pelicans share a different franchise lineage than current /
#' historical teams suggest.
#'
#' @param league character. `"nba"` or `"mens-college-basketball"`.
#' @param franchise_id character or numeric. ESPN franchise identifier.
#' @param ... Unused; absorbed for forward compatibility.
#' @return A single-row `hoopR_data` tibble, or `NULL` on error.
#' @noRd
.espn_basketball_franchise <- function(league, franchise_id, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, franchise_id = franchise_id)

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Franchise from ESPN.com"))

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league, "/franchises/", franchise_id,
    "?lang=en&region=us"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_franchise", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>%
        .resp_text() %>%
        jsonlite::fromJSON(simplifyVector = FALSE)

      scalar_keys <- c(
        "id", "uid", "slug", "location", "name", "nickname",
        "abbreviation", "displayName", "shortDisplayName",
        "color", "isActive"
      )
      row <- list()
      for (k in scalar_keys) {
        v <- raw[[k]]
        row[[k]] <- if (is.null(v)) NA else v
      }
      row[["league"]] <- league

      logos <- raw[["logos"]]
      logo_hrefs <- if (is.list(logos)) {
        vapply(logos, function(x) x[["href"]] %||% NA_character_,
               character(1))
      } else character(0)
      row[["logo"]]      <- if (length(logo_hrefs) >= 1L) logo_hrefs[1L] else NA_character_
      row[["logo_dark"]] <- if (length(logo_hrefs) >= 2L) logo_hrefs[2L] else NA_character_

      for (k in c("venue", "team")) {
        v <- raw[[k]]
        url_v <- if (is.list(v)) v[["$ref"]] %||% NA_character_ else NA_character_
        row[[paste0(k, "_ref")]] <- url_v
      }

      result <- data.frame(row, stringsAsFactors = FALSE) %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_hoopR_data(
          paste0("ESPN ", toupper(league),
                 " Franchise from ESPN.com"),
          Sys.time()
        )
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} franchise={franchise_id}",
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_franchises
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball franchises index
#'
#' Fetches the paginated franchise index
#' `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/franchises`
#' and returns a tibble of franchise IDs and the `$ref` URL for each - feed
#' the IDs to `.espn_basketball_franchise()` to get full details.
#'
#' @param league character.
#' @param ... Unused.
#' @return A `hoopR_data` tibble with one row per franchise, or `NULL` on error.
#' @noRd
.espn_basketball_franchises <- function(league, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league)

  result <- .empty_hoopR_data(paste0("ESPN ", toupper(league), " Franchises Index"))

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league, "/franchises?limit=1000&lang=en&region=us"
  )

  tryCatch(
    expr = .hoopR_with_warnings(".espn_basketball_franchises", {
      get_page <- function(u) {
        res <- .retry_request(u)
        check_status(res)
        res %>%
          .resp_text() %>%
          jsonlite::fromJSON(simplifyVector = FALSE)
      }
      raw <- get_page(url)
      items <- raw[["items"]] %||% list()
      # The college lists hold more franchises than one page.
      pages <- as.integer(raw[["pageCount"]] %||% 1L)
      if (pages > 1L) {
        for (page in seq.int(2L, pages)) {
          items <- c(items, get_page(paste0(url, "&page=", page))[["items"]])
        }
        if (length(items) < as.integer(raw[["count"]] %||% 0L)) {
          stop("Incomplete ESPN franchises index")
        }
      }
      refs <- if (length(items) == 0L) character(0) else
        vapply(items, function(x) x[["$ref"]] %||% NA_character_,
               character(1))
      ids <- if (length(refs) == 0L) character(0) else
        sub(".*/franchises/([0-9]+).*", "\\1", refs)
      result <- data.frame(
        franchise_id = ids,
        ref          = refs,
        league       = rep(league, length(refs)),
        stringsAsFactors = FALSE
      ) %>%
        dplyr::as_tibble() %>%
        make_hoopR_data(
          paste0("ESPN ", toupper(league), " Franchises Index"),
          Sys.time()
        )
    }),
    error   = function(e) .report_api_error(
      e,
      hint = "Failed to retrieve ESPN {league} franchises index",
      args = .args
    ),
    finally = {}
  )
  return(result)
}
