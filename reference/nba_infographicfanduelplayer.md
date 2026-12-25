# **Get NBA Stats API Player Index**

Deprecated in `hoopR` 3.0.0. This endpoint is unstable/empty; use
`nba_playercareerbycollegerollup()` instead.

Deprecated in `hoopR` 3.0.0. This endpoint is unstable/empty; use
`nba_playerprofilev2()` instead.

## Usage

``` r
nba_playerindex(
  college = "",
  country = "",
  draft_pick = "",
  draft_round = "",
  draft_year = "",
  height = "",
  historical = 1,
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  team_id = "0",
  weight = "",
  ...
)

nba_playerheadshot(player_id = "2544", ...)

nba_playerawards(player_id, ...)

nba_playercareerbycollege(
  college = "Florida State",
  league_id = "00",
  per_mode = "Totals",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playercareerbycollegerollup(
  league_id = "00",
  per_mode = "Totals",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playercareerstats(
  league_id = "00",
  per_mode = "Totals",
  player_id = "2544",
  ...
)

nba_infographicfanduelplayer(game_id, ...)

nba_playerfantasyprofile(
  league_id = "00",
  measure_type = "Base",
  pace_adjust = "N",
  per_mode = "Totals",
  player_id = "2544",
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playerfantasyprofilebargraph(
  league_id = "00",
  player_id = "2544",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playerestimatedmetrics(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playergamelog(
  date_from = "",
  date_to = "",
  league_id = "00",
  player_id = "2544",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playergamelogs(
  date_from = "",
  date_to = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  player_id = "2544",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_playergamestreakfinder(
  active_streaks_only = "",
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_year = "",
  draft_team_id = "",
  draft_round = "",
  draft_number = "",
  et_ast = "",
  et_blk = "",
  et_dd = "",
  et_dreb = "",
  et_fg3a = "",
  et_fg3m = "",
  et_fg3_pct = "",
  et_fga = "",
  et_fgm = "",
  et_fg_pct = "",
  et_fta = "",
  et_ftm = "",
  et_ft_pct = "",
  et_minutes = "",
  et_oreb = "",
  et_pf = "",
  et_pts = "",
  et_reb = "",
  et_stl = "",
  et_td = "",
  et_tov = "",
  game_id = "",
  gt_ast = "",
  gt_blk = "",
  gt_dd = "",
  gt_dreb = "",
  gt_fg3a = "",
  gt_fg3m = "",
  gt_fg3_pct = "",
  gt_fga = "",
  gt_fgm = "",
  gt_fg_pct = "",
  gt_fta = "",
  gt_ftm = "",
  gt_ft_pct = "",
  gt_minutes = "",
  gt_oreb = "",
  gt_pf = "",
  gt_pts = "",
  gt_reb = "",
  gt_stl = "",
  gt_td = "",
  gt_tov = "",
  league_id = "00",
  location = "",
  lt_ast = "",
  lt_blk = "",
  lt_dd = "",
  lt_dreb = "",
  lt_fg3a = "",
  lt_fg3m = "",
  lt_fg3_pct = "",
  lt_fga = "",
  lt_fgm = "",
  lt_fg_pct = "",
  lt_fta = "",
  lt_ftm = "",
  lt_ft_pct = "",
  lt_minutes = "",
  lt_oreb = "",
  lt_pf = "",
  lt_pts = "",
  lt_reb = "",
  lt_stl = "",
  lt_td = "",
  lt_tov = "",
  min_games = "",
  outcome = "",
  po_round = "",
  player_id = "",
  rookie_year = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  vs_team_id = "",
  years_experience = "",
  ...
)

nba_playernextngames(
  league_id = "",
  number_of_games = 2147483647,
  player_id = "2544",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_playerprofilev2(
  league_id = "00",
  per_mode = "Totals",
  player_id = "2544",
  ...
)

nba_playervsplayer(
  date_from = "",
  date_to = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "2544",
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  vs_conference = "",
  vs_division = "",
  vs_player_id = "203076",
  ...
)

nba_playercompare(
  conference = "",
  date_from = "",
  date_to = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id_list = "202681,203078,2544,201567,203954",
  plus_minus = "N",
  rank = "N",
  season = "2020-21",
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  vs_player_id_list = "201566,201939,201935,201142,203076",
  ...
)
```

## Arguments

- college:

  Player College

- country:

  Player Country

- draft_pick:

  Draft Pick

- draft_round:

  Draft Round

- draft_year:

  Draft Year

- height:

  Player Height

- historical:

  Whether to include only current players (0) or all historical (1).

- league_id:

  League - default: '00'. Other options include '10': WNBA, '20':
  G-League

- season:

  Season - format 2020-21

- season_type:

  Season Type - Regular Season, Playoffs, All-Star

- team_id:

  Team ID. Default: 0 (all teams).

- weight:

  Player weight

- ...:

  Additional arguments passed to an underlying function like httr.

- player_id:

  Player ID

- per_mode:

  Per Mode - PerGame, Totals

- game_id:

  game_id

- measure_type:

  measure_type

- pace_adjust:

  Pace Adjustment - Y/N

- plus_minus:

  Plus Minus - Y/N

- rank:

  Rank - Y/N

- date_from:

  date_from

- date_to:

  date_to

- game_segment:

  game_segment

- last_n_games:

  last_n_games

- location:

  location

- month:

  month

- opponent_team_id:

  opponent_team_id

- outcome:

  outcome

- po_round:

  po_round

- period:

  period

- season_segment:

  season_segment

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- active_streaks_only:

  active_streaks_only

- conference:

  conference

- division:

  division

- draft_team_id:

  draft_team_id

- draft_number:

  draft_number

- et_ast:

  et_ast

- et_blk:

  et_blk

- et_dd:

  et_dd

- et_dreb:

  et_dreb

- et_fg3a:

  et_fg3a

