#' @title
#' **KenPom Login and Password credentials**
#' @description Save your KenPom login e-mail and password as the system environment variables `KP_USER` and `KP_PW`
#' @details
#' **Using your KenPom subscription with the package:** \cr
#'
#' Run [**`usethis::edit_r_environ()`**](https://usethis.r-lib.org/reference/edit.html) and THEN paste the following in the new script that pops up (with**out** quotations)\cr
#' ```r
#' KP_USER = YOUR-EMAIL@DOMAIN.COM
#' KP_PW = XXX-YOUR-PASSWORD-XXX
#' ```
#' You can save the login information for consistent usage by adding \cr
#' ```
#' KP_USER = YOUR-EMAIL@DOMAIN.COM
#' KP_PW = XXX-YOUR-PASSWORD-XXX
#' ``` \cr
#' to your .REnviron file (easily accessed via [**`usethis::edit_r_environ()`**](https://usethis.r-lib.org/reference/edit.html)).\cr
#' \cr
#'
#' For less consistent usage:\cr
#' At the beginning of every session or within an R environment, save your login e-mail and password as the environment variables `KP_USER` and `KP_PW` (with quotations) using a command like the following.\cr
#' ```{r}
#' Sys.setenv(KP_USER = "YOUR-EMAIL@DOMAIN.COM")
#' Sys.setenv(KP_PW = "XXX-YOUR-PASSWORD-XXX")
#' ```
#' @name kp_user_pw
NULL
#' @rdname kp_user_pw
#' @title **User Login Function**
#' @description Requires a subscription to KenPom.com.
#'   Uses httr2 for HTTP requests and cookie management.
#'
#' @param user_email User subscription e-mail
#' @param user_pw  User subscription password
#' @return `login()`: the path to the httr2 cookie jar holding the KenPom session.
#'   `kp_user_email()` / `kp_password()`: the `KP_USER` / `KP_PW` environment variable, or
#'   `NA_character_` when it is unset. `has_kp_user_and_pw()`: `TRUE` when both are set.
#' @keywords Login
#' @importFrom httr2 request req_headers req_cookie_preserve req_body_form req_perform resp_body_html resp_status
#' @export
login <- function(user_email = Sys.getenv("KP_USER"), user_pw = Sys.getenv("KP_PW")) {
  jar <- tempfile(fileext = ".txt")

  # GET the login page to establish session cookies
  resp <- .kp_request("https://kenpom.com/index.php", jar) |>
    httr2::req_perform()

  # Parse the login form to find the action URL
  page_html <- httr2::resp_body_html(resp)
  form_node <- xml2::xml_find_first(page_html, "//form[.//input[@name='email']]")
  action <- xml2::xml_attr(form_node, "action")
  if (is.na(action) || !nzchar(action)) action <- "handlers/login_handler.php"
  if (!grepl("^https?://", action)) {
    action <- paste0("https://kenpom.com/", sub("^/", "", action))
  }

  # POST login credentials
  .kp_request(action, jar) |>
    httr2::req_body_form(email = user_email, password = user_pw, submit = "Login") |>
    httr2::req_perform()

  return(jar)
}

#' Fetch a KenPom page as parsed HTML using an authenticated cookie jar
#' @param jar Path to the httr2 cookie jar file (returned by `login()`)
#' @param url The KenPom URL to fetch
#' @return A parsed HTML document (xml_document)
#' @keywords internal
.kp_get_page <- function(jar, url) {
  resp <- .kp_request(url, jar) |>
    httr2::req_perform()
  httr2::resp_body_html(resp)
}

#' Build an httr2 request with KenPom headers and cookie jar
#' @param url The URL to request
#' @param jar Path to the httr2 cookie jar file
#' @return An httr2 request object
#' @keywords internal
.kp_request <- function(url, jar) {
  httr2::request(url) |>
    httr2::req_headers(!!!.kp_headers_list()) |>
    httr2::req_cookie_preserve(jar)
}

#' KenPom's URL slug for a team name (`team.php?team=<slug>`)
#'
#' The slug is the URL-encoded name with `+` for spaces (`"Texas A&M"` ->
#' `"Texas+A%26M"`), the same value as `teams_links$team.link.ref` for every
#' row, so it works for seasons `teams_links` does not list yet.
#' @param team Team name as KenPom prints it (`teams_links$Team`).
#' @return The slug, a character scalar.
#' @noRd
.kp_team_slug <- function(team) {
  gsub("%20", "+", utils::URLencode(team, reserved = TRUE), fixed = TRUE)
}
#' @rdname kp_user_pw
#' @export
kp_user_email <- function() {
  kp_user <- Sys.getenv("KP_USER")

  if (kp_user == "") {
    return(NA_character_)
  } else {
    return(kp_user)
  }
}
#' @rdname kp_user_pw
#' @export
kp_password <- function() {
  kp_pw <- Sys.getenv("KP_PW")

  if (kp_pw == "") {
    return(NA_character_)
  } else {
    return(kp_pw)
  }
}

#' @rdname kp_user_pw
#' @export
has_kp_user_and_pw <- function() !is.na(kp_user_email()) && !is.na(kp_password())


#' **Progressively**
#'
#' This function helps add progress-reporting to any function - given function `f()` and progressor `p()`, it will return a new function that calls `f()` and then (on-exiting) will call `p()` after every iteration.
#'
#' This is inspired by purrr's `safely`, `quietly`, and `possibly` function decorators.
#'
#' @param f a function to add progressr functionality to.
#' @param p a progressor function as created by `progressr::progressor()`
#'
#' @return a function that does the same as `f` but it calls `p()` after iteration.
#'
#' @export
progressively <- function(f, p = NULL) {
  if (!is.null(p) && !inherits(p, "progressor")) stop("`p` must be a progressor function!")
  if (is.null(p)) p <- function(...) NULL
  force(f)

  function(...) {
    on.exit(p("loading..."))
    f(...)
  }
}


.datatable.aware <- TRUE

