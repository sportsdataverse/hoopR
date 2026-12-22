# Import the stats.nba.com responses replayed by tests/testthat/test-nba_stats_saved.R.
#
# stats.nba.com refuses datacenter IPs and throttles scrapers, so nothing is
# requested here. Every response already exists, captured once, in one of two public
# SportsDataverse repositories. Point the script at local clones and run it from the
# package root (offline):
#
#   SDV_PY_DIR=<sportsdataverse-py checkout> \
#   NBA_STATS_RAW_DIR=<hoopR-nba-stats-raw clone, a bare or no-checkout one will do> \
#     Rscript data-raw/http_fixtures/import_nba_stats.R
#
# * A call that names a game hoopR-nba-stats-raw holds is answered with that game's
#   whole payload (nba_stats/json/<endpoint>/<season>/<game_id>.json at HEAD).
# * Any other call is answered with sportsdataverse-py's capture of the endpoint
#   (tests/fixtures/nba_stats/endpoints/<endpoint>.json, real bodies cut to a few
#   rows per result set by its vendor_captures.py).
# * A stats payload states the parameters it was requested with. They are compared
#   with the wrapper's request, and a call whose request differs stops the import, so
#   a response is never filed under a request it does not belong to.
# Then: Rscript data-raw/http_fixtures/generate_nba_stats_tests.R saved

suppressMessages(devtools::load_all(".", quiet = TRUE))

need_dir <- function(var) {
  d <- Sys.getenv(var)
  if (!nzchar(d) || !dir.exists(d)) stop("Set ", var, " to a local clone", call. = FALSE)
  normalizePath(d)
}
py_dir  <- need_dir("SDV_PY_DIR")
raw_dir <- need_dir("NBA_STATS_RAW_DIR")
fix_dir <- file.path("tests", "testthat", "fixtures", "nba_stats_saved")
index_json <- file.path(fix_dir, "index.json")
dir.create(fix_dir, recursive = TRUE, showWarnings = FALSE)

git_sha <- function(dir) {
  system2("git", c("-C", shQuote(dir), "log", "-1", "--format=%h"), stdout = TRUE)
}
raw_files <- system2("git", c("-C", shQuote(raw_dir), "ls-tree", "-r", "--name-only", "HEAD", "nba_stats/json/"),
                     stdout = TRUE)

read_raw_repo <- function(path) {
  tmp <- tempfile(fileext = ".json")
  on.exit(unlink(tmp))
  status <- system2("git", c("-C", shQuote(raw_dir), "show", shQuote(paste0("HEAD:", path))), stdout = tmp)
  if (status != 0) stop("git show failed for ", path, call. = FALSE)
  readBin(tmp, "raw", file.size(tmp))
}

# endpoint -> capture file, where sportsdataverse-py keeps it under another name
py_captures <- c(
  dunkscoreleaders       = "tests/nba/fixtures/cap_dunkscoreleaders_nba.json",
  videodetailsasset      = "tests/nba/fixtures/cap_videodetailsasset_nba.json",
  videoevents            = "tests/nba/fixtures/cap_videoevents_nba.json",
  videoeventsasset       = "tests/nba/fixtures/cap_videoeventsasset_nba.json",
  # stats.nba.com answers `{}` for NBA games; the G League's are still served
  playbyplayv2           = "tests/fixtures/nbagl_stats/endpoints/playbyplayv2.json"
)

find_response <- function(url) {
  parsed <- httr2::url_parse(url)
  ep <- sub("^/stats/", "", parsed$path)
  if (!identical(parsed$hostname, "stats.nba.com") || !startsWith(parsed$path, "/stats/")) return(NULL)
  gid <- parsed$query$GameID
  if (length(gid) == 1 && nzchar(gid)) {
    # filed by the season's end year; the id carries the start year ("0022200021" -> 2023)
    start <- as.integer(substr(gid, 4, 5))
    path <- sprintf("nba_stats/json/%s/%d/%s.json", ep, start + if (start > 90) 1901L else 2001L, gid)
    if (path %in% raw_files) {
      return(list(body = read_raw_repo(path), query = parsed$query,
                  source = paste0("hoopR-nba-stats-raw/", path)))
    }
  }
  rel <- if (ep %in% names(py_captures)) py_captures[[ep]] else {
    sprintf("tests/fixtures/nba_stats/endpoints/%s.json", ep)
  }
  path <- file.path(py_dir, rel)
  if (!file.exists(path)) return(NULL)
  list(body = readBin(path, "raw", file.size(path)), query = parsed$query,
       source = paste0("sportsdataverse-py/", rel))
}

