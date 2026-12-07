#' **Get NBA Stats API All-time Leaders Grid**
#' @name nba_alltimeleadersgrids
NULL
#' @title
#' **Get NBA Stats API All-time Leaders Grid**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param per_mode Per Mode - PerGame, Totals
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param top_x Top X
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_alltimeleadersgrids", class = "tibble")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'  nba_alltimeleadersgrids(league_id = '00')
#' ```

nba_alltimeleadersgrids <- function(
    league_id = '00',
    per_mode = 'PerGame',
    season_type = 'Regular Season',
    top_x = 10,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  # intentional
  version <- "alltimeleadersgrids"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    SeasonType = season_type,
    TopX = top_x
  )

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_alltimeleadersgrids", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no all-time leaders grid data for {league_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Assist Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_assistleaders
NULL
#' @title
#' **Get NBA Stats API Assist Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param season Season - format 2020-21 (a bare year such as '2025' for the WNBA)
#' @param player_or_team Player or Team
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_assistleaders", class = "tibble")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'  nba_assistleaders(league_id = '00', player_or_team = "Player")
#'  nba_assistleaders(league_id = '00', player_or_team = "Team")
#' ```
nba_assistleaders <- function(
    league_id = '00',
    per_mode = 'PerGame',
    player_or_team = 'Team',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "assistleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    PlayerOrTeam = player_or_team,
    Season = season,
    SeasonType = season_type
  )

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_assistleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no assist leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
#' **Get NBA Stats API Assist Tracker**
#' @rdname nba_alltimeleadersgrids
#' @name nba_assisttracker
NULL
#' @title
#' **Get NBA Stats API Assist Tracker**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: AssistTracker
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'   nba_assisttracker(league_id = '00')
#' ```
nba_assisttracker <- function(
    league_id = '00',
    per_mode = 'PerGame',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "assisttracker"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    Season = season,
    SeasonType = season_type)

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_assisttracker", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no assist tracker data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get NBA Stats API Homepage Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_homepageleaders
NULL
#' @title
#' **Get NBA Stats API Homepage Leaders**
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' NBA Stats no longer returns stable data for this endpoint.
#' This function is deprecated and now errors when called.
#' Use `nba_leagueleaders()` instead. Note: `stat_category = "Defense"` was
#' never supported upstream by this endpoint even before deprecation (#51).
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat_category Stat Category: Points, Rebounds, Assists, Defense, Clutch, Playmaking, Efficiency, Fast Break, Scoring Breakdown
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_homepageleaders", class = "tibble")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'  nba_homepageleaders(league_id = '00', player_or_team = "Player")
#'  nba_homepageleaders(league_id = '00', player_or_team = "Team")
#' ```
nba_homepageleaders <- function(
    league_id = '00',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    stat_category = 'Points',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  lifecycle::deprecate_stop(
    when = "3.0.0",
    what = "nba_homepageleaders()",
    with = "nba_leagueleaders()",
    details = "Live re-probe (2026-08-24, residential IP) across multiple league/season/player_or_team combinations returned HTTP 200 with consistently empty result sets; not restored."
  )

  version <- "homepageleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    GameScope =  game_scope,
    PlayerOrTeam = player_or_team,
    PlayerScope = player_scope,
    Season = season,
    SeasonType = season_type,
    StatCategory = stat_category
  )

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_homepageleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no homepage leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API HomepageV2 Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_homepagev2
NULL
#' @title
#' **Get NBA Stats API HomepageV2 Leaders**
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' NBA Stats no longer returns stable data for this endpoint.
#' This function is deprecated and now errors when called.
#' Use `nba_leagueleaders()` instead.
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat_type Stat Type - Traditional, Advanced, Tracking
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_homepagev2", class = "tibble")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'  nba_homepagev2(league_id = '00', player_or_team = "Player")
#'  nba_homepagev2(league_id = '00', player_or_team = "Team")
#' ```

