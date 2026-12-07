.nba_headers <-
  function(url = "https://stats.nba.com/stats/leaguegamelog?Counter=1000&Season=2019-20&Direction=DESC&LeagueID=00&PlayerOrTeam=P&SeasonType=Regular%20Season&Sorter=DATE",
           params = list()) {
    headers <- c(
      `Host` = "stats.nba.com",
      `User-Agent` = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_10_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/45.0.2454.101 Safari/537.36",
      `Accept` = "application/json, text/plain, */*",
      `Accept-Language` = "en-US,en;q=0.5",
      `x-nba-stats-origin` = "stats",
      `x-nba-stats-token` = "true",
      `Connection` = "keep-alive",
      `Origin` = "http://stats.nba.com",
      `Referer` = "https://www.nba.com/",
      `Pragma` = "no-cache",
      `Cache-Control` = "no-cache"
    )

    resp <- .retry_request(url, params = params, headers = headers)
    .stop_for_http_status(resp)

    json <- resp %>%
      .resp_text() %>%
      jsonlite::fromJSON(simplifyVector = TRUE)

    return(json)
  }


#' @title
#' **Retry http request with optional proxy**
#' @description
#' This is a thin wrapper around httr2 for NBA Stats API requests.
#' @param url Request url
#' @param params list of params
#' @param origin Origin url
#' @param referer Referer url
#' @param proxy Optional proxy config. `NULL` (default) lets libcurl honor
#'   the standard `http_proxy` / `https_proxy` / `no_proxy` environment
#'   variables. A single URL string (e.g. `"http://host:port"`) is forwarded
#'   to `httr2::req_proxy(url = proxy)`. A named list is spread as keyword
#'   args into `httr2::req_proxy()` (`url`, `port`, `username`, `password`,
#'   `auth`) for full control over authenticated proxies.
#' @param ... Additional arguments (currently unused).
#' @keywords internal
request_with_proxy <- function(url,
                               params = list(),
                               origin = "https://stats.nba.com",
                               referer = "https://www.nba.com/",
                               proxy = NULL,
                               ...) {
  headers <- c(
    `Host` = "stats.nba.com",
    `User-Agent` = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:72.0) Gecko/20100101 Firefox/72.0",
    `Accept` = "application/json, text/plain, */*",
    `Accept-Language` = "en-US,en;q=0.5",
    `x-nba-stats-origin` = "stats",
    `x-nba-stats-token` = "true",
    `Connection` = "keep-alive",
    `Referer` = "https://www.nba.com/",
    `Pragma` = "no-cache",
    `Cache-Control` = "no-cache"
  )

  resp <- .retry_request(url, params = params, headers = headers, proxy = proxy)
  .stop_for_http_status(resp)

  json <- resp %>%
    .resp_text() %>%
    jsonlite::fromJSON()

  return(json)
}

.kp_headers <- function(url = "https://kenpom.com/index.php") {
  headers <- c(
    `User-Agent` = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36",
    `Accept` = "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.7",
    `Accept-Language` = "en-US,en;q=0.9",
    `Accept-Encoding` = "gzip, deflate",
    `Connection` = "keep-alive",
    `Priority` = "u=0, i",
    `Referer` = "https://kenpom.com/",
    `Sec-Ch-Ua` = '"Google Chrome";v="131", "Chromium";v="131", "Not_A Brand";v="24"',
    `Sec-Ch-Ua-Mobile` = "?0",
    `Sec-Ch-Ua-Platform` = '"Windows"',
    `Sec-Fetch-Dest` = "document",
    `Sec-Fetch-Mode` = "navigate",
    `Sec-Fetch-Site` = "same-origin",
    `Sec-Fetch-User` = "?1",
    `Pragma` = "no-cache",
    `Cache-Control` = "private, max-age=0, no-store, no-cache, must-revalidate, post-check=0, pre-check=0",
    `Upgrade-Insecure-Requests` = 1
  )
  return(headers)
}

#' KenPom headers as a named list (for httr2 req_headers)
#' @keywords internal
.kp_headers_list <- function() {
  as.list(.kp_headers())
}

nbagl_live_endpoint <- function(endpoint) {
  base_url <- paste0("https://cdn-gleague.nba.com/static/json/liveData/", endpoint)
  return(base_url)
}

