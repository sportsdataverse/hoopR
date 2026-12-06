## ncaa_possessions_canonical() against sportsdataverse-py's ncaa_possessions_canonical() on the same release rows
## (fixtures/pbp_canonical/README.md).

test_that("ncaa_possessions_canonical() gives sportsdataverse-py's columns and values", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  want <- .read_pbp_canonical("expected_ncaa_possessions_canonical")
  got <- ncaa_possessions_canonical(poss, pbp)
  added <- setdiff(names(want), c("contest_id", "poss_num"))
  expect_identical(names(got), c(setdiff(names(poss), added), added))
  expect_identical(as.character(got$contest_id), as.character(want$contest_id))
  expect_identical(as.numeric(got$poss_num), as.numeric(want$poss_num))
  .expect_like_py(got, want, added, "mbb")
  # the box is the offense's own, and every possession found its rows
  expect_true(all(!is.na(got$start_order_index)))
  expect_identical(got$points, 2L * got$fg2m + 3L * got$fg3m + got$ftm)
})

test_that("ncaa_possessions_canonical() runs twice, takes a data.table and checks its columns", {
  skip_if_not_installed("arrow")
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  got <- ncaa_possessions_canonical(poss, pbp)
  expect_identical(ncaa_possessions_canonical(got, pbp), got)
  expect_equal(as.data.frame(ncaa_possessions_canonical(data.table::as.data.table(poss), pbp)), got)
  expect_error(ncaa_possessions_canonical(poss[setdiff(names(poss), "poss_team")], pbp), "poss_team")
  expect_error(ncaa_possessions_canonical(poss, pbp[setdiff(names(pbp), "home_score")]), "home_score")
  wrong <- poss
  wrong$contest_id <- as.numeric(wrong$contest_id)
  expect_error(ncaa_possessions_canonical(wrong, pbp), "types\\s+differ")
  expect_no_warning(empty <- ncaa_possessions_canonical(poss[0, ], pbp[0, ]))
  expect_identical(names(empty), names(got))
})

test_that(".ncaa_filed_next_credit() credits only when every guard holds", {
  # A misses, B's defensive rebound filed under B's next possession: back to A; each guard alone stops it
  box_of <- function(team = "B", period = 1L, poss_num = 2L, missed = TRUE, dreb = 0L) {
    data.table::data.table(contest_id = c("c", "c"), poss_num = c(1L, poss_num), period = c(1L, period),
                           poss_team_first = c("A", team), missed = c(missed, FALSE), dreb = c(dreb, 0L),
                           dreb_next = c(0L, 1L))
  }
  expect_identical(.ncaa_filed_next_credit(box_of()), c(1L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(team = "A")), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(period = 2L)), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(poss_num = 3L)), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(missed = FALSE)), c(0L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of(dreb = 1L)), c(0L, 0L))
  # two rebounds credited at once; the last possession of a contest has no next one
  two <- box_of()
  two$dreb_next <- c(0L, 2L)
  expect_identical(.ncaa_filed_next_credit(two), c(2L, 0L))
  expect_identical(.ncaa_filed_next_credit(box_of()[1]), 0L)
})

test_that(".ncaa_filed_next_credit() reads the column it is given", {
  # the offensive rebounds filed under the next possession, the same guards
  box <- data.table::data.table(contest_id = c("c", "c"), poss_num = 1:2, period = c(1L, 1L),
                                poss_team_first = c("A", "B"), missed = c(TRUE, FALSE), dreb = c(0L, 0L),
                                dreb_next = c(0L, 1L), oreb_next = c(0L, 2L))
  expect_identical(.ncaa_filed_next_credit(box, "oreb_next"), c(2L, 0L))
  expect_identical(.ncaa_filed_next_credit(box), c(1L, 0L))
  box$dreb[1] <- 1L
  expect_identical(.ncaa_filed_next_credit(box, "oreb_next"), c(0L, 0L))
})

test_that("ncaa_possessions_canonical() counts no miss for a free throw with no result", {
  skip_if_not_installed("arrow")
  # 6388905 possession 100: its missed free throw (pbp row 844) is the miss its defensive rebound ends; with no
  # result it is no miss (sportsdataverse-py compares the null result as not made), so the rebound counts nowhere
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  dreb_100 <- function(p) {
    got <- ncaa_possessions_canonical(poss, p)
    got$dreb[as.character(got$contest_id) == "6388905" & got$poss_num == 100]
  }
  expect_identical(dreb_100(pbp), 1L)
  expect_identical(c(as.character(pbp$contest_id[844]), pbp$event_type[844]), c("6388905", "Free Throw"))
  pbp$event_result[844] <- NA
  expect_identical(dreb_100(pbp), 0L)
})