- et_fg3m:

  et_fg3m

- et_fg3_pct:

  et_fg3_pct

- et_fga:

  et_fga

- et_fgm:

  et_fgm

- et_fg_pct:

  et_fg_pct

- et_fta:

  et_fta

- et_ftm:

  et_ftm

- et_ft_pct:

  et_ft_pct

- et_minutes:

  et_minutes

- et_oreb:

  et_oreb

- et_pf:

  et_pf

- et_pts:

  et_pts

- et_reb:

  et_reb

- et_stl:

  et_stl

- et_td:

  et_td

- et_tov:

  et_tov

- gt_ast:

  gt_ast

- gt_blk:

  gt_blk

- gt_dd:

  gt_dd

- gt_dreb:

  gt_dreb

- gt_fg3a:

  gt_fg3a

- gt_fg3m:

  gt_fg3m

- gt_fg3_pct:

  gt_fg3_pct

- gt_fga:

  gt_fga

- gt_fgm:

  gt_fgm

- gt_fg_pct:

  gt_fg_pct

- gt_fta:

  gt_fta

- gt_ftm:

  gt_ftm

- gt_ft_pct:

  gt_ft_pct

- gt_minutes:

  gt_minutes

- gt_oreb:

  gt_oreb

- gt_pf:

  gt_pf

- gt_pts:

  gt_pts

- gt_reb:

  gt_reb

- gt_stl:

  gt_stl

- gt_td:

  gt_td

- gt_tov:

  gt_tov

- lt_ast:

  lt_ast

- lt_blk:

  lt_blk

- lt_dd:

  lt_dd

- lt_dreb:

  lt_dreb

- lt_fg3a:

  lt_fg3a

- lt_fg3m:

  lt_fg3m

- lt_fg3_pct:

  lt_fg3_pct

- lt_fga:

  lt_fga

- lt_fgm:

  lt_fgm

- lt_fg_pct:

  lt_fg_pct

- lt_fta:

  lt_fta

- lt_ftm:

  lt_ftm

- lt_ft_pct:

  lt_ft_pct

- lt_minutes:

  lt_minutes

- lt_oreb:

  lt_oreb

- lt_pf:

  lt_pf

- lt_pts:

  lt_pts

- lt_reb:

  lt_reb

- lt_stl:

  lt_stl

- lt_td:

  lt_td

- lt_tov:

  lt_tov

- min_games:

  min_games

- rookie_year:

  rookie_year

- starter_bench:

  starter_bench

- vs_team_id:

  vs_team_id

- years_experience:

  years_experience

- number_of_games:

  N in number of games

- vs_player_id:

  vs_player_id

- player_id_list:

  Player ID

- shot_clock_range:

  shot_clock_range

- vs_player_id_list:

  vs_player_id_list

## Value

A named list of tibbles: `PlayerIndex`.

**PlayerIndex**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| PLAYER_LAST_NAME | character | Player's last name. |
| PLAYER_FIRST_NAME | character | Player's first name. |
| PLAYER_SLUG | character | URL-safe player identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'boston-celtics' / 'celtics'). |
| IS_DEFUNCT | character | 1 when the player's team no longer exists, otherwise 0. |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| JERSEY_NUMBER | character | Jersey number, as text. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT | character | Player height (string e.g. '6-2' or inches). |
| WEIGHT | character | Player weight in pounds. |
| COLLEGE | character | College or school attended. |
| COUNTRY | character | Country (full name or code). |
| DRAFT_YEAR | character | Draft year (4-digit). |
| DRAFT_ROUND | character | Round of the draft selection. |
| DRAFT_NUMBER | character | Overall pick at which the player was drafted. |
| ROSTER_STATUS | character | 1 when the player is on a current roster, otherwise empty. |
| PTS | character | Points scored. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| STATS_TIMEFRAME | character | Period the stats in the row cover, such as "Season". |
| FROM_YEAR | character | First season the player appeared in. |
| TO_YEAR | character | Most recent season the player appeared in. |

Returns a url of the png for the player_id selected

A named list of tibbles: `PlayerAwards`.

**PlayerAwards**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| TEAM | character | Team-side label or team identifier. |
| DESCRIPTION | character | Long-form description text. |
| ALL_NBA_TEAM_NUMBER | character | Team the player was named to (1 = first team, 2 = second team), for all-league style awards. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| MONTH | character | Month number. |
| WEEK | character | Week number within the season. |
| CONFERENCE | character | Conference. |
| TYPE | character | Record type / category. |
| SUBTYPE1 | character | First code or label the API gives for the kind of award; often blank. |
| SUBTYPE2 | character | Second code or label for the kind of award; often blank. |
| SUBTYPE3 | character | Third code or label for the kind of award; often blank. |

A named list of tibbles: `PlayerCareerByCollege`.

**PlayerCareerByCollege**

|             |           |                                          |
|-------------|-----------|------------------------------------------|
| col_name    | types     | description                              |
| PLAYER_ID   | character | Unique player identifier.                |
| PLAYER_NAME | character | Player name.                             |
| COLLEGE     | character | College or school attended.              |
| GP          | character | Games played.                            |
| MIN         | character | Minutes played.                          |
| FGM         | character | Field goals made.                        |
| FGA         | character | Field goal attempts.                     |
| FG_PCT      | character | Field goal percentage (0-1).             |
| FG3M        | character | Three-point field goals made.            |
| FG3A        | character | Three-point field goal attempts.         |
| FG3_PCT     | character | Three-point field goal percentage (0-1). |
| FTM         | character | Free throws made.                        |
| FTA         | character | Free throw attempts.                     |
| FT_PCT      | character | Free throw percentage (0-1).             |
| OREB        | character | Offensive rebounds.                      |
| DREB        | character | Defensive rebounds.                      |
| REB         | character | Total rebounds.                          |
| AST         | character | Assists.                                 |
| TOV         | character | Turnovers.                               |
| STL         | character | Steals.                                  |
| BLK         | character | Blocks.                                  |
| PF          | character | Personal fouls.                          |
| PTS         | character | Points scored.                           |