nba_homepagev2 <- function(
    league_id = '00',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    stat_type = 'Traditional',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  lifecycle::deprecate_stop(
    when = "3.0.0",
    what = "nba_homepagev2()",
    with = "nba_leagueleaders()",
    details = "Live re-probe (2026-08-24, residential IP) returned HTTP 200 with consistently empty result sets; not restored."
  )

  version <- "homepagev2"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    GameScope = game_scope,
    PlayerOrTeam = player_or_team,
    PlayerScope = player_scope,
    Season = season,
    SeasonType = season_type,
    StatType = stat_type
  )

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_homepagev2", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no homepage v2 data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Leaders Tiles**
#' @rdname nba_alltimeleadersgrids
#' @name nba_leaderstiles
NULL
#' @title
#' **Get NBA Stats API Leaders Tiles**
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' NBA Stats no longer returns stable data for this endpoint.
#' This function is deprecated and now errors when called.
#' Use `nba_leagueleaders()` instead.
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat Stat - PTS, REB, AST, FG_PCT, FT_PCT, FG3_PCT, STL, BLK
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_leaderstiles", class = "tibble")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'  nba_leaderstiles(league_id = '00', player_or_team = "Player")
#'  nba_leaderstiles(league_id = '00', player_or_team = "Team")
#' ```

nba_leaderstiles <- function(
    league_id = '00',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    stat = 'PTS',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  lifecycle::deprecate_stop(
    when = "3.0.0",
    what = "nba_leaderstiles()",
    with = "nba_leagueleaders()",
    details = "Live re-probe (2026-08-24, residential IP) returned HTTP 200 with consistently empty result sets; not restored."
  )

  version <- "leaderstiles"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    GameScope = game_scope,
    PlayerOrTeam = player_or_team,
    PlayerScope = player_scope,
    Season = season,
    SeasonType = season_type,
    Stat = stat
  )

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_leaderstiles", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no leaders tiles data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Defense Hub**
#' @rdname nba_alltimeleadersgrids
#' @name nba_defensehub
NULL
#' @title
#' **Get NBA Stats API Defense Hub**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @description
#' `nba_defensehub()`: `r lifecycle::badge("deprecated")`
#'
#' stats.nba.com answers `defensehub` with HTTP 500 for every parameter set tried
#' (2026-11-24 and 2026-11-25, residential IP; nba_api lists it as not working), so
#' `nba_defensehub()` now errors when called. Use `nba_leagueleaders()` for the
#' league leaders by stat.
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: DefenseHubStat1, DefenseHubStat10, DefenseHubStat2, DefenseHubStat3, DefenseHubStat4, DefenseHubStat5, DefenseHubStat6,
#' DefenseHubStat7, DefenseHubStat8, DefenseHubStat9
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' ```r
#'  nba_defensehub(league_id = '00', player_or_team = "Player")
#'  nba_defensehub(league_id = '00', player_or_team = "Team")
#' ```
nba_defensehub <- function(
    league_id = '00',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    ...){
  lifecycle::deprecate_stop(
    when = "3.2.0",
    what = "nba_defensehub()",
    with = "nba_leagueleaders()",
    details = "Live re-probes (2026-11-24 and 2026-11-25, residential IP) returned HTTP 500 for every parameter set tried; nba_api also lists the endpoint as not working."
  )
}




#' **Get NBA Stats API League Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_leagueleaders
NULL
#' @title
#' **Get NBA Stats API League Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param active_flag Active Flag
#' @param scope Scope - RS, S, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_leagueleaders", class = "tibble")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' [League Leaders](https://www.nba.com/stats/leaders)
#' ```r
#'  nba_leagueleaders(league_id = '00')
#' ```

