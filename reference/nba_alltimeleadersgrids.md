# **Get NBA Stats API All-time Leaders Grid**

**\[deprecated\]**

NBA Stats no longer returns stable data for this endpoint. This function
is deprecated and now errors when called. Use `nba_leagueleaders()`
instead. Note: `stat_category = "Defense"` was never supported upstream
by this endpoint even before deprecation (#51).

**\[deprecated\]**

NBA Stats no longer returns stable data for this endpoint. This function
is deprecated and now errors when called. Use `nba_leagueleaders()`
instead.

**\[deprecated\]**

NBA Stats no longer returns stable data for this endpoint. This function
is deprecated and now errors when called. Use `nba_leagueleaders()`
instead.

`nba_defensehub()`: **\[deprecated\]**

stats.nba.com answers `defensehub` with HTTP 500 for every parameter set
tried (2026-11-24 and 2026-11-25, residential IP; nba_api lists it as
not working), so `nba_defensehub()` now errors when called. Use
`nba_leagueleaders()` for the league leaders by stat.

## Usage

``` r
nba_alltimeleadersgrids(
  league_id = "00",
  per_mode = "PerGame",
  season_type = "Regular Season",
  top_x = 10,
  ...
)

nba_assistleaders(
  league_id = "00",
  per_mode = "PerGame",
  player_or_team = "Team",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_assisttracker(
  league_id = "00",
  per_mode = "PerGame",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_homepageleaders(
  league_id = "00",
  game_scope = "Season",
  player_or_team = "Team",
  player_scope = "All Players",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  stat_category = "Points",
  ...
)

nba_homepagev2(
  league_id = "00",
  game_scope = "Season",
  player_or_team = "Team",
  player_scope = "All Players",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  stat_type = "Traditional",
  ...
)

nba_leaderstiles(
  league_id = "00",
  game_scope = "Season",
  player_or_team = "Team",
  player_scope = "All Players",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  stat = "PTS",
  ...
)

nba_defensehub(
  league_id = "00",
  game_scope = "Season",
  player_or_team = "Team",
  player_scope = "All Players",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_leagueleaders(
  active_flag = "",
  league_id = "00",
  per_mode = "Totals",
  scope = "S",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  stat_category = "PTS",
  ...
)

nba_dunkscoreleaders(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  player_id = "",
  team_id = "",
  game_id = "",
  ...
)

nba_gravityleaders(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  team_id = "",
  ...
)

nba_shotqualityleaders(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  team_id = "0",
  ...
)

nba_leverageleaders(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_zonedefenseteamleaders(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  type = "defense",
  ...
)

nba_handlescore(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)
```

## Arguments

- league_id:

  League - default: '00'. Other options include '10': WNBA, '20':
  G-League

- per_mode:

  Per Mode - PerGame, Totals

- season_type:

  Season Type - Regular Season, Playoffs, All-Star

- top_x:

  Top X

- ...:

  Additional arguments passed to an underlying function like httr.

- player_or_team:

  Player or Team

- season:

  Season - format 2020-21 (a bare year such as '2025' for the WNBA)

- game_scope:

  Game Scope - Season, Last 10, ,Yesterday, Finals

- player_scope:

  Player Scope - All Players, Rookies

- stat_category:

  Stat Category: Points, Rebounds, Assists, Defense, Clutch, Playmaking,
  Efficiency, Fast Break, Scoring Breakdown

- stat_type:

  Stat Type - Traditional, Advanced, Tracking

- stat:

  Stat - PTS, REB, AST, FG_PCT, FT_PCT, FG3_PCT, STL, BLK

- active_flag:

  Active Flag

- scope:

  Scope - RS, S, Rookies

- player_id:

  Player ID filter (optional, leave empty for all players)

- team_id:

  Team ID filter (optional, leave empty for all teams)

- game_id:

  Game ID filter (optional, leave empty for all games)

- type:

  Zone defense side - 'defense' (each team playing zone) or 'offense'
  (each team facing zone).

## Value

A named list of tibbles: `GPLeaders`, `PTSLeaders`, `ASTLeaders`,
`STLLeaders`, `OREBLeaders`, `DREBLeaders`, `REBLeaders`, `BLKLeaders`,
`FGMLeaders`, `FGALeaders`, `FG_PCTLeaders`, `TOVLeaders`,
`FG3MLeaders`, `FG3ALeaders`, `FG3_PCTLeaders`, `PFLeaders`,
`FTMLeaders`, `FTALeaders`, `FT_PCTLeaders`.

**GPLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| GP             | character | Games played.                                    |
| GP_RANK        | character | All-time rank by games played (1 = most).        |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**PTSLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| PTS            | character | Points scored.                                   |
| PTS_RANK       | character | All-time rank by points (1 = most).              |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**ASTLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| AST            | character | Assists.                                         |
| AST_RANK       | character | All-time rank by assists (1 = most).             |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**STLLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| STL            | character | Steals.                                          |
| STL_RANK       | character | All-time rank by steals (1 = most).              |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**OREBLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| OREB           | character | Offensive rebounds.                              |
| OREB_RANK      | character | All-time rank by offensive rebounds (1 = most).  |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**DREBLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| DREB           | character | Defensive rebounds.                              |
| DREB_RANK      | character | All-time rank by defensive rebounds (1 = most).  |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**REBLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| REB            | character | Total rebounds.                                  |
| REB_RANK       | character | All-time rank by total rebounds (1 = most).      |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**BLKLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| BLK            | character | Blocks.                                          |
| BLK_RANK       | character | All-time rank by blocks (1 = most).              |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FGMLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| FGM            | character | Field goals made.                                |
| FGM_RANK       | character | All-time rank by field goals made (1 = most).    |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FGALeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| FGA            | character | Field goal attempts.                             |
| FGA_RANK       | character | All-time rank by field goal attempts (1 = most). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FG_PCTLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG_PCT_RANK | character | All-time rank by field goal percentage (1 = highest). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**TOVLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| TOV            | character | Turnovers.                                       |
| TOV_RANK       | character | All-time rank by turnovers (1 = most).           |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FG3MLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| FG3M | character | Three-point field goals made. |
| FG3M_RANK | character | All-time rank by three-point field goals made (1 = most). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FG3ALeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| FG3A | character | Three-point field goal attempts. |
| FG3A_RANK | character | All-time rank by three-point field goal attempts (1 = most). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FG3_PCTLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FG3_PCT_RANK | character | All-time rank by three-point percentage (1 = highest). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**PFLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| PF | character | Personal fouls. |
| PF_RANK | character | All-time rank by personal fouls committed (1 = most). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FTMLeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| FTM            | character | Free throws made.                                |
| FTM_RANK       | character | All-time rank by free throws made (1 = most).    |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FTALeaders**

|                |           |                                                  |
|----------------|-----------|--------------------------------------------------|
| col_name       | types     | description                                      |
| PLAYER_ID      | character | Unique player identifier.                        |
| PLAYER_NAME    | character | Player name.                                     |
| FTA            | character | Free throw attempts.                             |
| FTA_RANK       | character | All-time rank by free throw attempts (1 = most). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

**FT_PCTLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| FT_PCT | character | Free throw percentage (0-1). |
| FT_PCT_RANK | character | All-time rank by free throw percentage (1 = highest). |
| IS_ACTIVE_FLAG | character | "Y" for an active player, "N" for a retired one. |

A named list of tibbles: `AssistLeaders`.

**AssistLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| AST | character | Assists. |

Returns a named list of data frames: AssistTracker

A named list of tibbles: `HomePageLeaders`, `LeagueAverage`,
`LeagueMax`.

**HomePageLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| PTS | character | Points scored. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT_PCT | character | Free throw percentage (0-1). |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| TS_PCT | character | True shooting percentage (0-1). |
| PTS_PER48 | character | Points per 48 minutes. |

**LeagueAverage**

|           |         |                                          |
|-----------|---------|------------------------------------------|
| col_name  | types   | description                              |
| PTS       | numeric | Points scored.                           |
| FG_PCT    | numeric | Field goal percentage (0-1).             |
| FG3_PCT   | numeric | Three-point field goal percentage (0-1). |
| FT_PCT    | numeric | Free throw percentage (0-1).             |
| EFG_PCT   | numeric | Effective field goal percentage (0-1).   |
| TS_PCT    | numeric | True shooting percentage (0-1).          |
| PTS_PER48 | numeric | Points per 48 minutes.                   |

**LeagueMax**

Same columns as the **LeagueAverage** table above.

A named list of tibbles: `HomePageStat1`, `HomePageStat2`,
`HomePageStat3`, `HomePageStat4`, `HomePageStat5`, `HomePageStat6`,
`HomePageStat7`, `HomePageStat8`.

**HomePageStat1**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| PTS | character | Points scored. |

**HomePageStat2**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| REB | character | Total rebounds. |

**HomePageStat3**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| AST | character | Assists. |

**HomePageStat4**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| STL | character | Steals. |

**HomePageStat5**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| FG_PCT | character | Field goal percentage (0-1). |

**HomePageStat6**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| FT_PCT | character | Free throw percentage (0-1). |

**HomePageStat7**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| FG3_PCT | character | Three-point field goal percentage (0-1). |

**HomePageStat8**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| BLK | character | Blocks. |

A named list of tibbles: `LeadersTiles`, `AllTimeSeasonHigh`,
`LastSeasonHigh`, `LowSeasonHigh`.

**LeadersTiles**

|  |  |  |
|----|----|----|
| col_name | types | description |
| RANK | character | Rank. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| PTS | character | Points scored. |

**AllTimeSeasonHigh**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| PTS | character | Points scored. |

**LastSeasonHigh**

Same columns as the **LeadersTiles** table above.

**LowSeasonHigh**

Same columns as the **AllTimeSeasonHigh** table above.

Returns a named list of data frames: DefenseHubStat1, DefenseHubStat10,
DefenseHubStat2, DefenseHubStat3, DefenseHubStat4, DefenseHubStat5,
DefenseHubStat6, DefenseHubStat7, DefenseHubStat8, DefenseHubStat9

A named list of tibbles: `LeagueLeaders`.

**LeagueLeaders**

|           |           |                                          |
|-----------|-----------|------------------------------------------|
| col_name  | types     | description                              |
| PLAYER_ID | character | Unique player identifier.                |
| RANK      | character | Rank.                                    |
| PLAYER    | character | Player.                                  |
| TEAM_ID   | character | Unique team identifier.                  |
| TEAM      | character | Team-side label or team identifier.      |
| GP        | character | Games played.                            |
| MIN       | character | Minutes played.                          |
| FGM       | character | Field goals made.                        |
| FGA       | character | Field goal attempts.                     |
| FG_PCT    | character | Field goal percentage (0-1).             |
| FG3M      | character | Three-point field goals made.            |
| FG3A      | character | Three-point field goal attempts.         |
| FG3_PCT   | character | Three-point field goal percentage (0-1). |
| FTM       | character | Free throws made.                        |
| FTA       | character | Free throw attempts.                     |
| FT_PCT    | character | Free throw percentage (0-1).             |
| OREB      | character | Offensive rebounds.                      |
| DREB      | character | Defensive rebounds.                      |
| REB       | character | Total rebounds.                          |
| AST       | character | Assists.                                 |
| STL       | character | Steals.                                  |
| BLK       | character | Blocks.                                  |
| TOV       | character | Turnovers.                               |
| PF        | character | Personal fouls.                          |
| PTS       | character | Points scored.                           |
| EFF       | character | Eff.                                     |
| AST_TOV   | character | Assists per turnover.                    |
| STL_TOV   | character | Steals per turnover.                     |

A named list of `hoopR_data` tibbles: `DunkScoreLeaders`.

**DunkScoreLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | Unique game identifier. |
| game_date | character | Game date (YYYY-MM-DD). |
| matchup | character | Matchup. |
| period | character | Period of the game (1-4 quarters; 5+ for OT). |
| game_clock_time | character | Time / clock value. |
| event_num | character | Sequential event number within the game (V2 PBP). |
| player_id | character | Unique player identifier. |
| player_name | character | Player name. |
| first_name | character | Player's first name. |
| last_name | character | Player's last name. |
| team_id | character | Unique team identifier. |
| team_name | character | Full team display name (e.g. 'Boston Celtics'). |
| team_city | character | Team city or region (e.g. 'Boston'). |
| team_abbreviation | character | Short team abbreviation (e.g. 'BOS'). |
| dunk_score | character | Dunk score. |
| jump_subscore | character | Jump subscore. |
| power_subscore | character | Power subscore. |
| style_subscore | character | Style subscore. |
| defensive_contest_subscore | character | Defensive contest subscore. |
| max_ball_height | character | Max ball height. |
| ball_speed_through_rim | character | Ball speed through rim. |
| player_vertical | character | Player vertical. |
| hang_time | character | Time / clock value. |
| takeoff_distance | character | Takeoff distance. |
| reverse_dunk | character | Reverse dunk. |
| dunk360 | character | Dunk360. |
| through_the_legs | character | Through the legs. |
| alley_oop | character | Alley oop. |
| tip_in | character | Tip in. |
| self_oop | character | Self oop. |
| player_rotation | character | Player rotation. |
| player_lateral_speed | character | Player lateral speed. |
| ball_distance_traveled | character | Ball distance traveled. |
| ball_reach_back | character | Ball reach back. |
| total_ball_acceleration | character | Total ball acceleration. |
| dunking_hand | character | Dunking hand. |
| jumping_foot | character | Jumping foot. |
| pass_length | character | Pass length. |
| catching_hand | character | Catching hand. |
| catch_distance | character | Catch distance. |
| lateral_catch_distance | character | Lateral catch distance. |
| passer_id | character | Unique identifier for passer. |
| passer_name | character | Passer name. |
| passer_first_name | character | Passer first name. |
| passer_last_name | character | Passer last name. |
| pass_release_point | character | Pass release point. |
| shooter_id | character | Unique identifier for shooter. |
| shooter_name | character | Shooter name (for shot events). |
| shooter_first_name | character | Shooter first name. |
| shooter_last_name | character | Shooter last name. |
| shot_release_point | character | Shot release point. |
| shot_length | character | Shot length. |
| defensive_contest_level | character | Defensive contest level. |
| possible_attempted_charge | character | Possible attempted charge. |
| video_available | character | Video available. |

A named list of `hoopR_data` tibbles: `GravityLeaders`.

**GravityLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| playerid | character | Unique player identifier. |
| firstname | character | Player's first name. |
| lastname | character | Player's last name. |
| jerseynum | character | Jersey number. |
| teamid | character | Unique team identifier. |
| teamabbreviation | character | Short team abbreviation. |
| teamname | character | Team nickname. |
| teamcity | character | Team city or region. |
| frames | character | Tracking frames counted for the player. |
| gravityscore | character | Gravity score, as published. |
| avggravityscore | character | Average gravity score, as published. |
| onballperimeterframes | character | Tracking frames with the player on-ball on the perimeter. |
| onballperimetergravityscore | character | Gravity score with the player on-ball on the perimeter, as published. |
| avgonballperimetergravityscore | character | Average gravity score with the player on-ball on the perimeter, as published. |
| offballperimeterframes | character | Tracking frames with the player off-ball on the perimeter. |
| offballperimetergravityscore | character | Gravity score with the player off-ball on the perimeter, as published. |
| avgoffballperimetergravityscore | character | Average gravity score with the player off-ball on the perimeter, as published. |
| onballinteriorframes | character | Tracking frames with the player on-ball in the interior. |
| onballinteriorgravityscore | character | Gravity score with the player on-ball in the interior, as published. |
| avgonballinteriorgravityscore | character | Average gravity score with the player on-ball in the interior, as published. |
| offballinteriorframes | character | Tracking frames with the player off-ball in the interior. |
| offballinteriorgravityscore | character | Gravity score with the player off-ball in the interior, as published. |
| avgoffballinteriorgravityscore | character | Average gravity score with the player off-ball in the interior, as published. |
| gamesplayed | character | Games played. |
| minutes | character | Minutes per game. |
| pts | character | Points per game. |
| reb | character | Rebounds per game. |
| ast | character | Assists per game. |

A named list of `hoopR_data` tibbles: `ShotQualityLeaders`.

**ShotQualityLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| playerid | character | Unique player identifier. |
| firstname | character | Player's first name. |
| lastname | character | Player's last name. |
| playername | character | Player name. |
| jerseynum | character | Jersey number. |
| position | character | Listed position. |
| teamid | character | Unique team identifier. |
| teamcity | character | Team city or region. |
| teamname | character | Team nickname. |
| teamabbreviation | character | Short team abbreviation. |
| avgshotquality | character | Average shot quality (expected field-goal probability, 0-1) of the player's shots. |
| avgmadeshotquality | character | Average shot quality of made shots. |
| avgmissedshotquality | character | Average shot quality of missed shots. |
| minshotqualityonmake | character | Lowest shot quality on a made shot (the hardest make). |
| avgshotquality2pt | character | Average shot quality of 2-point attempts. |
| avgmadeshotquality2pt | character | Average shot quality of made 2-point shots. |
| avgmissedshotquality2pt | character | Average shot quality of missed 2-point shots. |
| avgshotquality3pt | character | Average shot quality of 3-point attempts. |
| avgmadeshotquality3pt | character | Average shot quality of made 3-point shots. |
| avgmissedshotquality3pt | character | Average shot quality of missed 3-point shots. |
| fg2m | character | 2-point field goals made. |
| fg2m_rank | character | Rank of `fg2m` among the returned rows, as published. |
| fg2a | character | 2-point field goals attempted. |
| fg2a_rank | character | Rank of `fg2a` among the returned rows, as published. |
| fg3m | character | 3-point field goals made. |
| fg3m_rank | character | Rank of `fg3m` among the returned rows, as published. |
| fg3a | character | 3-point field goals attempted. |
| fg3a_rank | character | Rank of `fg3a` among the returned rows, as published. |
| fgm | character | Field goals made. |
| fgm_rank | character | Rank of `fgm` among the returned rows, as published. |
| fga | character | Field goals attempted. |
| fga_rank | character | Rank of `fga` among the returned rows, as published. |
| fgpct | character | Field-goal percentage (0-1). |
| fgpctaboveexpected | character | Field-goal percentage minus the average shot quality (expected FG%). |
| fg3pct | character | 3-point field-goal percentage (0-1). |
| fg3pctaboveexpected | character | 3-point percentage above expected, as published. |
| avgdefensivehandheight | character | Average height of the nearest defender's hand at the shot, as published. |
| avgdefenderballdistance | character | Average distance from the nearest defender to the ball at the shot, as published. |
| avgshooterspeed | character | Average shooter speed at the shot, as published. |
| avgrotationdegrees | character | Average shooter rotation at the shot, as published. |
| avgdefenderpressurescore | character | Average defender pressure score at the shot. |
| avgshotquality_rank | character | Rank of `avgshotquality` among the returned rows, as published. |
| avgmadeshotquality_rank | character | Rank of `avgmadeshotquality` among the returned rows, as published. |
| avgmissedshotquality_rank | character | Rank of `avgmissedshotquality` among the returned rows, as published. |
| minshotqualityonmake_rank | character | Rank of `minshotqualityonmake` among the returned rows, as published. |
| avgshotquality2pt_rank | character | Rank of `avgshotquality2pt` among the returned rows, as published. |
| avgmadeshotquality2pt_rank | character | Rank of `avgmadeshotquality2pt` among the returned rows, as published. |
| avgmissedshotquality2pt_rank | character | Rank of `avgmissedshotquality2pt` among the returned rows, as published. |
| avgshotquality3pt_rank | character | Rank of `avgshotquality3pt` among the returned rows, as published. |
| avgmadeshotquality3pt_rank | character | Rank of `avgmadeshotquality3pt` among the returned rows, as published. |
| avgmissedshotquality3pt_rank | character | Rank of `avgmissedshotquality3pt` among the returned rows, as published. |
| fgpct_rank | character | Rank of `fgpct` among the returned rows, as published. |
| fgpctaboveexpected_rank | character | Rank of `fgpctaboveexpected` among the returned rows, as published. |
| fg3pct_rank | character | Rank of `fg3pct` among the returned rows, as published. |
| fg3pctaboveexpected_rank | character | Rank of `fg3pctaboveexpected` among the returned rows, as published. |
| avgdefensivehandheight_rank | character | Rank of `avgdefensivehandheight` among the returned rows, as published. |
| avgdefenderballdistance_rank | character | Rank of `avgdefenderballdistance` among the returned rows, as published. |
| avgshooterspeed_rank | character | Rank of `avgshooterspeed` among the returned rows, as published. |
| avgrotationdegrees_rank | character | Rank of `avgrotationdegrees` among the returned rows, as published. |
| avgdefenderpressurescore_rank | character | Rank of `avgdefenderpressurescore` among the returned rows, as published. |

A named list of `hoopR_data` tibbles: `LeverageLeaders`.

**LeverageLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| playerid | character | Unique player identifier. |
| firstname | character | Player's first name. |
| lastname | character | Player's last name. |
| teamid | character | Unique team identifier. |
| teamabbreviation | character | Short team abbreviation. |
| teamname | character | Team nickname. |
| teamcity | character | Team city or region. |
| offense | character | Offensive leverage score, as published. |
| defense | character | Defensive leverage score, as published. |
| full | character | Full leverage score (offense plus defense), as published. |
| shooting | character | Leverage from shooting. |
| turnovers | character | Leverage from turnovers (negative = costly). |
| rebounds | character | Leverage from rebounding. |
| creation | character | Leverage from creation, as published. |
| onballdef | character | Leverage from on-ball defense. |
| gamesplayed | character | Games played. |
| minutes | character | Minutes per game. |
| pts | character | Points per game. |
| reb | character | Rebounds per game. |
| ast | character | Assists per game. |

A named list of `hoopR_data` tibbles: `TeamZoneDefense`.

**TeamZoneDefense**

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | character | Unique team identifier. |
| team_city | character | Team city or region. |
| team_name | character | Team nickname. |
| team_abbreviation | character | Short team abbreviation. |
| gp | character | Games played. |
| poss | character | Total possessions (on the side set by `type`). |
| poss_zone | character | Possessions against a zone defense. |
| pct_poss_zone | character | Share of possessions against a zone defense (0-1). |
| poss_zone_pts | character | Points scored on possessions against a zone defense. |
| pts_per_poss_zone | character | Points per possession on zone-defense possessions. |
| pct_fga_2pt_zone | character | Share of field-goal attempts that were 2-pointers on zone-defense possessions. |
| pct_fga_3pt_zone | character | Share of field-goal attempts that were 3-pointers on zone-defense possessions. |
| pct_tov_zone | character | Turnovers per possession on zone-defense possessions. |
| dreb_pct_zone | character | Defensive rebound percentage on zone-defense possessions. |
| oreb_pct_zone | character | Offensive rebound percentage on zone-defense possessions. |
| fg_pct_zone | character | Field-goal percentage on zone-defense possessions. |
| fg3_pct_zone | character | 3-point field-goal percentage on zone-defense possessions. |
| pct_poss_no_zone | character | Share of possessions against a non-zone defense (0-1). |
| pts_per_poss_no_zone | character | Points per possession on non-zone possessions. |
| pct_fga_2pt_no_zone | character | Share of field-goal attempts that were 2-pointers on non-zone possessions. |
| pct_fga_3pt_no_zone | character | Share of field-goal attempts that were 3-pointers on non-zone possessions. |
| pct_tov_no_zone | character | Turnovers per possession on non-zone possessions. |
| dreb_pct_no_zone | character | Defensive rebound percentage on non-zone possessions. |
| oreb_pct_no_zone | character | Offensive rebound percentage on non-zone possessions. |
| fg_pct_no_zone | character | Field-goal percentage on non-zone possessions. |
| fg3_pct_no_zone | character | 3-point field-goal percentage on non-zone possessions. |
| gp_rank | character | Rank of `gp` among the returned rows, as published. |
| pct_poss_zone_rank | character | Rank of `pct_poss_zone` among the returned rows, as published. |
| pts_per_poss_zone_rank | character | Rank of `pts_per_poss_zone` among the returned rows, as published. |
| pct_fga_2pt_zone_rank | character | Rank of `pct_fga_2pt_zone` among the returned rows, as published. |
| pct_fga_3pt_zone_rank | character | Rank of `pct_fga_3pt_zone` among the returned rows, as published. |
| pct_tov_zone_rank | character | Rank of `pct_tov_zone` among the returned rows, as published. |
| dreb_pct_zone_rank | character | Rank of `dreb_pct_zone` among the returned rows, as published. |
| oreb_pct_zone_rank | character | Rank of `oreb_pct_zone` among the returned rows, as published. |
| fg_pct_zone_rank | character | Rank of `fg_pct_zone` among the returned rows, as published. |
| fg3_pct_zone_rank | character | Rank of `fg3_pct_zone` among the returned rows, as published. |
| pct_poss_no_zone_rank | character | Rank of `pct_poss_no_zone` among the returned rows, as published. |
| pts_per_poss_no_zone_rank | character | Rank of `pts_per_poss_no_zone` among the returned rows, as published. |
| pct_fga_2pt_no_zone_rank | character | Rank of `pct_fga_2pt_no_zone` among the returned rows, as published. |
| pct_fga_3pt_no_zone_rank | character | Rank of `pct_fga_3pt_no_zone` among the returned rows, as published. |
| pct_tov_no_zone_rank | character | Rank of `pct_tov_no_zone` among the returned rows, as published. |
| dreb_pct_no_zone_rank | character | Rank of `dreb_pct_no_zone` among the returned rows, as published. |
| oreb_pct_no_zone_rank | character | Rank of `oreb_pct_no_zone` among the returned rows, as published. |
| fg_pct_no_zone_rank | character | Rank of `fg_pct_no_zone` among the returned rows, as published. |
| fg3_pct_no_zone_rank | character | Rank of `fg3_pct_no_zone` among the returned rows, as published. |

A named list of `hoopR_data` tibbles: `HandleScore`.

**HandleScore**

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | character | Unique game identifier. |
| game_date | character | Game date (MM/DD/YYYY). |
| home_team_id | character | Home team identifier. |
| home_team_city | character | Home team city or region. |
| home_team_name | character | Home team nickname. |
| home_team_abbreviation | character | Home team abbreviation. |
| away_team_id | character | Away team identifier. |
| away_team_city | character | Away team city or region. |
| away_team_name | character | Away team nickname. |
| away_team_abbreviation | character | Away team abbreviation. |
| period | character | Period of the game (1-4 quarters; 5+ for OT). |
| possession | character | Possession sequence number as published (not a 1-to-N count: it runs to several hundred per game). |
| start_game_clock | character | Game clock (M:SS) when the handle starts. |
| end_game_clock | character | Game clock (M:SS) when the handle ends. |
| player_id | character | Ball handler's player identifier. |
| player_name | character | Ball handler's name. |
| team_id | character | Ball handler's team identifier. |
| team_city | character | Ball handler's team city or region. |
| team_name | character | Ball handler's team nickname. |
| team_abbreviation | character | Ball handler's team abbreviation. |
| handle_score | character | Handle score of the possession segment. |
| dribbles | character | Dribbles in the handle. |
| through_legs_count | character | Between-the-legs dribbles. |
| behind_back_count | character | Behind-the-back dribbles. |
| hand_switch_count | character | Hand switches. |
| total_maneuvers | character | Total dribble maneuvers, as published (not the sum of the listed counts). |
| spin_count | character | Spin moves. |
| total_distance | character | Distance the handler traveled, as published. |
| max_speed | character | Handler's top speed, as published. |
| start_distance_to_basket | character | Handler's distance to the basket at the start, as published. |
| end_distance_to_basket | character | Handler's distance to the basket at the end, as published. |
| net_distance_change | character | End minus start distance to the basket (negative = toward the rim). |
| avg_primary_defender_distance | character | Average distance to the primary defender, as published. |
| defender_on_ground | character | Whether the primary defender was on the ground ("TRUE"/"FALSE"). |
| video_data_guid | character | Handle video clip GUID. |
| video_data_small_url | character | Small MP4 clip URL. |
| video_data_med_url | character | Medium MP4 clip URL. |
| video_data_large_url | character | Large MP4 clip URL. |
| video_data_duration | character | Clip duration in milliseconds. |
| video_data_small_thumb | character | Small thumbnail URL. |
| video_data_med_thumb | character | Medium thumbnail URL. |
| video_data_large_thumb | character | Large thumbnail URL. |
| video_data_vtt | character | WebVTT caption file URL. |
| video_data_scc | character | SCC caption file URL (often empty). |
| video_data_srt | character | SRT caption file URL. |
| video_data_small_hls_url | character | Small HLS stream URL. |
| video_data_med_hls_url | character | Medium HLS stream URL. |
| video_data_large_hls_url | character | Large HLS stream URL. |
| video_data_playlist | character | Clip playlist URL. |

## Details

     nba_alltimeleadersgrids(league_id = '00')

     nba_assistleaders(league_id = '00', player_or_team = "Player")
     nba_assistleaders(league_id = '00', player_or_team = "Team")

      nba_assisttracker(league_id = '00')

     nba_homepageleaders(league_id = '00', player_or_team = "Player")
     nba_homepageleaders(league_id = '00', player_or_team = "Team")

     nba_homepagev2(league_id = '00', player_or_team = "Player")
     nba_homepagev2(league_id = '00', player_or_team = "Team")

     nba_leaderstiles(league_id = '00', player_or_team = "Player")
     nba_leaderstiles(league_id = '00', player_or_team = "Team")

     nba_defensehub(league_id = '00', player_or_team = "Player")
     nba_defensehub(league_id = '00', player_or_team = "Team")

[League Leaders](https://www.nba.com/stats/leaders)

     nba_leagueleaders(league_id = '00')

`nba_dunkscoreleaders()` returns one row per dunk. NBA data starts in
2024-25; the WNBA and the G League have none. Every dunk is returned (no
qualifier).

     nba_dunkscoreleaders(season = year_to_season(most_recent_nba_season() - 2))

`nba_gravityleaders()` backs nba.com's Inside the Game gravity page: one
row per player for the season; a `team_id` keeps that team's players.
NBA data starts in 2025-26 (2024-25 and earlier answer HTTP 500); the
WNBA (`league_id = '10'`, a bare year such as `season = '2025'`) has
2025 and 2026, regular season and playoffs (2023 and 2024 answer HTTP
500). The G League (`'20'`) has none. The server keeps qualified players
only, and no parameter lifts that; a `team_id` filter applies the same
qualifier. For 2025-26 the smallest values returned were 55 games and
8.4 minutes per game (234 players).

     nba_gravityleaders(season = year_to_season(most_recent_nba_season() - 2))

`nba_shotqualityleaders()` backs nba.com's Inside the Game shot
difficulty page: one row per qualified shooter for the season.
`team_id = '0'` is every team; a team ID keeps that team's players. NBA
data starts in 2025-26 (2024-25 and earlier answer HTTP 500); the WNBA
(`league_id = '10'`, a bare year such as `season = '2025'`) has 2025 and
2026, regular season and playoffs (2023 and 2024 answer HTTP 500). The G
League (`'20'`) has none. The server keeps qualified shooters only, and
no parameter lifts that; a `team_id` filter applies the same qualifier.
For 2025-26 the fewest field-goal attempts returned were 455 (125
players); the cut-off grows through a season.

     nba_shotqualityleaders(season = year_to_season(most_recent_nba_season() - 2))

`nba_leverageleaders()` backs nba.com's Inside the Game leverage page:
one row per player for the season. NBA data starts in 2025-26 (2024-25
and earlier answer HTTP 500); the WNBA and the G League have none. The
server keeps qualified players only, and no parameter lifts that. For
2025-26 the smallest values returned were 57 games and 8.5 minutes per
game (234 players).

     nba_leverageleaders(season = year_to_season(most_recent_nba_season() - 2))

`nba_zonedefenseteamleaders()` backs nba.com's Inside the Game team zone
defense page: one row per team for the season, from the defense's side
(`type = 'defense'`) or the offense's (`type = 'offense'`). NBA data
starts in 2025-26 (2024-25 and earlier answer HTTP 500); the WNBA and
the G League have none. Every team that played in the requested season
type is returned (30 in the regular season, 16 in the 2025-26 playoffs).

     nba_zonedefenseteamleaders(season = year_to_season(most_recent_nba_season() - 2))
     nba_zonedefenseteamleaders(season = year_to_season(most_recent_nba_season() - 2), type = 'offense')

`nba_handlescore()` backs nba.com's Inside the Game handle score page:
one row per handle (a ball-handling possession segment) for the whole
season. The endpoint ignores team, player and game filters, so there are
none; one call returns the season. Each row's nested `VIDEO_DATA` object
is flattened into `video_data_*` columns (GUID, clip and HLS URLs,
duration, thumbnails, caption files), so the tibble is rectangular. NBA
data starts in 2025-26 (2024-25 and earlier answer HTTP 500); the WNBA
and the G League have none. The server returns high-scoring handles
only: the lowest handle score returned for 2025-26 was 60 (2,456
handles). No parameter tried lifts that (only the ignored team, player
and game filters were tried).

     nba_handlescore(season = year_to_season(most_recent_nba_season() - 2))

## Author

Saiem Gilani
