test_that(".bb_assemble_team_crosswalk_nba joins ESPN/Stats/Fox on espn_team_id", {
  skip_on_cran()
  espn <- data.frame(
    team_id = c(13L, 17L), abbreviation = c("LAL", "BOS"),
    display_name = c("Los Angeles Lakers", "Boston Celtics"),
    short_name = c("LA Lakers", "Boston"),
    team = c("Los Angeles", "Boston"), mascot = c("Lakers", "Celtics"),
    stringsAsFactors = FALSE)
  stats <- data.frame(
    espn_team_id = c(13L, 17L),
    nba_team_id = c("1610612747", "1610612738"),
    nba_team_abbreviation = c("LAL", "BOS"),
    nba_team_name = c("Lakers", "Celtics"),
    nba_team_city = c("Los Angeles", "Boston"),
    nba_team_slug = c("lakers", "celtics"),
    nba_conference = c("West", "East"),
    nba_division = c("Pacific", "Atlantic"),
    stringsAsFactors = FALSE)
  fox <- data.frame(
    fox_team_id = c("13", "18"),
    fox_team_name = c("Los Angeles Lakers", "Boston Celtics"),
    fox_section = c("Western Conference", "Eastern Conference"),
    stringsAsFactors = FALSE)
  out <- .bb_assemble_team_crosswalk_nba(espn, stats, fox, season = 2025)
  expect_equal(nrow(out), 2)
  expect_equal(out$nba_team_id[out$espn_team_id == 13L], "1610612747")
  expect_equal(out$fox_team_id[out$espn_team_id == 17L], "18")
  expect_true(all(is.na(out$yahoo_team_id)))
})

test_that(".bb_assemble_schedule_crosswalk_nba full-outer joins on ET date + teams", {
  skip_on_cran()
  team_xwalk <- data.frame(
    espn_team_id = c(13L, 17L), nba_team_id = c("1610612747", "1610612738"),
    stringsAsFactors = FALSE)
  espn_games <- data.frame(
    espn_game_id = "401", game_date = as.Date("2024-12-25"),
    espn_home_team_id = 13L, espn_away_team_id = 17L, stringsAsFactors = FALSE)
  stats_games <- data.frame(
    nba_game_id = "0022400400", nba_game_code = "20241225/BOSLAL",
    game_date = as.Date("2024-12-25"),
    nba_home_team_id = "1610612747", nba_away_team_id = "1610612738",
    season_type = "Regular Season", stringsAsFactors = FALSE)
  out <- .bb_assemble_schedule_crosswalk_nba(espn_games, stats_games, team_xwalk, season = 2025)
  expect_equal(nrow(out), 1)
  expect_equal(out$espn_game_id, "401")
  expect_equal(out$nba_game_id, "0022400400")
  expect_equal(out$match_method, "both")
  expect_false(any(c("espn_home_team_id", "espn_away_team_id") %in% names(out)))
})

test_that(".bb_assemble_player_crosswalk_nba matches ESPN/Stats within team blocks", {
  skip_if_not_installed("stringdist")
  skip_on_cran()
  espn <- data.frame(
    espn_team_id = c(13L, 13L), team_abbreviation = c("LAL", "LAL"),
    espn_athlete_id = c("a1", "a2"),
    espn_full_name = c("LeBron James", "Anthony Davis"),
    espn_jersey = c("23", "3"), espn_position = c("SF", "PF"),
    espn_birth_date = c("1984-12-30", "1993-03-11"), stringsAsFactors = FALSE)
  stats <- data.frame(
    espn_team_id = c(13L, 13L), nba_player_id = c("p1", "p2"),
    nba_player_name = c("LeBron James", "Anthony Davis"),
    nba_jersey_num = c("23", "3"), nba_position = c("F", "F-C"),
    nba_birth_date = c("1984-12-30", "1993-03-11"), stringsAsFactors = FALSE)
  fox <- data.frame(
    espn_team_id = integer(), fox_athlete_id = character(),
    fox_player = character(), fox_jersey = character(),
    fox_position_group = character(), stringsAsFactors = FALSE)
  out <- .bb_assemble_player_crosswalk_nba(
    espn, stats, fox, season = 2025, min_confidence = 0.92
  )
  expect_equal(nrow(out), 2)
  expect_equal(out$nba_player_id[out$espn_athlete_id == "a1"], "p1")
  expect_in(sort(c("fox_athlete_id", "yahoo_player_id")), sort(colnames(out)))
})

