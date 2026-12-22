#' **Get team schedule results**
#'
#'
#' @param team Team filter to select.
#' @eval .returns_rd("kp_team_schedule", inline = FALSE, unit = "game", class = "tibble")
#' @importFrom cli cli_abort
#' @importFrom dplyr filter mutate select
#' @importFrom stringr str_trim str_extract str_remove str_replace str_detect str_pad
#' @import rvest
#' @export
#' @keywords Team Schedule
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#' \donttest{
#'   try(kp_team_schedule(team = 'Florida St.', year = 2022))
#' }

kp_team_schedule <- function(team, year = 2022){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_team_schedule", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()
      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2001)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2001")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)


      ### Pull Data
      url <- paste0("https://kenpom.com/team.php?",
                    "team=",team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      if (year >= 2011) {
        sched_header_cols <- c("Day.Date","Team.Rk","Opponent.Rk","Opponent","Result",
                              "Poss","OT","Location","Record","Conference", "Postseason")
      } else {
        sched_header_cols <- c("Day.Date", "Opponent.Rk", "Opponent", "Result",
                              "Poss", "OT", "Location", "Record", "Conference", "Postseason")
      }

      sched <- (page %>%
                  rvest::html_elements(css = '#schedule-table') %>%
                  rvest::html_table()) %>%
        as.data.frame()

      ## Removing the tiers of joy column, will add back to data frame subsequently
      # sched <- sched[,1:(length(sched)-1)]
      #
      # Note: As a result of the tiers of joy column being an image (.gif) instead of text,
      # there is an extra unnamed column with no text. Antecedently, I was removing this column
      # and the resulting code below is in efforts to extract the GameId from the box/pregame link
      # and the fanmatch link date. Additionally, we add back a text-equivalent for tiers of joy.
      # I realized that since this extra column exists and the label column for
      # postseason events repeats across the entire data frame row, I could use that last repeat
      # as a label for regular vs conference tourney/postseason tourney games.
      # One small piece of good fortune in this otherwise mundane task.

      colnames(sched) <- sched_header_cols
      sched <- sched %>%
        dplyr::mutate(Postseason = ifelse(.data$Postseason == "", NA_character_, .data$Postseason)) %>%
        tidyr::fill("Postseason", .direction = c("down"))

      suppressWarnings(
        sched <- sched %>%
          dplyr::mutate(
            WL = stringr::str_replace(stringr::str_extract(.data$Result,'W|L'),",",""),
            Score = stringr::str_replace(stringr::str_extract(.data$Result,'\\d{1,3}-\\d{1,3}'),",","")) %>%
          tidyr::separate("Score", into = c("WinnerScore", "LoserScore"), sep = "-") %>%
          dplyr::mutate(
            TeamScore = dplyr::case_when(
              .data$WL == "W" & .data$Record != "" ~ as.numeric(.data$WinnerScore),
              .data$WL == "L" & .data$Record != "" ~ as.numeric(.data$LoserScore),
              .data$WL == "" ~ NA_real_),
            OpponentScore = dplyr::case_when(
              .data$WL == "L" & .data$Record != "" ~ as.numeric(.data$WinnerScore),
              .data$WL == "W" & .data$Record != "" ~ as.numeric(.data$LoserScore),
              .data$WL == "" ~ NA_real_)) %>%
          tidyr::separate("Record", into = c("W", "L"), sep = "-") %>%
          dplyr::filter(.data$Location %in% c("Home", "Away", "Neutral",
                                              "Semi-Home","Semi-Away")) %>%
          dplyr::select(
            -"WinnerScore",
            -"LoserScore") %>%
          dplyr::mutate_at(c("Opponent.Rk", "Poss","TeamScore","OpponentScore"), as.numeric)
      )
      suppressWarnings(
        if (year >= 2011){
          sched <- sched %>%
            dplyr::mutate_at(c("Team.Rk"), as.numeric)
        }
      )

      sched <- sched %>%
        dplyr::mutate(
          Team = team,
          Year = year,
          PreWP = ifelse(stringr::str_detect(.data$OT, '%'),
                         as.numeric(stringr::str_extract(.data$OT, '\\d+'))/100, NA_real_),
          OT = dplyr::case_when(
            .data$OT == "&nbsp" ~ 0,
            .data$OT == "OT" ~ 1,
            stringr::str_detect(.data$OT, "OT") ~ as.numeric(stringr::str_extract(.data$OT,'\\d')),
            TRUE ~ NA_real_),
          ConferenceGame = ifelse(.data$Conference != "", TRUE, FALSE))

      suppressWarnings(
        sched <- sched %>%
          tidyr::separate("Conference",
                          into = c("W.Conference","L.Conference"), sep = "-") %>%
          dplyr::mutate(
            W.Conference = ifelse((.data$W.Conference == "\u00d7") | (.data$W.Conference == ""), NA_real_, .data$W.Conference)
          )
      )
      if (year >= 2011) {
        sched <- sched %>%
          dplyr::select(
            "Team.Rk",
            "Team",
            "Opponent.Rk",
            "Opponent",
            "Result",
            "Poss",
            "OT",
            "PreWP",
            "Location",
            "W",
            "L",
            "W.Conference",
            "L.Conference",
            "ConferenceGame",
            "Postseason",
            "Year",
            "Day.Date")
      } else {
        sched <- sched %>%
          dplyr::select(
            "Team",
            "Opponent.Rk",
            "Opponent",
            "Result",
            "Poss",
            "OT",
            "PreWP",
            "Location",
            "W",
            "L",
            "W.Conference",
            "L.Conference",
            "ConferenceGame",
            "Postseason",
            "Year",
            "Day.Date")
      }

      suppressWarnings(
        sched <- sched %>%
          dplyr::filter(!is.na(.data$Day.Date)) %>%
          dplyr::mutate_at(c("Opponent.Rk","Poss","W", "L",
                             "W.Conference","L.Conference"), as.numeric)
      )

      sched <- sched %>%
        dplyr::mutate(
          Date.DD = stringr::str_pad(stringr::str_extract(.data$Day.Date, '\\d+'), 2, pad = "0"),
          Date.MO = NA_character_,
          Date.MO = dplyr::case_when(
            stringr::str_detect(.data$Day.Date, regex("Oct",ignore_case = TRUE)) ~ "10",
            stringr::str_detect(.data$Day.Date, regex("Nov",ignore_case = TRUE)) ~ "11",
            stringr::str_detect(.data$Day.Date, regex("Dec",ignore_case = TRUE)) ~ "12",
            stringr::str_detect(.data$Day.Date, regex("Jan",ignore_case = TRUE)) ~ stringr::str_pad(1, 2, pad = "0"),
            stringr::str_detect(.data$Day.Date, regex("Feb",ignore_case = TRUE)) ~ stringr::str_pad(2, 2, pad = "0"),
            stringr::str_detect(.data$Day.Date, regex("Mar",ignore_case = TRUE)) ~ stringr::str_pad(3, 2, pad = "0"),
            stringr::str_detect(.data$Day.Date, regex("Apr",ignore_case = TRUE)) ~ stringr::str_pad(4, 2, pad = "0")),
          Date.YR = dplyr::case_when(
            stringr::str_detect(.data$Day.Date, regex("Oct",ignore_case = TRUE)) ~ as.character(year - 1L),
            stringr::str_detect(.data$Day.Date, regex("Nov",ignore_case = TRUE)) ~ as.character(year - 1L),
            stringr::str_detect(.data$Day.Date, regex("Dec",ignore_case = TRUE)) ~ as.character(year - 1L),
            stringr::str_detect(.data$Day.Date, regex("Jan",ignore_case = TRUE)) ~ as.character(year),
            stringr::str_detect(.data$Day.Date, regex("Feb",ignore_case = TRUE)) ~ as.character(year),
            stringr::str_detect(.data$Day.Date, regex("Mar",ignore_case = TRUE)) ~ as.character(year),
            stringr::str_detect(.data$Day.Date, regex("Apr",ignore_case = TRUE)) ~ as.character(year)),
          GameDate = as.numeric(paste0(.data$Date.YR, .data$Date.MO, .data$Date.DD)),
          W.Proj = round(cummax(ifelse(is.na(.data$W), 0, .data$W)) +
                           cumsum(ifelse(is.na(.data$PreWP), 0, .data$PreWP))),
          L.Proj = round(cummax(ifelse(is.na(.data$L), 0, .data$L)) +
                           cumsum(ifelse(is.na(.data$PreWP), 0, 1 - .data$PreWP))),
          W.ConferenceProj = round(cummax(ifelse(is.na(.data$W.Conference), 0, .data$W.Conference)) +
                                     cumsum(ifelse(.data$ConferenceGame == TRUE & !is.na(.data$PreWP), .data$PreWP, 0))),
          L.ConferenceProj = round(cummax(ifelse(is.na(.data$L.Conference), 0, .data$L.Conference)) +
                                     cumsum(ifelse(.data$ConferenceGame == TRUE & !is.na(.data$PreWP), 1 - .data$PreWP, 0)))) %>%
        dplyr::select(
          -"Date.DD",
          -"Date.MO",
          -"Date.YR")

      extractor <- function(x){
        data.frame(
          ifelse(
            is.null(rvest::html_element(x, xpath = "a")),
            NA_real_,
            rvest::html_element(x, xpath = "a") %>%
              rvest::html_attr("href")), stringsAsFactors = FALSE)
      }

      img_extractor <- function(x){
        data.frame(
          ifelse(
            is.null(rvest::html_element(x, css = "a > img")),
            NA_character_,
            toupper(stringr::str_trim(
              stringr::str_replace(
                stringr::str_extract(rvest::html_element(x, css = "a > img") %>%
                                       xml2::xml_attr("src"), "a.gif|b.gif"),
                ".gif","")))),
          stringsAsFactors = FALSE)
      }

      if (year >= 2011) {
        w_links <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.w > td:not(.label):nth-child(1)")

        l_links <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.l > td:not(.label):nth-child(1)")

        un_links <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.un > td:not(.label):nth-child(1)")

        fm_links <- c(w_links,l_links,un_links)

        w_box <- page %>%
          rvest::html_elements(css = "#schedule-table") %>%
          rvest::html_elements("tr.w > td:not(.label):nth-child(5)")
        l_box <- page %>%
          rvest::html_elements(css = "#schedule-table") %>%
          rvest::html_elements("tr.l > td:not(.label):nth-child(5)")
        un_box <- page %>%
          rvest::html_elements(css = "#schedule-table") %>%
          rvest::html_elements("tr.un > td:not(.label):nth-child(5)")

        box_links <- c(w_box, l_box, un_box)

        w_tier <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.w > td:not(.label):nth-child(11)")

        l_tier <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.l > td:not(.label):nth-child(11)")

        un_tier <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.un > td:not(.label):nth-child(11)")

        tiers <- c(w_tier, l_tier, un_tier)

      } else {
        w_links <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.w > td:not(.label):nth-child(1)")

        l_links <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.l > td:not(.label):nth-child(1)")

        un_links <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.un > td:not(.label):nth-child(1)")

        fm_links <- c(w_links,l_links, un_links)

        w_box <- page %>%
          rvest::html_elements(css = "#schedule-table") %>%
          rvest::html_elements("tr.w > td:not(.label):nth-child(4)")

        l_box <- page %>%
          rvest::html_elements(css = "#schedule-table") %>%
          rvest::html_elements("tr.l > td:not(.label):nth-child(4)")

        un_box <- page %>%
          rvest::html_elements(css = "#schedule-table") %>%
          rvest::html_elements("tr.un > td:not(.label):nth-child(4)")

        box_links <- c(w_box, l_box, un_box)

        w_tier <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.w > td:not(.label):nth-child(10)")

        l_tier <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.l > td:not(.label):nth-child(10)")

        un_tier <- page %>%
          rvest::html_elements(css = '#schedule-table') %>%
          rvest::html_elements("tr.un > td:not(.label):nth-child(10)")

        tiers <- c(w_tier, l_tier, un_tier)
      }

      day = dplyr::bind_rows(lapply(fm_links,
                                    function(x){
                                      data.frame(rvest::html_text(x),
                                                 stringsAsFactors = FALSE)}))

      colnames(day) <- "Day.Date"
      fm_links <- dplyr::bind_rows(lapply(fm_links, extractor))
      names(fm_links)[1] <- "fanmatch.link"
      tiers <- dplyr::bind_rows(lapply(tiers, img_extractor))
      names(tiers)[1] <- "TiersOfJoy"

      box_links <- dplyr::bind_rows(lapply(box_links, extractor))
      names(box_links)[1] <- "pregame.box"

      sched_links <- dplyr::bind_cols(tiers, fm_links,box_links, day)

      sched_links <- sched_links %>%
        dplyr::mutate(
          Date = stringr::str_remove(stringr::str_extract(.data$fanmatch.link, "=(.+)"), "="),
          GameId = as.numeric(stringr::str_remove(stringr::str_remove(
            stringi::stri_extract_first_regex(.data$pregame.box, "=(.+)"), "="), "&(.+)"))) %>%
        dplyr::select(
          "Date",
          "GameId",
          "TiersOfJoy",
          "Day.Date")

      ### Add Date and GameId back back to data frame
      sched <- dplyr::left_join(sched, sched_links, by = "Day.Date")

      ### Store Data
      kenpom <- sched %>%
        dplyr::arrange(.data$GameDate) %>%
        dplyr::mutate(Postseason = ifelse(is.na(.data$Postseason), "Regular", .data$Postseason)) %>%
        janitor::clean_names()

    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.Date()} - No team schedule tables available for {team} - {year}",
      args = .args
    ),
    finally = {
    }
  )
  return(kenpom)
}

