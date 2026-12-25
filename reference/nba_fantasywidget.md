# **Get NBA Stats API Fantasy Widget**

**Get NBA Stats API Fantasy Widget**

**Get NBA Stats API Fantasy Widget**

**Get NBA Stats API League Dashboard Lineups**

**Get NBA Stats API League Dashboard Lineups**

**Get NBA Stats API League Lineup Visual Data**

**Get NBA Stats API League Lineup Visual Data**

**Get NBA Stats API League Player On/Off Details**

**Get NBA Stats API League Player On/Off Details**

**Get NBA Stats API League Season Matchups**

**Get NBA Stats API League Season Matchups**

**Get NBA Stats API Matchups Rollup**

**Get NBA Stats API Matchups Rollup**

## Usage

``` r
nba_fantasywidget(
  active_players = "N",
  date_from = "",
  date_to = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  month = "",
  opponent_team_id = "",
  po_round = "",
  player_id = "",
  position = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  todays_opponent = 0,
  todays_players = "N",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguedashlineups(
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  game_segment = "",
  group_quantity = 5,
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguelineupviz(
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  game_segment = "",
  group_quantity = 5,
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  minutes_min = 10,
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leagueplayerondetails(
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
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  team_id = "1610612749",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leagueseasonmatchups(
  def_player_id = "",
  def_team_id = "",
  league_id = "00",
  off_player_id = "",
  off_team_id = "",
  per_mode = "Totals",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_matchupsrollup(
  def_player_id = "",
  def_team_id = "",
  league_id = "00",
  off_player_id = "",
  off_team_id = "",
  per_mode = "Totals",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)
```

## Arguments

- active_players:

  active_players

- date_from:

  date_from date_from

- date_to:

  date_to date_to

- last_n_games:

  last_n_games

- league_id:

  league_id

- location:

  location

- month:

  month

- opponent_team_id:

  opponent_team_id

- po_round:

  po_round

- player_id:

  player_id

- position:

  position

- season:

  season

- season_segment:

  season_segment

- season_type:

  season_type

- team_id:

  team_id

- todays_opponent:

  todays_opponent

- todays_players:

  todays_players

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- ...:

  Additional arguments passed to an underlying function like httr.

- conference:

  conference

- division:

  division

- game_segment:

  game_segment

- group_quantity:

  group_quantity

- measure_type:

  measure_type

- outcome:

  outcome

- pace_adjust:

  pace_adjust

- per_mode:

  per_mode

- period:

  period

- plus_minus:

  plus_minus

- rank:

  rank

- shot_clock_range:

  shot_clock_range

- minutes_min:

  minutes_min

- def_player_id:

  def_player_id

- def_team_id:

  def_team_id

- off_player_id:

  off_player_id

- off_team_id:

  off_team_id

## Value

A named list of tibbles: `FantasyWidgetResult`.

**FantasyWidgetResult**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| PLAYER_POSITION | character | Player position, such as "G", "F" or "F-G". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| GP | character | Games played. |
| MIN | character | Minutes played. |
| FAN_DUEL_PTS | character | FanDuel fantasy points. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |
| PTS | character | Points scored. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| BLK | character | Blocks. |
| STL | character | Steals. |
| TOV | character | Turnovers. |
| FG3M | character | Three-point field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |

A named list of tibbles: `Lineups`.

**Lineups**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Lineups". |
| GROUP_ID | character | Group identifier (e.g. conference group_id). |
| GROUP_NAME | character | Group name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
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
| BLKA | character | Shots by the lineup that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

A named list of tibbles: `LeagueLineupViz`.

