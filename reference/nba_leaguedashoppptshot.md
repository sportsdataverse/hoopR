# **Get NBA Stats API League Dashboard Player Tracking - Opponent Shots**

**Get NBA Stats API League Dashboard Player Tracking - Opponent Shots**

**Get NBA Stats API League Dashboard Player Tracking - Opponent Shots**

**Get NBA Stats API League Dashboard Player Biographical Stats**

**Get NBA Stats API League Dashboard Player Biographical Stats**

**Get NBA Stats API League Dashboard by Player Clutch Splits**

**Get NBA Stats API League Dashboard by Player Clutch Splits**

**Get NBA Stats API League Dashboard Player Tracking - Player Shots**

**Get NBA Stats API League Dashboard Player Tracking - Player Shots**

**Get NBA Stats API League Dashboard Player Stats**

**Get NBA Stats API League Dashboard Player Stats**

**Get NBA Stats API League Dashboard Player Shot Locations**

**Get NBA Stats API League Dashboard Player Shot Locations**

**Get NBA Stats API League Dashboard Player Tracking - Defense**

**Get NBA Stats API League Dashboard Player Tracking - Defense**

**Get NBA Stats API League Dashboard Player Tracking - Stats**

**Get NBA Stats API League Dashboard Player Tracking - Stats**

**Get NBA Stats API League Dashboard Player Tracking - Team Defense**

**Get NBA Stats API League Dashboard Player Tracking - Team Defense**

**Get NBA Stats API League Dashboard by Team Clutch Splits**

**Get NBA Stats API League Dashboard by Team Clutch Splits**

**Get NBA Stats API League Dashboard Player Tracking - Team Shots**

**Get NBA Stats API League Dashboard Player Tracking - Team Shots**

**Get NBA Stats API League Dashboard Team Stats**

**Get NBA Stats API League Dashboard Team Stats**

**Get NBA Stats API League Dashboard Team Shot Locations**

**Get NBA Stats API League Dashboard Team Shot Locations**

## Usage

``` r
nba_leaguedashoppptshot(
  close_def_dist_range = "",
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  dribble_range = "",
  game_segment = "",
  general_range = "",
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
  rank = "Y",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  shot_dist_range = "",
  team_id = "",
  touch_time_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguedashplayerbiostats(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  game_segment = "",
  game_scope = "",
  height = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  period = "",
  player_experience = "",
  player_position = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  touch_time_range = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashplayerclutch(
  ahead_behind = "Ahead or Behind",
  clutch_time = "Last 5 Minutes",
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  game_scope = "",
  game_segment = "",
  height = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  pace_adjust = "N",
  plus_minus = "N",
  point_diff = 5,
  po_round = "",
  per_mode = "Totals",
  period = 0,
  player_experience = "",
  player_position = "",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  touch_time_range = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashplayerptshot(
  close_def_dist_range = "",
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  distance_range = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  dribble_range = "",
  game_scope = "",
  game_segment = "",
  general_range = "",
  height = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  pace_adjust = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  player_experience = "",
  player_position = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  shot_dist_range = "",
  starter_bench = "",
  team_id = "",
  touch_time_range = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashplayerstats(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  game_scope = "",
  game_segment = "",
  height = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  pace_adjust = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  player_experience = "",
  player_position = "",
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  two_way = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashplayershotlocations(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  distance_range = "By Zone",
  division = "",
  draft_pick = "",
  draft_year = "",
  dribble_range = "",
  game_scope = "",
  game_segment = "",
  height = "",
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
  player_experience = "",
  player_position = "",
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashptdefend(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  defense_category = "Overall",
  division = "",
  draft_pick = "",
  draft_year = "",
  game_segment = "",
  height = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  period = "",
  player_experience = "",
  player_id = "",
  player_position = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashptstats(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  game_scope = "",
  height = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "PerGame",
  period = "",
  player_experience = "",
  player_or_team = "Player",
  player_position = "",
  pt_measure_type = "Drives",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

nba_leaguedashptteamdefend(
  conference = "",
  date_from = "",
  date_to = "",
  defense_category = "Overall",
  division = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "PerGame",
  period = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguedashteamclutch(
  ahead_behind = "Ahead or Behind",
  clutch_time = "Last 5 Minutes",
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  game_scope = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  pace_adjust = "N",
  plus_minus = "N",
  point_diff = 5,
  po_round = "",
  per_mode = "Totals",
  period = 0,
  player_experience = "",
  player_position = "",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguedashteamptshot(
  close_def_dist_range = "",
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  dribble_range = "",
  game_segment = "",
  general_range = "",
  last_n_games = 0,
  league_id = "00",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  shot_dist_range = "",
  team_id = "",
  touch_time_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguedashteamstats(
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  game_scope = "",
  game_segment = "",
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
  starter_bench = "",
  team_id = "",
  two_way = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_leaguedashteamshotlocations(
  conference = "",
  date_from = "",
  date_to = "",
  distance_range = "By Zone",
  division = "",
  game_scope = "",
  game_segment = "",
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
  player_experience = "",
  player_position = "",
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)
```