#' **Get KenPom's team game plan page**
#'
#'
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#' @eval .returns_rd("kp_gameplan", inline = FALSE, class = "tibble")
#' @importFrom cli cli_abort
#' @importFrom dplyr filter select rename mutate case_when mutate_at bind_rows
#' @importFrom tidyr separate everything
#' @importFrom stringr str_trim str_extract str_remove str_replace str_detect
#' @import rvest
#' @export
#' @keywords Game Plan
#' @family KenPom Team Functions
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#' \donttest{
#'    try(kp_gameplan(team='Florida St.', year=2021))
#' }

kp_gameplan <- function(team, year=2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_gameplan", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()
      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2001)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2001")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)


      ### Pull Data
      url <- paste0("https://kenpom.com/gameplan.php?",
                    "team=", team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      header_cols <- c("Date","Opponent.Rk",	"Opponent","Result","Location","Pace",
                       "Off.Eff", "Off.Eff.Rk", "Off.eFG.Pct",	"Off.TO.Pct",	"Off.OR.Pct", "Off.FTR",
                       "Off.FGM_2-A", "Off.FG_2.Pct", "Off.FGM_3-A",	"Off.FG_3.Pct",	"Off.FG_3A.Pct",
                       "Def.Eff", "Def.Eff.Rk", "Def.eFG.Pct",	"Def.TO.Pct",	"Def.OR.Pct", "Def.FTR",
                       "Def.FGM_2-A",	"Def.FG_2.Pct",	"Def.FGM_3-A", "Def.FG_3.Pct",	"Def.FG_3A.Pct")


      gp <- (page %>%
               rvest::html_elements(css = '#schedule-table'))[[1]] %>%
        rvest::html_table() %>%
        as.data.frame()

      colnames(gp) <- header_cols

      gp <- gp %>%
        dplyr::filter(.data$Location != "")
      suppressWarnings(
        gp <- gp %>%
          dplyr::mutate(
            WL = stringr::str_replace(stringr::str_extract(.data$Result,'W|L'),",",""),
            Score = stringr::str_replace(stringr::str_extract(.data$Result,'\\d{1,3}-\\d{1,3}'),",","")) %>%
          tidyr::separate("Score", into = c("WinnerScore", "LoserScore"), sep = "-") %>%
          dplyr::mutate(
            TeamScore = dplyr::case_when(
              .data$WL == "W"  ~ as.numeric(.data$WinnerScore),
              .data$WL == "L"  ~ as.numeric(.data$LoserScore),
              .data$WL == "" ~ NA_real_),
            OpponentScore = dplyr::case_when(
              .data$WL == "L" ~ as.numeric(.data$WinnerScore),
              .data$WL == "W" ~ as.numeric(.data$LoserScore),
              .data$WL == "" ~ NA_real_),
            Date.DD = stringr::str_pad(stringr::str_extract(.data$Date,'\\d+'), 2, pad = "0"),
            Date.MO = NA_character_,
            Date.MO = dplyr::case_when(
              stringr::str_detect(.data$Date, regex("Oct", ignore_case = TRUE)) ~ "10",
              stringr::str_detect(.data$Date, regex("Nov", ignore_case = TRUE)) ~ "11",
              stringr::str_detect(.data$Date, regex("Dec", ignore_case = TRUE)) ~ "12",
              stringr::str_detect(.data$Date, regex("Jan", ignore_case = TRUE)) ~ stringr::str_pad(1, 2, pad="0"),
              stringr::str_detect(.data$Date, regex("Feb", ignore_case = TRUE)) ~ stringr::str_pad(2, 2, pad="0"),
              stringr::str_detect(.data$Date, regex("Mar", ignore_case = TRUE)) ~ stringr::str_pad(3, 2, pad="0"),
              stringr::str_detect(.data$Date, regex("Apr", ignore_case = TRUE)) ~ stringr::str_pad(4, 2, pad="0")
            ),
            Date.YR = dplyr::case_when(
              stringr::str_detect(.data$Date, regex("Oct", ignore_case = TRUE)) ~ as.character(year - 1L),
              stringr::str_detect(.data$Date, regex("Nov", ignore_case = TRUE)) ~ as.character(year - 1L),
              stringr::str_detect(.data$Date, regex("Dec", ignore_case = TRUE)) ~ as.character(year - 1L),
              stringr::str_detect(.data$Date, regex("Jan", ignore_case = TRUE)) ~ as.character(year),
              stringr::str_detect(.data$Date, regex("Feb", ignore_case = TRUE)) ~ as.character(year),
              stringr::str_detect(.data$Date, regex("Mar", ignore_case = TRUE)) ~ as.character(year),
              stringr::str_detect(.data$Date, regex("Apr", ignore_case = TRUE)) ~ as.character(year)
            ),
            Day.Date = .data$Date,
            Date = as.Date(paste(.data$Date.YR, .data$Date.MO, .data$Date.DD, sep = "-")),
            GameDate = as.numeric(paste0(.data$Date.YR, .data$Date.MO, .data$Date.DD))) %>%
          dplyr::select(
            -"Date.DD",
            -"Date.MO",
            -"Date.YR")
      )
      cor <- gp[(nrow(gp) - 2):nrow(gp),]
      cor <- cor %>%
        dplyr::select(
          "Location",
          "Pace",
          "Off.eFG.Pct",
          "Off.TO.Pct",
          "Off.OR.Pct",
          "Off.FTR",
          "Def.eFG.Pct",
          "Def.TO.Pct",
          "Def.OR.Pct",
          "Def.FTR") %>%
        dplyr::rename("Correlations (R x 100)" = "Location")
      cor <- cor[2:3,] %>%
        janitor::clean_names()
      suppressWarnings(
        gp <- gp %>%
          dplyr::filter(!is.na(as.numeric(.data$Off.Eff))) %>%
          tidyr::separate("Off.FGM_2-A", into = c("Off.FGM_2","Off.FGA_2")) %>%
          tidyr::separate("Off.FGM_3-A", into = c("Off.FGM_3","Off.FGA_3")) %>%
          tidyr::separate("Def.FGM_2-A", into = c("Def.FGM_2","Def.FGA_2")) %>%
          tidyr::separate("Def.FGM_3-A", into = c("Def.FGM_3","Def.FGA_3")) %>%
          dplyr::mutate_at(c("Opponent.Rk", "Pace", "Off.Eff", "Off.Eff.Rk",
                             "Off.eFG.Pct",	"Off.TO.Pct",	"Off.OR.Pct", "Off.FTR",
                             "Off.FGM_2", "Off.FGA_2", "Off.FG_2.Pct",
                             "Off.FGM_3", "Off.FGA_3","Off.FG_3.Pct",	"Off.FG_3A.Pct",
                             "Def.Eff", "Def.Eff.Rk", "Def.eFG.Pct",	"Def.TO.Pct",
                             "Def.OR.Pct", "Def.FTR", "Def.FGM_2", "Def.FGA_2",
                             "Def.FG_2.Pct",	"Def.FGM_3", "Def.FGA_3",
                             "Def.FG_3.Pct",	"Def.FG_3A.Pct", "TeamScore","OpponentScore"), as.numeric)
      )
      ### Store Data
      gp <- gp %>%
        dplyr::select(
          -"WinnerScore",
          -"LoserScore") %>%
        janitor::clean_names()

      z <- data.frame()
      y <- page %>%
        rvest::html_elements(css = '.dist-table')
      if (length(y) > 0) {
        for (i in 1:length(y)) {
          header_cols <- c("Team","C.Pct","PF.Pct","SF.Pct","SG.Pct","PG.Pct")
          d <- (page %>%
                  rvest::html_elements(css = '.dist-table'))[[i]] %>%
            rvest::html_table(convert = FALSE) %>%
            as.data.frame()
          category <- colnames(d)[1]
          colnames(d) <- header_cols

          d$Category <- category
          d <- .kp_split_ranks(d, stats::setNames(rep(1, 5), header_cols[-1]))
          d$C.Pct.D1.Avg = as.numeric(d[3, "C.Pct"])
          d$PF.Pct.D1.Avg = as.numeric(d[3, "PF.Pct"])
          d$SF.Pct.D1.Avg = as.numeric(d[3, "SF.Pct"])
          d$SG.Pct.D1.Avg = as.numeric(d[3, "SG.Pct"])
          d$PG.Pct.D1.Avg = as.numeric(d[3, "PG.Pct"])
          d <- d %>%
            dplyr::filter(!is.na(.data$C.Pct.Rk)) %>%
            dplyr::select(
              "Team",
              "Category",
              tidyr::everything())

          z <- dplyr::bind_rows(z, d)

        }
      }
      z <- z %>%
        janitor::clean_names()
      kenpom <- c(list(gp),list(cor),list(z))
      names(kenpom) <- c("gameplan", "correlations", "position_distributions")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.Date()} - No Game Plan Points distribution tables available for {team} - {year}",
      args = .args
    ),
    finally = {
    }
  )
  return(kenpom)
}

