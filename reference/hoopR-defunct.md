# **Defunct functions in hoopR**

**\[defunct\]**

These functions stop with an error and send no request, because
stats.nba.com answers their endpoints with an error for every parameter
set tried (2026-11-24 and 2026-11-25).

- `nba_defensehub()`: `defensehub` answers HTTP 500. Use
  [`nba_leagueleaders()`](https://hoopR.sportsdataverse.org/reference/nba_alltimeleadersgrids.md)
  for the league leaders by stat.

- `nba_boxscoresimilarityscore()`: `boxscoresimilarityscore` answers
  HTTP 400. It rejects every season, given as a year or as a season
  string. There is no replacement.

- `nba_glalumboxscoresimilarityscore()`: `glalumboxscoresimilarityscore`
  answers HTTP 500. There is no replacement.

The hoopR 3.2.0 section of the
[changelog](https://hoopR.sportsdataverse.org/news/index.html) has the
details.

## Usage

``` r
nba_defensehub(
  league_id = "00",
  game_scope = "Season",
  player_or_team = "Team",
  player_scope = "All Players",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_boxscoresimilarityscore(
  person_1_id = "202691",
  person_1_league_id = "00",
  person_1_season = most_recent_nba_season() - 3,
  person_1_season_type = "Regular Season",
  person_2_id = "1626164",
  person_2_league_id = "00",
  person_2_season = most_recent_nba_season() - 3,
  person_2_season_type = "Regular Season",
  ...
)

nba_glalumboxscoresimilarityscore(
  person_1_id,
  person_1_league_id,
  person_1_season,
  person_1_season_type,
  person_2_id,
  person_2_league_id,
  person_2_season,
  person_2_season_type,
  ...
)
```

## Arguments

- league_id, game_scope, player_or_team, player_scope, season,
  season_type:

  Not used.

- ...:

  Not used.

- person_1_id, person_1_league_id, person_1_season,
  person_1_season_type:

  Not used.

- person_2_id, person_2_league_id, person_2_season,
  person_2_season_type:

  Not used.

## Value

Nothing. Every call raises an error of class `defunctError`.

## Author

Saiem Gilani