#' @title
#' **Load .csv / .csv.gz file from a remote connection**
#' @description
#' This is a thin wrapper on data.table::fread
#' @param ... passed to data.table::fread
#' @inheritDotParams data.table::fread
#' @importFrom data.table fread
#' @return a dataframe as created by [`data.table::fread()`]
#' @export
csv_from_url <- function(...) {
  data.table::fread(...)
}



# Read a sportsdataverse release / data-repo csv through `.read_release_asset()`
# (raised timeout, retries). Live third-party csv endpoints keep calling
# `csv_from_url()` directly. These are single files (games index, manifests),
# so when every try fails the last error is raised, as before, after the
# warning that names the url.
#
# The file is downloaded with libcurl first and fread() reads the local copy:
# fread(url) under `download.file.method = "curl"` shells out to curl, which
# ignores R's `timeout` and saves an HTTP 503 error page as if it were the csv.
# With `strict = TRUE` a fread() warning (it stops early on a malformed row and
# returns the rows before it) is an error, so a partial table never passes.
.release_csv_from_url <- function(url, ..., strict = FALSE) {
  read <- function(u) {
    tmp <- tempfile(fileext = if (grepl("\\.gz$", u)) ".csv.gz" else ".csv")
    on.exit(unlink(tmp), add = TRUE)
    .download_url(u, tmp, method = "libcurl")
    if (!strict) return(csv_from_url(file = tmp, ...))
    # Collect the warnings and raise after fread() returns: stopping inside
    # its handler skips fread()'s cleanup, and the next fread() call warns.
    warned <- character()
    out <- withCallingHandlers(
      csv_from_url(file = tmp, ...),
      warning = function(w) {
        warned <<- c(warned, conditionMessage(w))
        invokeRestart("muffleWarning")
      }
    )
    if (length(warned)) {
      # classed, so .read_release_asset() does not retry it: the file is the same on every try
      stop(errorCondition(
        paste0("fread() warned, so the table may be partial: ", paste(warned, collapse = "; ")),
        class = "release_csv_partial", call = NULL
      ))
    }
    out
  }
  load <- .read_release_asset(url, read)
  if (inherits(load, "try-error")) stop(attr(load, "condition"))
  load
}

#' @title
#' **Load .rds file from a remote connection**
#' @param url a character url
#' @return a dataframe as created by [`readRDS()`]
#' @importFrom data.table data.table setDT
#' @import rvest
rds_from_url <- function(url) {
  load <- .read_release_asset(url, .read_rds_url)
  if (inherits(load, "try-error")) return(data.table::data.table())

  data.table::setDT(load)
  return(load)
}

#' @title
#' **Load .parquet file from a remote connection**
#' @description
#' Sibling of [`rds_from_url()`] for release assets published as parquet
#' (e.g. the `mbb_ratings` / `mbb_player_value` model-dataset tags).
#' 404-safe: an unpublished asset returns an empty `data.table` + a warning,
#' matching `rds_from_url()`'s contract, instead of raising.
#' @param url a character url
#' @return a dataframe as created by [`arrow::read_parquet()`]
#' @importFrom data.table data.table setDT
parquet_from_url <- function(url) {
  if (!is_installed("arrow")) {
    cli::cli_warn(c(
      "Reading {.url {url}} needs the {.pkg arrow} package; returning an empty table.",
      "i" = "Install it with {.code install.packages(\"arrow\")}."
    ))
    return(data.table::data.table())
  }
  tmp <- tempfile(fileext = ".parquet")
  on.exit(unlink(tmp), add = TRUE)
  # The parquet read is inside the retry: a truncated download fails to parse.
  load <- .read_release_asset(url, function(u) {
    .download_url(u, tmp)
    arrow::read_parquet(tmp)
  })
  if (inherits(load, "try-error")) return(data.table::data.table())

  data.table::setDT(load)
  return(load)
}

# Read one release asset with `read(url)`, retrying a failed read.
#
# A slow asset used to hit R's default 60 s `timeout`, and the loader dropped
# that season from a multi-season load with a vague warning. The timeout is
# raised to at least 150 s for the read (a larger user setting is kept), and a
# failed read is tried again after 1 s and 2 s. A 404 and a partial strict csv
# read (class `release_csv_partial`) are not retried. Warnings
# from a read that then succeeds are passed on. When every try fails, it warns
# that the file is missing from the result and returns the `try-error`.
.read_release_asset <- function(url, read, tries = 3L) {
  old <- options(timeout = max(150, getOption("timeout", 60)))
  on.exit(options(old), add = TRUE)
  for (i in seq_len(tries)) {
    warns <- list()
    out <- withCallingHandlers(
      try(read(url), silent = TRUE),
      warning = function(w) {
        warns[[length(warns) + 1L]] <<- w
        invokeRestart("muffleWarning")
      }
    )
    if (!inherits(out, "try-error")) {
      for (w in warns) warning(w)
      return(out)
    }
    why <- unique(c(conditionMessage(attr(out, "condition")),
                    vapply(warns, conditionMessage, character(1))))
    if (i == tries || inherits(attr(out, "condition"), "release_csv_partial") ||
        any(grepl("HTTP status was '404", why, fixed = TRUE))) break
    Sys.sleep(i)
  }
  why <- paste(why, collapse = "; ")
  cli::cli_warn(c(
    "Failed to read {.url {url}} after {i} attempt{?s}.",
    "!" = "The result is incomplete: it is missing this file.",
    "x" = "{why}"
  ))
  out
}

.read_rds_url <- function(url) {
  con <- url(url)
  on.exit(close(con))
  readRDS(con)
}

# `...` goes to download.file(), e.g. `method = "libcurl"`.
.download_url <- function(url, dest, ...) {
  status <- utils::download.file(url, dest, mode = "wb", quiet = TRUE, ...)
  if (status != 0L || !file.exists(dest) || file.size(dest) == 0) {
    stop("Download failed (status ", status, ") or the file is empty.", call. = FALSE)
  }
  invisible(dest)
}

