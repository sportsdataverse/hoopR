# Page parsing shared by the kp_*() functions.

# KenPom prints a rank right after its value in the same cell: "43.5120" is 43.5, rank
# 120, and ".840172" is .840, rank 172. Read both from the text: as a number the cell
# loses the zeros that end a rank (43.512 reads as rank 12).
.kp_cell_pattern <- function(digits) sprintf("^\\s*([+-]?\\d*\\.\\d{%d})(\\d*)\\s*$", digits)

.kp_cell_value <- function(x, digits = 1) {
  value <- stringr::str_match(x, .kp_cell_pattern(digits))[, 2]
  suppressWarnings(as.numeric(dplyr::coalesce(value, as.character(x))))
}

.kp_cell_rank <- function(x, digits = 1) {
  as.numeric(dplyr::na_if(stringr::str_match(x, .kp_cell_pattern(digits))[, 3], ""))
}

# Split each column of `digits` (a named vector, column = decimals printed) into the value
# and a `<column>.Rk` rank. The ranks are added after the existing columns.
.kp_split_ranks <- function(x, digits) {
  ranks <- lapply(names(digits), function(col) .kp_cell_rank(x[[col]], digits[[col]]))
  names(ranks) <- paste0(names(digits), ".Rk")
  x[names(digits)] <- lapply(names(digits), function(col) .kp_cell_value(x[[col]], digits[[col]]))
  dplyr::bind_cols(x, dplyr::as_tibble(ranks))
}

# A team cell is "Houston 1 2nd": name, NCAA tournament seed, last round reached.
.kp_finish_pattern <- "\\s*(R1|R2|S16|E8|F4|2nd|CH)\\s*$"

.kp_team_finish <- function(x) stringr::str_match(x, .kp_finish_pattern)[, 2]

.kp_team_seed <- function(x) {
  x <- stringr::str_remove(x, .kp_finish_pattern)
  as.numeric(stringr::str_match(x, "\\s(\\d{1,2})\\s*\\**\\s*$")[, 2])
}

.kp_team_name <- function(x) {
  x <- stringr::str_remove(x, .kp_finish_pattern)
  stringr::str_trim(stringr::str_remove(x, "(\\s+\\d{1,2})?\\s*\\**\\s*$"))
}

# The column of table `x` headed `label` (`offset` = 1 for the rank column beside it, which
# shares the label). `labels` holds one label per column.
.kp_column <- function(x, labels, label, offset = 0) {
  at <- which(labels == label)
  if (!length(at)) {
    cli::cli_abort("KenPom's table has no {.val {label}} column: the page layout has changed.")
  }
  x[[at[[1]] + offset]]
}

# One side of the miscellaneous team stats (teamstats.php): value and rank per statistic,
# read by label because KenPom inserts columns (average two-point distance, `2P Dist`). The
# team's adjusted rating is the last pair.
.kp_teamstats_table <- function(page, side, rating) {
  x <- rvest::html_table(rvest::html_element(page, "#ratings-table"), convert = FALSE)
  labels <- names(x)
  stats <- c(
    FG_3.Pct = "3P%", FG_2.Pct = "2P%", FT.Pct = "FT%", Blk.Pct = "Blk%", Stl.Pct = "Stl%",
    NonStl.Pct = "NST%", A.Pct = "A%", FG_3A.Pct = "3PA%"
  )
  out <- data.frame(Team = x[[1]], Conf = x[[2]])
  for (stat in names(stats)) {
    col <- paste0(side, ".", stat)
    out[[col]] <- .kp_cell_value(.kp_column(x, labels, stats[[stat]]))
    out[[paste0(col, ".Rk")]] <- suppressWarnings(as.numeric(.kp_column(x, labels, stats[[stat]], 1)))
  }
  out[[rating]] <- .kp_cell_value(x[[ncol(x) - 1]])
  out[[paste0(rating, ".Rk")]] <- suppressWarnings(as.numeric(x[[ncol(x)]]))
  out[!is.na(out[[3]]), ]
}

# The history table of a team or coach page (history.php). `third` names the third column:
# "Coach" on a team's page, "Team" on a coach's.
.kp_history_table <- function(page, third) {
  table <- rvest::html_element(page, "table#player-table")
  # the conference record sits inside the W-L cell; take it out before the cell is read
  rows <- rvest::html_elements(table, "tr")
  wl_conf <- rvest::html_text(rvest::html_element(rows, "td:nth-child(5) > span"))[-1]
  records <- rvest::html_elements(table, "td:nth-child(5) > span")
  if (length(records)) xml2::xml_remove(records)
  x <- rvest::html_table(table, convert = FALSE)

  stat_cols <- c(
    "AdjT", "AdjO", "AdjD",
    "Off.eFG.Pct", "Off.TO.Pct", "Off.OR.Pct", "Off.FTRate", "Off.FG_2.Pct", "Off.FG_3.Pct",
    "Off.FT.Pct", "Off.FG_3A.Pct", "Off.A.Pct", "Off.APL",
    "Def.eFG.Pct", "Def.TO.Pct", "Def.OR.Pct", "Def.FTRate", "Def.FG_2.Pct", "Def.FG_3.Pct",
    "Def.Blk.Pct", "Def.FG_3A.Pct", "Def.A.Pct", "Def.APL", "Foul2Partic.Pct"
  )
  header_cols <- c("Year", "Team.Rk", third, "Conf", "WL", stat_cols)
  # the second header row holds the column labels; average two-point distance is not returned
  keep <- !(unlist(x[1, ], use.names = FALSE) %in% "2PAD")
  if (sum(keep) != length(header_cols)) {
    cli::cli_abort("KenPom's history table has {sum(keep)} columns, not {length(header_cols)}: the page layout has changed.")
  }
  x <- x[, keep]
  names(x) <- header_cols
  x$WL.Conf <- wl_conf
  x <- x[!is.na(.kp_cell_value(x$AdjT)), ]

  x %>%
    dplyr::relocate("WL", .before = "WL.Conf") %>%
    dplyr::mutate(
      Year = as.numeric(.data$Year),
      # "1/4": preseason rank, then the current or final one
      Team.Rk = suppressWarnings(as.numeric(stringr::str_remove(.data$Team.Rk, "^.*/")))
    ) %>%
    .kp_split_ranks(stats::setNames(rep(1, length(stat_cols)), stat_cols)) %>%
    dplyr::mutate(
      Team.Finish = .kp_team_finish(.data[[third]]),
      NCAA_Seed = .kp_team_seed(.data[[third]]),
      "{third}" := .kp_team_name(.data[[third]])
    )
}

