.nba_canonical_needed <- c(
  "game_id", "order_index", "team_id", "person_id", "player_name", "player_name_i", "location",
  "description", "action_type", "sub_type", "score_home", "score_away", "shot_value", "x_legacy", "y_legacy"
)
.nba_canonical_added <- c(
  "home_team_id", "away_team_id", "home_score", "away_score", "ft_number", "ft_attempts", "foul_class",
  "is_shooting_foul", "is_looseball_foul", "is_flagrant", "turnover_type", "is_team_turnover", "timeout_type",
  "challenge_outcome", "assist_player_name", "assist_player_id", "is_paint"
)
.nba_canonical_off <- paste0("off_player_", 1:5)
.nba_canonical_def <- paste0("def_player_", 1:5)
.nba_canonical_lineup_added <- c(
  paste0("off_player_", 1:5, "_id"), paste0("def_player_", 1:5, "_id"),
  paste0("home_", 1:5, "_player_id"), paste0("away_", 1:5, "_player_id")
)
.nba_foul_class <- c(
  "Offensive" = "offensive", "Offensive Charge" = "offensive", "Technical" = "technical",
  "Double Technical" = "technical", "Hanging Technical" = "technical",
  "Non-Unsportsmanlike Technical" = "technical", "Defense 3 Second" = "technical", "Flopping" = "technical",
  "Bench" = "technical", "Delay Technical" = "adminTechnical", "Excess Timeout Technical" = "adminTechnical",
  "Too Many Players Technical" = "adminTechnical", "Taunting Technical" = "technical"
)
.nba_turnover_type <- c(
  "Bad Pass" = "badpass", "Out of Bounds - Bad Pass Turnover" = "badpass", "Lost Ball" = "lostball",
  "Out of Bounds Lost Ball Turnover" = "lostball", "Offensive Foul Turnover" = "offensive",
  "Traveling" = "travel", "Step Out of Bounds Turnover" = "outofbounds", "Shot Clock Turnover" = "shotclock",
  "Double Dribble" = "dribbling", "Discontinue Dribble" = "dribbling", "Palming Turnover" = "dribbling",
  "3 Second Violation" = "3sec", "5 Second Violation" = "5sec", "8 Second Violation" = "8sec",
  "10 Second Violaton" = "10sec", "Lane Violation" = "laneviolation",
  "Offensive Goaltending" = "offensivegoaltending",
  "Foul" = "offensive", "Illegal Screen Turnover" = "offensive", "Illegal Pick" = "offensive",
  "Poss Lost Ball Turnover" = "lostball", "Stolen Pass Turnover" = "badpass", "Out Of Bounds" = "outofbounds",
  "Player Out of Bounds Violation Turnover" = "outofbounds", "5 Second Inbound Turnover" = "5sec"
)
.nba_timeout_type <- c(
  "Regular" = "full", "Short" = "short", "Official" = "official", "Official TV" = "official",
  "Coach Challenge" = "challenge"
)

## a value from a named lookup, `default` where the key is not in it
.nba_lookup <- function(x, map, default) {
  out <- unname(map[x])
  out[is.na(out) & !is.na(x)] <- default
  out
}

## the id columns as integers, read through a number so 203501.0 and "203501.0" still match
.nba_id <- function(x) {
  # a plain whole number goes straight to integer (formatting it as text first is most of the cost on a season);
  # anything else (a classed number such as bit64 integer64, a factor, text, a double just off a whole number,
  # which the text's 15 digits round) goes through its text, as before
  whole <- is.numeric(x) && !is.object(x) && (is.integer(x) || isTRUE(all(x == trunc(x), na.rm = TRUE)))
  suppressWarnings(as.integer(if (whole) x else as.numeric(as.character(x))))
}

## accents, commas and case folded ("Jović" -> "jovic", "Porter, Jr." -> "porter jr.")
.nba_fold <- function(x) {
  # each distinct string once: a season repeats a few thousand names over its rows
  u <- unique(x)
  stringi::stri_trans_tolower(gsub("\\p{Mn}|,", "", stringi::stri_trans_nfkd(u), perl = TRUE))[match(x, u)]
}

## the description's leading text through `through` ("Jay. Williams 1' Layup" -> "Jay. Williams")
.nba_own_name <- function(description, through) {
  desc <- sub("^MISS ", "", description)
  through[through %in% ""] <- NA_character_ # rows with no player name: their own name is never read
  at <- stringi::stri_locate_first_fixed(desc, through)[, "start"] - 1
  ifelse(!is.na(at) & at <= 8, substr(desc, 1, at + nchar(through)), NA_character_)
}