# Real rows: ESPN from the espn_nba_game_rosters release, NBA Stats from the nba_stats_rosters
# release, each pair from one season and team (read December 30, 2026).
name_alias_rows <- function() {
  data.frame(
    espn_team_id = c(7L, 5L, 6L, 10L, 3L, 8L, 8L, 9L),
    espn_athlete_id = c("1713", "1777", "2450", "2447", "6546", "6636", "2585629", "4065836"),
    espn_full_name = c(
      "Nene ", "Ronald Murray", "Didier Ilunga-Mbenga", "Vasileios Spanoulis", "Gustavo Alfonso Ayon",
      "Slava Kravtsov", "Luigi Datome", "Omari Rasulala Spellman"
    ),
    nba_player_id = c("2403", "2436", "2788", "2779", "202970", "203139", "203540", "1629016"),
    nba_player_name = c(
      "Nene", "Flip Murray", "DJ Mbenga", "Vassilis Spanoulis", "Gustavo Ayon", "Viacheslav Kravtsov",
      "Gigi Datome", "Omari Spellman"
    ),
    stringsAsFactors = FALSE
  )
}

name_alias_crosswalk <- function(rows) {
  espn <- data.frame(
    espn_team_id = rows$espn_team_id, team_abbreviation = "TM", espn_athlete_id = rows$espn_athlete_id,
    espn_full_name = rows$espn_full_name, espn_jersey = NA_character_, espn_position = NA_character_,
    espn_birth_date = NA_character_, stringsAsFactors = FALSE
  )
  stats <- data.frame(
    espn_team_id = rows$espn_team_id, nba_player_id = rows$nba_player_id,
    nba_player_name = rows$nba_player_name, nba_jersey_num = NA_character_, nba_position = NA_character_,
    nba_birth_date = NA_character_, stringsAsFactors = FALSE
  )
  fox <- data.frame(
    espn_team_id = integer(), fox_athlete_id = character(), fox_player = character(),
    fox_jersey = character(), fox_position_group = character(), stringsAsFactors = FALSE
  )
  .bb_assemble_player_crosswalk_nba(espn, stats, fox, season = 2025)
}

test_that("the eight players ESPN and NBA Stats name differently are paired by id", {
  skip_if_not_installed("stringdist")
  rows <- name_alias_rows()
  out <- name_alias_crosswalk(rows)
  expect_identical(out$espn_athlete_id, rows$espn_athlete_id)
  expect_identical(out$nba_player_id, rows$nba_player_id)
  expect_identical(out$nba_player_name, rows$nba_player_name)
  expect_identical(unique(out$match_method), "exact_name")
  expect_identical(out$player_name[2], "ronald murray")
})

test_that("a name alias belongs to its ids, not to the name", {
  skip_if_not_installed("stringdist")
  # ESPN 1966 is LeBron James: under that id "Ronald Murray" is not Flip Murray
  rows <- name_alias_rows()[2, ]
  rows$espn_athlete_id <- "1966"
  expect_identical(name_alias_crosswalk(rows)$match_method, "unmatched")
  # another team's player is never paired
  rows <- name_alias_rows()[2:3, ]
  rows$nba_player_id <- rev(rows$nba_player_id)
  rows$nba_player_name <- rev(rows$nba_player_name)
  expect_identical(name_alias_crosswalk(rows)$match_method, c("unmatched", "unmatched"))
})

# ---------------------------------------------------------------------------
# Live tests — call ESPN and stats.nba.com, so they need ESPN_TESTS=1 and
# NBA_STATS_TESTS=1; always skipped on CRAN and CI.
# ---------------------------------------------------------------------------

test_that("nba_team_crosswalk() returns a live hoopR_data tibble", {
  skip_on_cran()
  skip_on_ci()
  if (Sys.getenv("ESPN_TESTS") != "1") skip("ESPN_TESTS not set")
  skip_nba_stats_test()  # nba_teams() etc. call stats.nba.com
  out <- nba_team_crosswalk()
  skip_if(nrow(out) == 0, "nba_team_crosswalk() returned 0 rows at test time")
  expect_s3_class(out, "hoopR_data")
  expect_true("espn_team_id" %in% names(out))
  expect_gte(nrow(out), 28L)
})

test_that("nba_schedule_crosswalk() returns a live hoopR_data tibble", {
  skip_on_cran()
  skip_on_ci()
  if (Sys.getenv("ESPN_TESTS") != "1") skip("ESPN_TESTS not set")
  skip_nba_stats_test()  # nba_teams() etc. call stats.nba.com
  out <- nba_schedule_crosswalk()
  skip_if(nrow(out) == 0, "nba_schedule_crosswalk() returned 0 rows at test time")
  expect_s3_class(out, "hoopR_data")
  expect_true("espn_game_id" %in% names(out))
})

test_that("nba_player_crosswalk() returns a live hoopR_data tibble", {
  skip_if_not_installed("stringdist")
  skip_on_cran()
  skip_on_ci()
  if (Sys.getenv("ESPN_TESTS") != "1") skip("ESPN_TESTS not set")
  skip_nba_stats_test()  # nba_teams() etc. call stats.nba.com
  out <- nba_player_crosswalk()
  skip_if(
    nrow(out) == 0,
    "nba_player_crosswalk() returned 0 rows at test time"
  )
  expect_s3_class(out, "hoopR_data")
  expect_true("espn_athlete_id" %in% names(out))
})
