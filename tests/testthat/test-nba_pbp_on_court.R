# The players on court in `nba_pbp()` on whole saved games, against sportsdataverse-py's
# lineups for the same payloads. Offline: see fixtures/on_court/README.md.

on_court_file <- function(name) testthat::test_path("fixtures", "on_court", name)

on_court_game <- function(game_id, env = parent.frame()) {
  testthat::skip_if_not(dir.exists(on_court_file("")), "fixtures/on_court is not in the built tarball")
  testthat::local_mocked_bindings(
    request_with_proxy = function(url, params, ...) {
      jsonlite::fromJSON(gzfile(on_court_file(paste0(game_id, "_", basename(url), ".json.gz"))))
    },
    .package = "hoopR", .env = env
  )
  x <- as.data.frame(suppressMessages(nba_pbp(game_id = game_id)))
  expect_gt(nrow(x), 300)
  x
}

on_court_sides <- list(v = paste0("away_player", 1:5), h = paste0("home_player", 1:5))

# Rows where the player who acts is not one of his team's five. A technical foul or an
# ejection can be a player's on the bench.
off_court <- function(x) {
  acts <- x$action_type %in% c("Foul", "Free Throw", "Made Shot", "Missed Shot", "Rebound", "Turnover") &
    !grepl("technical|T\\.FOUL", paste(x$sub_type, x$description), ignore.case = TRUE) &
    x$location %in% names(on_court_sides) & x$person_id > 0 & x$person_id < 1610612000
  on <- vapply(which(acts), function(i) x$person_id[i] %in% unlist(x[i, on_court_sides[[x$location[i]]]]), logical(1))
  expect_gt(length(on), 200)
  x[which(acts)[!on], c("period", "clock", "description")]
}

expect_same_players <- function(x, game_id, source) {
  want <- utils::read.csv(gzfile(on_court_file(paste0(game_id, "_", source, ".csv.gz"))))
  want <- want[match(x$action_id, want$action_id), ]
  # a substitution's own row has the lineup after it here and before it in Python
  rows <- x$action_type != "Substitution"
  for (side in on_court_sides) {
    got <- t(apply(as.matrix(x[rows, side]), 1, sort, na.last = TRUE))
    expect_equal(unname(got), unname(as.matrix(want[rows, side])))
  }
}

test_that("every player who acts is on court, a foul and a substitution at one time included", {
  for (game_id in c("0021801162", "0021700234", "2022400003")) {
    x <- on_court_game(game_id)
    expect_equal(nrow(off_court(x)), 0, info = game_id)
    expect_same_players(x, game_id, "rotation")
    # there is something to settle: fouls that share their time with the team's substitution
    subs <- x[x$action_type == "Substitution", ]
    tied <- x$action_type == "Foul" & paste(x$period, x$clock, x$team_id) %in% paste(subs$period, subs$clock, subs$team_id)
    expect_gt(sum(tied), 5)
  }
})

test_that("a rotation that does not cover the game gives way to the substitutions", {
  for (game_id in c("0021500101")) {
    x <- on_court_game(game_id)
    expect_equal(nrow(off_court(x)), 0, info = game_id)
    expect_same_players(x, game_id, "substitutions")
  }
})

test_that("the substitutions alone give the rotation's players", {
  testthat::local_mocked_bindings(.oncourt_rotation_covers_game = function(...) FALSE)
  x <- on_court_game("0021801162")
  expect_equal(nrow(off_court(x)), 0)
  expect_same_players(x, "0021801162", "rotation")
})

test_that("the assist, steal, block and incoming player are on the right team", {
  x <- on_court_game("0021700234")
  same <- x$action_type %in% c("Made Shot", "Substitution") & !is.na(x$player2_id)
  expect_gt(sum(same), 40)
  expect_equal(x$player2_team_id[same], as.character(x$team_id[same]))
  steal <- x$action_type == "Turnover" & !is.na(x$player2_id)
  block <- x$action_type == "Missed Shot" & !is.na(x$player3_id)
  expect_gt(sum(steal) + sum(block), 5)
  expect_true(all(x$player2_team_id[steal] != x$team_id[steal]))
  expect_true(all(x$player3_team_id[block] != x$team_id[block]))
})

test_that("without a rotation or a box score the on-court columns are there and NA", {
  testthat::skip_if_not(dir.exists(on_court_file("")), "fixtures/on_court is not in the built tarball")
  testthat::local_mocked_bindings(request_with_proxy = function(url, params, ...) {
    if (basename(url) != "playbyplayv3") stop("no answer")
    jsonlite::fromJSON(gzfile(on_court_file("0021801162_playbyplayv3.json.gz")))
  })
  x <- as.data.frame(suppressMessages(nba_pbp(game_id = "0021801162")))
  expect_gt(nrow(x), 300)
  expect_true(all(is.na(x[unlist(on_court_sides)])))
})

test_that("the version 2 inference gives the same players away from a substitution", {
  x <- on_court_game("0021801162")
  y <- as.data.frame(suppressMessages(.players_on_court(x[!names(x) %in% unlist(on_court_sides)])))
  expect_identical(y$event_num, x$event_num)
  expect_false(anyNA(y[unlist(on_court_sides)]))
  # it changes the lineup row by row; the rotation changes it at one clock time
  time <- paste(x$period, x$clock)
  apart <- which(!time %in% time[x$action_type == "Substitution"])
  expect_gt(length(apart), 200)
  same <- vapply(apart, function(i) setequal(unlist(y[i, unlist(on_court_sides)]), unlist(x[i, unlist(on_court_sides)])), NA)
  expect_true(all(same))
})