## Arguments

- close_def_dist_range:

  close_def_dist_range

- conference:

  conference

- date_from:

  date_from

- date_to:

  date_to

- division:

  division

- dribble_range:

  dribble_range

- game_segment:

  game_segment

- general_range:

  general_range

- last_n_games:

  last_n_games

- league_id:

  league_id

- location:

  location

- measure_type:

  measure_type

- month:

  month

- opponent_team_id:

  opponent_team_id

- outcome:

  outcome

- po_round:

  po_round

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

- season:

  season

- season_segment:

  season_segment

- season_type:

  season_type

- shot_clock_range:

  shot_clock_range

- shot_dist_range:

  shot_dist_range

- team_id:

  team_id

- touch_time_range:

  touch_time_range

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- ...:

  Additional arguments passed to an underlying function like httr.

- college:

  college

- country:

  country

- draft_pick:

  draft_pick

- draft_year:

  draft_year

- game_scope:

  game_scope

- height:

  height

- player_experience:

  player_experience

- player_position:

  player_position

- starter_bench:

  starter_bench

- weight:

  weight

- ahead_behind:

  ahead_behind

- clutch_time:

  clutch_time

- point_diff:

  point_diff

- distance_range:

  distance_range

- two_way:

  two_way

- defense_category:

  defense_category

- player_id:

  player_id

- player_or_team:

  player_or_team

- pt_measure_type:

  pt_measure_type

## Value

A named list of tibbles: `LeagueDashPTShots`.

**LeagueDashPTShots**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| GP | character | Games played. |
| G | character | Games played. |
| FGA_FREQUENCY | character | Share of all field goal attempts that the row's shots make up (0-1). |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FG2A_FREQUENCY | character | Share of all field goal attempts that the row's two-point attempts make up (0-1). |
| FG2M | character | Two-point field goals made. |
| FG2A | character | Two-point field goal attempts. |
| FG2_PCT | character | Two-point field goal percentage (0-1). |
| FG3A_FREQUENCY | character | Share of all field goal attempts that the row's three-point attempts make up (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |

A named list of tibbles: `LeagueDashPlayerBioStats`.

**LeagueDashPlayerBioStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| AGE | character | Player age (in years). |
| PLAYER_HEIGHT | character | Height in feet and inches, such as "6-4". |
| PLAYER_HEIGHT_INCHES | character | Height, in inches. |
| PLAYER_WEIGHT | character | Weight, in pounds. |
| COLLEGE | character | College or school attended. |
| COUNTRY | character | Country (full name or code). |
| DRAFT_YEAR | character | Draft year (4-digit). |
| DRAFT_ROUND | character | Round of the draft selection. |
| DRAFT_NUMBER | character | Overall pick at which the player was drafted. |
| GP | character | Games played. |
| PTS | character | Points scored. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| NET_RATING | character | Net rating (off rating - def rating). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| DREB_PCT | character | Defensive rebound percentage (0-1). |
| USG_PCT | character | Usage percentage (0-1). |
| TS_PCT | character | True shooting percentage (0-1). |
| AST_PCT | character | Assist percentage (0-1). |