# Read one play-by-play release asset (`url` without its extension) keeping
# the 64-bit play `id` exact. The .rds assets store `id` as a double, which
# cannot hold ESPN's 18-digit MBB play ids (above 2^53): ~41% of the 2025 MBB
# ids collide there. The sibling .parquet asset stores int64, so it is read
# when arrow is installed. `id` comes back as character either way, followed
# by `play_id`, a copy of it.
pbp_from_url <- function(url, type) {
  if (is_installed("arrow")) {
    out <- parquet_from_url(paste0(url, ".parquet"))
    if (ncol(out) > 0) attr(out, "hoopR_type") <- type
  } else {
    out <- rds_from_url(paste0(url, ".rds"))
    if (is.double(out[["id"]]) && any(abs(out[["id"]]) >= 2^53, na.rm = TRUE)) {
      cli::cli_warn(c(
        "Play {.field id}s in {.url {url}.rds} exceed 2^53 and are rounded in the .rds asset, so some collide.",
        "i" = "Install {.pkg arrow} to read the exact ids from the .parquet asset."
      ))
    }
  }
  if ("id" %in% names(out)) {
    data.table::set(out, j = "id", value = .play_id_chr(out[["id"]]))
    # The release has no `play_id`; it is `id` under the name espn_*_pbp() use.
    data.table::set(out, j = "play_id", value = out[["id"]])
    data.table::setcolorder(out, "play_id", after = "id")
  }
  out
}

# A pbp table written before `play_id` existed gets the column, so appending a
# season to it does not fail on the unknown column. Its rows are filled from
# `id` when `id` is text. A table from hoopR 3.1.0 or earlier stores `id` as a
# double, rounded past 2^53; copying that would give "4.017e+17"-style ids that
# join nothing, so those rows keep a NULL `play_id` and the user is told to rebuild.
.db_add_play_id <- function(con, tbl) {
  if (!DBI::dbExistsTable(con, tbl) || "play_id" %in% DBI::dbListFields(con, tbl)) return(invisible())
  q <- DBI::dbQuoteIdentifier(con, tbl)
  # One transaction: an interrupted backfill must not leave the column behind,
  # or the next call would skip the table with its rows still NULL.
  text_id <- DBI::dbWithTransaction(con, {
    DBI::dbExecute(con, paste("ALTER TABLE", q, "ADD COLUMN play_id TEXT"))
    text_id <- is.character(DBI::dbGetQuery(con, paste("SELECT id FROM", q, "LIMIT 1"))[["id"]])
    if (text_id) DBI::dbExecute(con, paste("UPDATE", q, "SET play_id = id"))
    text_id
  })
  if (!text_id) {
    cli::cli_warn(c(
      "Table {.val {tbl}} stores the play {.field id} as a number, so its existing rows get no {.field play_id}.",
      "i" = "Rebuild it with {.code force_rebuild = TRUE} for exact ids."
    ))
  }
  invisible()
}

# Play ids as character, without scientific notation or float artifacts.
.play_id_chr <- function(x) {
  if (is.character(x)) return(x)
  if (inherits(x, "integer64")) return(as.character(x))
  out <- sprintf("%.0f", as.numeric(x))
  out[is.na(x)] <- NA_character_
  out
}

# ESPN ids are integer in every release dataset, but a few assets publish
# some as character (game_rosters game_id, rosters athlete_id, the crosswalk
# espn_game_id / espn_athlete_id, the ncaa_mbb_* espn_* bridge columns; the
# NBA Stats metric_curves / rolling_windows entity_id and team_id). Cast them
# back so joins across datasets line up. A value that is not a whole number
# ("1.5", "abc") becomes NA, with one warning per column, instead of being
# truncated.
.ids_as_integer <- function(df, cols) {
  for (k in intersect(cols, names(df))) {
    x <- df[[k]]
    if (is.integer(x)) next
    out <- suppressWarnings(as.integer(x))
    # as.integer() truncates "1.5" / 2.5 without a warning; treat those as lost too.
    out[!is.na(out) & suppressWarnings(as.numeric(x)) != out] <- NA_integer_
    lost <- is.na(out) & !is.na(x) & !(as.character(x) %in% "")
    if (any(lost)) {
      cli::cli_warn(c(
        "Column {.field {k}}: {sum(lost)} value{?s} could not be read as an integer id and became {.val NA}.",
        "i" = "First: {.val {utils::head(unique(as.character(x[lost])), 3)}}."
      ))
    }
    data.table::set(df, j = k, value = out)
  }
  df
}

# A release file stores a column no row fills as all-NA logical, or as arrow's
# vctrs_unspecified, so the column's class changes from season to season (the
# draft combine's retired measures: integer in 2019, logical from 2023). Give
# each all-NA column the type `return_columns` documents for loader `fn`; a
# column with values, or one documented as some other type, is left alone.
# Only the function-level rows count, not a list component's.
.na_cols_as_documented <- function(df, fn) {
  doc <- hoopR::return_columns
  doc <- doc[doc$fn == fn & is.na(doc$component), c("col_name", "type")]
  empty <- list(character = NA_character_, integer = NA_integer_, numeric = NA_real_,
                double = NA_real_, logical = NA, Date = as.Date(NA),
                POSIXct = as.POSIXct(NA, tz = "UTC"))
  for (k in intersect(names(df), doc$col_name)) {
    type <- doc$type[match(k, doc$col_name)]
    x <- df[[k]]
    if (!type %in% names(empty) || !all(is.na(x)) || identical(class(x), class(empty[[type]]))) next
    data.table::set(df, j = k, value = rep(empty[[type]], length(x)))
  }
  df
}

# The documented columns of `fn` (hoopR::return_columns) with zero rows, typed,
# for a load that read no file; sportsdataverse-py returns the same shape. A
# function with no documented columns gets the empty frame unchanged.
.empty_as_documented <- function(fn) {
  doc <- hoopR::return_columns
  doc <- doc[doc$fn == fn & is.na(doc$component), c("col_name", "type")]
  if (!nrow(doc)) return(data.table::data.table())
  empty <- list(character = character(), integer = integer(), numeric = numeric(),
                double = numeric(), logical = logical(), Date = as.Date(character()),
                POSIXct = as.POSIXct(character(), tz = "UTC"))
  cols <- lapply(doc$type, function(t) if (t %in% names(empty)) empty[[t]] else logical())
  names(cols) <- doc$col_name
  data.table::as.data.table(cols)
}

