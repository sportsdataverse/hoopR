# The team and player identity functions on saved 2025-26 responses (fixtures/nba_stats_saved):
# joins across ESPN, NBA Stats and Fox must land on the right team, not only have the shape.

local_2026 <- function(env = parent.frame()) {
  local_http_fixtures(env, dir = "nba_stats_saved")
  testthat::local_mocked_bindings(most_recent_nba_season = function() 2026, .package = "hoopR", .env = env)
}

test_that("nba_teams() joins every NBA Stats team to its ESPN team", {
  skip_on_cran()
  local_2026()
  x <- as.data.frame(suppressMessages(nba_teams()))
  expect_identical(nrow(x), 30L)
  expect_false(anyNA(x$espn_team_id))
  expect_identical(anyDuplicated(x$espn_team_id), 0L)
  # both sources name the franchise
  expect_identical(x$team_name, x$mascot)
  expect_identical(x$espn_team_id[x$team_abbreviation == "GSW"], 9L)
  expect_identical(x$abbreviation[x$team_abbreviation == "UTA"], "UTAH")
})

test_that("nba_teams() returns an empty frame, not itself, when the request fails", {
  skip_on_cran()
  httr2::local_mocked_responses(function(req) httr2::response(status_code = 404L, url = req$url))
  x <- suppressMessages(nba_teams())
  expect_s3_class(x, "data.frame")
  expect_identical(nrow(x), 0L)
})

test_that("nba_team_crosswalk() lines the three sources up by franchise", {
  skip_on_cran()
  local_2026()
  x <- suppressMessages(nba_team_crosswalk(season = 2026))
  expect_identical(nrow(x), 30L)
  expect_false(anyNA(x$nba_team_id))
  mascot <- function(name) tolower(sub("^.* ", "", name))
  expect_identical(mascot(x$nba_team_name), mascot(x$espn_display_name))
  fox <- !is.na(x$fox_team_id)
  expect_gt(sum(fox), 25L)
  expect_identical(mascot(x$fox_team_name[fox]), mascot(x$espn_display_name[fox]))
})

test_that("nba_player_crosswalk() matches a roster's players by name", {
  skip_on_cran()
  skip_if_not_installed("stringdist")
  local_2026()
  lakers <- data.frame(espn_team_id = 13L, nba_team_id = "1610612747", fox_team_id = NA_character_,
                       espn_abbreviation = "LAL")
  testthat::local_mocked_bindings(nba_team_crosswalk = function(season) lakers, .package = "hoopR")
  x <- suppressMessages(nba_player_crosswalk(season = 2026))
  matched <- x[!is.na(x$nba_player_id), ]
  expect_gt(nrow(matched), 0L)
  expect_identical(anyDuplicated(matched$nba_player_id), 0L)
  last <- function(name) vapply(strsplit(.bb_normalize_name(name), " ", fixed = TRUE), utils::tail, "", 1L)
  expect_identical(last(matched$espn_full_name), last(matched$nba_player_name))
})

test_that("nba_tracking_aggregate() keeps one row per player for one season", {
  skip_on_cran()
  local_2026()
  x <- suppressMessages(nba_tracking_aggregate(seasons = "2025-26", pt_measure_type = "Drives"))
  raw <- suppressMessages(nba_leaguedashptstats(season = "2025-26", pt_measure_type = "Drives", per_mode = "Totals"))
  raw <- raw[["LeagueDashPtStats"]]
  expect_identical(nrow(x), length(unique(raw$PLAYER_ID)))
})

test_that("nba_schedule_crosswalk() keeps every NBA game when ESPN has none to match", {
  skip_on_cran()
  local_2026()
  # the 2023-24 schedule as saved, read by the parser of the same feed on stats.nba.com
  games <- suppressMessages(nba_scheduleleaguev2int(season = "2023-24"))
  games <- games[["SeasonGames"]] %||% games
  testthat::local_mocked_bindings(
    nba_schedule = function(season) games,
    espn_nba_scoreboard = function(season) stop("no ESPN scoreboard is saved for these dates"),
    .package = "hoopR"
  )
  x <- suppressMessages(nba_schedule_crosswalk(season = 2024))
  expect_setequal(x$nba_game_id, games$game_id)
  expect_true(all(is.na(x$espn_game_id)))
  expect_identical(unique(x$season), 2024L)
})

test_that("mbb_player_crosswalk() lists a roster's ESPN players when Fox has no such team", {
  skip_on_cran()
  skip_if_not_installed("stringdist")
  local_http_fixtures()
  duke <- data.frame(espn_team_id = 150L, fox_team_id = NA_character_, espn_abbreviation = "DUKE")
  testthat::local_mocked_bindings(mbb_team_crosswalk = function(season) duke, .package = "hoopR")
  x <- suppressMessages(mbb_player_crosswalk())
  roster <- suppressMessages(espn_mbb_team_roster(team_id = "150"))
  expect_gt(nrow(x), 0L)
  expect_setequal(x$espn_athlete_id, as.character(roster$athlete_id))
  expect_true(all(is.na(x$fox_athlete_id)))
})
