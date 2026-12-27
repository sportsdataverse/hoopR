# Values, not only shapes: the ESPN parsers against what the recorded payloads say
# (fixtures/http). Until 3.2.0 each of these came back empty, as rows of NA or with the
# statistics missing.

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

test_that("a game log has the game, the opponent and the player's box line", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_gamelog(athlete_id = "1966", season = 2024))
  # LAL @ DEN, 2024-04-29 ET, game 5 of the first round: 30 points, 9 rebounds, 11 assists
  g <- x[x$event_id == "401655085", ]
  expect_identical(c(g$opponent_abbreviation, g$at_vs, g$game_result, g$score), c("DEN", "@", "L", "108-106"))
  expect_identical(g$season_type_name, "2023-24 Postseason")
  expect_identical(c(g$minutes, g$points, g$total_rebounds, g$assists), c(44, 30, 9, 11))
  expect_identical(c(g$field_goals_made, g$field_goals_attempted, g$field_goal_pct), c(11, 21, 52.4))
  expect_identical(c(g$three_point_field_goals_made, g$three_point_field_goals_attempted), c(3, 7))
  # every game counts once, and has a line
  expect_false(anyDuplicated(x$event_id) > 0L)
  expect_false(anyNA(x[c("season_type_name", "minutes", "points")]))

  # Duke v Houston, the 2025 Final Four
  x <- suppressMessages(espn_mbb_player_gamelog(athlete_id = "4711256", season = 2025))
  g <- x[x$event_id == "401746080", ]
  expect_identical(c(g$opponent_abbreviation, g$game_result), c("HOU", "L"))
  expect_identical(c(g$minutes, g$field_goals_made, g$field_goals_attempted), c(13, 0, 3))
})

test_that("splits have one numeric column per statistic", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_splits(athlete_id = "1966", season = 2024))
  expect_identical(x$split_name[1:2], c("All Splits", "Home"))
  expect_identical(x$games_played[1:2], c(71, 39))
  expect_identical(c(x$avg_minutes[1], x$avg_field_goals_made[1], x$avg_field_goals_attempted[1], x$field_goal_pct[1]),
                   c(35.3, 9.6, 17.9, 54))
  x <- suppressMessages(espn_mbb_player_splits(athlete_id = "5041939", season = 2025))
  expect_identical(x$split_name, c("Home", "Away"))
  expect_identical(x$games_played, c(19, 13))
  expect_identical(x$avg_field_goals_made, c(6, 7))
})

test_that("the event log lists the season asked for", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_eventlog(athlete_id = "1966", season = 2024))
  expect_identical(unique(x$team_id), "13")
  expect_identical(x$played[1:2], c(TRUE, FALSE))
  expect_true(all(grepl("/events/[0-9]+", x$event_ref)))
  expect_false(anyNA(x$competition_ref))
})

test_that("awards carry their names", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_awards(athlete_id = "1966"))
  expect_identical(x$name[1:2], c("All-NBA 2nd Team", "All-NBA 3rd Team"))
  expect_false(anyNA(x$name))
  x <- suppressMessages(espn_mbb_player_awards(athlete_id = "5041939"))
  expect_identical(x$name[1:2], c("AP Player of the Year", "NABC Player of the Year"))
  # ESPN describes some awards only
  expect_identical(is.na(x$description[1:2]), c(FALSE, TRUE))
})

test_that("the statistics log says which team each link is for", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_statisticslog(athlete_id = "1966"))
  expect_identical(x$type[1:2], c("total", "team"))
  expect_identical(x$team_id[1:2], c(NA, "20"))
  expect_true(all(grepl("/athletes/1966/statistics", x$statistics_ref)))
})

test_that("an overview has the season line, the last games and the fantasy outlook", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_overview(athlete_id = "1966", season = 2024))
  expect_identical(x$Statistics$split_name, c("Regular Season", "Career"))
  expect_identical(x$Statistics$games_played, c(9, 1631))
  expect_identical(x$Statistics$field_goal_pct, c(44.2, 50.6))
  expect_identical(c(x$Last5Games$opponent_abbreviation[1], x$Last5Games$score[1]), c("CHI", "127-121"))
  expect_identical(x$Last5Games$minutes[1:2], c(33, 32))
  expect_identical(c(x$FantasyOutlook$draft_rank, x$FantasyOutlook$position_rank), c(46, 13))
})

