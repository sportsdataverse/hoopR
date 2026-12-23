#' **How the winner won it: a basketball game story in points**
#'
#' @description
#' Turns the play-by-play and box scores of one or many games into six tidy
#' frames that explain the result: the winner's edges in points, the play that
#' swung the game, the score by period, each side's longest unanswered run and
#' each side's leading scorer. `nba_game_story()` reads NBA games and
#' `mbb_game_story()` men's college games. They return the same frames, column
#' for column, as sportsdataverse-py's `nba_game_story()` (the play id is
#' character here), and a parity test replays that function's output on real
#' games.
#'
#' **Accounting** edges split the margin exactly into the four factors. Each
#' side's parts are priced with the game's own two team rows pooled (not the
#' league), and with one possession count for both sides: the mean of the two
#' box estimates `FGA - OREB + TOV + w * FTA` (`w` 0.44 in the NBA, 0.475 in
#' college). With `RC` = own OREB + the other side's DREB,
#' `c = g_ppp / (1 - g_tov)` and every `g_` the game's pooled rate:
#'
#' * `shooting` = `2*FGM + 3PM - 2*g_efg*FGA + c*g_orb*(RC - g_rc_per_fga*FGA)`
#' * `turnovers` = `(g_tov*P - TOV) * c`
#' * `rebounding` = `(OREB - g_orb*RC) * c`
#' * `free_throws` = `pts - g_ppp*P` less the other three.
#'
#' A side's four parts add up to `pts - g_ppp*P`, so the winner's less the
#' loser's is the margin. A game where either side lacks one of those counts
#' gets no accounting edges (never a partial sum). `TOV` is
#' `total_turnovers` (team turnovers included), else `turnovers`.
#'
#' **Split** edges are the box's points: `three_pt_points` (3 x 3PM),
#' `points_off_turnovers`, `fast_break_points` and `points_in_paint` (winner
#' less loser). A box without a count's column drops that edge.
#'
#' The moment is the play with the largest absolute `wp_delta` (earliest on
#' ties). Without one, it is the winner's first score after the last play it
#' was level or behind after, so the winner leads on every play from there to
#' the end (a score correction is not a score). sportsdataverse-py scores
#' plays without `wp_delta` with its own in-game win-probability model; hoopR
#' does not ship that model, so pass `wp_delta` in `pbp` for the largest swing.
#' The top performer is the side's leading scorer (ties: assists plus
#' rebounds, then the smaller id).
#'
#' The periods are rebuilt from the running score, so `periods_agree` is
#' `FALSE` when the plays end on another score than the box's final.
#'
#' @param pbp The plays of one or many games, as returned by [load_nba_pbp()]
#'   or [load_mbb_pbp()] (a `data.frame`, tibble or `data.table`). Needs
#'   `game_id`, `id`, `game_play_number`, `period_number`,
#'   `clock_display_value`, `team_id`, `text`, `home_score` and `away_score`;
#'   `wp_delta` (the home win probability after the play less before it) and
#'   `season` are used where present.
#'   Each game's plays are read in `order_index` order (the corrected play
#'   order the releases carry) where every play of the game has a distinct
#'   one, else in `game_play_number` order.
#' @param team_box The games' team box scores, as returned by
#'   [load_nba_team_box()] or [load_mbb_team_box()]. Needs `game_id`,
#'   `team_id`, `team_home_away` and `team_score`; a game needs both rows. The
#'   counts (`field_goals_made`, `field_goals_attempted`,
#'   `three_point_field_goals_made`, `free_throws_attempted`,
#'   `offensive_rebounds`, `defensive_rebounds`, `total_turnovers` or
#'   `turnovers`), the splits (`turnover_points`, `fast_break_points`,
#'   `points_in_paint`) and `season` are used where present.
#' @param player_box The games' player box scores, as returned by
#'   [load_nba_player_box()] or [load_mbb_player_box()]. Needs `game_id`,
#'   `team_id`, `athlete_id`, `athlete_display_name`, `points`, `assists` and
#'   `rebounds`; players with `did_not_play` `TRUE` are left out.
#' @param regulation_periods `NULL` (the default) for the league's rule, 4
#'   quarters in the NBA and 2 halves in men's college basketball; or one
#'   count, 2 or 4, for every game.
#'
#' @return A named list of six tibbles, each sorted by `game_id`. A game
#'   without exactly one home and one away team row is dropped; a game
#'   without plays has no `periods`, `runs` or `moment` rows. Rows of any input without a `game_id` are dropped
#'   with a warning. Ids are R integers except the play id, which is character
#'   (college play ids pass 2^53), as in [load_mbb_pbp()].
#'
#'   `summary`: one row per game.
#'
#'    |col_name       |type      |description |
#'    |:--------------|:---------|:-----------|
#'    |game_id        |integer   |The game's ESPN game id. |
#'    |home_team_id   |integer   |Home team's ESPN team id. |
#'    |away_team_id   |integer   |Away team's ESPN team id. |
#'    |home_score     |integer   |Home team's final score from the team box. |
#'    |away_score     |integer   |Away team's final score from the team box. |
#'    |winner_team_id |integer   |Winning team's id; `NA` on a tie. |
#'    |loser_team_id  |integer   |Losing team's id; `NA` on a tie. |
#'    |margin         |integer   |Winner's final score less the loser's. |
#'    |decided        |logical   |`TRUE` when the game has a winner. |
#'    |periods_agree  |logical   |`TRUE` when the period sums (from the running score) equal the box's final; `FALSE` flags plays that end on another score. |
#'    |n_periods      |integer   |Periods played, overtimes included. |
#'    |overtime       |logical   |`TRUE` when the game went past regulation. |
#'
#'   `edges`: one row per game and edge, ranked.
#'
#'    |col_name       |type      |description |
#'    |:--------------|:---------|:-----------|
#'    |game_id        |integer   |The game's ESPN game id. |
#'    |winner_team_id |integer   |Winning team's id (`NA` on a tie). |
#'    |loser_team_id  |integer   |Losing team's id (`NA` on a tie). |
#'    |edge           |character |Edge name. Accounting: `shooting`, `turnovers`, `rebounding`, `free_throws`. Splits: `three_pt_points`, `points_off_turnovers`, `fast_break_points`, `points_in_paint`. |
#'    |kind           |character |`accounting` for the four parts that add up to the margin, `split` for the box's overlapping point cuts. |
#'    |unit           |character |Always `points`. |
#'    |winner_value   |double    |Winner's points from the edge (`NA` where its box lacks the count). |
#'    |loser_value    |double    |Loser's points from the edge. |
#'    |points_worth   |double    |The winner's points from the edge less the loser's. Positive favors the winner; `NA` where one side lacks it. |
#'    |rank           |integer   |Rank of the edge within the game by `points_worth`, 1 = largest (`NA` last); equal worths keep the edge list's order. |
#'
#'   `moment`: the play that swung each game.
#'
#'    |col_name   |type      |description |
#'    |:----------|:---------|:-----------|
#'    |game_id    |integer   |The game's ESPN game id. |
#'    |play_id    |character |ESPN play id. |
#'    |order      |integer   |The play's place in its game: its `game_play_number`, or in a game whose play order the release corrected (`order_index`), the `game_play_number` of that place. Join to the plays by `play_id`, not by this. |
#'    |period     |integer   |Period of the play (after regulation: overtime). |
#'    |clock      |character |Game clock of the play as ESPN shows it. |
#'    |team_id    |integer   |Team credited with the play. |
#'    |text       |character |Play description as ESPN writes it. |
#'    |wpa        |double    |`wp_delta`: home win probability after the play less before it (`NA` for a deciding score). |
#'    |winner_wpa |double    |The same change from the winner's side (`NA` on a tie). |
#'    |home_score |integer   |Home score after the play. |
#'    |away_score |integer   |Away score after the play. |
#'    |rule       |character |`max_abs_wpa`: the play with the largest absolute win-probability change (earliest on ties); `deciding_score` where no play has one: the winner's first score after it was last level or behind, so it leads from there to the end. |
#'
#'   `periods`: one row per game and period.
#'
#'    |col_name     |type      |description |
#'    |:------------|:---------|:-----------|
#'    |game_id      |integer   |The game's ESPN game id. |
#'    |period       |integer   |Period number, from 1; overtimes follow regulation. |
#'    |period_label |character |`Q1`-`Q4` (NBA) or `H1`-`H2` (college), then `OT`, `OT2`, ... |
#'    |is_overtime  |logical   |`TRUE` for a period after regulation. |
#'    |home_pts     |integer   |Home points in the period: its last running score less the previous period's. |
#'    |away_pts     |integer   |Away points in the period. |
#'    |home_cum     |integer   |Home running score at the end of the period. |
#'    |away_cum     |integer   |Away running score at the end of the period. |
#'
#'   `runs`: each side's largest unanswered run (home first).
#'
#'    |col_name         |type    |description |
#'    |:----------------|:-------|:-----------|
#'    |game_id          |integer |The game's ESPN game id. |
#'    |team_id          |integer |Team that made the run. |
#'    |points           |integer |Points the side scored in a row with no score by the other side (a score correction stays in the run and counts against its side; both sides scoring on one play ends any run). Earliest on ties. |
#'    |start_order      |integer |Play order of the run's first score. |
#'    |end_order        |integer |Play order of the run's last score. |
#'    |start_period     |integer |Period of the run's first score. |
#'    |end_period       |integer |Period of the run's last score. |
#'    |home_score_after |integer |Home score at the end of the run. |
#'    |away_score_after |integer |Away score at the end of the run. |
#'
#'   `performers`: each side's leading scorer.
#'
#'    |col_name    |type      |description |
#'    |:-----------|:---------|:-----------|
#'    |game_id     |integer   |The game's ESPN game id. |
#'    |team_id     |integer   |Team of the top performer. |
#'    |player_id   |integer   |ESPN athlete id. |
#'    |player_name |character |Player's display name. |
#'    |metric      |character |Always `points`. |
#'    |value       |double    |The player's points. |
#'
#' @seealso [load_nba_pbp()], [load_nba_team_box()] and
#'   [load_nba_player_box()] (or their `load_mbb_*` counterparts) for the inputs.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and box scores.
#' gid <- 401616465
#' pbp <- load_nba_pbp(2024)
#' tb <- load_nba_team_box(2024)
#' pb <- load_nba_player_box(2024)
#' story <- nba_game_story(pbp[pbp$game_id == gid, ], tb[tb$game_id == gid, ], pb[pb$game_id == gid, ])
#' story$summary
#' head(story$edges, 4)
#' story$moment[, c("text", "rule")]
nba_game_story <- function(pbp, team_box, player_box, regulation_periods = NULL) {
  .bb_game_story(pbp, team_box, player_box, "nba", regulation_periods)
}

