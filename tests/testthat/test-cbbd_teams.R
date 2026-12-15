test_that("CBD - Teams", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_teams(conference = "ACC", season = 2024)
  if (!is.data.frame(x) || nrow(x) == 0) skip("No teams returned at test time")

  cols <- c("id", "source_id", "school", "mascot", "abbreviation", "conference")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Team Roster", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_teams_roster(season = 2024, team = "Duke")
  if (!is.data.frame(x) || nrow(x) == 0) skip("No roster returned at test time")

  cols <- c("team_id", "team", "conference", "season", "players")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Venues", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_venues()
  if (!is.data.frame(x) || nrow(x) == 0) skip("No venues returned at test time")

  cols <- c("id", "source_id", "name", "city", "state", "country")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Team Directory", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_teams_directory(season = 2025)
  if (!is.list(x) || !is.data.frame(x$teams) || nrow(x$teams) == 0) {
    skip("No team directory returned at test time")
  }

  expect_type(x, "list")
  expect_in(c("teams", "conferences"), names(x))
  cols <- c("id", "source_id", "school", "abbreviation", "display_name", "conference_id")
  expect_in(sort(cols), sort(colnames(x$teams)))
  expect_in(c("id", "name", "abbreviation"), colnames(x$conferences))
  expect_s3_class(x$teams, "data.frame")
  expect_equal(attr(x$teams, "season"), 2025)

  Sys.sleep(1)
})

test_that("CBD - Team Season Overview", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_teams_season_overview(team_id = 72, season = 2025)
  if (!is.list(x) || !all(c("team", "players", "schedule") %in% names(x)) ||
      !all(vapply(x[c("team", "players", "schedule")], NROW, integer(1)) > 0)) {
    skip("No team season overview returned at test time")
  }

  expect_type(x, "list")
  expect_in(
    c("team", "record", "ratings", "efficiency", "shooting", "players", "schedule", "sources"),
    names(x)
  )
  expect_in(c("team_id", "season", "school", "conference_id"), colnames(x$team))
  expect_in(c("overall_games", "overall_wins", "overall_losses"), colnames(x$record))
  expect_in(c("athlete_id", "name", "games", "points"), colnames(x$players))
  expect_in(c("id", "opponent_id", "start_date", "team_points"), colnames(x$schedule))
  expect_s3_class(x$players, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - section helpers flatten records and arrays offline", {
  rec <- jsonlite::fromJSON(
    '{"a": 1, "b": {"c": "x", "d": null}, "notes": ["one", "two"], "empty": []}',
    flatten = TRUE
  )
  r <- hoopR:::.cbbd_record_tbl(rec)
  expect_equal(nrow(r), 1L)
  expect_in(c("a", "b_c", "b_d", "notes", "empty"), colnames(r))
  expect_equal(r$notes, "one; two")
  expect_true(is.na(r$b_d) && is.na(r$empty))

  rows <- jsonlite::fromJSON('[{"id": 1, "seasonStats": {"fieldGoals": {"made": 3}}}]', flatten = TRUE)
  expect_in("season_stats_field_goals_made", colnames(hoopR:::.cbbd_rows_tbl(rows)))

  expect_equal(ncol(hoopR:::.cbbd_record_tbl(NULL)), 0L)
  expect_equal(ncol(hoopR:::.cbbd_rows_tbl(list())), 0L)
})

# local_cbbd_fixture() lives in helper-cbbd.R.

test_that("CBD - Team Directory parses a captured payload offline", {
  seen <- local_cbbd_fixture("teams_directory_2025.json.gz")
  x <- cbbd_teams_directory(season = 2025)

  expect_equal(seen$url, "https://api.collegebasketballdata.com/teams/directory")
  expect_equal(seen$params$season, 2025)
  expect_named(x, c("teams", "conferences"))
  expect_equal(nrow(x$teams), 364L)
  expect_equal(nrow(x$conferences), 31L)
  expect_in(c("id", "source_id", "school", "display_name", "conference_id"), colnames(x$teams))
  expect_in(c("id", "name", "abbreviation"), colnames(x$conferences))
  for (tbl in x) {
    expect_s3_class(tbl, "hoopR_data")
    expect_equal(attr(tbl, "season"), 2025)
    expect_type(attr(tbl, "season_label"), "character")
  }
  expect_equal(attr(x$teams, "season_label"), attr(x$conferences, "season_label"))
  expect_true(all(x$teams$conference_id %in% x$conferences$id))
})