A named list of tibbles: `East`, `South`, `Midwest`, `West`.

**East**

|          |           |                                          |
|----------|-----------|------------------------------------------|
| col_name | types     | description                              |
| REGION   | character | Region label.                            |
| SEED     | character | Tournament seed.                         |
| COLLEGE  | character | College or school attended.              |
| PLAYERS  | character | Number of players from the college.      |
| GP       | character | Games played.                            |
| MIN      | character | Minutes played.                          |
| FGM      | character | Field goals made.                        |
| FGA      | character | Field goal attempts.                     |
| FG_PCT   | character | Field goal percentage (0-1).             |
| FG3M     | character | Three-point field goals made.            |
| FG3A     | character | Three-point field goal attempts.         |
| FG3_PCT  | character | Three-point field goal percentage (0-1). |
| FTM      | character | Free throws made.                        |
| FTA      | character | Free throw attempts.                     |
| FT_PCT   | character | Free throw percentage (0-1).             |
| OREB     | character | Offensive rebounds.                      |
| DREB     | character | Defensive rebounds.                      |
| REB      | character | Total rebounds.                          |
| AST      | character | Assists.                                 |
| STL      | character | Steals.                                  |
| BLK      | character | Blocks.                                  |
| TOV      | character | Turnovers.                               |
| PF       | character | Personal fouls.                          |
| PTS      | character | Points scored.                           |

**South**

Same columns as the **East** table above.

**Midwest**

Same columns as the **East** table above.

**West**

Same columns as the **East** table above.

A named list of tibbles: `SeasonTotalsRegularSeason`,
`CareerTotalsRegularSeason`, `SeasonTotalsPostSeason`,
`CareerTotalsPostSeason`, `SeasonTotalsAllStarSeason`,
`CareerTotalsAllStarSeason`, `SeasonRankingsRegularSeason`,
`SeasonRankingsPostSeason`.

**SeasonTotalsRegularSeason**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| SEASON_ID | character | Unique season identifier. |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| PLAYER_AGE | character | Player's age in the season. |
| GP | character | Games played. |
| GS | character | Games started. |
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
| TOV | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |

**CareerTotalsRegularSeason**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| Team_ID | character | Unique team identifier. |
| GP | character | Games played. |
| GS | character | Games started. |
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
| TOV | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |

**SeasonTotalsPostSeason**

Same columns as the **SeasonTotalsRegularSeason** table above.

**CareerTotalsPostSeason**

Same columns as the **CareerTotalsRegularSeason** table above.

**SeasonTotalsAllStarSeason**

Same columns as the **SeasonTotalsRegularSeason** table above.

**CareerTotalsAllStarSeason**

Same columns as the **CareerTotalsRegularSeason** table above.

**SeasonRankingsRegularSeason**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| SEASON_ID | character | Unique season identifier. |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| PLAYER_AGE | character | Player's age in the season. |
| GP | character | Games played. |
| GS | character | Games started. |
| RANK_MIN | character | Player's league rank that season by minutes (1 = most). |
| RANK_FGM | character | Player's league rank that season by field goals made (1 = most). |
| RANK_FGA | character | Player's league rank that season by field goal attempts (1 = most). |
| RANK_FG_PCT | character | Player's league rank that season by field goal percentage (1 = highest). |
| RANK_FG3M | character | Player's league rank that season by three-point field goals made (1 = most). |
| RANK_FG3A | character | Player's league rank that season by three-point field goal attempts (1 = most). |
| RANK_FG3_PCT | character | Player's league rank that season by three-point percentage (1 = highest). |
| RANK_FTM | character | Player's league rank that season by free throws made (1 = most). |
| RANK_FTA | character | Player's league rank that season by free throw attempts (1 = most). |
| RANK_FT_PCT | character | Player's league rank that season by free throw percentage (1 = highest). |
| RANK_OREB | character | Player's league rank that season by offensive rebounds (1 = most). |
| RANK_DREB | character | Player's league rank that season by defensive rebounds (1 = most). |
| RANK_REB | character | Player's league rank that season by total rebounds (1 = most). |
| RANK_AST | character | Player's league rank that season by assists (1 = most). |
| RANK_STL | character | Player's league rank that season by steals (1 = most). |
| RANK_BLK | character | Player's league rank that season by blocks (1 = most). |
| RANK_TOV | character | Player's league rank that season by turnovers. |
| RANK_PTS | character | Player's league rank that season by points (1 = most). |
| RANK_EFF | character | Player's league rank that season by efficiency (1 = highest). |

**SeasonRankingsPostSeason**

Same columns as the **SeasonRankingsRegularSeason** table above.

A named list of tibbles: `FanDuelPlayer`.

**FanDuelPlayer**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| JERSEY_NUM | character | Jersey number worn by the player. |
| PLAYER_POSITION | character | Player position, such as "G", "F" or "F-G". |
| LOCATION | character | Location. |
| FAN_DUEL_PTS | character | FanDuel fantasy points. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |
| USG_PCT | character | Usage percentage (0-1). |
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
| TOV | character | Turnovers. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |

A named list of tibbles: `Overall`, `Location`, `LastNGames`,
`DaysRestModified`, `Opponent`.

**Overall**