## (game_id, team_id, folded name) -> the one person the name points to; a name two teammates share drops
.nba_name_keys <- function(people, cols) {
  keys <- data.table::rbindlist(lapply(cols, function(col) {
    data.table::data.table(game_id = people$game_id, team_id = people$team_id, person_id = people$person_id,
                           nkey = people[[col]])
  }))
  keys <- unique(keys[!is.na(keys$nkey)])
  keys$nkey <- .nba_fold(keys$nkey)
  keys <- unique(keys)
  counts <- keys[, list(n = data.table::uniqueN(person_id), person_id = person_id[1]),
                 by = c("game_id", "team_id", "nkey")]
  counts[counts$n == 1, c("game_id", "team_id", "nkey", "person_id")]
}

## each row's assister id: the one teammate in its game the description's assist name points to
.nba_assister_ids <- function(pbp, name) {
  # only the rows with a player name are read: their own name is parsed for them alone
  named <- which(!is.na(pbp$player_name) & pbp$player_name != "")
  player <- as.character(pbp$player_name)[named]
  desc <- as.character(pbp$description)[named]
  own <- .nba_own_name(desc, player)
  own_family <- .nba_own_name(desc, sub(" .*", "", player))
  people <- data.table::data.table(
    game_id = pbp$game_id[named], team_id = .nba_id(pbp$team_id)[named], person_id = .nba_id(pbp$person_id)[named],
    player_name = player, player_name_i = as.character(pbp$player_name_i)[named],
    own_name = data.table::fifelse(is.na(own), own_family, own)
  )
  # every step below works on sets of keys: a player's rows repeat the same names, so one of each is enough
  people <- unique(people)
  exact <- .nba_name_keys(people, c("player_name", "player_name_i"))
  others <- people[, list(game_id, team_id, other = person_id, nkey = .nba_fold(own_name))]
  others <- others[stats::complete.cases(others)]
  shared <- merge(others, exact, by = c("game_id", "team_id", "nkey"))
  shared <- unique(shared[shared$other != shared$person_id, c("game_id", "team_id", "nkey")])
  if (nrow(shared)) {
    exact <- exact[!shared, on = c("game_id", "team_id", "nkey")]
  }
  own_keys <- .nba_name_keys(people, "own_name")
  # only the rows with an assist name can match: an exact name first, else the own-name key
  want <- which(!is.na(name))
  out <- rep(NA_integer_, length(name))
  if (!length(want)) return(out)
  # the game by its place, not its text: an NA game and a game named "NA" stay apart
  games <- unique(pbp$game_id)
  key <- function(game, team, nkey) paste(match(game, games), team, nkey, sep = "\r")
  k <- key(pbp$game_id[want], .nba_id(pbp$team_id)[want], .nba_fold(name[want]))
  exact_id <- exact$person_id[match(k, key(exact$game_id, exact$team_id, exact$nkey))]
  own_id <- own_keys$person_id[match(k, key(own_keys$game_id, own_keys$team_id, own_keys$nkey))]
  out[want] <- data.table::fcoalesce(as.integer(exact_id), as.integer(own_id))
  out
}

## per `by` group, the `team_id` that occurs most often, the smallest of a tie (one count per group and team)
.nba_mode_by <- function(dt, by) {
  # count a column that is not grouped on: inside a grouped `j` each `by` column is one value per group
  dt <- dt[, c(by, "team_id"), with = FALSE]
  dt$rows <- 1L
  counts <- dt[, list(n = sum(rows)), by = c(by, "team_id")]
  counts <- counts[order(-counts$n, counts$team_id)]
  counts <- counts[!duplicated(counts, by = by)]
  counts$n <- NULL
  counts
}

## `df` with the `added` columns at the end; a column of the same name is dropped first. `[[<-` works on a
## data.table, where `df[cols]` does not
.nba_append <- function(df, added) {
  for (name in intersect(names(added), names(df))) df[[name]] <- NULL
  for (name in names(added)) df[[name]] <- added[[name]]
  if (data.table::is.data.table(df)) df <- data.table::setalloccol(df)
  df
}

## (game_id, home_team_id, away_team_id): the team each `location` most often marks
.nba_home_away <- function(pbp) {
  dt <- data.table::data.table(game_id = pbp$game_id, location = as.character(pbp$location),
                               team_id = .nba_id(pbp$team_id))
  dt <- dt[dt$location %in% c("h", "v") & !is.na(dt$team_id) & dt$team_id != 0]
  sides <- .nba_mode_by(dt, c("game_id", "location"))
  games <- data.table::data.table(game_id = unique(pbp$game_id))
  home <- sides[sides$location == "h", list(game_id, home_team_id = team_id)]
  away <- sides[sides$location == "v", list(game_id, away_team_id = team_id)]
  merge(merge(games, home, by = "game_id", all.x = TRUE), away, by = "game_id", all.x = TRUE)
}