#' @rdname nba_game_story
#' @export
#' @examplesIf interactive()
#' gid <- 401700176
#' frames <- lapply(
#'   list(load_mbb_pbp(2025), load_mbb_team_box(2025), load_mbb_player_box(2025)),
#'   function(x) x[x$game_id == gid, ]
#' )
#' mbb_game_story(frames[[1]], frames[[2]], frames[[3]])$periods
mbb_game_story <- function(pbp, team_box, player_box, regulation_periods = NULL) {
  .bb_game_story(pbp, team_box, player_box, "mbb", regulation_periods)
}

# ---- the basketball adapter: pbp and boxes onto the core's four inputs ----

.BB_PBP_REQUIRED <- c(
  "game_id", "id", "game_play_number", "period_number", "clock_display_value",
  "team_id", "text", "home_score", "away_score"
)
.BB_TEAM_REQUIRED <- c("game_id", "team_id", "team_home_away", "team_score")
.BB_PLAYER_REQUIRED <- c(
  "game_id", "team_id", "athlete_id", "athlete_display_name", "points", "assists", "rebounds"
)
.BB_ACCOUNTING <- c(shooting = "efg", turnovers = "tov", rebounding = "orb", free_throws = "ft")
# split edge -> the team-box column its points come from (three_pt_points: 3 x 3PM)
.BB_SPLITS <- c(
  three_pt_points = "three_point_field_goals_made",
  points_off_turnovers = "turnover_points",
  fast_break_points = "fast_break_points",
  points_in_paint = "points_in_paint"
)
.BB_BOX <- c(
  "field_goals_made", "field_goals_attempted", "three_point_field_goals_made",
  "free_throws_attempted", "offensive_rebounds",
  "defensive_rebounds", "team_score"
)