test_that("CBD - Team Season Overview parses a captured payload offline", {
  seen <- local_cbbd_fixture("teams_season_overview_72_2025.json.gz")
  x <- cbbd_teams_season_overview(team_id = 72, season = 2025)

  expect_equal(seen$url, "https://api.collegebasketballdata.com/teams/72/season/2025/overview")
  expect_named(
    x, c("team", "record", "ratings", "efficiency", "shooting", "players", "schedule", "sources")
  )
  expect_equal(
    vapply(x, nrow, integer(1)),
    c(team = 1L, record = 1L, ratings = 1L, efficiency = 1L,
      shooting = 3L, players = 15L, schedule = 39L, sources = 1L)
  )
  expect_equal(x$team$team_id, 72L)
  expect_equal(x$team$school, "Duke")
  expect_in(c("offense_points", "defense_points", "offense_box_score_field_goals_made", "pace"),
            colnames(x$efficiency))
  expect_in(c("athlete_id", "name", "season_stats_field_goals_made"), colnames(x$players))
  expect_type(attr(x$shooting, "tracked_attempts"), "integer")
  expect_in(c("state", "coveredGames"), names(attr(x$players, "coverage")))
  expect_true(all(vapply(x, inherits, logical(1), "hoopR_data")))
})

test_that("CBD - Team ATS Records", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_teams_ats(season = 2025, conference = "ACC")
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0L) skip("CBD rate-limited or returned no rows")

  cols <- c("season", "team_id", "team", "conference", "games", "ats_wins", "ats_losses", "ats_pushes")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

  Sys.sleep(1)
})

test_that("CBD - Team Matchup", {
  skip_on_cran()
  skip_on_ci()
  skip_cbbd_test()

  x <- cbbd_teams_matchup(team1 = "Duke", team2 = "North Carolina")
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0L) skip("CBD rate-limited or returned no rows")

  cols <- c("game_id", "season", "season_type", "date", "team1_id", "team2_id", "team1_score", "team2_score")
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")
  expect_in(c("team1", "team2", "team1_wins", "team2_wins"), names(attributes(x)))

  Sys.sleep(1)
})

test_that("CBD - Team ATS Records parses a captured payload offline", {
  skip_on_cran()
  seen <- local_cbbd_fixture("teams_ats_acc_2025.json.gz")
  x <- cbbd_teams_ats(season = 2025, conference = "ACC")

  expect_equal(seen$url, "https://api.collegebasketballdata.com/teams/ats")
  expect_equal(seen$params$season, 2025)
  expect_equal(seen$params$conference, "ACC")
  expect_null(seen$params$team)
  expect_null(seen$params$teamId)
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), 18L)
  expect_in(sort(return_columns$col_name[return_columns$fn == "cbbd_teams_ats"]), sort(colnames(x)))
  expect_true(all(x$season == 2025L))
  expect_true(all(x$conference == "ACC"))
  expect_type(x$team_id, "integer")
  expect_type(x$avg_cover_margin, "double")
  expect_type(x$provider_counts, "list")
  bc <- x[x$team == "Boston College", ]
  expect_equal(bc$team_id, 26L)
  expect_equal(c(bc$games, bc$ats_wins, bc$ats_losses, bc$ats_pushes), c(29L, 11L, 18L, 0L))
  expect_in(c("providerId", "provider", "games"), colnames(bc$provider_counts[[1]]))
})

test_that("CBD - Team ATS Records passes team_id as teamId", {
  skip_on_cran()
  seen <- local_cbbd_fixture("teams_ats_acc_2025.json.gz")
  cbbd_teams_ats(season = 2025, team_id = 26)
  expect_equal(seen$params$teamId, 26)
  expect_false("team_id" %in% names(seen$params))
})