## `home_score` / `away_score`: the posted score carried forward in `order_index` order (see the Python port)
.nba_running_score <- function(pbp, at) {
  posted <- function(col) {
    x <- trimws(as.character(pbp[[col]]), whitespace = "[\\h\\v]")
    x[x %in% ""] <- NA
    suppressWarnings(as.integer(as.numeric(x)))
  }
  o <- order(pbp$game_id, as.numeric(pbp$order_index))
  game <- pbp$game_id[o]
  carry <- function(kept) {
    kept <- kept[o]
    filled <- data.table::data.table(g = game, v = kept)[, v := data.table::nafill(v, type = "locf"), by = "g"]$v
    filled[is.na(filled)] <- 0L
    out <- integer(length(filled))
    out[o] <- filled
    out
  }
  h <- posted("score_home")
  a <- posted("score_away")
  zero <- (h == 0 & a == 0) %in% TRUE
  is_period <- at == "period"
  plays_h <- carry(ifelse((zero | is_period) %in% TRUE, NA_integer_, h))
  plays_a <- carry(ifelse((zero | is_period) %in% TRUE, NA_integer_, a))
  lowers <- (h < plays_h) | (a < plays_a)
  lowers[is.na(lowers)] <- TRUE
  skip <- zero | (is_period & lowers)
  list(
    home = carry(ifelse(skip %in% TRUE, NA_integer_, h)),
    away = carry(ifelse(skip %in% TRUE, NA_integer_, a))
  )
}

## both orientations of the on-floor ten: the offense's side is the team that the first of its five with rows of
## his own in the game acts for there, else the side opposite the first such defender
.nba_lineup_ids <- function(pbp, home_team_id, away_team_id) {
  rows <- data.table::data.table(game_id = pbp$game_id, team_id = .nba_id(pbp$team_id),
                                 person_id = .nba_id(pbp$person_id))
  rows <- rows[!is.na(rows$team_id) & rows$team_id != 0 & !is.na(rows$person_id)]
  team_of <- .nba_mode_by(rows, c("game_id", "person_id"))
  # (game, person) as one number: a game's place times 1e10 plus the id, so each slot is one hashed match rather
  # than a pasted key per row (exact in a double below about 900,000 games in one call; int32 ids never collide)
  games <- unique(as.character(pbp$game_id))
  key <- function(game, ids) match(as.character(game), games) * 1e10 + ids
  team_key <- key(team_of$game_id, team_of$person_id)
  slots <- lapply(c(.nba_canonical_off, .nba_canonical_def), function(col) .nba_id(pbp[[col]]))
  names(slots) <- c(.nba_canonical_off, .nba_canonical_def)
  team_at <- lapply(slots, function(ids) team_of$team_id[match(key(pbp$game_id, ids), team_key)])
  off_team <- data.table::fcoalesce(team_at[.nba_canonical_off])
  def_team <- data.table::fcoalesce(team_at[.nba_canonical_def])
  home_ball <- ifelse(!is.na(off_team), off_team == home_team_id, def_team == away_team_id)
  away_ball <- ifelse(!is.na(off_team), off_team == away_team_id, def_team == home_team_id)
  out <- list()
  for (n in 1:5) out[[paste0("off_player_", n, "_id")]] <- slots[[.nba_canonical_off[n]]]
  for (n in 1:5) out[[paste0("def_player_", n, "_id")]] <- slots[[.nba_canonical_def[n]]]
  for (n in 1:5) {
    o <- slots[[.nba_canonical_off[n]]]
    d <- slots[[.nba_canonical_def[n]]]
    out[[paste0("home_", n, "_player_id")]] <- data.table::fifelse(
      home_ball %in% TRUE, o, data.table::fifelse(away_ball %in% TRUE, d, NA_integer_)
    )
  }
  for (n in 1:5) {
    o <- slots[[.nba_canonical_off[n]]]
    d <- slots[[.nba_canonical_def[n]]]
    out[[paste0("away_", n, "_player_id")]] <- data.table::fifelse(
      home_ball %in% TRUE, d, data.table::fifelse(away_ball %in% TRUE, o, NA_integer_)
    )
  }
  lapply(out, as.integer)
}