# The parameters a payload says it answers: `parameters` on a resultSets body (a named
# object, or a list of one-field objects), and the game id a V3 body carries.
stated_params <- function(body) {
  j <- jsonlite::fromJSON(rawToChar(body), simplifyVector = FALSE)
  p <- j$parameters
  if (length(p) && is.null(names(p))) p <- do.call(c, p)
  v3 <- Filter(function(x) is.list(x) && !is.null(x$gameId), j)
  if (length(v3)) p <- c(p, GameID = v3[[1]]$gameId)
  if (!is.null(j$scoreboard$gameDate)) p <- c(p, GameDate = j$scoreboard$gameDate)
  if (!is.null(j$leagueSchedule$seasonYear)) p <- c(p, Season = j$leagueSchedule$seasonYear)
  # the "Inside the Game" leaders echo the request in camel case
  if (is.list(j$params)) {
    p <- c(p, LeagueID = j$params$leagueId, SeasonType = j$params$seasonType, Season = j$params$seasonYear)
  }
  as.list(p)
}
blank <- function(x) is.null(x) || !length(x) || !nzchar(x) || x %in% c("0", "N")
as_date <- function(x) {
  d <- as.Date(x, tryFormats = c("%Y-%m-%d", "%m/%d/%Y", "%Y-%m-%dT%H:%M:%S"), optional = TRUE)
  if (is.na(d)) x else format(d)
}
differences <- function(query, stated) {
  out <- character()
  # some payloads echo the request's Season as SeasonYear
  if (is.null(query$SeasonYear) && is.null(stated$Season) && !is.null(stated$SeasonYear)) stated$Season <- stated$SeasonYear
  for (n in intersect(names(query), names(stated))) {
    asked <- as.character(query[[n]])
    has <- paste(as.character(unlist(stated[[n]])), collapse = ",")
    if (blank(asked) && blank(has)) next
    if (grepl("Date", n)) { asked <- as_date(asked); has <- as_date(has) }
    if (!identical(asked, has)) out <- c(out, sprintf("%s: asked '%s', response is for '%s'", n, asked, has))
  }
  out
}

index <- list()
problems <- character()
unstated <- character()   # payloads that name no parameters: listed for a check by eye
current <- ""
# the wrappers report a request's error and carry on, so an error in here is kept as well
importer <- function(req) {
  tryCatch(file_response(req), error = function(e) {
    problems <<- c(problems, paste0(current, " -- error: ", conditionMessage(e)))
    stop(e)
  })
}
file_response <- function(req) {
  url <- req$url
  hit <- find_response(url)
  if (is.null(hit)) {
    problems <<- c(problems, paste0(current, " -- no saved response for ", url))
    return(httr2::response(status_code = 404L, url = url))
  }
  stated <- stated_params(hit$body)
  if (!length(stated)) unstated <<- c(unstated, url)
  diffs <- differences(hit$query, stated)
  if (length(diffs)) {
    problems <<- c(problems, paste0(current, " -- ", hit$source, ": ", paste(diffs, collapse = "; ")))
    return(httr2::response(status_code = 404L, url = url))
  }
  if (is.null(index[[url]])) {
    file <- paste0(substr(rlang::hash(url), 1, 16), ".gz")
    writeBin(memCompress(hit$body, "gzip"), file.path(new_dir, file))
    index[[url]] <<- list(file = file, status = 200L, type = "application/json; charset=utf-8",
                          source = hit$source)
  }
  httr2::response(status_code = 200L, url = url, headers = list(`Content-Type` = "application/json"),
                  body = hit$body)
}

calls <- readLines(file.path("data-raw", "http_fixtures", "nba_stats_saved_calls.txt"))
calls <- trimws(sub("#.*$", "", calls))
calls <- calls[nzchar(calls)]
# the new bodies replace the committed ones only after every call has matched
new_dir <- tempfile("fixtures")
dir.create(new_dir)
for (current in calls) {
  httr2::with_mocked_responses(importer, tryCatch(
    suppressMessages(suppressWarnings(eval(parse(text = current)))),
    lifecycle_error_deprecated = function(e) NULL,   # a retired wrapper asks for nothing
    error = function(e) problems <<- c(problems, paste0(current, " -- error: ", conditionMessage(e)))
  ))
}
if (length(problems)) {
  writeLines(problems, stderr())   # one line each: stop() would cut a long message short
  stop(length(problems), " call(s) without a matching saved response; index not written", call. = FALSE)
}
unlink(Sys.glob(file.path(fix_dir, "*.gz")))
stopifnot(all(file.copy(Sys.glob(file.path(new_dir, "*.gz")), fix_dir)))
jsonlite::write_json(index[order(names(index))], index_json, auto_unbox = TRUE, pretty = TRUE)
if (length(unstated)) {
  message("These payloads do not say what they were requested with:\n", paste(unique(unstated), collapse = "\n"))
}
message(length(calls), " calls, ", length(index), " responses (sportsdataverse-py ", git_sha(py_dir),
        ", hoopR-nba-stats-raw ", git_sha(raw_dir), ")")