nba_live_endpoint <- function(endpoint) {
  base_url <- paste0("https://cdn.nba.com/static/json/liveData/", endpoint)
  return(base_url)
}

# The headers a Chrome page on www.nba.com sends with its XHR to the NBA CDNs.
# Shared by every wrapper that fetches cdn.nba.com or cdn-gleague.nba.com:
# nba_live_pbp(), nba_live_boxscore(), nba_todays_scoreboard(), nba_schedule(),
# nbagl_live_pbp(), nbagl_live_boxscore().
#
# Both hosts sit behind Akamai Bot Manager. Measured 2026-09-27 UTC from a
# residential IP, Windows R 4.6.1 (libcurl 8.14.1, Schannel and OpenSSL 3.5
# backends):
# - No browser headers: a 403 "Access Denied" page from both hosts.
# - The old set (User-Agent, Accept, Accept-Language, Origin, Referer):
#   cdn.nba.com sent the JSON over HTTP/2 but a 403 over HTTP/1.1.
#   cdn-gleague.nba.com, which speaks only HTTP/1.1, sent its home page
#   (200 text/html) instead of the JSON.
# - This set, which adds the client hints (sec-ch-*) and fetch metadata
#   (Sec-Fetch-*): the JSON from cdn.nba.com over HTTP/2 and HTTP/1.1, and
#   from cdn-gleague.nba.com.
# Over HTTP/1.1 the TLS client matters too. Git for Windows' curl 8.19 sent
# this exact set and was refused (403 on cdn.nba.com, the home page on
# cdn-gleague.nba.com). Only Windows R and Python requests were verified;
# Linux and macOS libcurl builds are unverified.
#
# Chrome 140, last verified live 2026-09-27 UTC (Windows R). To move to
# another version, copy the WHOLE sec-ch-ua value from a real Chrome of the
# User-Agent's major version: Chromium derives the placeholder brand and the
# brand order from the major version, so editing only the numbers is wrong.
# cdn.nba.com refused a request without Accept-Encoding (measured); the R curl
# package, not libcurl, adds Accept-Encoding by default.
.nba_cdn_headers <- function() {
  c(
    `sec-ch-ua` = '"Chromium";v="140", "Not=A?Brand";v="24", "Google Chrome";v="140"',
    `sec-ch-ua-mobile` = "?0",
    `sec-ch-ua-platform` = '"Windows"',
    `User-Agent` = paste0(
      "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 ",
      "(KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36"),
    `Accept` = "application/json, text/plain, */*",
    `Origin` = "https://www.nba.com",
    `Sec-Fetch-Site` = "same-site",
    `Sec-Fetch-Mode` = "cors",
    `Sec-Fetch-Dest` = "empty",
    `Referer` = "https://www.nba.com/",
    `Accept-Language` = "en-US,en;q=0.9"
  )
}