#' **Get KenPom's team opponent tracker page**
#'
#'
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#' @eval .returns_rd("kp_opptracker", inline = FALSE, unit = "game", class = "tibble")
#' @importFrom cli cli_abort
#' @importFrom dplyr filter
#' @import rvest
#' @export
#' @keywords Opponent Tracker
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#' \donttest{
#'   try(kp_opptracker(team = 'Florida St.', year = 2021))
#' }

kp_opptracker <- function(team, year = 2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_opptracker", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()
      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2001)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2001")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)




      ### Pull Data
      url <- paste0("https://kenpom.com/opptracker.php?",
                    "team=", team_name,
                    "&y=", year,
                    "&t=o")

      page_o <- .kp_get_page(browser, url)
      .kp_pause()
      header_cols <- c("Date","Opponent","Result","AdjOE","AdjOE.Rk",
                       "Off.eFG.Pct","Off.eFG.Pct.Rk","Off.TO.Pct","Off.TO.Pct.Rk",
                       "Off.OR.Pct","Off.OR.Pct.Rk","Off.FTRate","Off.FTRate.Rk",
                       "Off.FG_2.Pct","Off.FG_2.Pct.Rk","Off.FG_3.Pct","Off.FG_3.Pct.Rk",
                       "Off.FT.Pct","Off.FT.Pct.Rk","Off.FG_3A.Pct","Off.FG_3A.Pct.Rk")
      if (year >= 2010) {
        header_cols <- c(header_cols, "Off.APL","Off.APL.Rk")
      }

      opptracker_o <- (page_o %>%
                         rvest::html_elements(css = '#conf-table'))[[1]] %>%
        rvest::html_table() %>%
        as.data.frame()

      colnames(opptracker_o) <- header_cols


      suppressWarnings(
        opptracker_o <- opptracker_o %>%
          dplyr::filter(!is.na(as.numeric(.data$Off.eFG.Pct)))
      )
      suppressWarnings(
        opptracker_o <- opptracker_o %>%
          dplyr::mutate(
            Team = team,
            WL = stringr::str_replace(stringr::str_extract(.data$Result,'W|L'),",",""),
            Score = stringr::str_replace(stringr::str_extract(.data$Result,'\\d{1,3}-\\d{1,3}'),",","")) %>%
          tidyr::separate("Score", into = c("WinnerScore", "LoserScore"), sep = "-") %>%
          dplyr::mutate(
            TeamScore = dplyr::case_when(
              .data$WL == "W"  ~ as.numeric(.data$WinnerScore),
              .data$WL == "L"  ~ as.numeric(.data$LoserScore),
              .data$WL == "" ~ NA_real_),
            OpponentScore = dplyr::case_when(
              .data$WL == "L" ~ as.numeric(.data$WinnerScore),
              .data$WL == "W" ~ as.numeric(.data$LoserScore),
              .data$WL == "" ~ NA_real_),
            Date.DD = stringr::str_pad(stringr::str_extract(.data$Date,'\\d+'), 2, pad = "0"),
            Date.MO = NA_character_,
            Date.MO = dplyr::case_when(
              stringr::str_detect(.data$Date, regex("Oct", ignore_case = TRUE)) ~ "10",
              stringr::str_detect(.data$Date, regex("Nov", ignore_case = TRUE)) ~ "11",
              stringr::str_detect(.data$Date, regex("Dec", ignore_case = TRUE)) ~ "12",
              stringr::str_detect(.data$Date, regex("Jan", ignore_case = TRUE)) ~ stringr::str_pad(1, 2, pad="0"),
              stringr::str_detect(.data$Date, regex("Feb", ignore_case = TRUE)) ~ stringr::str_pad(2, 2, pad="0"),
              stringr::str_detect(.data$Date, regex("Mar", ignore_case = TRUE)) ~ stringr::str_pad(3, 2, pad="0"),
              stringr::str_detect(.data$Date, regex("Apr", ignore_case = TRUE)) ~ stringr::str_pad(4, 2, pad="0")
            ),
            Date.YR = dplyr::case_when(
              stringr::str_detect(.data$Date, regex("Oct",ignore_case = TRUE)) ~ as.character(year - 1L),
              stringr::str_detect(.data$Date, regex("Nov",ignore_case = TRUE)) ~ as.character(year - 1L),
              stringr::str_detect(.data$Date, regex("Dec",ignore_case = TRUE)) ~ as.character(year - 1L),
              stringr::str_detect(.data$Date, regex("Jan",ignore_case = TRUE)) ~ as.character(year),
              stringr::str_detect(.data$Date, regex("Feb",ignore_case = TRUE)) ~ as.character(year),
              stringr::str_detect(.data$Date, regex("Mar",ignore_case = TRUE)) ~ as.character(year),
              stringr::str_detect(.data$Date, regex("Apr",ignore_case = TRUE)) ~ as.character(year)
            ),
            Day.Date = .data$Date,
            Date = as.Date(paste(.data$Date.YR, .data$Date.MO, .data$Date.DD, sep = "-")),
            GameDate = as.numeric(paste0(.data$Date.YR, .data$Date.MO, .data$Date.DD))) %>%
          dplyr::select(
            -"Date.DD",
            -"Date.MO",
            -"Date.YR",
            -"WinnerScore",
            -"LoserScore")
      )

      header_cols <- c("Date","Opponent","Result","AdjDE","AdjDE.Rk",
                       "Def.eFG.Pct","Def.eFG.Pct.Rk","Def.TO.Pct","Def.TO.Pct.Rk",
                       "Def.OR.Pct","Def.OR.Pct.Rk","Def.FTRate","Def.FTRate.Rk",
                       "Def.FG_2.Pct","Def.FG_2.Pct.Rk","Def.FG_3.Pct","Def.FG_3.Pct.Rk",
                       "Def.Blk.Pct","Def.Blk.Pct.Rk","Def.FG_3A.Pct","Def.FG_3A.Pct.Rk")

      if (year >= 2010) {
        header_cols <- c(header_cols, "Def.APL","Def.APL.Rk")
      }

      ### Pull Data
      url <- paste0("https://kenpom.com/opptracker.php?",
                    "team=", team_name,
                    "&y=", year,
                    "&t=d")

      page_d <- .kp_get_page(browser, url)
      .kp_pause()
      opptracker_d <- (page_d %>%
                         rvest::html_elements(css = '#conf-table'))[[1]] %>%
        rvest::html_table() %>%
        as.data.frame()

      colnames(opptracker_d) <- header_cols

      suppressWarnings(
        opptracker_d <- opptracker_d %>%
          dplyr::filter(!is.na(as.numeric(.data$Def.eFG.Pct)))
      )
      opptracker <- dplyr::bind_cols(opptracker_o, opptracker_d[,4:ncol(opptracker_d)])
      ### Store Data
      kenpom <- opptracker %>%
        dplyr::select(
          "Date",
          "GameDate",
          "Day.Date",
          "WL",
          "Team",
          "TeamScore",
          "Opponent",
          "OpponentScore",
          tidyr::everything()) %>%
        janitor::clean_names()
    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - {team} - {year} Team opponent tracker data is missing",
      args = .args
    ),
    finally = {

    }
  )
  return(kenpom)
}

