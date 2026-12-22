# Import the KenPom pages replayed by tests/testthat/test-kenpom_offline.R.
#
# KenPom needs a subscription, so nothing is requested here. sportsdataverse-py already
# publishes one minimal excerpt per page (tests/fixtures/kenpom/: real pages, three rows
# per table body for most, the account bar blanked). Point the script at a local checkout
# and run it from the package root (offline):
#
#   SDV_PY_DIR=<sportsdataverse-py checkout> Rscript data-raw/http_fixtures/import_kenpom.R
#
# Each page is filed under the URL hoopR requests, which names the same page and the same
# parameters as the capture's own URL (listed in that directory's README) in any order.

py_dir <- Sys.getenv("SDV_PY_DIR")
src <- file.path(py_dir, "tests", "fixtures", "kenpom")
if (!nzchar(py_dir) || !dir.exists(src)) stop("Set SDV_PY_DIR to a sportsdataverse-py checkout", call. = FALSE)
fix_dir <- file.path("tests", "testthat", "fixtures", "kenpom")
unlink(list.files(fix_dir, "\\.(gz|json)$", full.names = TRUE))
dir.create(fix_dir, recursive = TRUE, showWarnings = FALSE)

# hoopR's request -> the capture that answers it
pages <- c(
  "archive.php?d=2025-02-01" = "archive_ratings",
  "arenas.php?y=2025" = "arenas",
  "box.php?g=1097&y=2025" = "box",
  "conf.php?c=ACC&y=2025" = "conference",
  "confhistory.php?c=ACC" = "conference_history",
  "confstats.php?y=2025" = "conference_stats",
  "fanmatch.php?d=2025-02-01" = "fan_match",
  "foul_trouble.php?y=2025" = "foul_trouble",
  "game_attrs.php?y=2025&s=Excitement" = "game_attributes",
  "gameplan.php?team=Duke&y=2025" = "game_plan",
  "hca.php" = "home_court_advantage",
  "height.php?y=2025" = "height",
  "history.php?c=Jon+Scheyer" = "coach_history",
  "history.php?t=Duke" = "team_history",
  "index.php?y=2025" = "ratings",
  "kpoy.php?y=2025" = "kpoy",
  "officials.php?y=2025" = "officials",
  "opptracker.php?team=Duke&y=2025&t=o" = "opponent_tracker",
  "player.php?p=51234" = "player_career",
  "player-expanded.php?team=Duke&y=2025" = "team_players_expanded",
  "playerstats.php?y=2025&s=eFG" = "player_stats",
  "pointdist.php?y=2025" = "point_distribution",
  "programs.php" = "program_ratings",
  "referee.php?r=714294&y=2025" = "referee",
  "stats.php?y=2025" = "four_factors",
  "summary.php?y=2025" = "efficiency",
  "team.php?team=Duke&y=2025" = "team",
  "teamstats.php?y=2025&od=o" = "team_stats",
  "trends.php" = "trends",
  "winprob.php?g=3577&y=2025" = "win_probability"
)

# The parameters of a URL as a sorted set, to compare requests written in another order.
request_id <- function(url) {
  parts <- strsplit(url, "?", fixed = TRUE)[[1]]
  query <- if (length(parts) > 1) sort(strsplit(parts[[2]], "&", fixed = TRUE)[[1]]) else character()
  c(basename(parts[[1]]), query)
}
readme <- readLines(file.path(src, "README.md"))
captured_as <- function(name) {
  row <- grep(sprintf("^\\| `%s\\.json` \\|", name), readme, value = TRUE)[[1]]
  regmatches(row, regexpr("https://kenpom.com/[^`]+", row))
}

index <- list()
add <- function(url, text, source) {
  file <- paste0(substr(digest::digest(url, algo = "sha256", serialize = FALSE), 1, 16), ".gz")
  writeBin(memCompress(charToRaw(enc2utf8(text)), "gzip"), file.path(fix_dir, file))
  index[[url]] <<- list(file = file, status = 200L, type = "text/html; charset=utf-8", source = source)
}
for (request in names(pages)) {
  name <- pages[[request]]
  if (!identical(request_id(request), request_id(captured_as(name)))) {
    stop(name, " was captured from ", captured_as(name), ", not ", request, call. = FALSE)
  }
  add(paste0("https://kenpom.com/", request),
      jsonlite::fromJSON(file.path(src, paste0(name, ".json"))),
      paste0("sportsdataverse-py/tests/fixtures/kenpom/", name, ".json"))
}
# login() reads the form off the logged-out page, then posts to the form's action. It does
# not read the answer to the post, so the same page stands in for it.
login_page <- paste(readLines(file.path(src, "summary_logged_out.html"), warn = FALSE), collapse = "\n")
for (request in c("index.php", "handlers/login_handler.php")) {
  add(paste0("https://kenpom.com/", request), login_page,
      "sportsdataverse-py/tests/fixtures/kenpom/summary_logged_out.html")
}

jsonlite::write_json(index[sort(names(index))], file.path(fix_dir, "index.json"), auto_unbox = TRUE, pretty = TRUE)
message(fix_dir, ": ", length(index), " responses")