nba_endpoint <- function(endpoint) {
  all_endpoints <- c(
    "alltimeleadersgrids",
    "assistleaders",
    "assisttracker",
    "boxscoreadvancedv2",
    "boxscoredefensive",
    "boxscorefourfactorsv2",
    "boxscorematchups",
    "boxscoremiscv2",
    "boxscoreplayertrackv2",
    "boxscorescoringv2",
    "boxscoresimilarityscore",
    "boxscoresummaryv2",
    "boxscoresummaryv3",
    "boxscoretraditionalv2",
    "boxscoretraditionalv3",
    "boxscoreadvancedv3",
    "boxscoremiscv3",
    "boxscorescoringv3",
    "boxscoreusagev3",
    "boxscorefourfactorsv3",
    "boxscoreplayertrackv3",
    "boxscorematchupsv3",
    "boxscoredefensivev2",
    "boxscorehustlev2",
    "commonallplayers",
    "commonplayerinfo",
    "commonplayoffseries",
    "commonteamroster",
    "commonteamyears",
    "cumestatsplayer",
    "cumestatsplayergames",
    "cumestatsteam",
    "cumestatsteamgames",
    "defensehub",
    "draftboard",
    "dunkscoreleaders",
    "draftcombinedrillresults",
    "draftcombinenonstationaryshooting",
    "draftcombineplayeranthro",
    "draftcombinespotshooting",
    "draftcombinestats",
    "drafthistory",
    "fantasywidget",
    "franchisehistory",
    "franchiseleaders",
    "gravityleaders",
    "franchiseplayers",
    "gamerotation",
    "glalumboxscoresimilarityscore",
    "handlescore",
    "homepageleaders",
    "homepagev2",
    "hustlestatsboxscore",
    "infographicfanduelplayer",
    "iststandings",
    "leaderstiles",
    "leaguedashlineups",
    "leaguedashplayerbiostats",
    "leaguedashplayerclutch",
    "leaguedashplayerptshot",
    "leaguedashplayershotlocations",
    "leaguedashplayerstats",
    "leaguedashptdefend",
    "leaguedashptstats",
    "leaguedashptteamdefend",
    "leaguedashteamclutch",
    "leaguedashoppptshot",
    "leaguedashteamptshot",
    "leaguedashteamshotlocations",
    "leaguedashteamstats",
    "leaguegamefinder",
    "leaguegamelog",
    "leaguehustlestatsplayer",
    "leaguehustlestatsplayerleaders",
    "leaguehustlestatsteam",
    "leaguehustlestatsteamleaders",
    "leagueleaders",
    "leaguelineupviz",
    "leagueplayerondetails",
    "leagueseasonmatchups",
    "leaguestandings",
    "leaguestandingsv3",
    "leverageleaders",
    "matchupsrollup",
    "playbyplay", # d
    "playbyplayv2", # d
    "playbyplayv3",
    "playerawards",
    "playercareerbycollege",
    "playercareerbycollegerollup",
    "playercareerstats",
    "playercompare",
    "playerdashptpass",
    "playerdashptreb",
    "playerdashptshotdefend",
    "playerdashptshots",
    "playerdashboardbyclutch",
    "playerdashboardbygamesplits",
    "playerdashboardbygeneralsplits",
    "playerdashboardbylastngames",
    "playerdashboardbyopponent",
    "playerdashboardbyshootingsplits",
    "playerdashboardbyteamperformance",
    "playerdashboardbyyearoveryear",
    "playerestimatedmetrics",
    "playerfantasyprofile",
    "playerfantasyprofilebargraph",
    "playergamelog",
    "playergamelogs",
    "playergamestreakfinder",
    "playernextngames",
    "playerprofilev2",
    "playervsplayer",
    "playoffpicture",
    "scheduleleaguev2int",
    "scoreboard",
    "scoreboardv2",
    "shotchartdetail",
    "shotchartleaguewide",
    "shotqualityleaders",
    "shotchartlineupdetail",
    "synergyplaytypes",
    "teamandplayersvsplayers",
    "teamdashlineups",
    "teamdashptpass",
    "teamdashptreb",
    "teamdashptshots",
    "teamdashboardbyclutch",
    "teamdashboardbygamesplits",
    "teamdashboardbygeneralsplits",
    "teamdashboardbylastngames",
    "teamdashboardbyopponent",
    "teamdashboardbyshootingsplits",
    "teamdashboardbyteamperformance",
    "teamdashboardbyyearoveryear",
    "teamdetails",
    "teamestimatedmetrics",
    "teamgamelog",
    "teamgamelogs",
    "teamgamestreakfinder",
    "teamhistoricalleaders",
    "teaminfocommon",
    "teamplayerdashboard",
    "teamplayeronoffdetails",
    "teamplayeronoffsummary",
    "teamvsplayer",
    "teamyearbyyearstats",
    "videodetails",
    "videoevents",
    "videoeventsasset",
    "videostatus",
    "winprobabilitypbp",
    "zonedefenseteamleaders"
  )
  base_url <- paste0("https://stats.nba.com/stats/", endpoint)
  return(base_url)
}


#' Map stats.nba.com result sets to a named list of tibbles
#'
#' Handles `resultSets` (an array of sets) and `resultSet` (one set object,
#' whose `headers` is a vector and `rowSet` a matrix). `{}` gives `list()`.
#' @param resp A response parsed by `jsonlite::fromJSON()`.
#' @keywords internal
#' @noRd
nba_stats_map_result_sets <- function(resp) {
  sets <- if ("resultSets" %in% names(resp)) resp$resultSets else resp$resultSet
  if (!is.data.frame(sets) && length(sets$name) == 1L) {
    sets <- list(name = sets$name, headers = list(sets$headers), rowSet = list(sets$rowSet))
  }
  df_list <- purrr::map(seq_along(sets$name), function(x) {
    .nba_result_set_tibble(sets$rowSet[[x]], sets$headers[[x]])
  })
  names(df_list) <- sets$name
  df_list
}