test_that("season statistics have a row per season and a column per statistic", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_player_stats_v3(athlete_id = "1966", season = 2024))
  averages <- x[["Regular Season Averages"]]
  expect_identical(averages$season[1:2], c(2004L, 2005L))
  expect_identical(c(averages$games_played[1], averages$avg_minutes[1], averages$avg_field_goals_made[1]), c(79, 39.5, 7.9))
  totals <- x[["Regular Season Totals"]]
  expect_identical(c(totals$field_goals_made[1], totals$field_goals_attempted[1]), c(622, 1492))
  expect_identical(c(totals$free_throws_made[2], totals$free_throws_attempted[2]), c(477, 636))
  expect_identical(x[["Regular Season Misc Totals"]]$triple_double[1:2], c(0, 4))
})

test_that("team leaders name every category and every player", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_team_leaders(team_id = "13", season = 2025))
  expect_identical(c(x$category[1], x$display_name[1]), c("pointsPerGame", "Points Per Game"))
  expect_identical(c(x$athlete_id[1], x$athlete_name[1]), c("1966", "LeBron James"))
  expect_equal(x$value[1], 24.42857, tolerance = 1e-6)
  # ranks restart with each category
  expect_true(all(tapply(x$rank, x$category, min) == 1L))
  # ESPN lists players with enough games first: Luka Doncic's 28.2 in 28 games is behind LeBron James's 24.4 in 70
  points <- x[x$category == "pointsPerGame", ]
  expect_identical(points$rank[points$athlete_name == "LeBron James"], 1L)
  expect_identical(points$rank[which.max(points$value)], 7L)
  expect_false(anyNA(x))
  x <- suppressMessages(espn_mbb_team_leaders(team_id = "150", season = 2025))
  expect_identical(x$athlete_name[1], "Cooper Flagg")
  expect_equal(x$value[1], 18.875)
})

test_that("espn_nba_team_injuries() is the team's part of the league's report", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_team_injuries(team_id = "1"))
  raw <- recorded_json("https://site.api.espn.com/apis/site/v2/sports/basketball/nba/injuries")
  team <- Filter(function(team) team$id == "1", raw$injuries)[[1]]
  expect_identical(x$athlete_name, vapply(team$injuries, function(i) i$athlete$displayName, ""))
  expect_identical(unique(x$team_id), "1")
  expect_identical(c(x$athlete_id[1], x$type[1], x$side[1], x$returns_at[1]), c("4873201", "Toe", "Left", "2026-11-13"))
  # a team with nobody on the report
  none <- suppressMessages(espn_mbb_team_injuries(team_id = "150"))
  expect_identical(nrow(none), 0L)
})

test_that("espn_nba_conferences() lists the two conferences", {
  skip_on_cran()
  local_http_fixtures()
  local_mocked_bindings(most_recent_nba_season = function() 2027L)
  x <- suppressMessages(espn_nba_conferences())
  expect_identical(x$group_id, c(5L, 6L))
  expect_identical(x$conference_name, c("Eastern Conference", "Western Conference"))
  expect_identical(x$parent_group_id, c(7L, 7L))
  expect_false(anyNA(x$conference_short_name))
})

test_that("a date without games is an empty scoreboard, not an error", {
  skip_on_cran()
  local_http_fixtures()
  expect_no_message(x <- espn_nba_scoreboard(season = "20250704"))
  expect_identical(nrow(x), 0L)
  expect_no_message(x <- parse_espn_mbb_scoreboard(group = "100", season_dates = "20250208"))
  expect_identical(nrow(x), 0L)
})

test_that("a game without ESPN's predictor keeps its lines and spread records", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_betting(game_id = 401585183))
  expect_identical(c(x$pickcenter$details[1], x$pickcenter$provider_name[1]), c("PHI -8", "BetfairSportsbook"))
  expect_identical(c(x$pickcenter$home_team_odds_money_line[1], x$pickcenter$away_team_odds_money_line[1]), c(-350L, 250L))
  expect_identical(x$againstTheSpread$abbreviation, c("HOU", "PHI"))
  expect_identical(nrow(x$predictor), 0L)
  x <- suppressMessages(espn_mbb_betting(game_id = 401638636))
  expect_gt(nrow(x$pickcenter), 0L)
  expect_identical(nrow(x$againstTheSpread), 2L)
})