A named list of tibbles: `LeagueDashPlayerClutch`.

**LeagueDashPlayerClutch**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Players". |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| AGE | character | Player age (in years). |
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

A named list of tibbles: `LeagueDashPTShots`.

**LeagueDashPTShots**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| PLAYER_LAST_TEAM_ID | character | Id of the latest team the player played for in the span. |
| PLAYER_LAST_TEAM_ABBREVIATION | character | Abbreviation of the latest team the player played for in the span. |
| AGE | character | Player age (in years). |
| GP | character | Games played. |
| G | character | Games played. |
| FGA_FREQUENCY | character | Share of all field goal attempts that the row's shots make up (0-1). |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FG2A_FREQUENCY | character | Share of all field goal attempts that the row's two-point attempts make up (0-1). |
| FG2M | character | Two-point field goals made. |
| FG2A | character | Two-point field goal attempts. |
| FG2_PCT | character | Two-point field goal percentage (0-1). |
| FG3A_FREQUENCY | character | Share of all field goal attempts that the row's three-point attempts make up (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |

A named list of tibbles: `LeagueDashPlayerStats`.

**LeagueDashPlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| AGE | character | Player age (in years). |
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

A named list of tibbles: `ShotLocations`.

**ShotLocations**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| AGE | character | Player age (in years). |
| NICKNAME | character | Team or athlete nickname. |
| Restricted_Area_FGM | character | Field goals made in the restricted area. |
| Restricted_Area_FGA | character | Field goal attempts in the restricted area. |
| Restricted_Area_FG_PCT | character | Field goal percentage in the restricted area (0-1). |
| In_The_Paint_Non_RA_FGM | character | Field goals made in the paint outside the restricted area. |
| In_The_Paint_Non_RA_FGA | character | Field goal attempts in the paint outside the restricted area. |
| In_The_Paint_Non_RA_FG_PCT | character | Field goal percentage in the paint outside the restricted area (0-1). |
| Mid_Range_FGM | character | Field goals made from mid-range. |
| Mid_Range_FGA | character | Field goal attempts from mid-range. |
| Mid_Range_FG_PCT | character | Field goal percentage from mid-range (0-1). |
| Left_Corner_3_FGM | character | Field goals made from three in the left corner. |
| Left_Corner_3_FGA | character | Field goal attempts from three in the left corner. |
| Left_Corner_3_FG_PCT | character | Field goal percentage from three in the left corner (0-1). |
| Right_Corner_3_FGM | character | Field goals made from three in the right corner. |
| Right_Corner_3_FGA | character | Field goal attempts from three in the right corner. |
| Right_Corner_3_FG_PCT | character | Field goal percentage from three in the right corner (0-1). |
| Above_the_Break_3_FGM | character | Field goals made from three above the break. |
| Above_the_Break_3_FGA | character | Field goal attempts from three above the break. |
| Above_the_Break_3_FG_PCT | character | Field goal percentage from three above the break (0-1). |
| Backcourt_FGM | character | Field goals made from the backcourt. |
| Backcourt_FGA | character | Field goal attempts from the backcourt. |
| Backcourt_FG_PCT | character | Field goal percentage from the backcourt (0-1). |
| Corner_3_FGM | character | Field goals made from three in either corner. |
| Corner_3_FGA | character | Field goal attempts from three in either corner. |
| Corner_3_FG_PCT | character | Field goal percentage from three in either corner (0-1). |

A named list of tibbles: `LeagueDashPTDefend`.

**LeagueDashPTDefend**