## contest 6388907's rows, by their place in the contest (as the function numbers them), and a possession's box
.at_6388907 <- function(pbp, order) which(as.character(pbp$contest_id) == "6388907")[order]
.box_6388907 <- function(poss, pbp, poss_num) {
  got <- ncaa_possessions_canonical(poss, pbp)
  got <- got[as.character(got$contest_id) == "6388907" & got$poss_num == poss_num, ]
  list(oreb = got$oreb, dreb = got$dreb, is_second_chance = got$is_second_chance)
}

test_that("ncaa_possessions_canonical() credits a filed-next offensive rebound after the rebounder's live miss", {
  skip_if_not_installed("arrow")
  # 6388907: Pepperdine's offensive rebound at 439, filed under UCLA's 109 after the free throws its "2ndchance" tag
  # says it led to, extends Pepperdine's 108 (sportsdataverse-py #1580)
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  at <- function(order) .at_6388907(pbp, order)
  oreb_108 <- function(p) .box_6388907(poss, p, 108)$oreb
  expect_identical(pbp$event_type[at(439)], "Offensive Rebound")
  expect_identical(oreb_108(pbp), 1L)
  expect_identical(oreb_108(pbp[-at(439), ]), 0L)
  # the same rebound logged twice: 108 has one live miss (430) to rebound, so it gains one, not two
  expect_identical(oreb_108(pbp[append(seq_len(nrow(pbp)), at(439), after = at(439)), ]), 1L)
  edit <- function(order, ...) {
    p <- pbp
    for (col in names(list(...))) p[[col]][at(order)] <- list(...)[[col]]
    p
  }
  # the last live miss before it UCLA's (Pepperdine's made free throw at 436 a UCLA missed jumper): not
  # Pepperdine's to extend
  expect_identical(oreb_108(edit(436, event_type = "Two Point Jumper", event_result = "missed",
                                 event_team = "UCLA", shot_value = 2L)), 0L)
  # a UCLA free throw 1 of 2 missed at 435 is a dead ball: the last live miss is still Pepperdine's
  expect_identical(oreb_108(edit(435, event_team = "UCLA", event_result = "missed")), 1L)
  # a miss with no team in between breaks the chain rather than being skipped
  expect_identical(oreb_108(edit(436, event_type = "Two Point Jumper", event_result = "missed",
                                 event_team = NA_character_, shot_value = 2L)), 0L)
  # UCLA's at 291 follows only a dead ball (free throw 1 of 2 at 283; 73's live misses are rebounded): refused,
  # until 283 is a live 1 of 1
  expect_identical(.box_6388907(poss, pbp, 73)$oreb, 2L)
  expect_identical(.box_6388907(poss, edit(283, ft_attempts = 1L), 73)$oreb, 3L)
})

test_that("ncaa_possessions_canonical() sends a lone filed-next offensive rebound on to the rebounder's", {
  skip_if_not_installed("arrow")
  # 6388907 without UCLA's rows 440-441: 109 is Pepperdine's rebound row alone, so the rebound and the second chance
  # go to Pepperdine's 110, not 108
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  split <- pbp[-.at_6388907(pbp, 440:441), ]
  expect_identical(c(.box_6388907(poss, pbp, 108)$oreb, .box_6388907(poss, pbp, 110)$oreb), c(1L, 0L))
  expect_identical(.box_6388907(poss, split, 108), list(oreb = 0L, dreb = 0L, is_second_chance = FALSE))
  expect_identical(.box_6388907(poss, split, 110)[c("oreb", "is_second_chance")],
                   list(oreb = 1L, is_second_chance = TRUE))
})

test_that("ncaa_possessions_canonical() gives a possession both filed-next rebounds", {
  skip_if_not_installed("arrow")
  # 6388907: a UCLA defensive rebound filed in 109 just after Pepperdine's offensive rebound at 439 ends 108 too; both
  # credits read 108's box before either is added
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  i <- .at_6388907(pbp, 439)
  board <- pbp[i, ]
  board$event_type <- "Defensive Rebound"
  board$event_team <- "UCLA"
  both <- rbind(pbp[seq_len(i), ], board, pbp[-seq_len(i), ])
  base <- .box_6388907(poss, pbp, 108)
  got <- .box_6388907(poss, both, 108)
  expect_identical(got, modifyList(base, list(dreb = base$dreb + 1L)))
})