# One "player-table" of a team page (team.php, player-expanded.php): a row per player, the
# ranks split from the values, and the player id from the link. `category` (optional) fills
# a Category column; `rank_col` names the column that says which rank the page prints.
.kp_player_table <- function(table, team, year, rank_col, category = NULL) {
  rows <- rvest::html_elements(table, "tr")
  link <- rvest::html_element(rows, "td:nth-child(2) > a[href*='player.php']")
  x <- rvest::html_table(table, convert = FALSE)
  shots <- c("FTM-A", "FT.Pct", "FGM_2-A", "FG_2.Pct", "FGM_3-A", "FG_3.Pct")
  rate_cols <- c(
    "Min.Pct", "ORtg", "Poss.Pct", "Shots.Pct", "eFG.Pct", "TS.Pct", "OR.Pct", "DR.Pct",
    "ARate", "TORate", "Blk.Pct", "Stl.Pct", "FCper40", "FDper40", "FTRate"
  )
  # games started: team pages from 2014 on
  has_starts <- ncol(x) == 28
  names(x) <- c("Number", "Player", "Ht", "Wt", "Yr", "G", if (has_starts) "S", rate_cols, shots)
  x$PlayerId <- as.numeric(stringr::str_match(rvest::html_attr(link, "href"), "p=(\\d+)")[, 2])[-1]
  x$Name <- rvest::html_text2(link)[-1]
  x <- x[!is.na(suppressWarnings(as.numeric(x$G))), ]
  if (!is.null(category)) x$Category <- category

  digits <- c(
    stats::setNames(rep(1, length(rate_cols)), rate_cols),
    FT.Pct = 3, FG_2.Pct = 3, FG_3.Pct = 3
  )
  numbers <- c("Number", "Wt", "G", if (has_starts) "S", "FTM", "FTA", "FGM_2", "FGA_2", "FGM_3", "FGA_3")
  x %>%
    .kp_split_ranks(digits) %>%
    tidyr::separate("FTM-A", into = c("FTM", "FTA"), sep = "-") %>%
    tidyr::separate("FGM_2-A", into = c("FGM_2", "FGA_2"), sep = "-") %>%
    tidyr::separate("FGM_3-A", into = c("FGM_3", "FGA_3"), sep = "-") %>%
    dplyr::mutate(
      dplyr::across(dplyr::all_of(numbers), as.numeric),
      "{rank_col}" := stringr::str_extract(.data$Player, "National Rank|Conference Rank"),
      # the link holds the name alone; the cell adds the player's KPoY standing
      Player = .data$Name,
      Team = team,
      Year = year,
      Role = dplyr::case_when(
        .data$Min.Pct < 10.0 ~ "Benchwarmer",
        .data$Poss.Pct < 12.0 ~ "Nearly Invisible",
        .data$Poss.Pct >= 12.0 & .data$Poss.Pct < 16.0 ~ "Limited Role",
        .data$Poss.Pct >= 16.0 & .data$Poss.Pct < 20.0 ~ "Role Player",
        .data$Poss.Pct >= 20.0 & .data$Poss.Pct < 24.0 ~ "Significant Contributor",
        .data$Poss.Pct >= 24.0 & .data$Poss.Pct < 28.0 ~ "Major Contributor",
        .data$Poss.Pct >= 28.0 ~ "Go-to Guys"
      )
    ) %>%
    dplyr::select(-"Name") %>%
    dplyr::relocate("PlayerId", .after = dplyr::last_col()) %>%
    dplyr::select("Role", tidyr::everything()) %>%
    janitor::clean_names()
}

# The array a KenPom page assigns to `const <name>` in an inline script.
.kp_page_json <- function(page, name) {
  scripts <- rvest::html_text(rvest::html_elements(page, "script"))
  json <- stringr::str_match(scripts, sprintf("const %s = (\\[.*?\\]);", name))[, 2]
  json <- json[!is.na(json)]
  if (!length(json)) {
    cli::cli_abort("Could not find the {name} data on KenPom's page: the site layout has changed.")
  }
  json[[1]]
}

# Wait between page requests.
.kp_pause <- function() Sys.sleep(5)