#' **Get KenPom's player stats from the team page**
#'
#'
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#' @eval .returns_rd("kp_team_players", inline = FALSE, unit = "player", class = "tibble")
#' @importFrom cli cli_abort
#' @importFrom dplyr select mutate filter case_when mutate_at bind_cols bind_rows
#' @importFrom stringr str_extract str_remove str_replace str_detect
#' @importFrom tidyr everything separate
#' @import rvest
#' @export
#' @keywords Team Player Stats
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#'   \donttest{
#'     try(kp_team_players(team = 'Florida St.', year = 2024))
#'   }
#'

kp_team_players <- function(team, year = 2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_team_players", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()
      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2002)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2002")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)


      ### Pull Data
      url <- paste0("https://kenpom.com/team.php?",
                    "team=",team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      kenpom <- page %>%
        rvest::html_element("#player-table") %>%
        .kp_player_table(team = team, year = year, rank_col = "NationalRank")
    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - No Player Data available for {team} in {year}",
      args = .args
    ),
    finally = {

    }
  )


  return(kenpom)
}

#' **Get KenPom's player career stats from the player page**
#'
#'
#' @rdname kp_team_schedule
#' @param player_id Player Id filter to select.
#' @eval .returns_rd("kp_player_career", inline = FALSE, class = "tibble")
#' @importFrom cli cli_abort
#' @importFrom dplyr select mutate filter case_when mutate_at bind_cols bind_rows
#' @importFrom stringr str_extract str_remove str_replace str_detect
#' @importFrom tidyr everything separate
#' @import rvest
#' @export
#' @keywords Player Career Stats
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#'   \donttest{
#'     try(kp_player_career(player_id = '41180'))
#'   }
#'
kp_player_career <- function(player_id){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_player_career", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)

      browser <- login()

      ### Pull Data
      url <- paste0("https://kenpom.com/player.php?",
                    "p=",player_id)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      #--- Player Info ----
      player_info <- (page %>%
                        rvest::html_elements(css = 'span.name')) %>%
        rvest::html_text() %>%
        as.data.frame()
      colnames(player_info) <- "Player"
      player_town <- (page %>%
                        rvest::html_elements(css = 'span.town')) %>%
        rvest::html_text() %>%
        as.data.frame()
      colnames(player_town) <- "Num"
      player_town <- player_town %>%
        tidyr::separate("Num", into = c("Number", "Town", "DateOfBirth"), sep = "\u00b7")
      player_info <- dplyr::bind_cols(player_info, player_town)

      #--- Player Career Average Stats ----
      players_header_cols <- c("Year","Team","Hgt","Wgt","Yr","G","Min.Pct","ORtg",
                               "Poss.Pct","Shots.Pct","eFG.Pct","TS.Pct","OR.Pct",
                               "DR.Pct","ARate","TORate","Blk.Pct",
                               "Stl.Pct","FCper40","FDper40","FTRate",
                               "FTM-A","FT.Pct","FG_2M-A","FG_2.Pct","FG_3M-A",
                               "FG_3.Pct")
      players <- (page %>%
                    rvest::html_elements(css = '#player-table'))[[1]] %>%
        rvest::html_table(convert = FALSE)

      colnames(players) <- players_header_cols

      players <- players %>%
        dplyr::mutate(
          Position = gsub('[0-9]','',.data$Year),
          Year = gsub('[^0-9]','',.data$Year),
          GroupRank = stringr::str_extract(.data$Team,"National Rank|Conference Rank"),
          Team = stringr::str_trim(stringr::str_replace(.data$Team,"National Rank|Conference Rank", "")),
          Team.Finish = stringr::str_extract(.data$Team, stringr::regex('R1|R2|S16|E8|F4|2nd|CH',ignore_case = FALSE)),
          Team = stringr::str_replace(.data$Team, stringr::regex(' R1| R2| S16| E8| F4| 2nd| CH',ignore_case = FALSE),""),
          Team.Rk = gsub("[^0-9]", "",stringr::str_extract(.data$Team, stringr::regex('\\d{1,3}')))
        )

      # separating the career totals so as to not fill those columns (they're empty in the table)
      players_career <- players[(nrow(players) - 2):nrow(players),]
      players <- players[1:(nrow(players) - 3),]
      # Now need to fill year to create a join column for the age and player comps columns
      players <- players %>%
        dplyr::mutate(Year = ifelse(.data$Year == "", NA_real_, .data$Year)) %>%
        tidyr::fill("Year", .direction = c("down"))

      player_age <- players %>%
        dplyr::filter(stringr::str_detect(.data$Team,'Age:')) %>%
        dplyr::select(
          "Year",
          "Team",
          "Min.Pct") %>%
        dplyr::rename(
          "Age" = "Team",
          "Comparisons" = "Min.Pct") %>%
        dplyr::mutate(
          Age = stringr::str_replace(.data$Age, "Age: ", ""),
          Comparisons = stringr::str_replace(.data$Comparisons, "Similar: ", "")
        )

      players <- players %>%
        dplyr::filter(!(stringr::str_detect(.data$Team,'Age:')),
                      !(stringr::str_detect(.data$Min.Pct,'Similar'))) %>%
        dplyr::mutate(
          NCAASeed = stringr::str_extract(.data$Team, stringr::regex(' \\d{1,2}')))

      players <- dplyr::mutate(players,
                               "Team" = sapply(.data$Team, function(arg) {
                                 stringr::str_trim(stringr::str_replace(stringr::str_remove(arg,'\\d+| \\*| \\*+'),'\\d+|\\*+','')) }))


      players <- players %>%
        dplyr::mutate(
          Hgt = ifelse(.data$Hgt == "", NA_character_, .data$Hgt),
          Wgt = ifelse(.data$Wgt == "", NA_character_, .data$Wgt),
          Yr = ifelse(.data$Yr == "", NA_character_, .data$Yr),
          Position = ifelse(.data$Position == "", NA_character_, .data$Position),
          Name = player_info$Player,
          Number = player_info$Number,
          Hometown = player_info$Town,
          DateOfBirth = player_info$DateOfBirth) %>%
        tidyr::fill("Hgt", .direction = c("down")) %>%
        tidyr::fill("Wgt", .direction = c("down")) %>%
        tidyr::fill("Yr", .direction = c("down")) %>%
        tidyr::fill("Position", .direction = c("down")) %>%
        tidyr::fill("Team.Rk", .direction = c("down")) %>%
        dplyr::group_by(.data$Year) %>%
        tidyr::fill("Team.Finish", .direction = c("down")) %>%
        tidyr::fill("NCAASeed", .direction = c("down")) %>%
        dplyr::ungroup() %>%
        dplyr::bind_rows(players_career) %>%
        dplyr::left_join(player_age, by = c("Year"))

      suppressWarnings(
        players <- players %>%
          tidyr::separate("FTM-A", into = c("FTM", "FTA")) %>%
          tidyr::separate("FG_2M-A", into = c("FGM_2", "FGA_2")) %>%
          tidyr::separate("FG_3M-A", into = c("FGM_3", "FGA_3")) %>%
          # a ranked statistic carries its rank in the cell, which is not returned
          dplyr::mutate_at(c("Min.Pct", "ORtg", "Poss.Pct", "Shots.Pct", "eFG.Pct",
                             "TS.Pct", "OR.Pct", "DR.Pct", "ARate", "TORate", "Blk.Pct",
                             "Stl.Pct", "FCper40", "FDper40", "FTRate"), .kp_cell_value) %>%
          dplyr::mutate_at(c("FT.Pct", "FG_2.Pct", "FG_3.Pct"), .kp_cell_value, digits = 3) %>%
          dplyr::mutate_at(c("Year", "Wgt", "G", "Min.Pct",
                             "ORtg", "Poss.Pct", "Shots.Pct", "eFG.Pct",
                             "TS.Pct", "OR.Pct", "DR.Pct", "ARate",
                             "TORate", "Blk.Pct", "Stl.Pct", "FCper40",
                             "FDper40", "FTRate","FTM", "FTA", "FT.Pct",
                             "FGM_2", "FGA_2", "FG_2.Pct",
                             "FGM_3", "FGA_3", "FG_3.Pct",
                             "Team.Rk", "NCAASeed", "Number"), as.numeric)
      )

      players_team_name <- players %>%
        dplyr::filter(!(stringr::str_detect(.data$Team ,"Tier A|Conference|Career"))) %>%
        dplyr::select(
          "Year",
          "Team",
          "Name",
          "Position")

      img_extractor <- function(x){
        data.frame(
          ifelse(
            is.null(rvest::html_element(x, css = "a > img")),
            NA_character_,
            toupper(stringr::str_trim(
              stringr::str_replace(
                stringr::str_extract(rvest::html_element(x, css = "a > img") %>%
                                       xml2::xml_attr("src"), "a.gif|b.gif"),
                ".gif","")))),
          stringsAsFactors = FALSE)
      }
      players <- players %>%
        dplyr::select(
          "Year",
          "Team.Rk",
          "Team",
          "Number",
          "Name",
          "Position",
          tidyr::everything()) %>%
        janitor::clean_names()
      s <- (page %>%
              rvest::html_elements(css = '#schedule-table'))
      schedule_games <- data.frame()
      for (i in 1:length(s)) {

        header <- (page %>%
                     rvest::html_elements(css = 'div.gamelogdiv > h3'))[[i]] %>%
          rvest::html_text()
        sched_header_cols <- c("Opponent.Tier", "Date", "Opponent.Rk", "Opponent",
                               "Result","OT", "Location", "GameType",
                               "MVP", "Start", "MinutesPlayed", "ORtg", "Poss.Pct",
                               "Pts", "FG_2M-A", "FG_3M-A", "FTM-A",
                               "OR", "DR", "A", "TO", "Blk", "Stl", "PF")

        sched <-  ((page %>%
                      rvest::html_elements(css = '#schedule-table'))[[i]] %>%
                     rvest::html_table())[,1:24]

        colnames(sched) <- sched_header_cols
        rownames(sched) <- NULL
        sched <- sched %>% dplyr::filter(.data$Date != "")
        sched$GameData <- header
        sched <- sched %>%
          dplyr::mutate(Year = as.numeric(stringr::str_replace(.data$GameData," Game Data",""))) %>%
          dplyr::select(-"GameData")
        sched <- sched %>%
          dplyr::left_join(players_team_name, by = "Year")

        suppressWarnings(
          sched <- sched %>%
            tidyr::separate("FTM-A", into = c("FTM", "FTA")) %>%
            tidyr::separate("FG_2M-A", into = c("FGM_2", "FGA_2")) %>%
            tidyr::separate("FG_3M-A", into = c("FGM_3", "FGA_3")) %>%
            dplyr::mutate_at(c("Opponent.Rk","MinutesPlayed","ORtg","Poss.Pct",
                               "Pts","OR","DR","A","TO",
                               "FTM", "FTA","FGM_2", "FGA_2",
                               "FGM_3", "FGA_3",
                               "Blk","Stl","PF"), as.numeric)
        )
        sched <- sched %>%
          dplyr::select(
            "Year",
            "Team",
            "Name",
            "Position",
            tidyr::everything())
        schedule_games <- dplyr::bind_rows(schedule_games,sched)
      }
      schedule_games <- schedule_games %>%
        janitor::clean_names()
      ### Store Data
      kenpom <- c(list(players),list(schedule_games))
      names(kenpom) <- c("player_stats", "gamelog")
    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - No Player Career Data available for {player_id}",
      args = .args
    ),
    finally = {

    }
  )
  return(kenpom)
}
#' **Get Minutes Matrix from Expanded Player Page**
#'
#'
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#' @return Returns a tibble of minutes matrix data
#'
#' @importFrom cli cli_abort
#' @importFrom dplyr mutate filter
#' @import rvest
#' @export
#' @keywords Minutes Matrix
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#'   \donttest{
#'     try(kp_minutes_matrix(team = 'Florida St.', year = 2021))
#'   }
#'
#'
kp_minutes_matrix <- function(team, year = 2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_minutes_matrix", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()

      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2014)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2014")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)


      ### Pull Data
      url <- paste0("https://kenpom.com/player-expanded.php?",
                    "team=",team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      header_cols <- c("Date","Opponent.Rk","Opponent","Result")

      x <- (page %>%
              rvest::html_elements(css = '#minutes-table'))[[1]] %>%
        rvest::html_table() %>%
        as.data.frame()



      colnames(x)[1:4] <- header_cols

      team_name <- gsub("\\+"," ",team)
      suppressWarnings(
        x <- x %>%
          dplyr::filter(!is.na(as.numeric(.data$Opponent.Rk)))

      )

      x <- x %>%
        dplyr::mutate(Team = team_name,
                      Year = year)

      ### Store Data
      kenpom <- x %>%
        janitor::clean_names()

    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - {team} - {year} minutes matrix is missing",
      args = .args
    ),
    finally = {

    }
  )
  return(kenpom)
}