# Read a release `.rds` asset, or its `.parquet` sibling when the season was
# published as parquet only (MBB officials and game rosters 2003-2024; needs
# arrow, whose absence parquet_from_url() reports).
rds_or_parquet_from_url <- function(url) {
  out <- suppressWarnings(rds_from_url(url))
  if (ncol(out) == 0) out <- parquet_from_url(sub("\\.rds$", ".parquet", url))
  out
}

# TRUE unless the release asset answers 404 (a network failure counts as TRUE,
# so the loader goes on and reports the failed read as before).
.release_asset_exists <- function(url) {
  status <- tryCatch(
    httr2::request(url) |>
      httr2::req_method("HEAD") |>
      httr2::req_timeout(15) |>
      httr2::req_error(is_error = function(resp) FALSE) |>
      httr2::req_perform() |>
      httr2::resp_status(),
    error = function(e) NA_integer_
  )
  !identical(as.integer(status), 404L)
}

# Validate `seasons` for a release loader against the seasons its release tag
# publishes (`first`..`last` minus `gaps`, read off the release assets);
# `seasons = TRUE` expands to every published season.
#
# The newest season's file appears only once the release producer has run for
# it (standings, crosswalks and the NCAA RAPM tags lag the season rollover).
# When the loader was called with its default season (`default =
# missing(seasons)`) and `url_for(last)` answers 404 (and, with `parquet =
# TRUE`, so does its `.parquet` sibling), the loader falls back to the newest
# published season with a message, as wehoop and fastRhockey do. An explicit
# request for that season is kept as asked, so the read warns and returns an
# empty frame.
.loader_seasons <- function(seasons, first, last, gaps = NULL, fn, url_for = NULL,
                            default = FALSE, parquet = FALSE) {
  force(default)
  last <- as.integer(last)
  avail <- setdiff(first:last, gaps)
  # `url_for(s)` may name several files (a multi-file loader's requested
  # assets): the season counts as published when any one of them is, probed
  # in order and stopping at the first hit.
  published <- function(s) {
    u <- url_for(s)
    if (parquet) u <- c(u, sub("\\.rds$", ".parquet", u))
    for (x in u) if (.release_asset_exists(x)) return(TRUE)
    FALSE
  }
  newest_missing <- local({
    ans <- NULL
    function() {
      if (is.null(ans)) ans <<- !is.null(url_for) && last %in% avail && !published(last)
      ans
    }
  })
  if (isTRUE(seasons)) {
    if (newest_missing()) avail <- setdiff(avail, last)
    return(avail)
  }
  if (!is.numeric(seasons) || length(seasons) == 0 || anyNA(seasons) || !all(seasons %in% avail)) {
    shown <- if (newest_missing()) setdiff(avail, last) else avail
    brk <- c(0, which(diff(shown) != 1), length(shown))
    ranges <- vapply(seq_len(length(brk) - 1), function(i) {
      a <- shown[brk[i] + 1]
      b <- shown[brk[i + 1]]
      if (a == b) as.character(a) else paste0(a, "-", b)
    }, character(1))
    cli::cli_abort(c(
      "{.fn {fn}}: {.arg seasons} must be seasons published to the release.",
      "i" = "Published seasons: {paste(ranges, collapse = ', ')}.",
      "x" = "You requested: {paste(seasons, collapse = ', ')}."
    ))
  }
  if (isTRUE(default) && length(seasons) == 1 && seasons == last && newest_missing()) {
    # Walk back to the newest season that is published: when two tags lag, the
    # season before the default can be missing too. One HEAD per season tried.
    prev <- NULL
    for (s in rev(avail[avail < last])) {
      if (published(s)) {
        prev <- s
        break
      }
    }
    if (!is.null(prev)) {
      cli::cli_inform(c("i" = "{.fn {fn}}: season {last} is not published yet; loading {prev} instead."))
      seasons <- prev
    }
  }
  seasons
}

# The function `message_completed` to create the green "...completed" message
# only exists to hide the option `in_builder` in dots
message_completed <- function(x, in_builder = FALSE) {
  if (isFALSE(in_builder)) {
    str <- paste0(my_time(), " | ", x)
    cli::cli_alert_success("{{.field {str}}}")
  } else if (in_builder) {
    cli::cli_alert_success("{my_time()} | {x}")
  }
}

user_message <- function(x, type) {
  if (type == "done") {
    cli::cli_alert_success("{my_time()} | {x}")
  } else if (type == "todo") {
    cli::cli_ul("{my_time()} | {x}")
  } else if (type == "info") {
    cli::cli_alert_info("{my_time()} | {x}")
  } else if (type == "oops") {
    cli::cli_alert_danger("{my_time()} | {x}")
  }
}

# check if a package is installed
is_installed <- function(pkg) requireNamespace(pkg, quietly = TRUE)

# Parse an ESPN UTC timestamp whose trailing "Z" is already stripped
# ("2024-10-22T23:30") to a POSIXct shown in America/New_York.
.espn_utc_to_et <- function(x) {
  t <- as.POSIXct(x, format = "%Y-%m-%dT%H:%M", tz = "UTC")
  attr(t, "tzone") <- "America/New_York"
  t
}

# Parse an "MM/DD/YYYY" string (stats.nba.com / stats.wnba.com) to a Date.
.parse_mdy <- function(x) as.Date(x, format = "%m/%d/%Y")

# custom mode function from https://stackoverflow.com/questions/2547402/is-there-a-built-in-function-for-finding-the-mode/8189441
custom_mode <- function(x, na.rm = TRUE) {
  if (na.rm) {
    x <- x[!is.na(x)]
  }
  ux <- unique(x)
  return(ux[which.max(tabulate(match(x, ux)))])
}

my_time <- function() strftime(Sys.time(), format = "%H:%M:%S")

rule_header <- function(x) {
  rlang::inform(
    cli::rule(
      left = ifelse(is_installed("crayon"), crayon::bold(x), paste0("\033[1m", x, "\033[22m")),
      right = paste0("hoopR version ", utils::packageVersion("hoopR")),
      width = getOption("width")
    )
  )
}

