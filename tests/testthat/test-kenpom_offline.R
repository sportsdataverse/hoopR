# The kp_*() functions on real KenPom pages (fixtures/kenpom, see its README). The expected
# values are read off the saved pages, not off hoopR's own output.

local_kenpom <- function(env = parent.frame()) {
  local_http_fixtures(env, dir = "kenpom")
  withr::local_envvar(KP_USER = "offline@example.com", KP_PW = "offline", .local_envir = env)
  testthat::local_mocked_bindings(.kp_pause = function() invisible(), .package = "hoopR", .env = env)
}

test_that("every KenPom function returns its documented columns from the real page", {
  skip_on_cran()
  local_kenpom()
  calls <- alist(
    kp_arenas = kp_arenas(2025),
    kp_box = kp_box(1097, 2025),
    kp_coach_history = kp_coach_history("Jon Scheyer"),
    kp_conf = kp_conf(2025, "ACC"),
    kp_confhistory = kp_confhistory("ACC"),
    kp_confstats = kp_confstats(2025),
    kp_efficiency = kp_efficiency(2025, 2025),
    kp_fanmatch = kp_fanmatch("2025-02-01"),
    kp_foul_trouble = kp_foul_trouble(2025, 2025),
    kp_fourfactors = kp_fourfactors(2025, 2025),
    kp_game_attrs = kp_game_attrs(2025, "Excitement"),
    kp_gameplan = kp_gameplan("Duke", 2025),
    kp_hca = kp_hca(),
    kp_height = kp_height(2025, 2025),
    kp_kpoy = kp_kpoy(2025),
    kp_officials = kp_officials(2025),
    kp_player_career = suppressWarnings(kp_player_career(51234)),
    kp_playerstats = kp_playerstats("eFG", year = 2025),
    kp_pointdist = kp_pointdist(2025, 2025),
    kp_pomeroy_archive_ratings = kp_pomeroy_archive_ratings("2025-02-01"),
    kp_pomeroy_ratings = kp_pomeroy_ratings(2025, 2025),
    kp_program_ratings = kp_program_ratings(),
    kp_referee = kp_referee(714294, 2025),
    kp_team_depth_chart = kp_team_depth_chart("Duke", 2025),
    kp_team_history = kp_team_history("Duke"),
    kp_team_lineups = kp_team_lineups("Duke", 2025),
    kp_team_player_stats = kp_team_player_stats("Duke", 2025),
    kp_team_players = kp_team_players("Duke", 2025),
    kp_team_schedule = kp_team_schedule("Duke", 2025),
    kp_trends = kp_trends(),
    kp_winprob = kp_winprob(3577, 2025)
  )
  documented <- hoopR::return_columns
  for (fn in names(calls)) {
    out <- eval(calls[[fn]])
    frames <- if (is.data.frame(out)) list(only = out) else out
    want <- documented[documented$fn == fn, ]
    want$component[is.na(want$component) | !nzchar(want$component)] <- "only"
    expect_setequal(names(frames), unique(want$component))
    for (part in names(frames)) {
      label <- paste(fn, part)
      expect_gt(nrow(frames[[part]]), 0, label = label)
      expect_identical(names(frames[[part]]), want$col_name[want$component == part], label = label)
    }
  }
})

test_that("kp_efficiency() reads each rating from its own column", {
  skip_on_cran()
  local_kenpom()
  x <- kp_efficiency(2025, 2025)
  alabama <- x[x$team == "Alabama", ]
  # Off. Rating 126.8 (4), raw 118.4 (9); Def. 96.5 (28), raw 106.2 (175); Tempo 75.3 (1), raw 76.1 (1)
  expect_equal(unlist(alabama[c("adj_o", "adj_o_rk", "raw_o", "raw_o_rk")], use.names = FALSE), c(126.8, 4, 118.4, 9))
  expect_equal(unlist(alabama[c("adj_d", "adj_d_rk", "raw_d", "raw_d_rk")], use.names = FALSE), c(96.5, 28, 106.2, 175))
  expect_equal(unlist(alabama[c("adj_t", "adj_t_rk", "raw_t", "raw_t_rk")], use.names = FALSE), c(75.3, 1, 76.1, 1))
  expect_equal(
    unlist(alabama[c("avg_poss_length_off", "avg_poss_length_off_rk", "avg_poss_length_def", "avg_poss_length_def_rk")],
           use.names = FALSE),
    c(14.9, 4, 16.7, 15)
  )
  expect_equal(alabama$ncaa_seed, 2)
  expect_identical(x$adj_t_rk, sort(x$adj_t_rk))
})

test_that("kp_team_history() and kp_coach_history() split ranks from values", {
  skip_on_cran()
  local_kenpom()
  team <- kp_team_history("Duke")
  coach <- kp_coach_history("Jon Scheyer")
  row <- team[team$year == 2026, ]
  expect_equal(row$team_rk, 3)       # "7/3": preseason 7, final 3
  expect_equal(row$coach, "Jon Scheyer")
  expect_equal(row$ncaa_seed, 1)
  expect_equal(row$team_finish, "E8")
  expect_equal(c(row$wl, row$wl_conf), c("35-3", "17-1"))
  # "43.5100" is 43.5, rank 100
  expect_equal(c(row$off_fg_3a_pct, row$off_fg_3a_pct_rk), c(43.5, 100))
  expect_equal(c(row$def_or_pct, row$def_or_pct_rk), c(25.2, 10))
  expect_equal(c(row$foul2partic_pct, row$foul2partic_pct_rk), c(26.7, 147))
  # the same seasons seen from the coach's page
  shared <- setdiff(names(team), "coach")
  both <- merge(team[c("year", "adj_o")], coach[c("year", "adj_o")], by = "year")
  expect_gt(nrow(both), 0)
  expect_identical(both$adj_o.x, both$adj_o.y)
  expect_identical(coach$team, rep("Duke", nrow(coach)))
  expect_setequal(shared, setdiff(names(coach), "coach"))
})

