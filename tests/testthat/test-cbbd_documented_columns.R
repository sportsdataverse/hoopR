# The CBBD 1.35.0 wrappers against data-raw/return_columns.csv, on recorded responses.
# Hand-written, so not in test-cbbd_offline.R: generate_tests.R rewrites that file.

# The recorded date has no betting lines, so upstream sent `market: null` for
# every game.
test_that("CBBD 1.35.0 wrappers return exactly their documented columns", {
  skip_on_cran()
  local_http_fixtures()
  documented <- function(fn, component = NA_character_) {
    return_columns$col_name[return_columns$fn == fn & return_columns$component %in% component]
  }

  x <- suppressMessages(cbbd_games_schedule(date = "2025-03-20"))
  expect_setequal(names(x), documented("cbbd_games_schedule"))
  expect_true(all(is.na(x$market_total)))
  expect_type(x$market_total, "double")
  expect_type(x$market_provider, "character")

  x <- suppressMessages(cbbd_games_pregame_features(season = 2025, team_id = 72))
  expect_setequal(names(x), documented("cbbd_games_pregame_features"))
  x <- suppressMessages(cbbd_players_search(search_term = "Flagg"))
  expect_setequal(names(x), documented("cbbd_players_search"))

  x <- suppressMessages(cbbd_games_preview(game_id = 373256))
  for (component in names(x)) {
    expect_setequal(names(x[[component]]), documented("cbbd_games_preview", component))
  }
})