|                 |           |                                                 |
|-----------------|-----------|-------------------------------------------------|
| col_name        | types     | description                                     |
| GROUP_SET       | character | Name of the split, "Overall".                   |
| GROUP_VALUE     | character | Season the row covers, such as "2023-24".       |
| GP              | character | Games played.                                   |
| W               | character | Wins.                                           |
| L               | character | Losses.                                         |
| W_PCT           | character | Winning percentage (0-1).                       |
| MIN             | character | Minutes played.                                 |
| FGM             | character | Field goals made.                               |
| FGA             | character | Field goal attempts.                            |
| FG_PCT          | character | Field goal percentage (0-1).                    |
| FG3M            | character | Three-point field goals made.                   |
| FG3A            | character | Three-point field goal attempts.                |
| FG3_PCT         | character | Three-point field goal percentage (0-1).        |
| FTM             | character | Free throws made.                               |
| FTA             | character | Free throw attempts.                            |
| FT_PCT          | character | Free throw percentage (0-1).                    |
| OREB            | character | Offensive rebounds.                             |
| DREB            | character | Defensive rebounds.                             |
| REB             | character | Total rebounds.                                 |
| AST             | character | Assists.                                        |
| TOV             | character | Turnovers.                                      |
| STL             | character | Steals.                                         |
| BLK             | character | Blocks.                                         |
| BLKA            | character | Shots by the player that opponents blocked.     |
| PF              | character | Personal fouls.                                 |
| PFD             | character | Personal fouls drawn.                           |
| PTS             | character | Points scored.                                  |
| PLUS_MINUS      | character | Plus/minus point differential while on court.   |
| DD2             | character | Number of double-doubles.                       |
| TD3             | character | Number of triple-doubles.                       |
| FAN_DUEL_PTS    | character | FanDuel fantasy points.                         |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

**Location**

|                 |           |                                                 |
|-----------------|-----------|-------------------------------------------------|
| col_name        | types     | description                                     |
| GROUP_SET       | character | Name of the split, "Location".                  |
| GROUP_VALUE     | character | Where the games were played, "Home" or "Road".  |
| GP              | character | Games played.                                   |
| W               | character | Wins.                                           |
| L               | character | Losses.                                         |
| W_PCT           | character | Winning percentage (0-1).                       |
| MIN             | character | Minutes played.                                 |
| FGM             | character | Field goals made.                               |
| FGA             | character | Field goal attempts.                            |
| FG_PCT          | character | Field goal percentage (0-1).                    |
| FG3M            | character | Three-point field goals made.                   |
| FG3A            | character | Three-point field goal attempts.                |
| FG3_PCT         | character | Three-point field goal percentage (0-1).        |
| FTM             | character | Free throws made.                               |
| FTA             | character | Free throw attempts.                            |
| FT_PCT          | character | Free throw percentage (0-1).                    |
| OREB            | character | Offensive rebounds.                             |
| DREB            | character | Defensive rebounds.                             |
| REB             | character | Total rebounds.                                 |
| AST             | character | Assists.                                        |
| TOV             | character | Turnovers.                                      |
| STL             | character | Steals.                                         |
| BLK             | character | Blocks.                                         |
| BLKA            | character | Shots by the player that opponents blocked.     |
| PF              | character | Personal fouls.                                 |
| PFD             | character | Personal fouls drawn.                           |
| PTS             | character | Points scored.                                  |
| PLUS_MINUS      | character | Plus/minus point differential while on court.   |
| DD2             | character | Number of double-doubles.                       |
| TD3             | character | Number of triple-doubles.                       |
| FAN_DUEL_PTS    | character | FanDuel fantasy points.                         |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

**LastNGames**

|                 |           |                                                 |
|-----------------|-----------|-------------------------------------------------|
| col_name        | types     | description                                     |
| GROUP_SET       | character | Name of the split, "Last N Games".              |
| GROUP_VALUE     | character | Span of recent games, such as "Last 5 Games".   |
| GP              | character | Games played.                                   |
| W               | character | Wins.                                           |
| L               | character | Losses.                                         |
| W_PCT           | character | Winning percentage (0-1).                       |
| MIN             | character | Minutes played.                                 |
| FGM             | character | Field goals made.                               |
| FGA             | character | Field goal attempts.                            |
| FG_PCT          | character | Field goal percentage (0-1).                    |
| FG3M            | character | Three-point field goals made.                   |
| FG3A            | character | Three-point field goal attempts.                |
| FG3_PCT         | character | Three-point field goal percentage (0-1).        |
| FTM             | character | Free throws made.                               |
| FTA             | character | Free throw attempts.                            |
| FT_PCT          | character | Free throw percentage (0-1).                    |
| OREB            | character | Offensive rebounds.                             |
| DREB            | character | Defensive rebounds.                             |
| REB             | character | Total rebounds.                                 |
| AST             | character | Assists.                                        |
| TOV             | character | Turnovers.                                      |
| STL             | character | Steals.                                         |
| BLK             | character | Blocks.                                         |
| BLKA            | character | Shots by the player that opponents blocked.     |
| PF              | character | Personal fouls.                                 |
| PFD             | character | Personal fouls drawn.                           |
| PTS             | character | Points scored.                                  |
| PLUS_MINUS      | character | Plus/minus point differential while on court.   |
| DD2             | character | Number of double-doubles.                       |
| TD3             | character | Number of triple-doubles.                       |
| FAN_DUEL_PTS    | character | FanDuel fantasy points.                         |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

**DaysRestModified**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Days Rest". |
| GROUP_VALUE | character | Days of rest before the game, such as "0 Days Rest". |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Winning percentage (0-1). |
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
| TOV | character | Turnovers. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| DD2 | character | Number of double-doubles. |
| TD3 | character | Number of triple-doubles. |
| FAN_DUEL_PTS | character | FanDuel fantasy points. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

**Opponent**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "vs. Opponent". |
| GROUP_VALUE | character | Opponent the row covers, such as "Atlanta Hawks". |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Winning percentage (0-1). |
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
| TOV | character | Turnovers. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| DD2 | character | Number of double-doubles. |
| TD3 | character | Number of triple-doubles. |
| FAN_DUEL_PTS | character | FanDuel fantasy points. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