test_that("player tables keep each statistic in its column and whole ranks", {
  skip_on_cran()
  local_kenpom()
  flagg <- kp_team_players("Duke", 2025)
  flagg <- flagg[flagg$player == "Cooper Flagg", ]
  expect_equal(c(flagg$or_pct, flagg$dr_pct, flagg$a_rate), c(5.5, 21.4, 26.8))
  expect_equal(c(flagg$o_rtg, flagg$o_rtg_rk), c(123, 140))
  expect_equal(c(flagg$blk_pct, flagg$blk_pct_rk), c(4.9, 200))
  expect_equal(c(flagg$ft_pct, flagg$ft_pct_rk, flagg$fg_3_pct, flagg$fg_3_pct_rk), c(0.84, 172, 0.385, 332))
  expect_true(is.na(flagg$fg_2_pct_rk))
  expect_equal(c(flagg$ftm, flagg$fta, flagg$s, flagg$player_id), c(179, 213, 37, 56054))

  expanded <- kp_team_player_stats("Duke", 2025)
  conf <- expanded$conference_games
  expect_equal(c(conf$dr_pct, conf$dr_pct_rk, conf$ft_rate, conf$ft_rate_rk), c(21, 10, 45.3, 10))
  expect_equal(c(conf$min_pct, conf$min_pct_rk), c(77.6, 22))
  expect_equal(conf$group_rank, "Conference Rank")
})

test_that("kp_box() reads the box score with the fouls-drawn column on the page", {
  skip_on_cran()
  local_kenpom()
  box <- kp_box(1097, 2025)
  expect_equal(box$linescore$t, c(72, 75))
  expect_equal(box$away_team$player, c("Cooper Flagg", "Kon Knueppel", "Tyrese Proctor"))
  # the most valuable player's cell adds "MVP" under the name
  expect_equal(box$home_team$player[[1]], "Dajuan Harris")
  expect_equal(unique(box$home_team$team), "Kansas")
  knueppel <- box$away_team[2, ]
  expect_equal(c(knueppel$pts, knueppel$fgm_3, knueppel$fga_3, knueppel$pf), c(11, 0, 8, 2))
  expect_equal(box$officials$official_id, c("714742", "714277", "75187"))
})

test_that("kp_team_lineups() reads the lineups the page draws", {
  skip_on_cran()
  local_kenpom()
  x <- kp_team_lineups("Duke", 2025)
  expect_equal(x$min_pct[1:3], c(0.378, 0.053, 0.049))
  expect_equal(paste(x$pg_player_first_name, x$pg_player_last_name)[[1]], "Kon Knueppel")
  expect_equal(c(x$c_number[[1]], x$c_wgt[[1]]), c(9, 250))
  # the last row is the share of minutes with an unknown lineup
  expect_equal(x$pg_player_first_name[[nrow(x)]], "UNKNOWN")
  expect_true(all(is.na(x[nrow(x), c("pg_number", "c_player_first_name", "c_number")])))
})

test_that("percentages, seeds and names are read whole", {
  skip_on_cran()
  local_kenpom()
  archive <- kp_pomeroy_archive_ratings("2025-02-01")
  expect_equal(archive$team[1:2], c("Houston", "Auburn"))   # "Houston 1 2nd", "Auburn 1 F4"
  expect_equal(archive$ncaa_seed[1:2], c(1, 1))
  trends <- kp_conf(2025, "ACC")$WinningTrends
  expect_equal(trends$value[1:2], c(62.8, 20))
  expect_false(anyNA(kp_confstats(2025)[c("close", "blowouts")]))
  expect_false(any(grepl("[0-9]", kp_officials(2025)$official_name)))
})

test_that("kp_teamstats() reads the offensive page by label", {
  skip_on_cran()
  local_kenpom()
  # the defensive page was never captured, so read the offensive one directly
  hit <- http_fixture_index("kenpom")[["https://kenpom.com/teamstats.php?y=2025&od=o"]]
  path <- testthat::test_path("fixtures", "kenpom", hit$file)
  page <- rvest::read_html(rawToChar(memDecompress(readBin(path, "raw", file.size(path)), "gzip")))
  x <- .kp_teamstats_table(page, "Off", "AdjO")
  expect_equal(x$Team[[1]], "North Dakota St.")
  # NST% 6.8 (107), then two-point distance 5.1 (45), which is skipped, then A% 55.2 (96)
  expect_equal(c(x$Off.NonStl.Pct[[1]], x$Off.NonStl.Pct.Rk[[1]]), c(6.8, 107))
  expect_equal(c(x$Off.A.Pct[[1]], x$Off.A.Pct.Rk[[1]]), c(55.2, 96))
  expect_equal(c(x$Off.FG_3A.Pct[[1]], x$Off.FG_3A.Pct.Rk[[1]]), c(53.6, 2))
  expect_equal(c(x$AdjO[[1]], x$AdjO.Rk[[1]]), c(115.4, 56))
})

test_that("a page laid out differently stops the function instead of shifting columns", {
  page <- rvest::minimal_html("<table id='player-table'><thead><tr><th></th><th>Coach</th></tr></thead><tr><td>1</td><td>x</td></tr></table>")
  expect_error(.kp_history_table(page, "Coach"), "page\\s+layout\\s+has\\s+changed")
  expect_error(.kp_column(data.frame(a = 1), "3P%", "A%"), "page\\s+layout\\s+has\\s+changed")
  expect_error(.kp_page_json(page, "lineups"), "layout\\s+has\\s+changed")
})