#' **Get Team Player Stats**
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#'
#' @eval .returns_rd("kp_team_player_stats", inline = FALSE, class = "data frame")
#' @importFrom cli cli_abort
#' @importFrom dplyr select mutate filter case_when mutate_at bind_cols bind_rows
#' @importFrom stringr str_extract str_remove str_replace str_detect
#' @importFrom tidyr everything separate
#' @import rvest
#' @export
#' @keywords Team Player Stats
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#'   \donttest{
#'     try(kp_team_player_stats(team = 'Florida St.', year = 2021))
#'   }
kp_team_player_stats <- function(team, year = 2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_team_player_stats", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()

      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2014)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2014")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)




      ### Pull Data
      url <- paste0("https://kenpom.com/player-expanded.php?",
                    "team=",team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      players <- rvest::html_elements(page, "#player-table")
      # the conference table appears once conference play starts
      kenpom <- lapply(seq_len(min(2L, length(players))), function(i) {
        .kp_player_table(
          players[[i]],
          team = team, year = year, rank_col = "GroupRank",
          category = c("All Games", "Conference Games")[[i]]
        )
      })
      names(kenpom) <- c("all_games", "conference_games")[seq_along(kenpom)]
    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - {team} - {year} team player stats are missing",
      args = .args
    ),
    finally = {

    }
  )
  return(kenpom)
}