#' The game story for one league (`nba`, `mbb`, `wnba` or `wbb`)
#' @keywords internal
#' @noRd
.bb_game_story <- function(pbp, team_box, player_box, league, regulation_periods) {
  inputs <- list(
    pbp = as.data.frame(pbp), team_box = as.data.frame(team_box),
    player_box = as.data.frame(player_box)
  )
  required <- list(pbp = .BB_PBP_REQUIRED, team_box = .BB_TEAM_REQUIRED, player_box = .BB_PLAYER_REQUIRED)
  for (k in names(required)) {
    absent <- setdiff(required[[k]], names(inputs[[k]]))
    if (length(absent)) {
      cli::cli_abort("{.arg {k}} is missing {length(absent)} column{?s}: {.field {absent}}.")
    }
  }
  if (!is.null(regulation_periods) &&
    !(length(regulation_periods) == 1L && regulation_periods %in% c(2, 4))) {
    cli::cli_abort("{.arg regulation_periods} must be {.code NULL}, 2 or 4.")
  }
  inputs <- .gs_drop_na_ids(inputs)
  rows <- .bb_team_rows(inputs$team_box, league)
  games <- .bb_games(rows, inputs$pbp, league, regulation_periods)
  .gs_core(games, .bb_edges(rows), .bb_plays(inputs$pbp, games), .bb_players(inputs$player_box))
}