nba_leagueleaders <- function(
    active_flag = '',
    league_id = '00',
    per_mode = 'Totals',
    scope = 'S',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    stat_category = 'PTS',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "leagueleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    ActiveFlag = active_flag,
    PerMode = per_mode,
    Scope = scope,
    Season = season,
    SeasonType = season_type,
    StatCategory = stat_category
  )

  df_list <- list()

  tryCatch(
    expr = .hoopR_with_warnings("nba_leagueleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- nba_stats_map_result_sets(resp)

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no league leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Dunk Score Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_dunkscoreleaders
NULL
#' @title
#' **Get NBA Stats API Dunk Score Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param player_id Player ID filter (optional, leave empty for all players)
#' @param team_id Team ID filter (optional, leave empty for all teams)
#' @param game_id Game ID filter (optional, leave empty for all games)
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_dunkscoreleaders")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' `nba_dunkscoreleaders()` returns one row per dunk. NBA data starts in
#' 2024-25; the WNBA and the G League have none.
#' Every dunk is returned (no qualifier).
#' ```r
#'  nba_dunkscoreleaders(season = year_to_season(most_recent_nba_season() - 2))
#' ```
nba_dunkscoreleaders <- function(
    league_id = '00',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    player_id = '',
    team_id = '',
    game_id = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "dunkscoreleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type
  )
  if (nchar(player_id) > 0) params[["PlayerID"]] <- player_id
  if (nchar(team_id) > 0) params[["TeamID"]] <- team_id
  if (nchar(game_id) > 0) params[["GameID"]] <- game_id

  df_list <- list()
  tryCatch(
    expr = .hoopR_with_warnings("nba_dunkscoreleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      dunks <- resp %>%
        purrr::pluck("dunks")

      if (length(dunks) > 0) {
        data <- dunks %>%
          dplyr::as_tibble() %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
          janitor::clean_names() %>%
          make_hoopR_data("Dunk Score Leaders from NBA.com", Sys.time())
      } else {
        data <- dplyr::tibble()
      }

      df_list <- c(list(data))
      names(df_list) <- c("DunkScoreLeaders")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no dunk score leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Gravity Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_gravityleaders
NULL
#' @title
#' **Get NBA Stats API Gravity Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @eval .returns_rd("nba_gravityleaders")
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family NBA Leaders Functions
#' @details
#' `nba_gravityleaders()` backs nba.com's Inside the Game gravity page: one row
#' per player for the season; a `team_id` keeps that team's players. NBA data
#' starts in 2025-26 (2024-25 and earlier answer HTTP 500); the WNBA
#' (`league_id = '10'`, a bare year such as `season = '2025'`) has 2025 and
#' 2026, regular season and playoffs (2023 and 2024 answer HTTP 500). The G
#' League (`'20'`) has none.
#' The server keeps qualified players only, and no parameter lifts that; a
#' `team_id` filter applies the same qualifier. For 2025-26 the smallest values
#' returned were 55 games and 8.4 minutes per game (234 players).
#' ```r
#'  nba_gravityleaders(season = year_to_season(most_recent_nba_season() - 2))
#' ```
nba_gravityleaders <- function(
    league_id = '00',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    team_id = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "gravityleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type
  )
  if (nchar(team_id) > 0) params[["TeamID"]] <- team_id

  df_list <- list()
  tryCatch(
    expr = .hoopR_with_warnings("nba_gravityleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      leaders <- resp %>%
        purrr::pluck("leaders")

      if (length(leaders) > 0) {
        data <- leaders %>%
          dplyr::as_tibble() %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
          janitor::clean_names() %>%
          make_hoopR_data("Gravity Leaders from NBA.com", Sys.time())
      } else {
        data <- dplyr::tibble()
      }

      df_list <- c(list(data))
      names(df_list) <- c("GravityLeaders")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no gravity leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Shot Quality Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_shotqualityleaders
NULL
#' @title
#' **Get NBA Stats API Shot Quality Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @eval .returns_rd("nba_shotqualityleaders")
#' @export
#' @family NBA Leaders Functions
#' @details
#' `nba_shotqualityleaders()` backs nba.com's Inside the Game shot difficulty
#' page: one row per qualified shooter for the season. `team_id = '0'` is every
#' team; a team ID keeps that team's players. NBA data starts in 2025-26 (2024-25
#' and earlier answer HTTP 500); the WNBA (`league_id = '10'`, a bare year such as
#' `season = '2025'`) has 2025 and 2026, regular season and playoffs (2023 and
#' 2024 answer HTTP 500). The G League (`'20'`) has none.
#' The server keeps qualified shooters only, and no parameter lifts that; a
#' `team_id` filter applies the same qualifier. For 2025-26 the fewest field-goal
#' attempts returned were 455 (125 players); the cut-off grows through a season.
#' ```r
#'  nba_shotqualityleaders(season = year_to_season(most_recent_nba_season() - 2))
#' ```
nba_shotqualityleaders <- function(
    league_id = '00',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    team_id = '0',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "shotqualityleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    TeamID = if (nzchar(team_id)) team_id else "0"
  )

  df_list <- list()
  tryCatch(
    expr = .hoopR_with_warnings("nba_shotqualityleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      shots <- resp %>%
        purrr::pluck("shots")

      if (length(shots) > 0) {
        data <- shots %>%
          dplyr::as_tibble() %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
          janitor::clean_names() %>%
          make_hoopR_data("Shot Quality Leaders from NBA.com", Sys.time())
      } else {
        data <- dplyr::tibble()
      }

      df_list <- c(list(data))
      names(df_list) <- c("ShotQualityLeaders")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no shot quality leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Leverage Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_leverageleaders
NULL
#' @title
#' **Get NBA Stats API Leverage Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @eval .returns_rd("nba_leverageleaders")
#' @export
#' @family NBA Leaders Functions
#' @details
#' `nba_leverageleaders()` backs nba.com's Inside the Game leverage page: one
#' row per player for the season. NBA data starts in 2025-26 (2024-25 and
#' earlier answer HTTP 500); the WNBA and the G League have none.
#' The server keeps qualified players only, and no parameter lifts that. For
#' 2025-26 the smallest values returned were 57 games and 8.5 minutes per game
#' (234 players).
#' ```r
#'  nba_leverageleaders(season = year_to_season(most_recent_nba_season() - 2))
#' ```
nba_leverageleaders <- function(
    league_id = '00',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "leverageleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type
  )

  df_list <- list()
  tryCatch(
    expr = .hoopR_with_warnings("nba_leverageleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      leaders <- resp %>%
        purrr::pluck("leaders")

      if (length(leaders) > 0) {
        data <- leaders %>%
          dplyr::as_tibble() %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
          janitor::clean_names() %>%
          make_hoopR_data("Leverage Leaders from NBA.com", Sys.time())
      } else {
        data <- dplyr::tibble()
      }

      df_list <- c(list(data))
      names(df_list) <- c("LeverageLeaders")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no leverage leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Team Zone Defense Leaders**
#' @rdname nba_alltimeleadersgrids
#' @name nba_zonedefenseteamleaders
NULL
#' @title
#' **Get NBA Stats API Team Zone Defense Leaders**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param type Zone defense side - 'defense' (each team playing zone) or
#'   'offense' (each team facing zone).
#' @eval .returns_rd("nba_zonedefenseteamleaders")
#' @export
#' @family NBA Leaders Functions
#' @details
#' `nba_zonedefenseteamleaders()` backs nba.com's Inside the Game team zone
#' defense page: one row per team for the season, from the defense's side
#' (`type = 'defense'`) or the offense's (`type = 'offense'`). NBA data starts
#' in 2025-26 (2024-25 and earlier answer HTTP 500); the WNBA and the G League
#' have none.
#' Every team that played in the requested season type is returned (30 in the
#' regular season, 16 in the 2025-26 playoffs).
#' ```r
#'  nba_zonedefenseteamleaders(season = year_to_season(most_recent_nba_season() - 2))
#'  nba_zonedefenseteamleaders(season = year_to_season(most_recent_nba_season() - 2), type = 'offense')
#' ```
nba_zonedefenseteamleaders <- function(
    league_id = '00',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    type = 'defense',
    ...){
  type <- match.arg(type, c("defense", "offense"))
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "zonedefenseteamleaders"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    type = type
  )

  df_list <- list()
  tryCatch(
    expr = .hoopR_with_warnings("nba_zonedefenseteamleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      teams <- resp %>%
        purrr::pluck("teamZoneDefense")

      if (length(teams) > 0) {
        data <- teams %>%
          dplyr::as_tibble() %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
          janitor::clean_names() %>%
          make_hoopR_data("Team Zone Defense Leaders from NBA.com", Sys.time())
      } else {
        data <- dplyr::tibble()
      }

      df_list <- c(list(data))
      names(df_list) <- c("TeamZoneDefense")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team zone defense data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get NBA Stats API Handle Score**
#' @rdname nba_alltimeleadersgrids
#' @name nba_handlescore
NULL
#' @title
#' **Get NBA Stats API Handle Score**
#' @rdname nba_alltimeleadersgrids
#' @author Saiem Gilani
#' @eval .returns_rd("nba_handlescore")
#' @export
#' @family NBA Leaders Functions
#' @details
#' `nba_handlescore()` backs nba.com's Inside the Game handle score page: one
#' row per handle (a ball-handling possession segment) for the whole season.
#' The endpoint ignores team, player and game filters, so there are none; one
#' call returns the season. Each row's nested `VIDEO_DATA` object is flattened
#' into `video_data_*` columns (GUID, clip and HLS URLs, duration, thumbnails,
#' caption files), so the tibble is rectangular. NBA data starts in 2025-26
#' (2024-25 and earlier answer HTTP 500); the WNBA and the G League have none.
#' The server returns high-scoring handles only: the lowest handle score
#' returned for 2025-26 was 60 (2,456 handles). No parameter tried lifts that
#' (only the ignored team, player and game filters were tried).
#' ```r
#'  nba_handlescore(season = year_to_season(most_recent_nba_season() - 2))
#' ```
nba_handlescore <- function(
    league_id = '00',
    season = year_to_season(most_recent_nba_season() - 2),
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "handlescore"
  endpoint <- nba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type
  )

  df_list <- list()
  tryCatch(
    expr = .hoopR_with_warnings("nba_handlescore", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      handles <- resp %>%
        purrr::pluck("handleScores")

      if (length(handles) > 0) {
        # An all-null VIDEO_DATA parses to a logical column, not a data frame:
        # give it the documented fields so the column set does not depend on the rows.
        if (!is.data.frame(handles$VIDEO_DATA)) {
          video_fields <- c(
            "GUID", "SMALL_URL", "MED_URL", "LARGE_URL", "DURATION",
            "SMALL_THUMB", "MED_THUMB", "LARGE_THUMB", "VTT", "SCC", "SRT",
            "SMALL_HLS_URL", "MED_HLS_URL", "LARGE_HLS_URL", "PLAYLIST"
          )
          handles$VIDEO_DATA <- as.data.frame(matrix(
            NA_character_, nrow(handles), length(video_fields),
            dimnames = list(NULL, video_fields)
          ))
        }
        # VIDEO_DATA parses to a nested data frame: VIDEO_DATA.GUID -> video_data_guid
        data <- handles %>%
          jsonlite::flatten() %>%
          dplyr::as_tibble() %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
          janitor::clean_names() %>%
          make_hoopR_data("Handle Score from NBA.com", Sys.time())
      } else {
        data <- dplyr::tibble()
      }

      df_list <- c(list(data))
      names(df_list) <- c("HandleScore")

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no handle score data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