#' **Get Depth Chart Last 5 Games from Team Page**
#'
#'
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#' @eval .returns_rd("kp_team_depth_chart", inline = FALSE, unit = "rostered player", class = "data frame")
#' @importFrom cli cli_abort
#' @importFrom dplyr select mutate filter rename
#' @importFrom stringr str_extract
#' @import rvest
#' @export
#' @keywords Depth Chart
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#'   \donttest{
#'     try(kp_team_depth_chart(team = 'Florida St.', year= 2021))
#'   }
#'
#'

kp_team_depth_chart <- function(team, year= 2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_team_depth_chart", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()

      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2014)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2014")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)


      ### Pull Data
      url <- paste0("https://kenpom.com/team.php?",
                    "team=",team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()

      # KenPom removed the `#dc-table` depth chart table (#152); team.php
      # now renders an empty `<div id="depth-chart">` client-side from a
      # `const players = [...]` JSON array embedded in an inline <script>
      # tag. Extract that JSON directly rather than scraping rendered HTML.
      players_json <- .kp_page_json(page, "players")

      depth1 <- jsonlite::fromJSON(players_json) %>%
        dplyr::rename(
          player_id = "playerID",
          player_name = "Name",
          class_year = "Year",
          height = "Height",
          weight = "Weight"
        ) %>%
        dplyr::mutate(
          team = team,
          year = year,
          pct_pg = .data$PctPG / 100,
          pct_sg = .data$PctSG / 100,
          pct_sf = .data$PctSF / 100,
          pct_pf = .data$PctPF / 100,
          pct_c = .data$PctC / 100,
          pct_poss = .data$PctPoss / 100,
          fta = as.integer(.data$FTA),
          fg2a = as.integer(.data$FG2A),
          fg3a = as.integer(.data$FG3A)
        ) %>%
        dplyr::select(
          "team",
          "year",
          "player_id",
          "player_name",
          "class_year",
          "height",
          "weight",
          "pct_pg",
          "pct_sg",
          "pct_sf",
          "pct_pf",
          "pct_c",
          "pct_poss",
          "fta",
          "fg2a",
          "fg3a"
        )

      ### Store Data
      kenpom <- depth1
    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - {team} - {year} Team Depth Chart is missing",
      args = .args
    ),
    finally = {
    }
  )
  return(kenpom)
}