rule_footer <- function(x) {
  rlang::inform(
    cli::rule(
      left = ifelse(is_installed("crayon"), crayon::bold(x), paste0("\033[1m", x, "\033[22m")),
      width = getOption("width")
    )
  )
}

#' @title
#' **Most Recent Men's College Basketball Season**
#' @return The season's end year (numeric): next year from October on, otherwise this year.
#' @export
most_recent_mbb_season <- function() {
  ifelse(
    as.double(substr(Sys.Date(), 6, 7)) >= 10,
    as.double(substr(Sys.Date(), 1, 4)) + 1,
    as.double(substr(Sys.Date(), 1, 4))
  )
}

#' @title
#' **Most Recent NBA Season**
#' @return The season's end year (numeric): next year from October on, otherwise this year.
#' @export
most_recent_nba_season <- function() {
  ifelse(
    as.double(substr(Sys.Date(), 6, 7)) >= 10,
    as.double(substr(Sys.Date(), 1, 4)) + 1,
    as.double(substr(Sys.Date(), 1, 4))
  )
}

#' @title
#' **Most Recent NBA Stats Season**
#' @description
#' Returns the most recent season's **START** year -- the `seasons` value
#' the `nba_stats_*` release loaders expect (see [load_nba_stats_coaches()]),
#' matching sportsdataverse-py's `load_nba_stats_*` Python loaders. It is defined as
#' `most_recent_nba_season() - 1`: [most_recent_nba_season()] returns the
#' current season's **END** year (hoopR's ESPN-family convention, used
#' directly -- with no offset -- by `load_nba_*()`), and the published
#' `nba_stats_*` assets are themselves keyed by that same END year, but the
#' `nba_stats_*` loaders take the season's START year and translate it
#' internally via `seasons + 1`. So this helper is not a plain alias of
#' [most_recent_nba_season()]; it is one less.
#' @return The season's start year (numeric), one less than [most_recent_nba_season()].
#' @export
most_recent_nba_stats_season <- function() {
  most_recent_nba_season() - 1
}

#' Minimal brace-template interpolator
#'
#' Replaces `{expr}` tokens in `template` by evaluating `expr` in `envir`.
#' Used in `.report_api_error()` so callers can
#' write hints like `"No data for {game_id}"` and have `{game_id}` resolve
#' against the function's frame at the call-site.
#'
#' Per-token failures (unbound name, parse error) leave the literal
#' `{expr}` in place rather than erroring, so partial interpolation still
#' produces a useful message.
#'
#' @param template character(1).
#' @param envir environment to evaluate expressions against.
#' @return character(1).
#' @keywords internal
.interp_braces <- function(template, envir = parent.frame()) {
  if (length(template) != 1L || !is.character(template) || is.na(template)) {
    return(as.character(template))
  }
  m <- gregexpr("\\{([^{}]+)\\}", template, perl = TRUE)[[1]]
  if (length(m) == 1L && m[1] == -1L) return(template)
  starts <- as.integer(m)
  lens <- attr(m, "match.length")
  out <- character(0)
  pos <- 1L
  for (i in seq_along(starts)) {
    s <- starts[i]; l <- lens[i]
    if (s > pos) out <- c(out, substr(template, pos, s - 1L))
    expr <- substr(template, s + 1L, s + l - 2L)
    val <- tryCatch(
      paste(as.character(eval(parse(text = expr), envir = envir)), collapse = ""),
      error = function(.e) substr(template, s, s + l - 1L)
    )
    out <- c(out, val)
    pos <- s + l
  }
  if (pos <= nchar(template)) out <- c(out, substr(template, pos, nchar(template)))
  paste(out, collapse = "")
}

#' Report an API-call error with full context
#'
#' Internal helper that standardizes the message every NBA / ESPN / NCAA
#' wrapper emits inside its `tryCatch(error = ...)` block. Always emits, in
#' order:
#'
#' 1. A timestamped friendly hint (brace-interpolated against the caller env),
#' 2. A dump of the function call's arguments,
#' 3. The actual error message (`conditionMessage(e)`).
#'
#' Functions opt in by capturing their formals once near the top --
#' `.args <- mget(setdiff(names(formals()), "..."))` -- and then calling
#' `.report_api_error(e, hint = "...", args = .args)` from the error handler.
#'
#' @param e error condition (the `e` from `function(e)` in `tryCatch`).
#' @param hint character. A friendly message with optional `{name}` tokens
#'   that resolve against the *caller's* environment (so `{game_id}` etc.
#'   pull from the wrapper's formals). If `NULL`, defaults to "Request
#'   failed".
#' @param args optional named list of caller arguments to dump (typically
#'   `mget(setdiff(names(formals()), "..."))` captured at function entry).
#' @return Invisibly `NULL`. Called for its side effects.
#' @keywords internal
.report_api_error <- function(e, hint = NULL, args = list()) {
  caller_env <- parent.frame()

  hint_text <- if (!is.null(hint)) {
    .interp_braces(hint, envir = caller_env)
  } else {
    "Request failed"
  }

  cli::cli_alert_danger("{Sys.time()}: {hint_text}")

  if (length(args) > 0) {
    args_str <- paste0(
      names(args), " = ",
      vapply(args, function(a) {
        s <- tryCatch(deparse(a, width.cutoff = 60)[1],
                      error = function(...) "<?>")
        if (nchar(s) > 60) paste0(substr(s, 1, 60), "...") else s
      }, character(1)),
      collapse = ", "
    )
    cli::cli_alert_danger("Args: {args_str}")
  }

  cli::cli_alert_danger("Error: {conditionMessage(e)}")
  invisible(NULL)
}

#' @title **year to season (XXXX -> XXXX-YY)**
#' @return The season label, a character vector such as `"2024-25"`.
#' @param year Four digit year (XXXX)
#' @importFrom dplyr mutate filter select left_join
#' @importFrom stringr str_detect
#' @importFrom tidyr everything
#' @export
year_to_season <- function(year) {
  first_year <- substr(year, 3, 4)
  next_year <- as.numeric(first_year) + 1
  next_year <- dplyr::case_when(
    next_year < 10 & first_year > 0 ~ paste0("0", next_year),
    first_year == 99 ~ "00",
    TRUE ~ as.character(next_year)
  )
  return(paste0(year, "-", next_year))
}