test_that("espn_nba_transactions() asks for the calendar year by default", {
  skip_on_cran()
  asked <- NULL
  local_mocked_bindings(.retry_request = function(url, ...) {
    asked <<- url
    stop("no request in this test")
  })
  suppressMessages(espn_nba_transactions())
  expect_match(asked, paste0("season=", format(Sys.Date(), "%Y")), fixed = TRUE)
})

test_that("espn_mbb_franchises() reads every page of ESPN's list", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_mbb_franchises())
  expect_identical(nrow(x), 1468L)
  expect_identical(anyDuplicated(x$franchise_id), 0L)
  expect_match(x$franchise_id, "^[0-9]+$")
  expect_identical(nrow(suppressMessages(espn_nba_franchises())), 30L)
})

test_that("the venue, coach, athlete and season lists carry the details behind ESPN's links", {
  skip_on_cran()
  local_http_fixtures()
  core <- "https://sports.core.api.espn.com/v2/sports/basketball/leagues/"
  # the recorded answer behind each link of a list, in the list's order
  details <- function(list_url) {
    links <- vapply(recorded_json(paste0(core, list_url, "?limit=1000&page=1"))$items, `[[`, "", "$ref")
    lapply(sub("^http:", "https:", links), recorded_json)
  }
  text <- function(x, ...) vapply(x, function(i) as.character(purrr::pluck(i, ...) %||% NA_character_), "")
  leagues <- c(nba = "nba", mbb = "mens-college-basketball")
  for (lg in names(leagues)) {
    wrapper <- function(name, ...) suppressMessages(get(paste0("espn_", lg, "_", name))(...))

    raw <- details(paste0(leagues[[lg]], "/venues"))
    x <- utils::head(wrapper("venues"), length(raw))
    expect_identical(x$venue_id, text(raw, "id"))
    expect_identical(x$full_name, text(raw, "fullName"))
    expect_identical(x$address_city, text(raw, "address", "city"))
    expect_identical(x$indoor, vapply(raw, `[[`, NA, "indoor"))
    expect_false(anyNA(x$name))

    raw <- details(paste0(leagues[[lg]], "/seasons/2025/coaches"))
    x <- wrapper("coaches", season = 2025)
    expect_identical(x$coach_id, text(raw, "id"))
    expect_identical(x$full_name, paste(text(raw, "firstName"), text(raw, "lastName")))
    expect_identical(x$experience, as.integer(text(raw, "experience")))
    expect_identical(x$team_id, sub(".*/teams/([0-9]+).*", "\\1", text(raw, "team", "$ref")))

    raw <- details(paste0(leagues[[lg]], "/seasons/2025/athletes"))
    x <- wrapper("athletes_index", season = 2025, limit = length(raw))
    expect_identical(x$athlete_id, text(raw, "id"))
    expect_identical(x$full_name, text(raw, "fullName"))
    expect_identical(x$position, text(raw, "position", "abbreviation"))
    expect_identical(x$team_id, sub(".*/teams/([0-9]+).*", "\\1", text(raw, "team", "$ref")))
    expect_identical(x$status, text(raw, "status", "type"))
    expect_match(x$link[!is.na(x$link)], paste0("espn.com/", leagues[[lg]], "/player/_/id/"), fixed = TRUE)
    expect_match(x$ref_url, "sports.core.api.espn.com", fixed = TRUE)

    raw <- details(paste0(leagues[[lg]], "/seasons"))
    x <- wrapper("seasons")
    expect_identical(x$season, as.integer(text(raw, "year")))
    expect_identical(x$start_date, text(raw, "startDate"))
    expect_identical(x$display_name, text(raw, "displayName"))
    expect_false(anyNA(x$season_type_count))
  }
})

test_that("espn_nba_leaders() names each player and team", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_nba_leaders(season = 2024, season_type = 2))
  expect_identical(x$athlete_name[1:2], c("Joel Embiid", "Luka Doncic"))
  expect_identical(x$team_abbrev[1:2], c("PHI", "DAL"))
  expect_false(anyNA(x))
})