A named list of tibbles: `SeasonAvg`, `LastFiveGamesAvg`.

**SeasonAvg**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| FAN_DUEL_PTS | character | FanDuel fantasy points. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |
| PTS | character | Points scored. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| FG3M | character | Three-point field goals made. |
| FT_PCT | character | Free throw percentage (0-1). |
| STL | character | Steals. |
| BLK | character | Blocks. |
| TOV | character | Turnovers. |
| FG_PCT | character | Field goal percentage (0-1). |

**LastFiveGamesAvg**

Same columns as the **SeasonAvg** table above.

A named list of tibbles: `PlayerEstimatedMetrics`.

**PlayerEstimatedMetrics**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Winning percentage (0-1). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated points the team scored per 100 possessions with the player on the court. |
| E_DEF_RATING | character | Estimated points the team allowed per 100 possessions with the player on the court. |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| E_AST_RATIO | character | Estimated assists per 100 possessions used. |
| E_OREB_PCT | character | Estimated share of available offensive rebounds grabbed (0-1). |
| E_DREB_PCT | character | Estimated share of available defensive rebounds grabbed (0-1). |
| E_REB_PCT | character | Estimated share of available rebounds grabbed (0-1). |
| E_TOV_PCT | character | Estimated turnovers per 100 possessions used. |
| E_USG_PCT | character | Estimated share of the team's possessions the player used while on the court (0-1). |
| E_PACE | character | Estimated team possessions per game with the player on the court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
| W_PCT_RANK | character | Rank by winning percentage among the rows of this table (1 = highest). |
| MIN_RANK | character | Rank by minutes among the rows of this table (1 = most). |
| E_OFF_RATING_RANK | character | Rank by estimated offensive rating among the rows of this table (1 = highest). |
| E_DEF_RATING_RANK | character | Rank by estimated defensive rating among the rows of this table (1 = lowest). |
| E_NET_RATING_RANK | character | Rank by estimated net rating among the rows of this table (1 = highest). |
| E_AST_RATIO_RANK | character | Rank by estimated assist ratio among the rows of this table (1 = highest). |
| E_OREB_PCT_RANK | character | Rank by estimated offensive rebound percentage among the rows of this table (1 = highest). |
| E_DREB_PCT_RANK | character | Rank by estimated defensive rebound percentage among the rows of this table (1 = highest). |
| E_REB_PCT_RANK | character | Rank by estimated rebound percentage among the rows of this table (1 = highest). |
| E_TOV_PCT_RANK | character | Rank by estimated turnover percentage among the rows of this table (1 = lowest). |
| E_USG_PCT_RANK | character | Rank by estimated usage percentage among the rows of this table (1 = highest). |
| E_PACE_RANK | character | Rank by estimated pace among the rows of this table (1 = highest). |

A named list of tibbles: `PlayerGameLog`.

**PlayerGameLog**

|                 |           |                                               |
|-----------------|-----------|-----------------------------------------------|
| col_name        | types     | description                                   |
| SEASON_ID       | character | Unique season identifier.                     |
| Player_ID       | character | Unique player identifier.                     |
| Game_ID         | character | Unique game identifier.                       |
| GAME_DATE       | character | Game date (YYYY-MM-DD).                       |
| MATCHUP         | character | Matchup.                                      |
| WL              | character | Wl.                                           |
| MIN             | character | Minutes played.                               |
| FGM             | character | Field goals made.                             |
| FGA             | character | Field goal attempts.                          |
| FG_PCT          | character | Field goal percentage (0-1).                  |
| FG3M            | character | Three-point field goals made.                 |
| FG3A            | character | Three-point field goal attempts.              |
| FG3_PCT         | character | Three-point field goal percentage (0-1).      |
| FTM             | character | Free throws made.                             |
| FTA             | character | Free throw attempts.                          |
| FT_PCT          | character | Free throw percentage (0-1).                  |
| OREB            | character | Offensive rebounds.                           |
| DREB            | character | Defensive rebounds.                           |
| REB             | character | Total rebounds.                               |
| AST             | character | Assists.                                      |
| STL             | character | Steals.                                       |
| BLK             | character | Blocks.                                       |
| TOV             | character | Turnovers.                                    |
| PF              | character | Personal fouls.                               |
| PTS             | character | Points scored.                                |
| PLUS_MINUS      | character | Plus/minus point differential while on court. |
| VIDEO_AVAILABLE | character | Video available.                              |

A named list of tibbles: `PlayerGameLogs`.

**PlayerGameLogs**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| GAME_ID | character | Unique game identifier. |
| GAME_DATE | character | Game date (YYYY-MM-DD). |
| MATCHUP | character | Matchup. |
| WL | character | Wl. |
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
| TOV | character | Turnovers. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |
| DD2 | character | Number of double-doubles. |
| TD3 | character | Number of triple-doubles. |
| WNBA_FANTASY_PTS | character | Fantasy points under the WNBA's fantasy scoring. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = most). |
| W_PCT_RANK | character | Rank by winning percentage among the rows of this table (1 = highest). |
| MIN_RANK | character | Rank by minutes among the rows of this table (1 = most). |
| FGM_RANK | character | Rank by field goals made among the rows of this table (1 = most). |
| FGA_RANK | character | Rank by field goal attempts among the rows of this table (1 = most). |
| FG_PCT_RANK | character | Rank by field goal percentage among the rows of this table (1 = highest). |
| FG3M_RANK | character | Rank by three-point field goals made among the rows of this table (1 = most). |
| FG3A_RANK | character | Rank by three-point field goal attempts among the rows of this table (1 = most). |
| FG3_PCT_RANK | character | Rank by three-point percentage among the rows of this table (1 = highest). |
| FTM_RANK | character | Rank by free throws made among the rows of this table (1 = most). |
| FTA_RANK | character | Rank by free throw attempts among the rows of this table (1 = most). |
| FT_PCT_RANK | character | Rank by free throw percentage among the rows of this table (1 = highest). |
| OREB_RANK | character | Rank by offensive rebounds among the rows of this table (1 = most). |
| DREB_RANK | character | Rank by defensive rebounds among the rows of this table (1 = most). |
| REB_RANK | character | Rank by total rebounds among the rows of this table (1 = most). |
| AST_RANK | character | Rank by assists among the rows of this table (1 = most). |
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = most). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = most). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = most). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |
| NBA_FANTASY_PTS_RANK | character | Rank by NBA fantasy points among the rows of this table (1 = most). |
| DD2_RANK | character | Rank by double-doubles among the rows of this table (1 = most). |
| TD3_RANK | character | Rank by triple-doubles among the rows of this table (1 = most). |
| WNBA_FANTASY_PTS_RANK | character | Rank by WNBA fantasy points among the rows of this table (1 = most). |
| VIDEO_AVAILABLE_FLAG | character | Video available flag. |