#' **Clean KenPom Data Frame Team Names to match NCAA Team Names for easier merging**
#' @keywords Util
#' @param df KenPom dataframe
#' @importFrom rlang := .data %||%
#' @importFrom data.table setDT
#'
clean_team_names_NCAA_merge <- function(df) {
  data.table::setDT(df)
  #### Clean Team Names so that they can be merged to NCAA data
  # Replacing Southern with Southen Univ forces recorrecting TX Southern & Miss Southern
  # Plain `$<-`: `.data$TeamName :=` inside `[.data.table` is not a data mask, so
  # every call errored with "Can't subset `.data` outside of a data mask context".
  df$TeamName <- gsub("\\.", "", df$Team)
  df$TeamName <- gsub("Cal St", "CS", df$TeamName)
  df$TeamName <- gsub("Albany", "SUNY Albany", df$TeamName)
  df$TeamName <- gsub("Abilene Christian", "Abilene Chr", df$TeamName)
  df$TeamName <- gsub("American", "American Univ", df$TeamName)
  df$TeamName <- gsub("Arkansas Little Rock", "Ark Little Rock", df$TeamName)
  df$TeamName <- gsub("Arkansas Pine Bluff", "Ark Pine Bluff", df$TeamName)
  df$TeamName <- gsub("Boston University", "Boston Univ", df$TeamName)
  df$TeamName <- gsub("Central Michigan", "C Michigan", df$TeamName)
  df$TeamName <- gsub("Central Connecticut", "Central Conn", df$TeamName)
  df$TeamName <- gsub("Coastal Carolina", "Coastal Car", df$TeamName)
  df$TeamName <- gsub("East Carolina", "E Kentucky", df$TeamName)
  df$TeamName <- gsub("Eastern Washington", "E Washington", df$TeamName)
  df$TeamName <- gsub("East Tennessee St", "ETSU", df$TeamName)
  df$TeamName <- gsub("Fairleigh Dickinson", "F Dickinson", df$TeamName)
  df$TeamName <- gsub("Florida Atlantic", "FL Atlantic", df$TeamName)
  df$TeamName <- gsub("Florida Gulf Coast", "FL Gulf Coast", df$TeamName)
  df$TeamName <- gsub("George Washington", "G Washington", df$TeamName)
  df$TeamName <- gsub("Illinois Chicago", "IL Chicago", df$TeamName)
  df$TeamName <- gsub("Kent St", "Kent", df$TeamName)
  df$TeamName <- gsub("Monmouth", "Monmouth NJ", df$TeamName)
  df$TeamName <- gsub("Mississippi Valley St", "MS Valley St", df$TeamName)
  df$TeamName <- gsub("Mount St Mary's", "Mt St Mary's", df$TeamName)
  df$TeamName <- gsub("Montana St", "MTSU", df$TeamName)
  df$TeamName <- gsub("Northern Colorado", "N Colorado", df$TeamName)
  df$TeamName <- gsub("North Dakota St", "N Dakota St", df$TeamName)
  df$TeamName <- gsub("Northern Kentucky", "N Kentucky", df$TeamName)
  df$TeamName <- gsub("North Carolina A&T", "NC A&T", df$TeamName)
  df$TeamName <- gsub("North Carolina Central", "NC Central", df$TeamName)
  df$TeamName <- gsub("North Carolina St", "NC State", df$TeamName)
  df$TeamName <- gsub("Northwestern St", "Northwestern LA", df$TeamName)
  df$TeamName <- gsub("Prairie View A&M", "Prairie View", df$TeamName)
  df$TeamName <- gsub("South Carolina St", "S Carolina St", df$TeamName)
  df$TeamName <- gsub("South Dakota St", "S Dakota St", df$TeamName)
  df$TeamName <- gsub("Southern Illinois", "S Illinois", df$TeamName)
  df$TeamName <- gsub("Southeastern Louisiana", "SE Louisiana", df$TeamName)
  df$TeamName <- gsub("Stephen F Austin", "SF Austin", df$TeamName)
  df$TeamName <- gsub("Southern", "Southern Univ", df$TeamName)
  df$TeamName <- gsub("Southern Univ Miss", "Southern Miss", df$TeamName)
  df$TeamName <- gsub("Saint Joseph's", "St Joseph's PA", df$TeamName)
  df$TeamName <- gsub("Saint Louis", "St Louis", df$TeamName)
  df$TeamName <- gsub("Saint Mary's", "St Mary's CA", df$TeamName)
  df$TeamName <- gsub("Saint Peter's", "St Peter's", df$TeamName)
  df$TeamName <- gsub("Texas A&M Corpus Chris", "TAM C. Christi", df$TeamName)
  df$TeamName <- gsub("Troy St", "Troy", df$TeamName)
  df$TeamName <- gsub("Texas Southern Univ", "TX Southern", df$TeamName)
  df$TeamName <- gsub("Louisiana Lafayette", "Louisiana", df$TeamName)
  df$TeamName <- gsub("UTSA", "UT San Antonio", df$TeamName)
  df$TeamName <- gsub("Western Michigan", "W Michigan", df$TeamName)
  df$TeamName <- gsub("Green Bay", "WI Green Bay", df$TeamName)
  df$TeamName <- gsub("Milwaukee", "WI Milwaukee", df$TeamName)
  df$TeamName <- gsub("Western Kentucky", "WKU", df$TeamName)
  df$TeamName <- gsub("College of Charleston", "Col Charleston", df$TeamName)
  df$TeamName <- gsub("Loyola Chicago", "Loyola-Chicago", df$TeamName)

  return(df)
}


#' **Check Status function**
#' @description Raises the classed `hoopR_http_error` of
#'   `.stop_for_http_status()` (status, URL and the error body's message) for a
#'   non-2xx response.
#' @param res Response from API (httr2 response object)
#' @return `res`, invisibly, when its status is 2xx.
#' @keywords internal
#'
check_status <- function(res) {
  .stop_for_http_status(res, call = rlang::caller_env())
}

