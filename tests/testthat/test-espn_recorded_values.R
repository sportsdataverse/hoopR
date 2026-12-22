# Values, not only shapes: the ESPN parsers against what the recorded payloads say
# (fixtures/http). Each of these came back as rows of NA until 3.2.0.

recorded_json <- function(url) {
  hit <- http_fixture_index("http")[[url]]
  path <- testthat::test_path("fixtures", "http", hit$file)
  jsonlite::fromJSON(rawToChar(memDecompress(readBin(path, "raw", file.size(path)), "gzip")), simplifyVector = FALSE)
}

test_that("espn_nba_injuries() has a row per injured player", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_injuries(season = 2020))
  raw <- recorded_json("https://site.api.espn.com/apis/site/v2/sports/basketball/nba/injuries")
  players <- unlist(lapply(raw$injuries, function(team) lapply(team$injuries, function(i) c(team$id, i$athlete$displayName))),
                    recursive = FALSE)
  expect_identical(x$team_id, vapply(players, `[[`, "", 1L))
  expect_identical(x$athlete_name, vapply(players, `[[`, "", 2L))
  expect_false(anyNA(x[c("athlete_id", "position", "status", "date", "type")]))
  expect_true(all(grepl("^[0-9]+$", x$athlete_id)))
  # the feed is today's report, so it is labelled with its own season, not the one asked for
  expect_identical(unique(x$season), as.integer(raw$season$year))
})

test_that("espn_nba_team_schedule() reads the opponent, the site and the score", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_team_schedule(team_id = "13", season = 2025))
  # MIN @ LAL, 2024-10-22 ET: Lakers 110, Timberwolves 103
  expect_identical(x$opponent_abbrev[1], "MIN")
  expect_identical(c(x$home_away[1], x$team_score[1], x$opponent_score[1]), c("home", "110", "103"))
  expect_true(x$winner[1])
  expect_identical(c(x$season_type[1], x$season[1]), c(2L, 2025L))
  expect_identical(x$broadcast[1], "TNT")
  # LAL @ PHX, 2024-10-28 ET: a road loss
  expect_identical(c(x$home_away[4], x$opponent_id[4]), c("away", "21"))
  expect_false(x$winner[4])
})

test_that("ids are read from ESPN's links when a list holds links only", {
  skip_on_cran()
  local_http_fixtures()
  seasons <- suppressMessages(espn_nba_seasons())
  expect_identical(seasons$season[1:2], c(2027L, 2026L))
  expect_false(anyNA(suppressMessages(espn_nba_venues())$venue_id))
  expect_false(anyNA(suppressMessages(espn_nba_coaches(season = 2025))$coach_id))
  awards <- suppressMessages(espn_nba_player_awards(athlete_id = "1966"))
  expect_identical(c(awards$season[1], awards$award_id[1]), c("2025", "45"))
  prob <- suppressMessages(espn_nba_game_probabilities(event_id = "401283399", limit = 50))
  expect_identical(prob$play_id[1], "4012833994")
  expect_identical(.espn_ref_id(NULL, "venues"), NA_character_)
})

test_that("espn_nba_game_odds() reads each side's money line", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_game_odds(event_id = "401283399"))
  expect_identical(c(x$home_money_line[1], x$away_money_line[1]), c(-300L, 225L))
  expect_false(anyNA(x$home_money_line))
})

test_that("espn_nba_player_overview() finds the next game", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_overview(athlete_id = "1966", season = 2024))$NextGame
  expect_identical(x$name, "Boston Celtics at Philadelphia 76ers")
  expect_identical(x$id, "401909961")
})

test_that("a game without a pickcenter gets its odds from ESPN's odds list", {
  skip_on_cran()
  local_http_fixtures(dir = "nba_stats_saved")
  odds <- suppressMessages(espn_nba_game_odds(event_id = "401584793"))
  # Betfair: home opened at -1000 and closed at -700; the live book has no close
  expect_identical(c(odds$home_team_odds_open[1], odds$home_team_odds_close[1]), c(-1000, -700))
  live <- grepl("Live Odds", odds$provider_name)
  expect_identical(is.na(odds$home_team_odds_close), live)
  x <- .espn_basketball_pickcenter_fallback("nba", "401584793")
  expect_identical(nrow(x), nrow(odds))
  expect_identical(as.numeric(x$home_team_odds_money_line), as.numeric(odds$home_money_line))
  expect_identical(x$provider_name, odds$provider_name)
})