A named list of tibbles: `PlayerGameStreakFinderResults`.

**PlayerGameStreakFinderResults**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_NAME_LAST_FIRST | character | Player name, last name first, such as "James, LeBron". |
| PLAYER_ID | character | Unique player identifier. |
| GAMESTREAK | character | Length of the streak, in games. |
| STARTDATE | character | Date the streak began. |
| ENDDATE | character | Date of the last game in the streak. |
| ACTIVESTREAK | character | 1 when the streak is still active, otherwise 0. |
| NUMSEASONS | character | Number of seasons the streak spans. |
| LASTSEASON | character | Season of the last game in the streak. |
| FIRSTSEASON | character | Season the streak began. |

A named list of tibbles: `NextNGames`.

**NextNGames**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| GAME_DATE | character | Game date (YYYY-MM-DD). |
| HOME_TEAM_ID | character | Unique identifier for the home team. |
| VISITOR_TEAM_ID | character | Id of the visiting team. |
| HOME_TEAM_NAME | character | Home team name. |
| VISITOR_TEAM_NAME | character | City or region of the visiting team. |
| HOME_TEAM_ABBREVIATION | character | Abbreviation of the home team. |
| VISITOR_TEAM_ABBREVIATION | character | Abbreviation of the visiting team. |
| HOME_TEAM_NICKNAME | character | Nickname of the home team. |
| VISITOR_TEAM_NICKNAME | character | Nickname of the visiting team. |
| GAME_TIME | character | Game start time. |
| HOME_WL | character | Home team's win-loss record, such as "14-5". |
| VISITOR_WL | character | Visiting team's win-loss record, such as "14-5". |

A named list of tibbles: `SeasonTotalsRegularSeason`,
`CareerTotalsRegularSeason`, `SeasonTotalsPostSeason`,
`CareerTotalsPostSeason`, `SeasonTotalsAllStarSeason`,
`CareerTotalsAllStarSeason`, `SeasonTotalsPreseason`,
`CareerTotalsPreseason`, `SeasonRankingsRegularSeason`,
`SeasonRankingsPostSeason`, `SeasonHighs`, `CareerHighs`, `NextGame`.

**SeasonTotalsRegularSeason**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| SEASON_ID | character | Unique season identifier. |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| PLAYER_AGE | character | Player's age in the season. |
| GP | character | Games played. |
| GS | character | Games started. |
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
| TOV | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |

**CareerTotalsRegularSeason**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| GP | character | Games played. |
| GS | character | Games started. |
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
| TOV | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |

**SeasonTotalsPostSeason**

Same columns as the **SeasonTotalsRegularSeason** table above.

**CareerTotalsPostSeason**

Same columns as the **CareerTotalsRegularSeason** table above.

**SeasonTotalsAllStarSeason**

Same columns as the **SeasonTotalsRegularSeason** table above.

**CareerTotalsAllStarSeason**

Same columns as the **CareerTotalsRegularSeason** table above.

**SeasonTotalsPreseason**

Same columns as the **SeasonTotalsRegularSeason** table above.

**CareerTotalsPreseason**

Same columns as the **CareerTotalsRegularSeason** table above.

**SeasonRankingsRegularSeason**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| SEASON_ID | character | Unique season identifier. |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| PLAYER_AGE | character | Player's age in the season. |
| GP | character | Games played. |
| GS | character | Games started. |
| RANK_MIN | character | Player's league rank that season by minutes (1 = most). |
| RANK_FGM | character | Player's league rank that season by field goals made (1 = most). |
| RANK_FGA | character | Player's league rank that season by field goal attempts (1 = most). |
| RANK_FG_PCT | character | Player's league rank that season by field goal percentage (1 = highest). |
| RANK_FG3M | character | Player's league rank that season by three-point field goals made (1 = most). |
| RANK_FG3A | character | Player's league rank that season by three-point field goal attempts (1 = most). |
| RANK_FG3_PCT | character | Player's league rank that season by three-point percentage (1 = highest). |
| RANK_FTM | character | Player's league rank that season by free throws made (1 = most). |
| RANK_FTA | character | Player's league rank that season by free throw attempts (1 = most). |
| RANK_FT_PCT | character | Player's league rank that season by free throw percentage (1 = highest). |
| RANK_OREB | character | Player's league rank that season by offensive rebounds (1 = most). |
| RANK_DREB | character | Player's league rank that season by defensive rebounds (1 = most). |
| RANK_REB | character | Player's league rank that season by total rebounds (1 = most). |
| RANK_AST | character | Player's league rank that season by assists (1 = most). |
| RANK_STL | character | Player's league rank that season by steals (1 = most). |
| RANK_BLK | character | Player's league rank that season by blocks (1 = most). |
| RANK_TOV | character | Player's league rank that season by turnovers. |
| RANK_PTS | character | Player's league rank that season by points (1 = most). |
| RANK_EFF | character | Player's league rank that season by efficiency (1 = highest). |