# Headers the API spells two ways for the same column, mapped to the spelling
# the returns tables document. The `SeasonHighs` / `CareerHighs` sets of
# `playerprofilev2` and `playercareerstats` carry `GAME_ID` + `STAT_VALUE` for a
# player with games that season, and an older layout with no `GAME_ID` and
# `STATS_VALUE` otherwise (e.g. `SeasonHighs` for a retired player).
.nba_header_aliases <- c(STATS_VALUE = "STAT_VALUE")

#' One result set as a tibble
#'
#' A set with headers but no rows keeps its columns: a 0-row tibble of
#' character columns (the type a filled set parses to) named by `headers`.
#' Alternate header spellings in `.nba_header_aliases` are renamed to the
#' documented ones, unless the set already sends the documented spelling.
#' @param rows The set's `rowSet`.
#' @param headers The set's column names.
#' @keywords internal
#' @noRd
.nba_result_set_tibble <- function(rows, headers) {
  headers <- as.character(unlist(headers))
  alias <- headers %in% names(.nba_header_aliases) &
    !(.nba_header_aliases[headers] %in% headers)
  headers[alias] <- unname(.nba_header_aliases[headers[alias]])
  if (length(rows) == 0L) {
    data <- rep(list(character()), length(headers))
    names(data) <- headers
    return(dplyr::as_tibble(data, .name_repair = "minimal"))
  }
  data <- rows %>%
    data.frame(stringsAsFactors = FALSE) %>%
    dplyr::as_tibble()
  colnames(data) <- headers
  data
}

pad_id <- function(id = 21601112) {
  zeros <- 10 - nchar(id)

  if (zeros == 0) {
    return(as.character(id))
  }

  start <- strrep("0", zeros)
  paste0(start, id)
}

pad_time <- function(time = 1) {
  zeros <- 4 - nchar(time)

  if (zeros == 0) {
    return(as.character(time))
  }

  start <- strrep("0", zeros)
  paste0(start, time)
}


#' @title **rejoin schedules (when used from league game finder)**
#' @param df data frame pulled from nba_leaguegamefinder()
#' @importFrom dplyr mutate filter select left_join
#' @importFrom stringr str_detect
#' @importFrom tidyr everything
rejoin_schedules <- function(df) {
  df <- df %>%
    dplyr::mutate(
      HOME_AWAY = ifelse(stringr::str_detect(.data$MATCHUP, "@"), "AWAY", "HOME")
    ) %>%
    dplyr::select(-"WL", "MATCHUP", tidyr::everything())
  away_df <- df %>%
    dplyr::filter(.data$HOME_AWAY == "AWAY") %>%
    dplyr::select(-"HOME_AWAY") %>%
    dplyr::select("SEASON_ID", "GAME_ID", "GAME_DATE", "MATCHUP", tidyr::everything())
  colnames(away_df)[5:ncol(away_df)] <- paste0("AWAY_", colnames(away_df)[5:ncol(away_df)])
  home_df <- df %>%
    dplyr::filter(.data$HOME_AWAY == "HOME") %>%
    dplyr::select(-"HOME_AWAY", -"MATCHUP") %>%
    dplyr::select("SEASON_ID", "GAME_ID", "GAME_DATE", tidyr::everything())
  colnames(home_df)[4:ncol(home_df)] <- paste0("HOME_", colnames(home_df)[4:ncol(home_df)])
  sched_df <- away_df %>%
    dplyr::left_join(home_df, by = c("GAME_ID", "SEASON_ID", "GAME_DATE"))
  return(sched_df)
}

.ncaa_headers <- function(url) {
  headers <- c(
    `Host` = "stats.ncaa.org",
    `User-Agent` = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
    `Accept` = "application/json, text/html, text/plain, */*",
    `Accept-Language` = "en-US,en;q=0.5",
    `Accept-Encoding` = "gzip, deflate, br",
    `Pragma` = "no-cache",
    `Cache-Control` = "no-cache"
  )
  return(headers)
}