#' The league's regulation periods for each season: 2 (halves) or 4 (quarters).
#' The `wnba` / `wbb` rules serve wehoop's copy of this adapter.
#' @keywords internal
#' @noRd
.bb_regulation <- function(league, season) {
  quarters_from <- c(wnba = 2006L, wbb = 2016L)
  if (league == "mbb") return(rep(2L, length(season)))
  if (league == "nba") return(rep(4L, length(season)))
  ifelse(!is.na(season) & season < quarters_from[[league]], 2L, 4L)
}

#' One row per game and team, in input order: the counts, the opponent's DREB
#' and the shared possession count; only games with exactly two rows
#' @keywords internal
#' @noRd
.bb_team_rows <- function(tb, league) {
  n <- nrow(tb)
  num <- function(col) if (col %in% names(tb)) as.double(tb[[col]]) else rep(NA_real_, n)
  rows <- data.frame(
    game_id = .gs_int(tb$game_id),
    team_id = .gs_int(tb$team_id),
    team_home_away = as.character(tb$team_home_away),
    season = if ("season" %in% names(tb)) .gs_int(tb$season) else rep(NA_integer_, n),
    stringsAsFactors = FALSE
  )
  for (col in .BB_BOX) rows[[col]] <- num(col)
  # a box can leave total_turnovers (team turnovers included) NA on one row: fall back per row
  tot <- num("total_turnovers")
  rows$tov <- ifelse(is.na(tot) & !is.nan(tot), num("turnovers"), tot)
  for (edge in names(.BB_SPLITS)) {
    col <- .BB_SPLITS[[edge]]
    if (!col %in% names(tb)) next
    rows[[edge]] <- if (edge == "three_pt_points") 3 * num(col) else num(col)
  }
  w <- if (league %in% c("nba", "wnba")) 0.44 else 0.475
  est <- rows$field_goals_attempted - rows$offensive_rebounds + rows$tov + w * rows$free_throws_attempted
  g <- rows$game_id
  size <- if (n) as.integer(stats::ave(rep(1L, n), g, FUN = length)) else integer()
  rows <- rows[size == 2L, , drop = FALSE]
  est <- est[size == 2L]
  g <- rows$game_id
  # the other row of the game: each game's two rows swapped
  swap <- if (length(g)) as.integer(stats::ave(seq_along(g), g, FUN = rev)) else integer()
  rows$opp_dreb <- rows$defensive_rebounds[swap]
  # one shared count, and only from both sides' estimates: a missing one prices none of the game
  rows$poss <- ifelse(is.na(est) | is.na(est[swap]), NA_real_, (est + est[swap]) / 2)
  rownames(rows) <- NULL
  rows
}