**SeasonRankingsPostSeason**

Same columns as the **SeasonRankingsRegularSeason** table above.

**SeasonHighs**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| GAME_ID | character | Unique game identifier. |
| GAME_DATE | character | Game date (YYYY-MM-DD). |
| VS_TEAM_ID | character | Id of the opponent in the game the high was set. |
| VS_TEAM_CITY | character | City or region of the opponent in that game. |
| VS_TEAM_NAME | character | Nickname of the opponent in that game. |
| VS_TEAM_ABBREVIATION | character | Abbreviation of the opponent in that game. |
| STAT | character | Stat. |
| STAT_VALUE | character | Value of the statistic named in the STAT column. |
| STAT_ORDER | character | Position of the stat in the API's display order (1 = PTS). |
| DATE_EST | character | Date of the game the high was set (Eastern time). |

**CareerHighs**

Same columns as the **SeasonHighs** table above.

**NextGame**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| GAME_DATE | character | Game date (YYYY-MM-DD). |
| GAME_TIME | character | Game start time. |
| LOCATION | character | Location. |
| PLAYER_TEAM_ID | character | Id of the player's team. |
| PLAYER_TEAM_CITY | character | City or region of the player's team. |
| PLAYER_TEAM_NICKNAME | character | Nickname of the player's team. |
| PLAYER_TEAM_ABBREVIATION | character | Abbreviation of the player's team. |
| VS_TEAM_ID | character | Id of the opponent in the next game. |
| VS_TEAM_CITY | character | City or region of the opponent in the next game. |
| VS_TEAM_NICKNAME | character | Nickname of the opponent in the next game. |
| VS_TEAM_ABBREVIATION | character | Abbreviation of the opponent in the next game. |

A named list of tibbles: `Overall`, `OnOffCourt`, `ShotDistanceOverall`,
`ShotDistanceOnCourt`, `ShotDistanceOffCourt`, `ShotAreaOverall`,
`ShotAreaOnCourt`, `ShotAreaOffCourt`, `PlayerInfo`, `VsPlayerInfo`.

**Overall**

|                 |           |                                                 |
|-----------------|-----------|-------------------------------------------------|
| col_name        | types     | description                                     |
| GROUP_SET       | character | Name of the split, "Overall".                   |
| GROUP_VALUE     | character | Name of the player the row covers.              |
| PLAYER_ID       | character | Unique player identifier.                       |
| PLAYER_NAME     | character | Player name.                                    |
| GP              | character | Games played.                                   |
| W               | character | Wins.                                           |
| L               | character | Losses.                                         |
| W_PCT           | character | Winning percentage (0-1).                       |
| MIN             | character | Minutes played.                                 |
| FGM             | character | Field goals made.                               |
| FGA             | character | Field goal attempts.                            |
| FG_PCT          | character | Field goal percentage (0-1).                    |
| FG3M            | character | Three-point field goals made.                   |
| FG3A            | character | Three-point field goal attempts.                |
| FG3_PCT         | character | Three-point field goal percentage (0-1).        |
| FTM             | character | Free throws made.                               |
| FTA             | character | Free throw attempts.                            |
| FT_PCT          | character | Free throw percentage (0-1).                    |
| OREB            | character | Offensive rebounds.                             |
| DREB            | character | Defensive rebounds.                             |
| REB             | character | Total rebounds.                                 |
| AST             | character | Assists.                                        |
| TOV             | character | Turnovers.                                      |
| STL             | character | Steals.                                         |
| BLK             | character | Blocks.                                         |
| BLKA            | character | Shots by the player that opponents blocked.     |
| PF              | character | Personal fouls.                                 |
| PFD             | character | Personal fouls drawn.                           |
| PTS             | character | Points scored.                                  |
| PLUS_MINUS      | character | Plus/minus point differential while on court.   |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

**OnOffCourt**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Vs. Player". |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| VS_PLAYER_ID | character | Id of the opposing player the split is measured against. |
| VS_PLAYER_NAME | character | Name of the opposing player, last name first. |
| COURT_STATUS | character | Whether the opposing player was on or off the court, "On" or "Off". |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Winning percentage (0-1). |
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
| TOV | character | Turnovers. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |

**ShotDistanceOverall**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Shot Distance (5ft)". |
| GROUP_VALUE | character | Shot distance range, such as "Less Than 5 ft." or "5-9 ft.". |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotDistanceOnCourt**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Vs. Player". |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| VS_PLAYER_ID | character | Id of the opposing player the split is measured against. |
| VS_PLAYER_NAME | character | Name of the opposing player, last name first. |
| COURT_STATUS | character | Whether the opposing player was on or off the court, "On" or "Off". |
| GROUP_VALUE | character | Shot distance range, such as "Less Than 5 ft." or "5-9 ft.". |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotDistanceOffCourt**

Same columns as the **ShotDistanceOnCourt** table above.

**ShotAreaOverall**

|             |           |                                                      |
|-------------|-----------|------------------------------------------------------|
| col_name    | types     | description                                          |
| GROUP_SET   | character | Name of the split, "Shot Area".                      |
| GROUP_VALUE | character | Shot area, such as "Restricted Area" or "Mid-Range". |
| PLAYER_ID   | character | Unique player identifier.                            |
| PLAYER_NAME | character | Player name.                                         |
| FGM         | character | Field goals made.                                    |
| FGA         | character | Field goal attempts.                                 |
| FG_PCT      | character | Field goal percentage (0-1).                         |