test_that("CBD - Team Matchup parses a captured payload offline", {
  skip_on_cran()
  seen <- local_cbbd_fixture("teams_matchup_duke_unc_2020_2025.json.gz")
  x <- cbbd_teams_matchup(team1 = "Duke", team2 = "North Carolina", min_season = 2020, max_season = 2025)

  expect_equal(seen$url, "https://api.collegebasketballdata.com/teams/matchup")
  expect_equal(
    seen$params[c("team1", "team2", "minSeason", "maxSeason")],
    list(team1 = "Duke", team2 = "North Carolina", minSeason = 2020, maxSeason = 2025)
  )
  expect_null(seen$params$team1Id)
  expect_null(seen$params$team2Id)
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), 14L)
  expect_in(sort(return_columns$col_name[return_columns$fn == "cbbd_teams_matchup"]), sort(colnames(x)))
  expect_true(all(x$season >= 2020L & x$season <= 2025L))
  expect_true(all(x$team1_id == 72L & x$team2_id == 200L))
  expect_type(x$game_id, "integer")
  expect_type(x$neutral_site, "logical")
  expect_equal(x$game_id[1], 34326L)
  expect_equal(c(x$team1_score[1], x$team2_score[1]), c(98L, 96L))
  # The matchup summary rides along as attributes
  expect_identical(attr(x, "team1"), "Duke")
  expect_identical(attr(x, "team2"), "North Carolina")
  expect_identical(attr(x, "team1_id"), 72L)
  expect_identical(attr(x, "team2_id"), 200L)
  expect_identical(attr(x, "min_season"), 2020L)
  expect_identical(attr(x, "max_season"), 2025L)
  expect_identical(attr(x, "team1_wins"), 8L)
  expect_identical(attr(x, "team2_wins"), 6L)
  expect_identical(attr(x, "unresolved"), 0L)
  expect_identical(attr(x, "unknown_eligibility_games"), 0L)
  expect_identical(attr(x, "score_conflict_games"), 0L)
  expect_equal(sum(x$winner_id == 72L), attr(x, "team1_wins"))
  expect_equal(sum(x$winner_id == 200L), attr(x, "team2_wins"))
})

test_that("CBD - Team Matchup passes team ids as team1Id / team2Id", {
  skip_on_cran()
  seen <- local_cbbd_fixture("teams_matchup_duke_unc_2020_2025.json.gz")
  cbbd_teams_matchup(team1_id = 72, team2_id = 200)
  expect_equal(seen$params$team1Id, 72)
  expect_equal(seen$params$team2Id, 200)
  expect_null(seen$params$team1)
  expect_null(seen$params$minSeason)
})

test_that("CBD - Team ATS Records returns an empty hoopR_data tibble for an empty payload", {
  skip_on_cran()
  local_mocked_bindings(.cbbd_get = function(...) jsonlite::fromJSON("[]", flatten = TRUE))
  x <- cbbd_teams_ats(season = 2025, team = "Nobody")
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), 0L)
})

test_that("CBD - Team Matchup with no games keeps the summary attributes", {
  skip_on_cran()
  local_mocked_bindings(.cbbd_get = function(...) jsonlite::fromJSON(
    '{"team1":"Duke","team2":"Alaska","team1Id":72,"team2Id":9,"minSeason":2020,
      "maxSeason":2025,"team1Wins":0,"team2Wins":0,"scoreConflictGames":0,"games":[],
      "unresolved":0,"unknownEligibilityGames":0}',
    flatten = TRUE
  ))
  x <- cbbd_teams_matchup(team1 = "Duke", team2 = "Alaska")
  expect_s3_class(x, "hoopR_data")
  expect_equal(nrow(x), 0L)
  expect_identical(attr(x, "team1_id"), 72L)
  expect_identical(attr(x, "team1_wins"), 0L)
  expect_identical(attr(x, "max_season"), 2025L)
})
