# espn_*_game_rosters() on saved ESPN answers. ESPN leaves a field out when it has
# no value for it (a jersey, a birthplace, a team color, the statistics link), and
# one such gap used to empty the whole roster. Each file in
# fixtures/espn_game_rosters/ holds every answer for one game, byte for byte as
# ESPN sent it on 2026-12-27: URL -> list(status, body).

game_roster_fixture <- function(name) {
  path <- test_path("fixtures", "espn_game_rosters", paste0(name, ".json.gz"))
  skip_if_not(file.exists(path), "saved ESPN rosters are not in the built tarball")
  jsonlite::fromJSON(path, simplifyVector = FALSE)
}

# Answer every request from the saved game; `override` replaces the status of the
# URLs that match a pattern (c(pattern = status)).
local_game_roster <- function(name, override = integer(0), env = parent.frame()) {
  saved <- game_roster_fixture(name)
  httr2::local_mocked_responses(function(req) {
    hit <- saved[[req$url]]
    if (is.null(hit)) stop("No saved ESPN answer for ", req$url)
    changed <- vapply(names(override), grepl, logical(1), x = req$url)
    status <- if (any(changed)) override[[which(changed)[[1]]]] else hit$status
    httr2::response(
      status_code = as.integer(status), url = req$url,
      headers = list("Content-Type" = "application/json"), body = charToRaw(enc2utf8(hit$body))
    )
  }, env = env)
  invisible(saved)
}

# The saved answers of one kind, parsed: "athletes", "teams" or "roster".
saved_records <- function(saved, kind) {
  pattern <- switch(kind, athletes = "/athletes/", teams = "/teams/", roster = "/roster$")
  hits <- saved[grepl(pattern, names(saved)) & vapply(saved, function(x) x$status == 200L, logical(1))]
  unname(lapply(hits, function(x) jsonlite::fromJSON(x$body, simplifyVector = FALSE)))
}

# Every value of `field` (a path) in the saved athletes, keyed by athlete id.
athlete_values <- function(saved, field) {
  athletes <- saved_records(saved, "athletes")
  values <- lapply(athletes, function(a) purrr::pluck(a, !!!field, .default = NA))
  stats::setNames(unlist(values), vapply(athletes, function(a) as.character(a$id), character(1)))
}

expect_athlete_column <- function(x, column, saved, field) {
  want <- athlete_values(saved, field)[as.character(x$athlete_id)]
  expect_equal(as.character(x[[column]]), as.character(unname(want)), info = column)
}

expect_documented_types <- function(x, columns) {
  expect_identical(names(x)[seq_along(columns)], names(columns))
  type <- vapply(x[names(columns)], function(v) class(v)[[1]], character(1))
  expect_identical(type, columns)
}

columns_of <- function(fn) hoopR:::.espn_game_roster_columns(fn)

test_that("an NBA game with a player without a jersey and a team without statistics keeps every player", {
  saved <- local_game_roster("nba_400489291")
  athletes <- saved_records(saved, "athletes")
  expect_true(any(vapply(athletes, function(a) is.null(a$jersey), logical(1))))

  expect_no_message(x <- espn_nba_game_rosters(game_id = 400489291))
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), sum(lengths(lapply(saved_records(saved, "roster"), `[[`, "entries"))))
  expect_equal(anyDuplicated(x$athlete_id), 0L)
  expect_equal(length(unique(x$team_id)), 2L)
  expect_documented_types(x, columns_of("espn_nba_game_rosters"))
  expect_athlete_column(x, "full_name", saved, "fullName")
  expect_athlete_column(x, "athlete_jersey_number", saved, "jersey")
  expect_athlete_column(x, "birth_place_city", saved, c("birthPlace", "city"))
})

test_that("NBA contract flags come from the field they are named for", {
  # a contract whose base-year compensation has an expiration date used to move
  # every flag after it one column over
  saved <- local_game_roster("nba_251225014")
  expect_true(any(!is.na(athlete_values(saved, c("contract", "baseYearCompensation", "expiration")))))

  x <- espn_nba_game_rosters(game_id = 251225014)
  expect_equal(nrow(x), 30L)
  expect_athlete_column(x, "contract_active", saved, c("contract", "baseYearCompensation", "active"))
  expect_athlete_column(x, "contract_active_1", saved, c("contract", "poisonPillProvision", "active"))
  expect_athlete_column(x, "contract_active_2", saved, c("contract", "active"))
  expect_athlete_column(
    x, "contract_base_year_compensation_expiration", saved, c("contract", "baseYearCompensation", "expiration")
  )
  expect_athlete_column(x, "years", saved, c("experience", "years"))
  # the game's roster lists no numbers: the profile's number is not passed off as one
  expect_true(all(is.na(x$jersey)))
  expect_type(x$jersey, "character")
  expect_athlete_column(x, "athlete_jersey_number", saved, "jersey")
})