#' The accounting and split edge rows
#' @keywords internal
#' @noRd
.bb_edges <- function(rows) {
  if (!nrow(rows)) {
    return(data.frame(
      game_id = integer(), team_id = integer(), edge = character(), edge_order = integer(),
      kind = character(), value = double(), points = double(), unit = character()
    ))
  }
  rc <- rows$offensive_rebounds + rows$opp_dreb
  priced <- list(
    pts = rows$team_score, poss = rows$poss, fga = rows$field_goals_attempted,
    fgm = rows$field_goals_made, fg3m = rows$three_point_field_goals_made,
    oreb = rows$offensive_rebounds, rc = rc, tov = rows$tov
  )
  # the game's pool: the rows with every count (a NaN count still counts, as a null filter keeps it)
  full <- Reduce(`&`, lapply(priced, function(x) !is.na(x) | is.nan(x)))
  g <- rows$game_id
  pool <- lapply(priced, function(x) {
    s <- tapply(x[full], factor(g[full], levels = unique(g)), sum)
    unname(s[match(as.character(g), names(s))])
  })
  ratio <- function(num, den) ifelse(!is.na(den) & den > 0, num / den, NA_real_)
  lg_ppp <- ratio(pool$pts, pool$poss)
  lg_efg <- ratio(pool$fgm + 0.5 * pool$fg3m, pool$fga)
  lg_tov <- ratio(pool$tov, pool$poss)
  lg_orb <- ratio(pool$oreb, pool$rc)
  lg_rc_fga <- ratio(pool$rc, pool$fga)
  v <- ratio(lg_ppp, 1 - lg_tov)
  fga <- priced$fga
  parts <- list(
    efg = 2 * priced$fgm + priced$fg3m - 2 * lg_efg * fga + v * lg_orb * (rc - lg_rc_fga * fga),
    tov = (lg_tov * priced$poss - priced$tov) * v,
    orb = (priced$oreb - lg_orb * rc) * v
  )
  parts$ft <- priced$pts - lg_ppp * priced$poss - parts$efg - parts$tov - parts$orb
  # the parts add up to the margin only when both sides have every count: otherwise price none of the game
  ok_row <- Reduce(`&`, lapply(parts, function(x) !is.na(x)))
  whole <- as.logical(stats::ave(as.integer(ok_row), g, FUN = min))
  long <- function(edge, order, kind, x) {
    data.frame(
      game_id = g, team_id = rows$team_id, edge = rep(edge, length(g)),
      edge_order = rep(order, length(g)), kind = rep(kind, length(g)),
      value = x, points = x, stringsAsFactors = FALSE
    )
  }
  out <- lapply(seq_along(.BB_ACCOUNTING), function(i) {
    x <- parts[[.BB_ACCOUNTING[[i]]]]
    long(names(.BB_ACCOUNTING)[[i]], i - 1L, "accounting", ifelse(whole, x, NA_real_))
  })
  splits <- intersect(names(.BB_SPLITS), names(rows))
  out <- c(out, lapply(seq_along(splits), function(j) {
    long(splits[[j]], length(.BB_ACCOUNTING) + j - 1L, "split", rows[[splits[[j]]]])
  }))
  out <- do.call(rbind, out)
  out <- out[!is.na(out$points), , drop = FALSE]
  out$unit <- rep("points", nrow(out))
  out
}