#' Raise a classed error for a non-2xx response
#'
#' [.retry_request()] turns off httr2's status errors, so a helper that parses
#' the body straight away would read a 401, 429 or 500 error body as data.
#' Shared request helpers call this between the request and the parse: a 2xx
#' response is returned unchanged; anything else raises a
#' `hoopR_http_error` (also a `hoopR_fetch_error` and `hoopR_error`) whose
#' message names the status, the host and path, and the `message` (or `error`)
#' field of a JSON error body, and which carries `status` and `url` fields.
#' A wrapper's `error =` handler then reports it with its cause.
#' @param resp An httr2 response.
#' @return `resp`, invisibly, when its status is 2xx.
#' @keywords internal
#' @noRd
.stop_for_http_status <- function(resp, call = rlang::caller_env()) {
  status <- httr2::resp_status(resp)
  if (status >= 200L && status < 300L) return(invisible(resp))
  detail <- tryCatch({
    body <- jsonlite::fromJSON(httr2::resp_body_string(resp), simplifyVector = TRUE)
    if (is.list(body)) body$message %||% body$error else NULL
  }, error = function(e) NULL)
  detail <- if (is.character(detail) && length(detail) == 1L && nzchar(detail)) detail else NULL
  desc <- httr2::resp_status_desc(resp)
  url <- sub("\\?.*$", "", resp$url)  # the query is not part of the cause
  rlang::abort(
    paste0(
      "HTTP ", status, if (!is.na(desc)) paste0(" ", desc), " from ", url,
      if (!is.null(detail)) paste0(": ", detail)
    ),
    class = c("hoopR_http_error", "hoopR_fetch_error", "hoopR_error"),
    status = status, url = resp$url, call = call
  )
}

#' Perform an HTTP GET request with retry logic
#'
#' Thin wrapper around httr2 that replaces httr::RETRY("GET", ...).
#' Supports optional query parameters and custom headers.
#' @param url The URL to request
#' @param params Named list of query parameters (default: empty list)
#' @param headers Named character vector of headers (default: NULL)
#' @param timeout Timeout in seconds (default: 60)
#' @return An httr2 response object
#' @keywords internal
.retry_request <- function(url, params = list(), headers = NULL, timeout = 60,
                           proxy = NULL) {
  .build_request(url, params, headers, timeout, proxy) |> httr2::req_perform()
}

# The request .retry_request() performs, not yet performed, so that several can
# be performed at once (.espn_fetch_refs()).
.build_request <- function(url, params = list(), headers = NULL, timeout = 60,
                           proxy = NULL) {
  req <- httr2::request(url)
  if (length(params) > 0) {
    req <- req |> httr2::req_url_query(!!!params)
  }
  if (!is.null(headers)) {
    req <- req |> httr2::req_headers(!!!as.list(headers))
  }
  # Optional proxy support. Resolution order:
  #   1. `proxy` argument (caller-supplied, highest precedence).
  #   2. `getOption("hoopR.proxy")` (session-level fallback — set once with
  #      `options(hoopR.proxy = ...)` and every call picks it up; needed for
  #      ESPN / KenPom / NBA G-League wrappers that don't thread `...` to
  #      `.retry_request`).
  #   3. `http_proxy` / `https_proxy` / `no_proxy` env vars (read by libcurl
  #      automatically when the explicit `proxy` is NULL — no code path here).
  #
  # The `proxy` argument accepts:
  #   - a single URL string                         -- e.g. "http://host:port",
  #                                                    passed to
  #                                                    `httr2::req_proxy(url=)`.
  #   - a named list                                -- spread as keyword args
  #                                                    into `httr2::req_proxy()`
  #                                                    for full control
  #                                                    (`url`, `port`,
  #                                                    `username`, `password`,
  #                                                    `auth`).
  if (is.null(proxy)) {
    proxy <- getOption("hoopR.proxy", default = NULL)
  }
  if (!is.null(proxy)) {
    req <- if (is.list(proxy)) {
      do.call(httr2::req_proxy, c(list(req = req), proxy))
    } else {
      httr2::req_proxy(req, url = proxy)
    }
  }
  req |>
    httr2::req_timeout(timeout) |>
    httr2::req_retry(max_tries = 3) |>
    httr2::req_error(is_error = function(resp) FALSE)
}

#' Extract response body as text
#'
#' Replaces the httr::content(as = "text", encoding = "UTF-8") pattern.
#' @param resp An httr2 response object
#' @return Character string of response body
#' @keywords internal
.resp_text <- function(resp) {
  httr2::resp_body_string(resp, encoding = "UTF-8")
}

#' Evaluate a wrapper's body, re-raising its warnings under the wrapper's name
#'
#' A `warning =` handler given to [tryCatch()] unwinds the call, so any warning
#' raised while parsing (a coercion NA, data.frame()'s "row names were found
#' from a short variable") stopped the body and the wrapper returned its empty
#' or half-built default, silently when the handler was `function(w) {}`.
#' Wrappers instead run their body as
#' `tryCatch(expr = .hoopR_with_warnings("<fn>", {...}), error = ...)`: each
#' warning is re-raised as a classed `hoopR_warning` naming `fn` and the body
#' carries on. The original warning's classes are kept, so
#' `suppressWarnings(classes = <original>)` still matches, and a warning already
#' re-raised by an inner wrapper is passed through unchanged. `expr` is a
#' promise, so its assignments (and `return()`) act in the caller's frame.
#' When `fn` is an internal helper (a name starting with `.`), the warning names
#' the exported hoopR function the user called instead.
#'
#' @param fn Name of the wrapper, shown as `fn(): <message>`.
#' @param expr The wrapper's body.
#' @return The value of `expr`.
#' @keywords internal
#' @noRd
.hoopR_with_warnings <- function(fn, expr) {
  withCallingHandlers(
    expr,
    warning = function(w) {
      if (inherits(w, "hoopR_warning")) return() # already named by an inner wrapper
      fn <- .hoopR_user_fn(fn)
      msg <- conditionMessage(w)
      orig <- setdiff(class(w), c("simpleWarning", "rlang_warning", "warning", "condition"))
      cli::cli_warn(c("!" = "{fn}(): {msg}"), class = c("hoopR_warning", orig), call = NULL)
      tryInvokeRestart("muffleWarning")
    }
  )
}