|  |  |  |
|----|----|----|
| col_name | types | description |
| CLOSE_DEF_PERSON_ID | character | Id of the defender. |
| PLAYER_NAME | character | Player name. |
| PLAYER_LAST_TEAM_ID | character | Id of the latest team the player played for in the span. |
| PLAYER_LAST_TEAM_ABBREVIATION | character | Abbreviation of the latest team the player played for in the span. |
| PLAYER_POSITION | character | Player position, such as "G", "F" or "F-G". |
| AGE | character | Player age (in years). |
| GP | character | Games played. |
| G | character | Games played. |
| FREQ | character | Share of the shots defended that fall in the chosen defense category (0-1). |
| D_FGM | character | Field goals opponents made with this player as the closest defender. |
| D_FGA | character | Field goals opponents attempted with this player as the closest defender. |
| D_FG_PCT | character | Field goal percentage of opponents with this player as the closest defender (0-1). |
| NORMAL_FG_PCT | character | Field goal percentage the same shooters usually make (0-1). |
| PCT_PLUSMINUS | character | D_FG_PCT minus NORMAL_FG_PCT; negative when opponents shoot worse than usual. |

A named list of tibbles: `LeagueDashPtStats`.

**LeagueDashPtStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| MIN | character | Minutes played. |
| DRIVES | character | Drives to the basket. |
| DRIVE_FGM | character | Field goals made on drives. |
| DRIVE_FGA | character | Field goals attempted on drives. |
| DRIVE_FG_PCT | character | Field goal percentage on drives (0-1). |
| DRIVE_FTM | character | Free throws made on drives. |
| DRIVE_FTA | character | Free throws attempted on drives. |
| DRIVE_FT_PCT | character | Free throw percentage on drives (0-1). |
| DRIVE_PTS | character | Points scored on drives. |
| DRIVE_PTS_PCT | character | Points scored on drives divided by drives. |
| DRIVE_PASSES | character | Passes made on drives. |
| DRIVE_PASSES_PCT | character | Passes made on drives divided by drives (0-1). |
| DRIVE_AST | character | Assists on drives. |
| DRIVE_AST_PCT | character | Assists on drives divided by drives (0-1). |
| DRIVE_TOV | character | Turnovers on drives. |
| DRIVE_TOV_PCT | character | Turnovers on drives divided by drives (0-1). |
| DRIVE_PF | character | Personal fouls on drives. |
| DRIVE_PF_PCT | character | Personal fouls on drives divided by drives (0-1). |

A named list of tibbles: `LeagueDashPtTeamDefend`.

**LeagueDashPtTeamDefend**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| GP | character | Games played. |
| G | character | Games played. |
| FREQ | character | Share of the shots defended that fall in the chosen defense category (0-1). |
| D_FGM | character | Field goals opponents made with one of the team's players as the closest defender. |
| D_FGA | character | Field goals opponents attempted with one of the team's players as the closest defender. |
| D_FG_PCT | character | Field goal percentage of opponents with one of the team's players as the closest defender (0-1). |
| NORMAL_FG_PCT | character | Field goal percentage the same shooters usually make (0-1). |
| PCT_PLUSMINUS | character | D_FG_PCT minus NORMAL_FG_PCT; negative when opponents shoot worse than usual. |

A named list of tibbles: `LeagueDashTeamClutch`.

**LeagueDashTeamClutch**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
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
| BLKA | character | Shots by the team that opponents blocked. |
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

A named list of tibbles: `LeagueDashPTShots`.

**LeagueDashPTShots**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| GP | character | Games played. |
| G | character | Games played. |
| FGA_FREQUENCY | character | Share of all field goal attempts that the row's shots make up (0-1). |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FG2A_FREQUENCY | character | Share of all field goal attempts that the row's two-point attempts make up (0-1). |
| FG2M | character | Two-point field goals made. |
| FG2A | character | Two-point field goal attempts. |
| FG2_PCT | character | Two-point field goal percentage (0-1). |
| FG3A_FREQUENCY | character | Share of all field goal attempts that the row's three-point attempts make up (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |

A named list of tibbles: `LeagueDashTeamStats`.

**LeagueDashTeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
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
| BLKA | character | Shots by the team that opponents blocked. |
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

A named list of tibbles: `ShotLocations`.