test_that("a link that fails leaves its row's details NA and says why", {
  list_page <- '{"pageCount": 2, "items": [{"$ref": "http://espn.test/venues/%d?lang=en"}, {"$ref": "http://espn.test/venues/%d?lang=en"}]}'
  httr2::local_mocked_responses(function(req) {
    json <- function(body, status = 200L) {
      httr2::response(status, url = req$url, headers = "Content-Type: application/json", body = charToRaw(body))
    }
    if (grepl("page=1$", req$url)) return(json(sprintf(list_page, 1L, 2L)))
    if (grepl("page=2$", req$url)) return(json(sprintf(list_page, 3L, 1L)))
    if (grepl("venues/2", req$url)) return(json("{}", 404L))
    json(sprintf('{"fullName": "Arena %s"}', sub(".*venues/(\\d).*", "\\1", req$url)))
  })
  msgs <- capture_messages(x <- espn_nba_venues())
  # both pages, in order, each venue once
  expect_identical(x$venue_id, c("1", "2", "3"))
  expect_identical(x$full_name, c("Arena 1", NA, "Arena 3"))
  expect_match(paste(msgs, collapse = ""), "HTTP 404")
})

test_that("a link that fails in passing is tried again, three times in all", {
  waits <- integer()
  local_mocked_bindings(.espn_wait = function(try, answers) waits <<- c(waits, try))
  asked <- list()
  httr2::local_mocked_responses(function(req) {
    asked[[req$url]] <<- (asked[[req$url]] %||% 0L) + 1L
    name <- basename(req$url)
    n <- asked[[req$url]]
    status <- switch(name, down = 503L, busy = if (n < 3L) 521L else 200L, limited = if (n < 2L) 429L else 200L,
                     gone = 404L, 200L)
    httr2::response(status, url = req$url, headers = "Content-Type: application/json",
                    body = charToRaw(sprintf('{"name": "%s"}', name)))
  })
  # answers in full, a 5xx twice, a 429 once, a 503 every time, and a 404
  refs <- paste0("http://espn.test/", c("fine", "busy", "limited", "down", "gone"))
  msgs <- capture_messages(found <- .espn_fetch_refs(refs, "venue"))
  # each answer stays with its link
  expect_identical(.espn_ref_field(found, refs, "name"), c("fine", "busy", "limited", NA, NA))
  expect_identical(unlist(asked[sub("^http:", "https:", refs)], use.names = FALSE), c(1L, 3L, 2L, 3L, 1L))
  expect_identical(waits, 1:2)
  expect_match(paste(msgs, collapse = ""), "HTTP 503")
  expect_match(paste(msgs, collapse = ""), "HTTP 404")
})

test_that("a request that gets no answer is tried again", {
  local_mocked_bindings(.espn_wait = function(try, answers) NULL)
  rounds <- list()
  local_mocked_bindings(
    req_perform_parallel = function(reqs, ...) {
      rounds[[length(rounds) + 1L]] <<- vapply(reqs, `[[`, "", "url")
      if (length(rounds) == 1L) return(list(httr2::response(200L), simpleError("connection reset")))
      list(httr2::response(200L))
    },
    .package = "httr2"
  )
  answers <- .espn_perform_parallel(lapply(c("https://espn.test/1", "https://espn.test/2"), .build_request))
  expect_identical(vapply(answers, httr2::resp_status, 1L), c(200L, 200L))
  expect_identical(rounds, list(c("https://espn.test/1", "https://espn.test/2"), "https://espn.test/2"))
})

test_that("a limit counts each link once", {
  local_mocked_bindings(.retry_request = function(url, ...) {
    page <- if (grepl("page=1$", url)) c(1L, 1L, 2L) else c(3L, 4L, 5L)
    items <- paste0('{"$ref": "http://espn.test/venues/', page, '"}', collapse = ",")
    httr2::response(200L, headers = "Content-Type: application/json",
                    body = charToRaw(sprintf('{"pageCount": 2, "items": [%s]}', items)))
  })
  expect_identical(.espn_core_links("https://espn.test/venues", limit = 3), paste0("http://espn.test/venues/", 1:3))
})

test_that(".espn_wait() waits as long as ESPN asks, a minute at most", {
  slept <- numeric()
  local_mocked_bindings(Sys.sleep = function(time) slept <<- c(slept, time), .package = "base")
  ask <- function(after) httr2::response(429L, headers = paste0("Retry-After: ", after))
  .espn_wait(1L, list(ask("7"), simpleError("no connection")))
  .espn_wait(1L, list(ask("7200")))
  .espn_wait(2L, list(httr2::response(503L)))
  expect_identical(slept[1:2], c(7, 60))
  expect_true(slept[3] >= 2 && slept[3] <= 6)
})