#' **Add the canonical cross-league columns to NBA Stats play-by-play**
#'
#' @description
#' Adds the names the NCAA play-by-play uses to [load_nba_stats_pbp()] rows, so one consumer reads both
#' leagues. This is the R port of `sportsdataverse-py`'s `nba_pbp_canonical()`, and gives the same values on the
#' same rows (`tests/testthat/test-nba_pbp_canonical.R` compares them).
#'
#' * The team ids of each side, from the team each `location` most often marks.
#' * `home_score` / `away_score`, the posted score carried forward in `order_index` order. A 0-0 row is not read,
#'   and a period row only where it does not lower the score the plays carry.
#' * `sub_type` parsed into the NCAA names: free-throw numbers, the foul class and its flags, the turnover type,
#'   team turnovers, the timeout type and the coach's challenge outcome.
#' * The assister's name from the description (`"(Brunson 5 AST)"`) and id: the one teammate in the game the
#'   name points to.
#' * `is_paint`, a two-point attempt in the lane (`|x_legacy| <= 80`, `y_legacy <= 137`).
#' * When the pbp has the release's `off_player_n` / `def_player_n` slots, the on-floor ten in both
#'   orientations: `off_player_n_id` / `def_player_n_id` and `home_n_player_id` / `away_n_player_id`. The
#'   offense's side is the team that the first of its five with rows of his own in the game acts for there, or
#'   the side opposite the first such defender.
#'
#' @param pbp A data frame of [load_nba_stats_pbp()] rows, whole games.
#' @eval .returns_rd("nba_pbp_canonical", class = "data frame")
#' @return The input's own columns come first, unchanged; the table lists the columns appended after them (a
#'   column of the same name is replaced). The last 20 come only with the off/def slots.
#' @export
#' @family canonical play-by-play functions
#' @examplesIf interactive()
#' # Downloads a season of play-by-play.
#' pbp <- load_nba_stats_pbp(2025)
#' pbp <- nba_pbp_canonical(pbp[pbp$game_id == pbp$game_id[1], ])
#' table(pbp$turnover_type)
nba_pbp_canonical <- function(pbp) {
  missing <- setdiff(.nba_canonical_needed, names(pbp))
  if (length(missing) > 0) {
    cli::cli_abort("nba_pbp_canonical: missing column(s) {.val {missing}}")
  }
  at <- trimws(as.character(pbp$action_type), whitespace = "[\\h\\v]")
  st <- trimws(as.character(pbp$sub_type), whitespace = "[\\h\\v]")
  named <- !is.na(st) & st != ""
  is_foul <- at %in% "Foul"
  is_to <- at %in% "Turnover"
  ast_name <- stringr::str_match(as.character(pbp$description), "\\(([^()]+?) \\d+ AST\\)")[, 2]
  sides <- .nba_home_away(pbp)
  idx <- match(pbp$game_id, sides$game_id)
  home_team_id <- sides$home_team_id[idx]
  away_team_id <- sides$away_team_id[idx]
  score <- .nba_running_score(pbp, at)
  lineups <- all(c(.nba_canonical_off, .nba_canonical_def) %in% names(pbp))
  added <- list(
    home_team_id = home_team_id,
    away_team_id = away_team_id,
    home_score = score$home,
    away_score = score$away,
    ft_number = suppressWarnings(as.integer(stringr::str_match(st, "(\\d+) of \\d+")[, 2])),
    ft_attempts = suppressWarnings(as.integer(stringr::str_match(st, "\\d+ of (\\d+)")[, 2])),
    foul_class = ifelse(is_foul & named, .nba_lookup(st, .nba_foul_class, "personal"), NA_character_),
    is_shooting_foul = is_foul & startsWith(st, "Shooting") %in% TRUE,
    is_looseball_foul = is_foul & st %in% "Loose Ball",
    is_flagrant = is_foul & grepl("Flagrant", st) & !is.na(st),
    turnover_type = ifelse(is_to & named, .nba_lookup(st, .nba_turnover_type, "other"), NA_character_),
    is_team_turnover = is_to & .nba_id(pbp$team_id) %in% 0L & (is.na(pbp$player_name) | pbp$player_name == ""),
    timeout_type = ifelse(at %in% "Timeout", unname(.nba_timeout_type[st]), NA_character_),
    challenge_outcome = ifelse(
      at %in% "Instant Replay" & startsWith(st, "Coach Challenge") %in% TRUE,
      ifelse(grepl("Overturn", st), "accepted", "rejected"),
      NA_character_
    ),
    assist_player_name = ast_name,
    assist_player_id = as.integer(.nba_assister_ids(pbp, ast_name)),
    is_paint = (at %in% c("Made Shot", "Missed Shot") & .nba_id(pbp$shot_value) %in% 2L &
                  (abs(as.numeric(pbp$x_legacy)) <= 80) %in% TRUE & (as.numeric(pbp$y_legacy) <= 137) %in% TRUE)
  )
  if (lineups) {
    added <- c(added, .nba_lineup_ids(pbp, home_team_id, away_team_id))
  }
  .nba_append(pbp, added)
}