**ShotLocations**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| Restricted_Area_FGM | character | Field goals made in the restricted area. |
| Restricted_Area_FGA | character | Field goal attempts in the restricted area. |
| Restricted_Area_FG_PCT | character | Field goal percentage in the restricted area (0-1). |
| In_The_Paint_Non_RA_FGM | character | Field goals made in the paint outside the restricted area. |
| In_The_Paint_Non_RA_FGA | character | Field goal attempts in the paint outside the restricted area. |
| In_The_Paint_Non_RA_FG_PCT | character | Field goal percentage in the paint outside the restricted area (0-1). |
| Mid_Range_FGM | character | Field goals made from mid-range. |
| Mid_Range_FGA | character | Field goal attempts from mid-range. |
| Mid_Range_FG_PCT | character | Field goal percentage from mid-range (0-1). |
| Left_Corner_3_FGM | character | Field goals made from three in the left corner. |
| Left_Corner_3_FGA | character | Field goal attempts from three in the left corner. |
| Left_Corner_3_FG_PCT | character | Field goal percentage from three in the left corner (0-1). |
| Right_Corner_3_FGM | character | Field goals made from three in the right corner. |
| Right_Corner_3_FGA | character | Field goal attempts from three in the right corner. |
| Right_Corner_3_FG_PCT | character | Field goal percentage from three in the right corner (0-1). |
| Above_the_Break_3_FGM | character | Field goals made from three above the break. |
| Above_the_Break_3_FGA | character | Field goal attempts from three above the break. |
| Above_the_Break_3_FG_PCT | character | Field goal percentage from three above the break (0-1). |
| Backcourt_FGM | character | Field goals made from the backcourt. |
| Backcourt_FGA | character | Field goal attempts from the backcourt. |
| Backcourt_FG_PCT | character | Field goal percentage from the backcourt (0-1). |
| Corner_3_FGM | character | Field goals made from three in either corner. |
| Corner_3_FGA | character | Field goal attempts from three in either corner. |
| Corner_3_FG_PCT | character | Field goal percentage from three in either corner (0-1). |

## Details

[Opponent Shots -
General](https://www.nba.com/stats/teams/opponent-shots-general)

     nba_leaguedashoppptshot(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Player Bio Stats](https://www.nba.com/stats/players/bio)

     nba_leaguedashplayerbiostats(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Players Clutch
Stats](https://www.nba.com/stats/players/clutch-traditional)

     nba_leaguedashplayerclutch(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Players Shot
Dashboard](https://www.nba.com/stats/players/shots-general)

     nba_leaguedashplayerptshot(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Players Stats](https://www.nba.com/stats/players/traditional)

     nba_leaguedashplayerstats(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Players Shooting by Shot
Location](https://www.nba.com/stats/players/shooting)

     nba_leaguedashplayershotlocations(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Defensive
Dashboard](https://www.nba.com/stats/players/defense-dash-overall)

     nba_leaguedashptdefend(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Players Tracking (Second Spectrum)
Stats](https://www.nba.com/stats/players/drives)

     nba_leaguedashptstats(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Team Defensive
Dashboard](https://www.nba.com/stats/teams/defense-dash-overall)

     nba_leaguedashptteamdefend(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Team Clutch Stats](https://www.nba.com/stats/teams/clutch-traditional)

     nba_leaguedashteamclutch(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Team Shot Dashboard](https://www.nba.com/stats/teams/shots-general)

     nba_leaguedashteamptshot(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Team Stats](https://www.nba.com/stats/teams/traditional)

     nba_leaguedashteamstats(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Team Shooting by Shot
Location](https://www.nba.com/stats/teams/shooting)

     nba_leaguedashteamshotlocations(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

## See also

Other NBA League Functions:
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md),
[`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md)

Other NBA Player Tracking Functions:
[`nba_boxscoretraditionalv2()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv2.md),
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md),
[`nba_tracking_aggregate()`](https://hoopR.sportsdataverse.org/reference/nba_tracking_aggregate.md)

Other NBA Player Functions:
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md),
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
[`nba_playerindex()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)

Other NBA Shooting Functions:
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md)

Other NBA Clutch Functions:
[`nba_playerdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_playerdashboard.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md)

Other NBA Team Functions:
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md),
[`nba_teams()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)

## Author

Saiem Gilani