# The outermost exported hoopR function on the call stack, for a warning
# raised in an internal helper; `fn` itself when there is none.
.hoopR_user_fn <- function(fn) {
  if (!startsWith(fn, ".")) return(fn)
  exports <- getNamespaceExports("hoopR")
  for (cl in sys.calls()) {
    f <- cl[[1]]
    if (is.call(f) && as.character(f[[1]]) %in% c("::", ":::")) f <- f[[3]]
    if (is.name(f) && as.character(f) %in% exports) return(as.character(f))
  }
  fn
}

#' Capture the calling function's formal arguments
#'
#' Returns a named list of the bound formal arguments (excluding `...`) of the
#' calling function, suitable for passing to `.report_api_error()`. Tolerates
#' functions with empty or `...`-only formals (where `names(formals())` is `NULL`), unlike the inline
#' `mget(setdiff(names(formals()), "..."))` pattern that errors with
#' `mget: invalid first argument` for arg-less wrappers.
#'
#' Caller usage:
#'
#' ```r
#' some_wrapper <- function(...) {
#'   .args <- .capture_args()
#'   ...
#' }
#' ```
#'
#' @return Named list. Empty list if the caller has no non-... formals.
#' @keywords internal
.capture_args <- function() {
  parent_fn <- sys.function(sys.parent())
  if (is.null(parent_fn)) return(list())
  fmls <- formals(parent_fn)
  if (length(fmls) == 0L) return(list())
  nms <- setdiff(names(fmls), "...")
  if (length(nms) == 0L) return(list())
  mget(nms, envir = parent.frame(), ifnotfound = list(NULL))
}

#' @import utils
utils::globalVariables(c("where"))
# data.table column names of the canonical play-by-play ports (R/nba_pbp_canonical.R, R/ncaa_possessions_canonical.R)
utils::globalVariables(c(
  "v", "r", "person_id", "team_id", "game_id", "own_name", "nkey", "h", "a", "offense", "ord", "home", "away", "open",
  "assisted", "poss_num", "period", "order_index", "seconds_remaining", "off_before", "def_before", "fg2m", "fg2a",
  "fg3m", "fg3a", "ftm", "fta", "oreb", "dreb", "tov", "number_in_period", "rows", "shot", "dreb_next", "oreb_next",
  "poss_team_first", "missed", "live_missed", "acts"
))




#' @details
#' **`stats.nba.com` / `stats.wnba.com` blocking (#142):** the NBA Stats API
#' family (`nba_*` wrappers targeting `stats.nba.com`) blocks requests from
#' datacenter/cloud IP ranges outright -- calls that work from a residential
#' connection will fail (timeout, empty body, or an HTML error page instead
#' of JSON) from CI runners, most VPS/cloud hosts, and many corporate
#' networks. If you're hitting this from a blocked network, route requests
#' through a proxy on a residential/unblocked IP via
#' `options(hoopR.proxy = "http://host:port")` (or the `http_proxy` /
#' `https_proxy` environment variables, or a per-call `proxy = ` argument
#' where the wrapper threads `...` through to the request layer).
#' @keywords internal
"_PACKAGE"

`%c%` <- function(x, y) {
  ifelse(!is.na(x), x, y)
}



# Build a class-carrying empty hoopR_data tibble for return-variable
# initialization (a wrapper returns it when a request fails).
#
# Tibble-returning ESPN/league wrappers must initialize their return
# variable BEFORE the tryCatch so that a connection error / HTTP 500 in
# the error handler yields a typed empty tibble rather than NULL. NULL
# returns break downstream dplyr::bind_rows() chains and the canonical
# skip-if-empty test guard.
#
# `cols` (optional) gives a stable, documented schema a character-typed
# zero-row shell so the empty return carries the same column names as the
# success path (used for fixed-schema endpoints like conferences). When
# omitted, a 0x0 classed tibble is returned -- correct for the dynamic
# schemas most ESPN endpoints produce, matching the in-body empty-items
# branches those helpers already use.
.empty_hoopR_data <- function(type = "ESPN data from ESPN.com", cols = NULL) {
  df <- if (is.null(cols) || length(cols) == 0L) {
    data.frame()
  } else {
    stats::setNames(
      as.data.frame(
        replicate(length(cols), character(0), simplify = FALSE),
        stringsAsFactors = FALSE
      ),
      cols
    )
  }
  make_hoopR_data(dplyr::as_tibble(df), type, Sys.time())
}

# Functions for custom class
# turn a data.frame into a tibble/hoopR_data
make_hoopR_data <- function(df, type, timestamp) {
  out <- df

  class(out) <- c("hoopR_data", "tbl_df", "tbl", "data.frame")
  attr(out, "hoopR_timestamp") <- timestamp
  attr(out, "hoopR_type") <- type
  return(out)
}

#' @export
#' @noRd
print.hoopR_data <- function(x, ...) {
  cli::cli_rule(left = "{attr(x,'hoopR_type')}", right = "{.emph hoopR {utils::packageVersion('hoopR')}}")

  if (!is.null(attr(x, "hoopR_timestamp"))) {
    cli::cli_alert_info(
      "Data updated: {.field {format(attr(x,'hoopR_timestamp'), tz = Sys.timezone(), usetz = TRUE)}}"
    )
  }

  NextMethod(print, x)
  invisible(x)
}



# rbindlist but maintain attributes of last file
rbindlist_with_attrs <- function(dflist) {
  hoopR_timestamp <- attr(dflist[[length(dflist)]], "hoopR_timestamp")
  hoopR_type <- attr(dflist[[length(dflist)]], "hoopR_type")
  out <- data.table::rbindlist(dflist, use.names = TRUE, fill = TRUE)
  attr(out, "hoopR_timestamp") <- hoopR_timestamp
  attr(out, "hoopR_type") <- hoopR_type
  # class(out) <- c("hoopR_data", "tbl_df", "tbl", "data.frame")
  out
}