#' One row per game: the teams, the box's final and the regulation periods
#' @keywords internal
#' @noRd
.bb_games <- function(rows, pbp, league, regulation_periods) {
  home <- rows[rows$team_home_away %in% "home", , drop = FALSE]
  away <- rows[rows$team_home_away %in% "away", , drop = FALSE]
  home <- home[home$game_id %in% away$game_id, , drop = FALSE]
  ai <- match(home$game_id, away$game_id)
  season <- home$season
  if ("season" %in% names(pbp)) {
    pg <- .gs_int(pbp$game_id)
    ps <- .gs_int(pbp$season)
    first <- tapply(ps, factor(pg, levels = unique(pg)), function(v) v[!is.na(v)][1L])
    from_pbp <- unname(first[match(as.character(home$game_id), names(first))])
    season <- ifelse(is.na(season), from_pbp, season)
  }
  reg <- if (is.null(regulation_periods)) {
    .bb_regulation(league, season)
  } else {
    rep(as.integer(regulation_periods), nrow(home))
  }
  data.frame(
    game_id = home$game_id,
    home_team_id = home$team_id,
    away_team_id = away$team_id[ai],
    home_score = as.integer(home$team_score),
    away_score = as.integer(away$team_score[ai]),
    regulation_periods = as.integer(reg)
  )
}

#' Each play's repaired-order key: `order_index` in a game where every play has
#' a distinct one, `NA` in any other game (and without the column)
#'
#' ESPN's feed writes some plays late (a putback after the next possession), so
#' its running score steps back in `game_play_number` order; the releases carry
#' the corrected order in `order_index`. A partial or repeated index cannot
#' place the rest of its game, so that game keeps `game_play_number`
#' (sportsdataverse-py's rule).
#' @param x The `order_index` column, or `NULL`.
#' @param gid The plays' game ids (none missing).
#' @keywords internal
#' @noRd
.bb_index_key <- function(x, gid) {
  if (is.null(x)) return(rep(NA_real_, length(gid)))
  idx <- trunc(suppressWarnings(.sc_num(x)))
  o <- order(gid, idx)
  repeated <- logical(length(gid))
  repeated[o[-1]] <- diff(idx[o]) == 0 & diff(gid[o]) == 0
  idx[gid %in% unique(gid[is.na(idx) | repeated])] <- NA_real_
  idx
}

#' The games' plays in the core's play columns, in play order; `wp_delta` as
#' given (NA without it)
#'
#' The k-th play of a game takes the game's k-th `game_play_number` as `order`,
#' so `order` is `game_play_number` itself in a game whose order was not
#' corrected.
#' @keywords internal
#' @noRd
.bb_plays <- function(pbp, games) {
  gid <- .gs_int(pbp$game_id)
  p <- pbp[gid %in% games$game_id, , drop = FALSE]
  gid <- .gs_int(p$game_id)
  pn <- .gs_int(p$game_play_number)
  p <- p[order(gid, .bb_index_key(p[["order_index"]], gid), pn, na.last = FALSE), , drop = FALSE]
  data.frame(
    game_id = .gs_int(p$game_id),
    play_id = .play_id_chr(p$id),
    order = pn[order(gid, pn, na.last = FALSE)],
    period = .gs_int(p$period_number),
    clock = as.character(p$clock_display_value),
    team_id = .gs_int(p$team_id),
    text = as.character(p$text),
    home_score = .gs_int(p$home_score),
    away_score = .gs_int(p$away_score),
    wpa = if ("wp_delta" %in% names(p)) as.double(p$wp_delta) else rep(NA_real_, nrow(p)),
    stringsAsFactors = FALSE
  )
}

#' Each player who played, by points (ties: assists plus rebounds)
#' @keywords internal
#' @noRd
.bb_players <- function(pb) {
  if ("did_not_play" %in% names(pb)) pb <- pb[!(as.logical(pb$did_not_play) %in% TRUE), , drop = FALSE]
  data.frame(
    game_id = .gs_int(pb$game_id),
    team_id = .gs_int(pb$team_id),
    player_id = .gs_int(pb$athlete_id),
    player_name = as.character(pb$athlete_display_name),
    metric = rep("points", nrow(pb)),
    value = as.double(pb$points),
    tiebreak = as.double(pb$assists) + as.double(pb$rebounds),
    stringsAsFactors = FALSE
  )
}
