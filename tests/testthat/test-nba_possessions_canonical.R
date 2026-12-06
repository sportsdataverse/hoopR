## nba_possessions_canonical() against sportsdataverse-py's nba_possessions_canonical() on the same release rows
## (fixtures/pbp_canonical/README.md).

test_that("nba_possessions_canonical() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  for (league in c("nba", "wnba")) {
    poss <- .read_pbp_canonical(paste0(league, "_possessions"))
    pbp <- .read_pbp_canonical(paste0(league, "_pbp"))
    want <- .read_pbp_canonical(paste0("expected_nba_possessions_canonical_", league))
    got <- nba_possessions_canonical(poss, pbp)
    added <- setdiff(names(want), c("game_id", "start_order_index"))
    expect_identical(names(got), c(names(poss), added), label = paste("columns", league))
    expect_identical(as.numeric(got$start_order_index), as.numeric(want$start_order_index))
    .expect_like_py(got, want, added, league)
  }
})

test_that("nba_possessions_canonical() runs twice, fills the WNBA's missing columns and checks its input", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("nba_possessions")
  pbp <- .read_pbp_canonical("nba_pbp")
  got <- nba_possessions_canonical(poss, pbp)
  expect_identical(got[names(poss)], poss)
  expect_identical(nba_possessions_canonical(got, pbp), got)
  expect_equal(as.data.frame(nba_possessions_canonical(data.table::as.data.table(poss), pbp)), got)
  # the WNBA release has no seconds_to_first_shot, is_transition or is_garbage_time: typed NA, before the added
  fill <- c("seconds_to_first_shot", "is_transition", "is_garbage_time")
  bare <- nba_possessions_canonical(poss[setdiff(names(poss), fill)], pbp)
  expect_identical(names(bare)[seq(ncol(poss) - 2L, length.out = 3)], fill)
  expect_true(is.double(bare$seconds_to_first_shot) && is.logical(bare$is_transition) && all(is.na(bare$is_transition)))
  expect_identical(bare$duration_seconds, got$duration_seconds)
  # without the off/def slots there are no off/def ids
  noslots <- poss[setdiff(names(poss), c(paste0("off_player_", 1:5), paste0("def_player_", 1:5)))]
  expect_false("off_player_1_id" %in% names(nba_possessions_canonical(noslots, pbp)))
  expect_error(nba_possessions_canonical(poss[setdiff(names(poss), "offense_team_id")], pbp), "offense_team_id")
  expect_error(nba_possessions_canonical(poss, pbp[setdiff(names(pbp), "seconds_remaining")]), "seconds_remaining")
  wrong <- poss
  wrong$game_id <- as.numeric(wrong$game_id)
  if (!identical(class(wrong$game_id), class(pbp$game_id))) {
    expect_error(nba_possessions_canonical(wrong, pbp), "types differ")
  }
  overlap <- poss
  overlap$end_order_index[1] <- overlap$end_order_index[1] + 5
  expect_error(nba_possessions_canonical(overlap, pbp), "same\\s+order_index")
  expect_no_warning(empty <- nba_possessions_canonical(poss[0, ], pbp))
  expect_identical(names(empty), names(got))
  expect_identical(vapply(empty, typeof, ""), vapply(got, typeof, ""))
})

test_that("nba_possessions_canonical() counts only the offense's assisted baskets", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("nba_possessions")
  pbp <- .read_pbp_canonical("nba_pbp")
  got <- nba_possessions_canonical(poss, pbp)
  i <- which(got$is_assisted %in% TRUE)[1]
  inside <- pbp$game_id == poss$game_id[i] & pbp$order_index >= poss$start_order_index[i] &
    pbp$order_index <= poss$end_order_index[i] & trimws(pbp$action_type) %in% "Made Shot"
  # the same baskets, credited to the defense
  pbp$team_id[inside] <- poss$defense_team_id[i]
  moved <- nba_possessions_canonical(poss, pbp)
  expect_false(moved$is_assisted[i])
  expect_identical(moved$is_assisted[-i], got$is_assisted[-i])
})

test_that("nba_possessions_canonical() skips a possession without an order range", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("nba_possessions")
  pbp <- .read_pbp_canonical("nba_pbp")
  got <- nba_possessions_canonical(poss, pbp)
  # the last possession of two periods: no successor in the period, so every other row is unchanged
  last <- aggregate(start_order_index ~ game_id + period, poss, max)
  last <- last[order(last$game_id, last$period), ][1:2, ]
  hit <- paste(poss$game_id, poss$period, poss$start_order_index) %in% paste(last$game_id, last$period, last$start_order_index)
  nulled <- poss
  nulled$start_order_index[hit] <- NA
  nulled$end_order_index[hit] <- NA
  moved <- nba_possessions_canonical(nulled, pbp)
  expect_identical(sum(hit), 2L)
  expect_true(all(is.na(moved$duration_seconds[hit])) && all(is.na(moved$is_assisted[hit])))
  keep <- setdiff(names(got), c("start_order_index", "end_order_index"))
  expect_equal(moved[!hit, keep], got[!hit, keep], ignore_attr = TRUE)
})
