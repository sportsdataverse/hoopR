# **Get NBA Stats API Boxscore Traditional V2**

**\[deprecated\]**

NBA Stats no longer returns stable data for this V2 endpoint. This
function is deprecated and now errors when called. Use
[`nba_boxscorefourfactorsv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
instead.

**\[deprecated\]**

NBA Stats no longer returns stable data for this V2 endpoint. This
function is deprecated and now errors when called. Use
[`nba_boxscoremiscv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
instead.

**\[deprecated\]**

NBA Stats no longer returns stable data for this V2 endpoint. This
function is deprecated and now errors when called. Use
[`nba_boxscorescoringv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
instead.

**\[deprecated\]**

NBA Stats no longer returns stable data for this V2 endpoint. This
function is deprecated and now errors when called. Use
[`nba_boxscoreusagev3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
instead.

**\[deprecated\]**

NBA Stats no longer returns stable data for this V2 endpoint. This
function is deprecated and now errors when called. Use
[`nba_boxscoreplayertrackv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
instead.

`nba_boxscoresimilarityscore()`: **\[deprecated\]**

stats.nba.com answers `boxscoresimilarityscore` with HTTP 400 for every
parameter set tried: it rejects every `Person1Season` / `Person2Season`
value, a year or a season string (2026-11-24 and 2026-11-25, residential
IP; nba_api dropped it in v1.6.0), so `nba_boxscoresimilarityscore()`
now errors when called. There is no replacement.

`nba_glalumboxscoresimilarityscore()`: **\[deprecated\]**

stats.nba.com answers `glalumboxscoresimilarityscore` with HTTP 500 for
every parameter set tried (2026-11-24 and 2026-11-25, residential IP;
nba_api lists it as not working), so
`nba_glalumboxscoresimilarityscore()` now errors when called. There is
no replacement.

## Usage

``` r
nba_boxscoretraditionalv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

nba_boxscoreadvancedv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

nba_boxscoredefensive(game_id, ...)

nba_boxscorefourfactorsv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

nba_boxscoremiscv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

nba_boxscorescoringv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

nba_boxscoreusagev2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

nba_boxscoresummaryv2(game_id, ...)

nba_boxscorematchups(game_id, ...)

nba_boxscoreplayertrackv2(game_id, ...)

nba_hustlestatsboxscore(game_id, ...)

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

- game_id:

  Game ID

- start_period:

  start_period

- end_period:

  end_period

- start_range:

  start_range

- end_range:

  end_range

- range_type:

  range_type

- ...:

  Additional arguments passed to an underlying function like httr.

- person_1_id:

  person_1_id

- person_1_league_id:

  person_1_league_id

- person_1_season:

  person_1_season

- person_1_season_type:

  person_1_season_type

- person_2_id:

  person_2_id

- person_2_league_id:

  person_2_league_id

- person_2_season:

  person_2_season

- person_2_season_type:

  person_2_season_type

## Value

A named list of tibbles: `PlayerStats`, `TeamStats`,
`TeamStarterBenchStats`.

**PlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FTM | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OREB | character | Offensive rebounds. |
| DREB | character | Defensive rebounds. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| TO | character | To. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FTM | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OREB | character | Offensive rebounds. |
| DREB | character | Defensive rebounds. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| TO | character | To. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |

**TeamStarterBenchStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| STARTERS_BENCH | character | Group of players the row covers, "Starters" or "Bench". |
| MIN | character | Minutes played. |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FTM | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OREB | character | Offensive rebounds. |
| DREB | character | Defensive rebounds. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| TO | character | To. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |

A named list of tibbles: `PlayerStats`, `TeamStats`.

**PlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated points the team scored per 100 possessions with the player on the court. |
| OFF_RATING | character | Offensive rating (points produced per 100 possessions). |
| E_DEF_RATING | character | Estimated points the team allowed per 100 possessions with the player on the court. |
| DEF_RATING | character | Defensive rating (points allowed per 100 possessions). |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| NET_RATING | character | Net rating (off rating - def rating). |
| AST_PCT | character | Assist percentage (0-1). |
| AST_TOV | character | Assists per turnover. |
| AST_RATIO | character | Assist ratio (assists per 100 possessions used). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| DREB_PCT | character | Defensive rebound percentage (0-1). |
| REB_PCT | character | Total rebound percentage (0-1). |
| TM_TOV_PCT | character | Player's turnovers relative to possessions used. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| TS_PCT | character | True shooting percentage (0-1). |
| USG_PCT | character | Usage percentage (0-1). |
| E_USG_PCT | character | Estimated share of the team's possessions the player used while on the court. |
| E_PACE | character | Estimated team possessions per game with the player on the court. |
| PACE | character | Possessions per 48 minutes. |
| PACE_PER40 | character | Pace per40. |
| POSS | character | Poss. |
| PIE | character | Player Impact Estimate (0-1). |

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated offensive rating: points scored per 100 possessions. |
| OFF_RATING | character | Offensive rating (points produced per 100 possessions). |
| E_DEF_RATING | character | Estimated defensive rating: points allowed per 100 possessions. |
| DEF_RATING | character | Defensive rating (points allowed per 100 possessions). |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| NET_RATING | character | Net rating (off rating - def rating). |
| AST_PCT | character | Assist percentage (0-1). |
| AST_TOV | character | Assists per turnover. |
| AST_RATIO | character | Assist ratio (assists per 100 possessions used). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| DREB_PCT | character | Defensive rebound percentage (0-1). |
| REB_PCT | character | Total rebound percentage (0-1). |
| E_TM_TOV_PCT | character | Estimated turnovers per 100 possessions. |
| TM_TOV_PCT | character | Turnovers per 100 possessions. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| TS_PCT | character | True shooting percentage (0-1). |
| USG_PCT | character | Usage percentage (0-1). |
| E_USG_PCT | character | Estimated usage percentage, as the API reports it for the team. |
| E_PACE | character | Estimated pace: possessions per game. |
| PACE | character | Possessions per 48 minutes. |
| PACE_PER40 | character | Pace per40. |
| POSS | character | Poss. |
| PIE | character | Player Impact Estimate (0-1). |

Returns a named list of data frames: PlayerDefensiveStats, Table1

A named list of tibbles: `sqlPlayersFourFactors`, `sqlTeamsFourFactors`.

**sqlPlayersFourFactors**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FTA_RATE | character | Free throw attempt rate (FTA / FGA). |
| TM_TOV_PCT | character | Team's turnovers as a share of possessions with the player on the court (0-1). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| OPP_EFG_PCT | character | Opponents' effective field goal percentage with the player on the court (0-1). |
| OPP_FTA_RATE | character | Opponents' free throw attempts per field goal attempt with the player on the court. |
| OPP_TOV_PCT | character | Opponents' turnovers as a share of their possessions with the player on the court (0-1). |
| OPP_OREB_PCT | character | Opponents' offensive rebound percentage with the player on the court (0-1). |

**sqlTeamsFourFactors**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FTA_RATE | character | Free throw attempt rate (FTA / FGA). |
| TM_TOV_PCT | character | Turnovers as a share of possessions (0-1). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| OPP_EFG_PCT | character | Opponents' effective field goal percentage (0-1). |
| OPP_FTA_RATE | character | Opponents' free throw attempts per field goal attempt. |
| OPP_TOV_PCT | character | Opponents' turnovers as a share of their possessions (0-1). |
| OPP_OREB_PCT | character | Opponents' offensive rebound percentage (0-1). |

A named list of tibbles: `sqlPlayersMisc`, `sqlTeamsMisc`.

**sqlPlayersMisc**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| PTS_OFF_TOV | character | Points scored off opponent turnovers. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| PTS_PAINT | character | Points scored in the paint. |
| OPP_PTS_OFF_TOV | character | Points opponents scored off turnovers with the player on the court. |
| OPP_PTS_2ND_CHANCE | character | Second-chance points scored by opponents with the player on the court. |
| OPP_PTS_FB | character | Fast-break points scored by opponents with the player on the court. |
| OPP_PTS_PAINT | character | Points opponents scored in the paint with the player on the court. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |

**sqlTeamsMisc**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| PTS_OFF_TOV | character | Points scored off opponent turnovers. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| PTS_PAINT | character | Points scored in the paint. |
| OPP_PTS_OFF_TOV | character | Points opponents scored off turnovers. |
| OPP_PTS_2ND_CHANCE | character | Second-chance points scored by opponents. |
| OPP_PTS_FB | character | Fast-break points scored by opponents. |
| OPP_PTS_PAINT | character | Points opponents scored in the paint. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |

A named list of tibbles: `sqlPlayersScoring`, `sqlTeamsScoring`.

**sqlPlayersScoring**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| PCT_FGA_2PT | character | Share of field goal attempts that were two-pointers (0-1). |
| PCT_FGA_3PT | character | Share of field goal attempts that were three-pointers (0-1). |
| PCT_PTS_2PT | character | Share of points scored on two-pointers (0-1). |
| PCT_PTS_2PT_MR | character | Share of points scored on mid-range two-pointers (0-1). |
| PCT_PTS_3PT | character | Share of points scored on three-pointers (0-1). |
| PCT_PTS_FB | character | Share of points scored on fast breaks (0-1). |
| PCT_PTS_FT | character | Share of points scored on free throws (0-1). |
| PCT_PTS_OFF_TOV | character | Share of points scored off turnovers (0-1). |
| PCT_PTS_PAINT | character | Share of points scored in the paint (0-1). |
| PCT_AST_2PM | character | Share of made two-point field goals that were assisted (0-1). |
| PCT_UAST_2PM | character | Share of made two-point field goals that were unassisted (0-1). |
| PCT_AST_3PM | character | Share of made three-point field goals that were assisted (0-1). |
| PCT_UAST_3PM | character | Share of made three-point field goals that were unassisted (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |

**sqlTeamsScoring**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| PCT_FGA_2PT | character | Share of field goal attempts that were two-pointers (0-1). |
| PCT_FGA_3PT | character | Share of field goal attempts that were three-pointers (0-1). |
| PCT_PTS_2PT | character | Share of points scored on two-pointers (0-1). |
| PCT_PTS_2PT_MR | character | Share of points scored on mid-range two-pointers (0-1). |
| PCT_PTS_3PT | character | Share of points scored on three-pointers (0-1). |
| PCT_PTS_FB | character | Share of points scored on fast breaks (0-1). |
| PCT_PTS_FT | character | Share of points scored on free throws (0-1). |
| PCT_PTS_OFF_TOV | character | Share of points scored off turnovers (0-1). |
| PCT_PTS_PAINT | character | Share of points scored in the paint (0-1). |
| PCT_AST_2PM | character | Share of made two-point field goals that were assisted (0-1). |
| PCT_UAST_2PM | character | Share of made two-point field goals that were unassisted (0-1). |
| PCT_AST_3PM | character | Share of made three-point field goals that were assisted (0-1). |
| PCT_UAST_3PM | character | Share of made three-point field goals that were unassisted (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |

A named list of tibbles: `sqlPlayersUsage`, `sqlTeamsUsage`.

**sqlPlayersUsage**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| USG_PCT | character | Usage percentage (0-1). |
| PCT_FGM | character | Player's share of the team's field goals made while on the court (0-1). |
| PCT_FGA | character | Player's share of the team's field goal attempts while on the court (0-1). |
| PCT_FG3M | character | Player's share of the team's three-point field goals made while on the court (0-1). |
| PCT_FG3A | character | Player's share of the team's three-point field goal attempts while on the court (0-1). |
| PCT_FTM | character | Player's share of the team's free throws made while on the court (0-1). |
| PCT_FTA | character | Player's share of the team's free throw attempts while on the court (0-1). |
| PCT_OREB | character | Player's share of the team's offensive rebounds while on the court (0-1). |
| PCT_DREB | character | Player's share of the team's defensive rebounds while on the court (0-1). |
| PCT_REB | character | Player's share of the team's rebounds while on the court (0-1). |
| PCT_AST | character | Player's share of the team's assists while on the court (0-1). |
| PCT_TOV | character | Player's share of the team's turnovers while on the court (0-1). |
| PCT_STL | character | Player's share of the team's steals while on the court (0-1). |
| PCT_BLK | character | Player's share of the team's blocks while on the court (0-1). |
| PCT_BLKA | character | Player's share of the team's own shots blocked by opponents while on the court (0-1). |
| PCT_PF | character | Player's share of the team's personal fouls while on the court (0-1). |
| PCT_PFD | character | Player's share of the team's personal fouls drawn while on the court (0-1). |
| PCT_PTS | character | Player's share of the team's points while on the court (0-1). |

**sqlTeamsUsage**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| USG_PCT | character | Usage percentage (0-1). |
| PCT_FGM | character | Share of the team's field goals made (0-1). |
| PCT_FGA | character | Share of the team's field goal attempts (0-1). |
| PCT_FG3M | character | Share of the team's three-point field goals made (0-1). |
| PCT_FG3A | character | Share of the team's three-point field goal attempts (0-1). |
| PCT_FTM | character | Share of the team's free throws made (0-1). |
| PCT_FTA | character | Share of the team's free throw attempts (0-1). |
| PCT_OREB | character | Share of the team's offensive rebounds (0-1). |
| PCT_DREB | character | Share of the team's defensive rebounds (0-1). |
| PCT_REB | character | Share of the team's rebounds (0-1). |
| PCT_AST | character | Share of the team's assists (0-1). |
| PCT_TOV | character | Share of the team's turnovers (0-1). |
| PCT_STL | character | Share of the team's steals (0-1). |
| PCT_BLK | character | Share of the team's blocks (0-1). |
| PCT_BLKA | character | Share of the team's own shots blocked by opponents (0-1). |
| PCT_PF | character | Share of the team's personal fouls (0-1). |
| PCT_PFD | character | Share of the team's personal fouls drawn (0-1). |
| PCT_PTS | character | Share of the team's points (0-1). |

A named list of tibbles: `GameSummary`, `OtherStats`, `Officials`,
`InactivePlayers`, `GameInfo`, `LineScore`, `LastMeeting`,
`SeasonSeries`, `AvailableVideo`.

**GameSummary**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_DATE_EST | character | Game date est. |
| GAME_SEQUENCE | character | Game sequence. |
| GAME_ID | character | Unique game identifier. |
| GAME_STATUS_ID | character | Numeric game status identifier. |
| GAME_STATUS_TEXT | character | Game status display text (e.g. 'Final', '4:32 - 4th'). |
| GAMECODE | character | Game date and the away and home team codes, such as "20231024/LALDEN". |
| HOME_TEAM_ID | character | Unique identifier for the home team. |
| VISITOR_TEAM_ID | character | Id of the visiting team. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| LIVE_PERIOD | character | Period the game is in, or the last one played; 5 and above are overtimes. |
| LIVE_PC_TIME | character | Game clock in the current period; blank once the game is over. |
| NATL_TV_BROADCASTER_ABBREVIATION | character | National TV broadcaster, such as "TNT"; empty when there is none. |
| LIVE_PERIOD_TIME_BCAST | character | Period, game clock and national broadcaster in one text, such as "Q4 - TNT". |
| WH_STATUS | character | Wh status. |

**OtherStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PTS_PAINT | character | Points scored in the paint. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| LARGEST_LEAD | character | Largest lead during the game. |
| LEAD_CHANGES | character | Lead changes. |
| TIMES_TIED | character | Times tied. |
| TEAM_TURNOVERS | character | Team turnovers (turnovers credited to the team rather than a player). |
| TOTAL_TURNOVERS | character | Total turnovers (player + team). |
| TEAM_REBOUNDS | character | Team rebounds (rebounds credited to the team rather than a player). |
| PTS_OFF_TO | character | Points scored off turnovers. |

**Officials**

|             |           |                                       |
|-------------|-----------|---------------------------------------|
| col_name    | types     | description                           |
| OFFICIAL_ID | character | Unique official / referee identifier. |
| FIRST_NAME  | character | Player's first name.                  |
| LAST_NAME   | character | Player's last name.                   |
| JERSEY_NUM  | character | Jersey number worn by the player.     |

**InactivePlayers**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| JERSEY_NUM | character | Jersey number worn by the player. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |

**GameInfo**

|            |           |                         |
|------------|-----------|-------------------------|
| col_name   | types     | description             |
| GAME_DATE  | character | Game date (YYYY-MM-DD). |
| ATTENDANCE | character | Reported attendance.    |
| GAME_TIME  | character | Game start time.        |

**LineScore**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_DATE_EST | character | Game date est. |
| GAME_SEQUENCE | character | Game sequence. |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY_NAME | character | City or region of the team, such as "Denver". |
| TEAM_NICKNAME | character | Team nickname. |
| TEAM_WINS_LOSSES | character | Season win-loss record of the team after the game, such as "1-0". |
| PTS_QTR1 | character | Points scored in the first quarter. |
| PTS_QTR2 | character | Points scored in the second quarter. |
| PTS_QTR3 | character | Points scored in the third quarter. |
| PTS_QTR4 | character | Points scored in the fourth quarter. |
| PTS_OT1 | character | Points scored in overtime 1. |
| PTS_OT2 | character | Points scored in overtime 2. |
| PTS_OT3 | character | Points scored in overtime 3. |
| PTS_OT4 | character | Points scored in overtime 4. |
| PTS_OT5 | character | Points scored in overtime 5. |
| PTS_OT6 | character | Points scored in overtime 6. |
| PTS_OT7 | character | Points scored in overtime 7. |
| PTS_OT8 | character | Points scored in overtime 8. |
| PTS_OT9 | character | Points scored in overtime 9. |
| PTS_OT10 | character | Points scored in overtime 10. |
| PTS | character | Points scored. |

**LastMeeting**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| LAST_GAME_ID | character | Id of the last game the two teams played. |
| LAST_GAME_DATE_EST | character | Date of that game (Eastern time). |
| LAST_GAME_HOME_TEAM_ID | character | Id of the home team in the last meeting. |
| LAST_GAME_HOME_TEAM_CITY | character | City or region of the home team in the last meeting. |
| LAST_GAME_HOME_TEAM_NAME | character | Nickname of the home team in the last meeting. |
| LAST_GAME_HOME_TEAM_ABBREVIATION | character | Abbreviation of the home team in the last meeting. |
| LAST_GAME_HOME_TEAM_POINTS | character | Points the home team scored in the last meeting. |
| LAST_GAME_VISITOR_TEAM_ID | character | Id of the visiting team in the last meeting. |
| LAST_GAME_VISITOR_TEAM_CITY | character | City or region of the visiting team in the last meeting. |
| LAST_GAME_VISITOR_TEAM_NAME | character | Nickname of the visiting team in the last meeting. |
| LAST_GAME_VISITOR_TEAM_CITY1 | character | Abbreviation of the visiting team in the last meeting, under the name the API gives the column. |
| LAST_GAME_VISITOR_TEAM_POINTS | character | Points the visiting team scored in the last meeting. |

**SeasonSeries**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| HOME_TEAM_ID | character | Unique identifier for the home team. |
| VISITOR_TEAM_ID | character | Id of the visiting team. |
| GAME_DATE_EST | character | Game date est. |
| HOME_TEAM_WINS | character | Home team's team wins. |
| HOME_TEAM_LOSSES | character | Home team's team losses. |
| SERIES_LEADER | character | City or region of the team that leads the season series, or "Tied". |

**AvailableVideo**

|                      |           |                         |
|----------------------|-----------|-------------------------|
| col_name             | types     | description             |
| GAME_ID              | character | Unique game identifier. |
| VIDEO_AVAILABLE_FLAG | character | Video available flag.   |
| PT_AVAILABLE         | character | Pt available.           |
| PT_XYZ_AVAILABLE     | character | Pt xyz available.       |
| WH_STATUS            | character | Wh status.              |
| HUSTLE_STATUS        | character | Hustle status.          |
| HISTORICAL_STATUS    | character | Historical status.      |

Returns a named list of data frames: PlayerMatchupsStats

A named list of tibbles: `PlayerStats`, `TeamStats`.

**PlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| SPD | character | Average speed on the court, in miles per hour. |
| DIST | character | Distance covered, in miles. |
| ORBC | character | Offensive rebound chances. |
| DRBC | character | Defensive rebound chances. |
| RBC | character | Rebound chances, offensive and defensive. |
| TCHS | character | Touches (times in possession of the ball). |
| SAST | character | Secondary assists. |
| FTAST | character | Free throw assists. |
| PASS | character | Passes the player or team made. |
| AST | character | Assists. |
| CFGM | character | Contested field goals made. |
| CFGA | character | Contested field goal attempts. |
| CFG_PCT | character | Field goal percentage on contested shots (0-1). |
| UFGM | character | Uncontested field goals made. |
| UFGA | character | Uncontested field goal attempts. |
| UFG_PCT | character | Field goal percentage on uncontested shots (0-1). |
| FG_PCT | character | Field goal percentage (0-1). |
| DFGM | character | Opponent field goals made at the rim while defended by the player. |
| DFGA | character | Opponent field goal attempts at the rim while defended by the player. |
| DFG_PCT | character | Opponent field goal percentage at the rim while defended by the player (0-1). |

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MIN | character | Minutes played. |
| DIST | character | Distance covered, in miles. |
| ORBC | character | Offensive rebound chances. |
| DRBC | character | Defensive rebound chances. |
| RBC | character | Rebound chances, offensive and defensive. |
| TCHS | character | Touches (times in possession of the ball). |
| SAST | character | Secondary assists. |
| FTAST | character | Free throw assists. |
| PASS | character | Passes the player or team made. |
| AST | character | Assists. |
| CFGM | character | Contested field goals made. |
| CFGA | character | Contested field goal attempts. |
| CFG_PCT | character | Field goal percentage on contested shots (0-1). |
| UFGM | character | Uncontested field goals made. |
| UFGA | character | Uncontested field goal attempts. |
| UFG_PCT | character | Field goal percentage on uncontested shots (0-1). |
| FG_PCT | character | Field goal percentage (0-1). |
| DFGM | character | Opponent field goals made at the rim while defended by the team. |
| DFGA | character | Opponent field goal attempts at the rim while defended by the team. |
| DFG_PCT | character | Opponent field goal percentage at the rim while defended by the team (0-1). |

A named list of tibbles: `HustleStatsAvailable`, `PlayerStats`,
`TeamStats`.

**HustleStatsAvailable**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PTS_PAINT | character | Points scored in the paint. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| LARGEST_LEAD | character | Largest lead during the game. |
| LEAD_CHANGES | character | Lead changes. |
| TIMES_TIED | character | Times tied. |
| TEAM_TURNOVERS | character | Team turnovers (turnovers credited to the team rather than a player). |
| TOTAL_TURNOVERS | character | Total turnovers (player + team). |
| TEAM_REBOUNDS | character | Team rebounds (rebounds credited to the team rather than a player). |
| PTS_OFF_TO | character | Points scored off turnovers. |

**PlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MINUTES | character | Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). |
| PTS | character | Points scored. |
| CONTESTED_SHOTS | character | Defensively contested shots. |
| CONTESTED_SHOTS_2PT | character | Contested two-point shots. |
| CONTESTED_SHOTS_3PT | character | Contested three-point shots. |
| DEFLECTIONS | character | Defensive deflections. |
| CHARGES_DRAWN | character | Charges drawn. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |
| SCREEN_AST_PTS | character | Points teammates scored off screen assists. |
| OFF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on offense. |
| DEF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on defense. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |
| OFF_BOXOUTS | character | Box-outs on offense. |
| DEF_BOXOUTS | character | Box-outs on defense. |
| BOX_OUT_PLAYER_TEAM_REBS | character | Box-outs by the player that ended in a rebound for the team. |
| BOX_OUT_PLAYER_REBS | character | Box-outs by the player that ended in a rebound for the player boxing out. |
| BOX_OUTS | character | Box-outs executed. |

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| MINUTES | character | Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). |
| PTS | character | Points scored. |
| CONTESTED_SHOTS | character | Defensively contested shots. |
| CONTESTED_SHOTS_2PT | character | Contested two-point shots. |
| CONTESTED_SHOTS_3PT | character | Contested three-point shots. |
| DEFLECTIONS | character | Defensive deflections. |
| CHARGES_DRAWN | character | Charges drawn. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |
| SCREEN_AST_PTS | character | Points teammates scored off screen assists. |
| OFF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on offense. |
| DEF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on defense. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |
| OFF_BOXOUTS | character | Box-outs on offense. |
| DEF_BOXOUTS | character | Box-outs on defense. |
| BOX_OUT_PLAYER_TEAM_REBS | character | Box-outs by the team that ended in a rebound for the team. |
| BOX_OUT_PLAYER_REBS | character | Box-outs by the team that ended in a rebound for the player boxing out. |
| BOX_OUTS | character | Box-outs executed. |

Returns a named list of data frames: BoxScoreSimilarityScores

Returns a named list of data frames: GLeagueAlumBoxScoreSimilarityScores

## Details

     nba_boxscoretraditionalv2(game_id = "0022200021")

League-scoped: as of a 2026-08-24 residential-IP probe sweep this V2
endpoint returns HTTP 200 with zero rows for NBA (LeagueID '00') game
IDs – use
[`nba_boxscoreadvancedv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md)
for NBA instead. It still serves real rows for WNBA (LeagueID '10') and
G-League (LeagueID '20') game IDs, so the wrapper stays exported/active
rather than deprecated.

     nba_boxscoreadvancedv2(game_id = "0022200021")

(Possibly Deprecated)

     nba_boxscoredefensive(game_id = "0022200021")

     nba_boxscorefourfactorsv2(game_id = "0022200021")

     nba_boxscoremiscv2(game_id = "0022200021")

     nba_boxscorescoringv2(game_id = "0022200021")

     nba_boxscoreusagev2(game_id = "0022200021")

     nba_boxscoresummaryv2(game_id = "0022200021")

(Possibly Deprecated)

     nba_boxscorematchups(game_id = "0022200021")

     nba_boxscoreplayertrackv2(game_id = "0022200021")

     nba_hustlestatsboxscore(game_id = "0022200021")

    z <- nba_commonallplayers()$CommonAllPlayers
    klay <- z %>% dplyr::filter(DISPLAY_FIRST_LAST == 'Klay Thompson')
    book <- z %>% dplyr::filter(DISPLAY_FIRST_LAST == 'Devin Booker')
    nba_boxscoresimilarityscore(person_1_id = klay$PERSON_ID,
      person_1_league_id = '00',
      person_1_season = year_to_season(most_recent_nba_season() - 2),
      person_1_season_type = 'Regular Season',
      person_2_id = book$PERSON_ID,
      person_2_league_id = '00',
      person_2_season = year_to_season(most_recent_nba_season() - 2),
      person_2_season_type = 'Regular Season'
    )

## See also

Other NBA Boxscore Functions:
[`nba_boxscoretraditionalv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md),
[`nba_playbyplayv3()`](https://hoopR.sportsdataverse.org/reference/nba_live_boxscore.md)

Other NBA Player Tracking Functions:
[`nba_leaguedashoppptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md),
[`nba_tracking_aggregate()`](https://hoopR.sportsdataverse.org/reference/nba_tracking_aggregate.md)

Other NBA Hustle Functions:
[`nba_leaguehustlestatsplayer()`](https://hoopR.sportsdataverse.org/reference/nba_leaguehustlestatsplayer.md)

## Author

Saiem Gilani
