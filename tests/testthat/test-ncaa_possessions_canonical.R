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
  # a miss with no team in between breaks the chain rather than being skipped, a dead-ball one too
  expect_identical(oreb_108(edit(435, event_result = "missed", event_team = NA_character_)), 0L)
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

## a possession's oreb from the box alone (no join with the possessions given)
.pbox_oreb <- function(pbp, poss_num) {
  box <- .ncaa_possession_box(pbp)
  box$oreb[as.character(box$contest_id) == "6388907" & box$poss_num == poss_num]
}

test_that("ncaa_possessions_canonical() moves a filed-next offensive rebound onward only when every guard holds", {
  skip_if_not_installed("arrow")
  # 6388907 split as above (109 the rebound row alone): each broken guard keeps the rebound in 108
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  at <- function(order) .at_6388907(pbp, order)
  split <- pbp[-at(440:441), ]
  expect_identical(c(.pbox_oreb(split, 108), .pbox_oreb(split, 110)), c(0L, 1L))
  later <- as.character(split$contest_id) == "6388907" & split$poss_num >= 110
  in_110 <- as.character(split$contest_id) == "6388907" & split$poss_num == 110
  # the possession after in another period, numbered past +2, or the other team's
  p <- split
  p$period[later] <- 3L
  expect_identical(.pbox_oreb(p, 108), 1L)
  p <- split
  p$poss_num[later] <- p$poss_num[later] + 1L
  expect_identical(.pbox_oreb(p, 108), 1L)
  p <- split
  p$poss_team[in_110] <- "UCLA"
  expect_identical(.pbox_oreb(p, 108), 1L)
  # 109 with a UCLA turnover of its own instead of rows 440-441
  p <- pbp
  p$event_type[at(440)] <- "Turnover"
  p$event_result[at(440)] <- NA
  p$shot_value[at(440)] <- NA
  expect_identical(.pbox_oreb(p[-at(441), ], 108), 1L)
  # 109 with UCLA's jumper at 440 kept but its shot_value unknown (outside fg2a/fg3a, still a shot of its own)
  p <- pbp
  p$shot_value[at(440)] <- NA
  expect_identical(.pbox_oreb(p[-at(441), ], 108), 1L)
})

test_that("ncaa_possessions_canonical() moves two rebounds onward in a row as sportsdataverse-py does", {
  skip_if_not_installed("arrow")
  # the season's two chains: a possession that hands its rebound on two places also takes one from two before.
  # 6484063 (2026): 60 to 62 to 64; 6647039 (2027): 120 to 122 to 124
  poss <- .read_pbp_canonical("possessions_chain")
  want <- .read_pbp_canonical("expected_ncaa_possessions_canonical_chain")
  got <- ncaa_possessions_canonical(poss, .read_pbp_canonical("possessions_chain_pbp"))
  expect_identical(as.character(got$contest_id), as.character(want$contest_id))
  expect_identical(as.numeric(got$poss_num), as.numeric(want$poss_num))
  .expect_like_py(got, want, setdiff(names(want), c("contest_id", "poss_num")), "chain")
  oreb <- function(contest, at) got$oreb[got$contest_id == contest & got$poss_num %in% at]
  expect_identical(oreb("6484063", c(62, 64)), c(1L, 4L))
  expect_identical(oreb("6647039", c(122, 124)), c(1L, 1L))
})

test_that("ncaa_possessions_canonical() does not depend on the contests being together or first", {
  skip_if_not_installed("arrow")
  # the box orders the rows only when they need it: contests interleaved give the values of contests in turn
  poss <- .read_pbp_canonical("possessions_mbb")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  mixed <- pbp[order(stats::ave(seq_len(nrow(pbp)), pbp$contest_id, FUN = seq_along)), ]
  expect_false(identical(mixed$contest_id, pbp$contest_id))
  expect_identical(ncaa_possessions_canonical(poss, mixed), ncaa_possessions_canonical(poss, pbp))
})

test_that("ncaa_possessions_canonical() floors the offensive rebound cap at zero", {
  skip_if_not_installed("arrow")
  # 108 with two offensive rebounds of its own and one live miss: nothing left to rebound, so the credit is 0 (not -1)
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  i <- .at_6388907(pbp, 431)
  more <- pbp[c(i, i), ]
  more$event_type <- "Offensive Rebound"
  more$event_team <- "Pepperdine"
  expect_identical(.pbox_oreb(rbind(pbp[seq_len(i), ], more, pbp[-seq_len(i), ]), 108), 2L)
})

test_that("ncaa_possessions_canonical() keeps an offense's own offensive rebound in its possession", {
  skip_if_not_installed("arrow")
  # without Pepperdine's 439, UCLA's own offensive rebound (441, after UCLA's miss at 440) stays in UCLA's 109
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  at <- function(order) .at_6388907(pbp, order)
  pbp$event_type[at(441)] <- "Offensive Rebound"
  pbp$event_team[at(441)] <- "UCLA"
  own <- pbp[-at(439), ]
  expect_identical(c(.pbox_oreb(own, 108), .pbox_oreb(own, 109)), c(0L, 1L))
})

test_that("ncaa_possessions_canonical() reads factor free-throw numbers as numbers", {
  skip_if_not_installed("arrow")
  pbp <- .read_pbp_canonical("possessions_mbb_pbp")
  pbp$event_team[.at_6388907(pbp, 435)] <- "UCLA"
  pbp$event_result[.at_6388907(pbp, 435)] <- "missed"
  as_factor <- pbp
  as_factor$ft_number <- factor(as_factor$ft_number)
  as_factor$ft_attempts <- factor(as_factor$ft_attempts)
  expect_identical(.pbox_oreb(as_factor, 108), .pbox_oreb(pbp, 108))
  expect_identical(.pbox_oreb(pbp, 108), 1L)
})