**ShotAreaOnCourt**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Vs. Player". |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| VS_PLAYER_ID | character | Id of the opposing player the split is measured against. |
| VS_PLAYER_NAME | character | Name of the opposing player, last name first. |
| COURT_STATUS | character | Whether the opposing player was on or off the court, "On" or "Off". |
| GROUP_VALUE | character | Shot area, such as "Restricted Area" or "Mid-Range". |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotAreaOffCourt**

Same columns as the **ShotAreaOnCourt** table above.

**PlayerInfo**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| DISPLAY_FIRST_LAST | character | Player name, such as "LeBron James". |
| DISPLAY_LAST_COMMA_FIRST | character | Player name, last name first, such as "James, LeBron". |
| DISPLAY_FI_LAST | character | First initial and last name, such as "L. James". |
| BIRTHDATE | character | Player's date of birth. |
| SCHOOL | character | Player's school / college (when distinct from 'college'). |
| COUNTRY | character | Country (full name or code). |
| LAST_AFFILIATION | character | Last affiliation and country, such as "Maryland/USA". |

**VsPlayerInfo**

Same columns as the **PlayerInfo** table above.

A named list of tibbles: `OverallCompare`, `Individual`.

**OverallCompare**

|             |           |                                               |
|-------------|-----------|-----------------------------------------------|
| col_name    | types     | description                                   |
| GROUP_SET   | character | Name of the split, "OVERALL".                 |
| DESCRIPTION | character | Long-form description text.                   |
| MIN         | character | Minutes played.                               |
| FGM         | character | Field goals made.                             |
| FGA         | character | Field goal attempts.                          |
| FG_PCT      | character | Field goal percentage (0-1).                  |
| FG3M        | character | Three-point field goals made.                 |
| FG3A        | character | Three-point field goal attempts.              |
| FG3_PCT     | character | Three-point field goal percentage (0-1).      |
| FTM         | character | Free throws made.                             |
| FTA         | character | Free throw attempts.                          |
| FT_PCT      | character | Free throw percentage (0-1).                  |
| OREB        | character | Offensive rebounds.                           |
| DREB        | character | Defensive rebounds.                           |
| REB         | character | Total rebounds.                               |
| AST         | character | Assists.                                      |
| TOV         | character | Turnovers.                                    |
| STL         | character | Steals.                                       |
| BLK         | character | Blocks.                                       |
| BLKA        | character | Shots by the player that opponents blocked.   |
| PF          | character | Personal fouls.                               |
| PFD         | character | Personal fouls drawn.                         |
| PTS         | character | Points scored.                                |
| PLUS_MINUS  | character | Plus/minus point differential while on court. |

**Individual**

|             |           |                                                     |
|-------------|-----------|-----------------------------------------------------|
| col_name    | types     | description                                         |
| GROUP_SET   | character | Name of the split, "INDIVIDUAL" or "VS INDIVIDUAL". |
| DESCRIPTION | character | Long-form description text.                         |
| MIN         | character | Minutes played.                                     |
| FGM         | character | Field goals made.                                   |
| FGA         | character | Field goal attempts.                                |
| FG_PCT      | character | Field goal percentage (0-1).                        |
| FG3M        | character | Three-point field goals made.                       |
| FG3A        | character | Three-point field goal attempts.                    |
| FG3_PCT     | character | Three-point field goal percentage (0-1).            |
| FTM         | character | Free throws made.                                   |
| FTA         | character | Free throw attempts.                                |
| FT_PCT      | character | Free throw percentage (0-1).                        |
| OREB        | character | Offensive rebounds.                                 |
| DREB        | character | Defensive rebounds.                                 |
| REB         | character | Total rebounds.                                     |
| AST         | character | Assists.                                            |
| TOV         | character | Turnovers.                                          |
| STL         | character | Steals.                                             |
| BLK         | character | Blocks.                                             |
| BLKA        | character | Shots by the player that opponents blocked.         |
| PF          | character | Personal fouls.                                     |
| PFD         | character | Personal fouls drawn.                               |
| PTS         | character | Points scored.                                      |
| PLUS_MINUS  | character | Plus/minus point differential while on court.       |

## Details

[Player Index](https://www.nba.com/stats/players)

     nba_playerindex()

[Player
Headshot](https://cdn.nba.com/headshots/nba/latest/260x190/2544.png)

     nba_playerheadshot(player_id = '2544')

[Player Awards](https://www.nba.com/stats/player/2544/career)

     nba_playerawards(player_id = '2544')

     nba_playercareerbycollege(college = 'Florida State', per_mode = 'PerGame')

     nba_playercareerbycollegerollup(per_mode = 'Totals')

[Player Career Stats](https://www.nba.com/stats/player/2544/career)

     nba_playercareerstats(player_id = '2544')

     nba_infographicfanduelplayer(game_id = "0022201086")

     nba_playerfantasyprofile(player_id = '2544')

     nba_playerfantasyprofilebargraph(player_id = '2544')

[Player Estimated
Metrics](https://www.nba.com/stats/players/estimated-advanced)

     nba_playerestimatedmetrics()

[Player Game
Log](https://www.nba.com/stats/player/2544/boxscores-traditional)

     nba_playergamelog(player_id = '2544')

[Player Game
Logs](https://www.nba.com/stats/player/2544/boxscores-traditional)

     nba_playergamelogs(player_id = '2544')

     nba_playergamestreakfinder()

     nba_playernextngames(player_id = '2544')

[Player Profile](https://www.nba.com/stats/player/2544/career)

     nba_playerprofilev2(player_id = '2544')

     nba_playervsplayer(player_id = '2544', vs_player_id = '203076')

     nba_playercompare(player_id_list = '202681,203078,2544,201567,203954', vs_player_id_list = '201566,201939,201935,201142,203076')

## See also

Other NBA Player Functions:
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md),
[`nba_leaguedashoppptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md)

Other NBA Fantasy Functions:
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md)

Other NBA Game Finder Functions:
[`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md),
[`nba_teams()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)

## Author

Saiem Gilani