test_that("a men's college game with empty birthplaces and no statistics link keeps every player", {
  saved <- local_game_roster("mbb_223550099")
  expect_true(anyNA(athlete_values(saved, c("birthPlace", "city"))))

  expect_no_message(x <- espn_mbb_game_rosters(game_id = 223550099))
  expect_equal(nrow(x), 30L)
  expect_documented_types(x, columns_of("espn_mbb_game_rosters"))
  expect_athlete_column(x, "birth_place_city", saved, c("birthPlace", "city"))
  expect_athlete_column(x, "experience_years", saved, c("experience", "years"))
  expect_athlete_column(x, "athlete_jersey_number", saved, "jersey")
})

test_that("a player without an ESPN profile is left out with a warning, and team names do not shift", {
  saved <- local_game_roster("mbb_401371435")
  # one of the two teams has no alternate color
  teams <- saved_records(saved, "teams")
  expect_equal(sum(vapply(teams, function(t) is.null(t$alternateColor), logical(1))), 1L)

  expect_warning(x <- espn_mbb_game_rosters(game_id = 401371435), "Left out 1 player .*4593702")
  listed <- sum(lengths(lapply(saved_records(saved, "roster"), `[[`, "entries")))
  expect_equal(nrow(x), listed - 1L)
  for (team in teams) {
    rows <- x[x$team_id == as.integer(team$id), ]
    expect_gt(nrow(rows), 0L)
    expect_identical(unique(rows$team_display_name), team$displayName)
    expect_identical(unique(rows$team_alternate_color), team$alternateColor %||% NA_character_)
    expect_identical(unique(rows$logo_href), team$logos[[1]]$href)
    expect_identical(unique(rows$is_active), team$isActive)
  }
})

test_that("a refused request is reported, not returned as a short roster", {
  local_game_roster("nba_400489291", override = c("/athletes/" = 403L))
  expect_message(x <- espn_nba_game_rosters(game_id = 400489291), "403")
  expect_equal(NROW(x), 0L)
})

test_that("a game without a roster is empty and says why", {
  local_game_roster("mbb_223550099", override = c("/roster$" = 404L))
  expect_message(x <- espn_mbb_game_rosters(game_id = 223550099), "404")
  expect_equal(NROW(x), 0L)
})

test_that("a link on a roster entry becomes a column, on the rows that have it", {
  saved <- local_game_roster("nba_401910187")
  entries <- unlist(lapply(saved_records(saved, "roster"), `[[`, "entries"), recursive = FALSE)
  links <- vapply(entries, function(e) purrr::pluck(e, "projections", "$ref", .default = NA_character_), character(1))
  names(links) <- vapply(entries, function(e) as.character(e$playerId), character(1))
  expect_true(any(!is.na(links)))

  x <- espn_nba_game_rosters(game_id = 401910187)
  expect_equal(nrow(x), length(entries))
  expect_documented_types(x, columns_of("espn_nba_game_rosters"))
  expect_identical(x$projections_href, unname(links[as.character(x$athlete_id)]))
})

test_that("ESPN's \"Not Available\" position has no abbreviation", {
  saved <- local_game_roster("mbb_401913533")
  position <- athlete_values(saved, c("position", "abbreviation"))
  unknown <- names(position)[which(position == "NA")]
  expect_gt(length(unknown), 0L)

  x <- espn_mbb_game_rosters(game_id = 401913533)
  rows <- as.character(x$athlete_id) %in% unknown
  expect_equal(sum(rows), length(unknown))
  expect_true(all(is.na(x$position_abbreviation[rows])))
  expect_identical(unique(x$position_name[rows]), "Not Available")
  expect_identical(x$position_abbreviation[!rows], unname(position[as.character(x$athlete_id[!rows])]))
})

test_that("a game whose every profile is gone is empty and reports the 404", {
  local_game_roster("nba_400489291", override = c("/athletes/" = 404L))
  expect_message(x <- espn_nba_game_rosters(game_id = 400489291), "404")
  expect_equal(NROW(x), 0L)
})

test_that("a lost connection while fetching profiles is reported, not returned as a short roster", {
  saved <- local_game_roster("nba_400489291")
  lost <- grep("/athletes/", names(saved), value = TRUE)[[1]]
  local_mocked_bindings(.espn_wait = function(try, answers) NULL)
  asked <- 0L
  local_mocked_bindings(
    req_perform_parallel = function(reqs, ...) {
      lapply(reqs, function(req) {
        if (!identical(req$url, lost)) return(httr2::req_perform(req))
        asked <<- asked + 1L
        simpleError("connection reset")
      })
    },
    .package = "httr2"
  )
  expect_message(x <- espn_nba_game_rosters(game_id = 400489291), "connection reset")
  expect_equal(asked, 3L)
  expect_equal(NROW(x), 0L)
})