#' **Get Lineups Last 5 Games from Team Page**
#'
#'
#' @rdname kp_team_schedule
#' @param team Team filter to select.
#' @param year Year of data to pull
#' @eval .returns_rd("kp_team_lineups", inline = FALSE, unit = "game", class = "data frame")
#' @importFrom cli cli_abort
#' @importFrom dplyr select mutate filter
#' @importFrom stringr str_remove str_replace str_extract
#' @import rvest
#' @export
#' @keywords Depth Chart
#' @family KenPom Team Functions
#'
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#'   \donttest{
#'     try(kp_team_lineups(team = 'Florida St.', year = 2021))
#'   }
#'

kp_team_lineups <- function(team, year=2021){
  .args <- mget(setdiff(names(formals()), "..."))

  kenpom <- NULL

  tryCatch(
    expr = .hoopR_with_warnings("kp_team_lineups", {
      if (!has_kp_user_and_pw()) stop("This function requires a KenPom subscription e-mail and password combination,\n      set as the system environment variables KP_USER and KP_PW.", "\n       See ?kp_user_pw for details.", call. = FALSE)
      browser <- login()

      if (!(is.numeric(year) && nchar(year) == 4 && year >= 2010)) {
        # Check if year is numeric, if not NULL
        cli::cli_abort("Enter valid year as a number (YYYY), data only goes back to 2010")
      }

      if (!(team %in% hoopR::teams_links$Team)) {
        cli::cli_abort("Incorrect team name as compared to the website, see hoopR::teams_links for team name parameter specifications.")
      }
      team_name <- .kp_team_slug(team)


      ### Pull Data
      url <- paste0("https://kenpom.com/team.php?",
                    "team=",team_name,
                    "&y=", year)

      page <- .kp_get_page(browser, url)
      .kp_pause()
      # the page draws the lineups from this data; the `#dc-table2` table is gone
      lineups <- jsonlite::fromJSON(.kp_page_json(page, "lineups"), simplifyVector = FALSE)
      positions <- c("PG", "SG", "SF", "PF", "C")
      kenpom <- lapply(lineups, function(lineup) {
        players <- lapply(seq_along(positions), function(i) {
          player <- lineup[[paste0("Player", i, "_data")]]
          name <- lineup[[paste0("Player", i)]]
          name <- if (nzchar(name %||% "")) stringr::str_split_fixed(name, " ", 2)[1, ] else c(NA, "")
          cols <- list(
            Number = as.numeric(player$Number %||% NA),
            PlayerFirstName = as.character(name[[1]]),
            PlayerLastName = dplyr::na_if(name[[2]], ""),
            Hgt = player$Height %||% NA_character_,
            Wgt = as.numeric(player$Weight %||% NA),
            Yr = player$Year %||% NA_character_
          )
          names(cols) <- paste0(positions[[i]], ".", names(cols))
          cols
        })
        dplyr::as_tibble(c(
          list(Year = year, Team = team, Min.Pct = lineup$PctPT / 100),
          do.call(c, players)
        ))
      }) %>%
        dplyr::bind_rows() %>%
        as.data.frame() %>%
        janitor::clean_names()
    }),
    error = function(e) .report_api_error(
      e,
      hint = "{Sys.time()} - {team} - {year} Team Lineups are missing",
      args = .args
    ),
    finally = {
    }
  )
  return(kenpom)
}