**LeagueLineupViz**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_ID | character | Group identifier (e.g. conference group_id). |
| GROUP_NAME | character | Group name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| MIN | character | Minutes played. |
| OFF_RATING | character | Offensive rating (points produced per 100 possessions). |
| DEF_RATING | character | Defensive rating (points allowed per 100 possessions). |
| NET_RATING | character | Net rating (off rating - def rating). |
| PACE | character | Possessions per 48 minutes. |
| TS_PCT | character | True shooting percentage (0-1). |
| FTA_RATE | character | Free throw attempt rate (FTA / FGA). |
| TM_AST_PCT | character | Share of the lineup's made field goals that were assisted (0-1). |
| PCT_FGA_2PT | character | Share of field goal attempts that were two-pointers (0-1). |
| PCT_FGA_3PT | character | Share of field goal attempts that were three-pointers (0-1). |
| PCT_PTS_2PT_MR | character | Share of points scored on mid-range two-pointers (0-1). |
| PCT_PTS_FB | character | Share of points scored on fast breaks (0-1). |
| PCT_PTS_FT | character | Share of points scored on free throws (0-1). |
| PCT_PTS_PAINT | character | Share of points scored in the paint (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |
| OPP_FG3_PCT | character | Opponents' three-point percentage (0-1). |
| OPP_EFG_PCT | character | Opponents' effective field goal percentage (0-1). |
| OPP_FTA_RATE | character | Opponents' free throw attempts per field goal attempt. |
| OPP_TOV_PCT | character | Opponents' turnovers as a share of their possessions (0-1). |

A named list of tibbles: `PlayersOnCourtLeaguePlayerDetails`.

**PlayersOnCourtLeaguePlayerDetails**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "On/Off Court". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| VS_PLAYER_ID | character | Id of the player whose time on or off the court the row covers. |
| VS_PLAYER_NAME | character | Name of that player, last name first. |
| COURT_STATUS | character | Whether that player was on or off the court, "On" or "Off". |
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
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

A named list of tibbles: `SeasonMatchups`.

**SeasonMatchups**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_ID | character | Unique season identifier. |
| OFF_PLAYER_ID | character | Id of the offensive player. |
| OFF_PLAYER_NAME | character | Name of the offensive player. |
| DEF_PLAYER_ID | character | Id of the defender. |
| DEF_PLAYER_NAME | character | Name of the defender. |
| GP | character | Games played. |
| MATCHUP_MIN | character | Time the two players were matched up. |
| PARTIAL_POSS | character | Possessions matched up, counting the matched-up share of each possession. |
| PLAYER_PTS | character | Points the offensive player scored while matched up. |
| TEAM_PTS | character | Points the offensive player's team scored while the two were matched up. |
| MATCHUP_AST | character | Assists by the offensive player while matched up. |
| MATCHUP_TOV | character | Turnovers by the offensive player while matched up. |
| MATCHUP_BLK | character | Shots by the offensive player that were blocked while matched up. |
| MATCHUP_FGM | character | Field goals the offensive player made while matched up. |
| MATCHUP_FGA | character | Field goals the offensive player attempted while matched up. |
| MATCHUP_FG_PCT | character | Offensive player's field goal percentage while matched up (0-1). |
| MATCHUP_FG3M | character | Three-pointers the offensive player made while matched up. |
| MATCHUP_FG3A | character | Three-pointers the offensive player attempted while matched up. |
| MATCHUP_FG3_PCT | character | Offensive player's three-point percentage while matched up (0-1). |
| HELP_BLK | character | Blocks by help defenders. |
| HELP_FGM | character | Field goals the offensive player made against help defense. |
| HELP_FGA | character | Field goals the offensive player attempted against help defense. |
| HELP_FG_PERC | character | Offensive player's field goal percentage against help defense (0-1). |
| MATCHUP_FTM | character | Free throws the offensive player made while matched up. |
| MATCHUP_FTA | character | Free throws the offensive player attempted while matched up. |
| SFL | character | Shooting fouls the defender committed on the offensive player. |
| MATCHUP_TIME_SEC | character | Time matched up, in seconds; returned for totals only. |

A named list of tibbles: `MatchupsRollup`.

**MatchupsRollup**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_ID | character | Unique season identifier. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| PERCENT_OF_TIME | character | Share of the defender's matchup time spent on the row's position (0-1). |
| DEF_PLAYER_ID | character | Id of the defender. |
| DEF_PLAYER_NAME | character | Name of the defender. |
| GP | character | Games played. |
| MATCHUP_MIN | character | Minutes the defender guarded the row's position. |
| PARTIAL_POSS | character | Possessions matched up, counting the matched-up share of each possession. |
| PLAYER_PTS | character | Points the players guarded scored while matched up. |
| TEAM_PTS | character | Points the offense scored during the matchups. |
| MATCHUP_AST | character | Assists by the players guarded while matched up. |
| MATCHUP_TOV | character | Turnovers by the players guarded while matched up. |
| MATCHUP_BLK | character | Shots by the players guarded that were blocked while matched up. |
| MATCHUP_FGM | character | Field goals the players guarded made while matched up. |
| MATCHUP_FGA | character | Field goals the players guarded attempted while matched up. |
| MATCHUP_FG_PCT | character | Field goal percentage of the players guarded while matched up (0-1). |
| MATCHUP_FG3M | character | Three-pointers the players guarded made while matched up. |
| MATCHUP_FG3A | character | Three-pointers the players guarded attempted while matched up. |
| MATCHUP_FG3_PCT | character | Three-point percentage of the players guarded while matched up (0-1). |
| MATCHUP_FTM | character | Free throws the players guarded made while matched up. |
| MATCHUP_FTA | character | Free throws the players guarded attempted while matched up. |
| SFL | character | Shooting fouls the defender committed while matched up. |

## Details

     nba_fantasywidget(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Lineups Dashboard](https://www.nba.com/stats/lineups/traditional)

     nba_leaguedashlineups(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Lineups Dashboard](https://www.nba.com/stats/lineups/traditional)

     nba_leaguelineupviz(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

     nba_leagueplayerondetails(team_id = '1610612749', season = year_to_season(most_recent_nba_season() - 2))

[Player Season
Matchups](https://www.nba.com/stats/player/2544/head-to-head)

     nba_leagueseasonmatchups(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Player Matchups
Rollup](https://www.nba.com/stats/player/2544/by-position)

     nba_matchupsrollup(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

## See also

Other NBA Fantasy Functions:
[`nba_playerindex()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)

Other NBA League Functions:
[`nba_leaguedashoppptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
[`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md)

Other NBA Lineup Functions:
[`nba_boxscoretraditionalv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md),
[`nba_possession_lineups()`](https://hoopR.sportsdataverse.org/reference/nba_possession_lineups.md),
[`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md),
[`nba_shot_zones()`](https://hoopR.sportsdataverse.org/reference/nba_shot_zones.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md)

Other NBA Player Functions:
[`nba_leaguedashoppptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
[`nba_playerindex()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)

## Author

Saiem Gilani
