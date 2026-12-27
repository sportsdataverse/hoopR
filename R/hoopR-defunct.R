# Exported functions that stop before any request, because every request to
# their endpoint fails. They share one help page, so the pages of the working
# functions don't show them.

#' @name hoopR-defunct
#' @title
#' **Defunct functions in hoopR**
#' @description
#' `r lifecycle::badge("defunct")`
#'
#' These functions stop with an error and send no request, because
#' stats.nba.com answers their endpoints with an error for every parameter set
#' tried (2026-11-24 and 2026-11-25).
#'
#' * `nba_defensehub()`: `defensehub` answers HTTP 500. Use
#'   [nba_leagueleaders()] for the league leaders by stat.
#' * `nba_boxscoresimilarityscore()`: `boxscoresimilarityscore` answers HTTP
#'   400. It rejects every season, given as a year or as a season string. There
#'   is no replacement.
#' * `nba_glalumboxscoresimilarityscore()`: `glalumboxscoresimilarityscore`
#'   answers HTTP 500. There is no replacement.
#'
#' The hoopR 3.2.0 section of the
#' [changelog](https://hoopR.sportsdataverse.org/news/index.html) has the
#' details.
#' @param league_id,game_scope,player_or_team,player_scope,season,season_type
#'   Not used.
#' @param person_1_id,person_1_league_id,person_1_season,person_1_season_type
#'   Not used.
#' @param person_2_id,person_2_league_id,person_2_season,person_2_season_type
#'   Not used.
#' @param ... Not used.
#' @return Nothing. Every call raises an error of class `defunctError`.
#' @author Saiem Gilani
#' @keywords internal
NULL

#' @rdname hoopR-defunct
#' @export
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

#' @rdname hoopR-defunct
#' @export
nba_boxscoresimilarityscore <- function(
    person_1_id = '202691',
    person_1_league_id = '00',
    person_1_season = most_recent_nba_season() - 3,
    person_1_season_type = 'Regular Season',
    person_2_id = '1626164',
    person_2_league_id = '00',
    person_2_season = most_recent_nba_season() - 3,
    person_2_season_type = 'Regular Season',
    ...){
  lifecycle::deprecate_stop(
    when = "3.2.0",
    what = "nba_boxscoresimilarityscore()",
    details = "Live re-probes (2026-11-24 and 2026-11-25, residential IP) returned HTTP 400 for every parameter set tried (it rejects every Person1Season and Person2Season value, a year or a season string); nba_api dropped the endpoint in v1.6.0 for the same reason."
  )
}

#' @rdname hoopR-defunct
#' @export
nba_glalumboxscoresimilarityscore <- function(
    person_1_id,
    person_1_league_id,
    person_1_season,
    person_1_season_type,
    person_2_id,
    person_2_league_id,
    person_2_season,
    person_2_season_type,
    ...){
  lifecycle::deprecate_stop(
    when = "3.2.0",
    what = "nba_glalumboxscoresimilarityscore()",
    details = "Live re-probes (2026-11-24 and 2026-11-25, residential IP) returned HTTP 500 for every parameter set tried; nba_api also lists the endpoint as not working."
  )
}
