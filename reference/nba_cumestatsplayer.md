# **Get NBA Stats API Cumulative Player Stats**

**Get NBA Stats API Cumulative Player Stats**

**Get NBA Stats API Cumulative Player Stats**

**Get NBA Stats API Cumulative Player Game Stats**

**Get NBA Stats API Cumulative Player Game Stats**

**Get NBA Stats API Cumulative Team Stats**

**Get NBA Stats API Cumulative Team Stats**

**Get NBA Stats API Cumulative Team Game Stats**

**Get NBA Stats API Cumulative Team Game Stats**

## Usage

``` r
nba_cumestatsplayer(
  game_ids = "0022000756",
  league_id = "00",
  player_id = "1629611",
  season = "2020-21",
  season_type = "Regular Season",
  team_id = "",
  ...
)

nba_cumestatsplayergames(
  league_id = "00",
  location = "",
  outcome = "",
  player_id = "2544",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  vs_conference = "",
  vs_division = "",
  vs_team_id = "",
  ...
)

nba_cumestatsteam(
  game_ids = "0022201094",
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  team_id = "1610612739",
  ...
)

nba_cumestatsteamgames(
  league_id = "00",
  location = "",
  outcome = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_id = "",
  season_type = "Regular Season",
  team_id = 1610612739,
  vs_conference = "",
  vs_division = "",
  vs_team_id = "",
  ...
)
```

## Arguments

- game_ids:

  game_ids

- league_id:

  league_id

- player_id:

  player_id

- season:

  season

- season_type:

  season_type

- team_id:

  team_id

- ...:

  Additional arguments passed to an underlying function like httr.

- location:

  location

- outcome:

  outcome

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- vs_team_id:

  vs_team_id

- season_id:

  season_id

## Value

A named list of tibbles: `GameByGameStats`, `TotalPlayerStats`.

**GameByGameStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| DATE_EST | character | Date of the game (Eastern time). |
| VISITOR_TEAM | character | Nickname of the visiting team. |
| HOME_TEAM | character | Home team's team. |
| GP | character | Games played. |
| GS | character | Games started. |
| ACTUAL_MINUTES | character | Whole minutes played. |
| ACTUAL_SECONDS | character | Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. |
| FG | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3 | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OFF_REB | character | Offensive rebounds. |
| DEF_REB | character | Defensive rebounds. |
| TOT_REB | character | Total rebounds. |
| AVG_TOT_REB | character | Average rebounds per game over the games requested. |
| AST | character | Assists. |
| PF | character | Personal fouls. |
| DQ | character | Disqualifications (fouling out). |
| STL | character | Steals. |
| TURNOVERS | character | Total turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| AVG_PTS | character | Average points per game over the games requested. |

**TotalPlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| DISPLAY_FI_LAST | character | First initial and last name, such as "L. James". |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| JERSEY_NUM | character | Jersey number worn by the player. |
| GP | character | Games played. |
| GS | character | Games started. |
| ACTUAL_MINUTES | character | Whole minutes played. |
| ACTUAL_SECONDS | character | Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. |
| FG | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3 | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OFF_REB | character | Offensive rebounds. |
| DEF_REB | character | Defensive rebounds. |
| TOT_REB | character | Total rebounds. |
| AST | character | Assists. |
| PF | character | Personal fouls. |
| DQ | character | Disqualifications (fouling out). |
| STL | character | Steals. |
| TURNOVERS | character | Total turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| MAX_ACTUAL_MINUTES | character | Most whole minutes played in one of the games. |
| MAX_ACTUAL_SECONDS | character | Seconds beyond the whole minutes in `MAX_ACTUAL_MINUTES`. |
| MAX_REB | character | Most rebounds in one of the games. |
| MAX_AST | character | Most assists in one of the games. |
| MAX_STL | character | Most steals in one of the games. |
| MAX_TURNOVERS | character | Most turnovers in one of the games. |
| MAX_BLK | character | Most blocks in one of the games. |
| MAX_PTS | character | Most points in one of the games. |
| AVG_ACTUAL_MINUTES | character | Whole minutes of the average playing time per game. |
| AVG_ACTUAL_SECONDS | character | Seconds of the average playing time beyond `AVG_ACTUAL_MINUTES`. |
| AVG_TOT_REB | character | Average rebounds per game over the games requested. |
| AVG_AST | character | Average assists per game over the games requested. |
| AVG_STL | character | Average steals per game over the games requested. |
| AVG_TURNOVERS | character | The average turnovers committed per game. |
| AVG_BLK | character | Average blocks per game over the games requested. |
| AVG_PTS | character | Average points per game over the games requested. |
| PER_MIN_TOT_REB | character | Rebounds per 48 minutes played. |
| PER_MIN_AST | character | Assists per 48 minutes played. |
| PER_MIN_STL | character | Steals per 48 minutes played. |
| PER_MIN_TURNOVERS | character | Turnovers per 48 minutes played. |
| PER_MIN_BLK | character | Blocks per 48 minutes played. |
| PER_MIN_PTS | character | Points per 48 minutes played. |

A named list of tibbles: `CumeStatsPlayerGames`.

**CumeStatsPlayerGames**

|          |           |                         |
|----------|-----------|-------------------------|
| col_name | types     | description             |
| MATCHUP  | character | Matchup.                |
| GAME_ID  | character | Unique game identifier. |

A named list of tibbles: `GameByGameStats`, `TotalTeamStats`.

**GameByGameStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| JERSEY_NUM | character | Jersey number worn by the player. |
| PLAYER | character | Player. |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| TEAM_ID | character | Unique team identifier. |
| GP | character | Games played. |
| GS | character | Games started. |
| ACTUAL_MINUTES | character | Whole minutes played. |
| ACTUAL_SECONDS | character | Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. |
| FG | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3 | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OFF_REB | character | Offensive rebounds. |
| DEF_REB | character | Defensive rebounds. |
| TOT_REB | character | Total rebounds. |
| AST | character | Assists. |
| PF | character | Personal fouls. |
| DQ | character | Disqualifications (fouling out). |
| STL | character | Steals. |
| TURNOVERS | character | Total turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| MAX_ACTUAL_MINUTES | character | Most whole minutes played in one of the games. |
| MAX_ACTUAL_SECONDS | character | Seconds beyond the whole minutes in `MAX_ACTUAL_MINUTES`. |
| MAX_REB | character | Most rebounds in one of the games. |
| MAX_AST | character | Most assists in one of the games. |
| MAX_STL | character | Most steals in one of the games. |
| MAX_TURNOVERS | character | Most turnovers in one of the games. |
| MAX_BLKP | character | Most blocks in one of the games. |
| MAX_PTS | character | Most points in one of the games. |
| AVG_ACTUAL_MINUTES | character | Whole minutes of the average playing time per game. |
| AVG_ACTUAL_SECONDS | character | Seconds of the average playing time beyond `AVG_ACTUAL_MINUTES`. |
| AVG_REB | character | Average rebounds per game over the games requested. |
| AVG_AST | character | Average assists per game over the games requested. |
| AVG_STL | character | Average steals per game over the games requested. |
| AVG_TURNOVERS | character | The average turnovers committed per game. |
| AVG_BLKP | character | Average blocks per game over the games requested. |
| AVG_PTS | character | Average points per game over the games requested. |
| PER_MIN_REB | character | Rebounds per 48 minutes played. |
| PER_MIN_AST | character | Assists per 48 minutes played. |
| PER_MIN_STL | character | Steals per 48 minutes played. |
| PER_MIN_TURNOVERS | character | Turnovers per 48 minutes played. |
| PER_MIN_BLK | character | Blocks per 48 minutes played. |
| PER_MIN_PTS | character | Points per 48 minutes played. |

**TotalTeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| CITY | character | City. |
| NICKNAME | character | Team or athlete nickname. |
| TEAM_ID | character | Unique team identifier. |
| W | character | Wins. |
| L | character | Losses. |
| W_HOME | character | Home wins in the games requested. |
| L_HOME | character | Home losses in the games requested. |
| W_ROAD | character | Road wins in the games requested. |
| L_ROAD | character | Road losses in the games requested. |
| TEAM_TURNOVERS | character | Team turnovers (turnovers credited to the team rather than a player). |
| TEAM_REBOUNDS | character | Team rebounds (rebounds credited to the team rather than a player). |
| GP | character | Games played. |
| GS | character | Games started. |
| ACTUAL_MINUTES | character | Whole minutes played by all the team's players together. |
| ACTUAL_SECONDS | character | Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. |
| FG | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3 | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OFF_REB | character | Offensive rebounds. |
| DEF_REB | character | Defensive rebounds. |
| TOT_REB | character | Total rebounds. |
| AST | character | Assists. |
| PF | character | Personal fouls. |
| STL | character | Steals. |
| TOTAL_TURNOVERS | character | Total turnovers (player + team). |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| AVG_REB | character | Average rebounds per game over the games requested. |
| AVG_PTS | character | Average points per game over the games requested. |
| DQ | character | Players disqualified (fouled out). |

A named list of tibbles: `CumeStatsTeamGames`.

**CumeStatsTeamGames**

|          |           |                         |
|----------|-----------|-------------------------|
| col_name | types     | description             |
| MATCHUP  | character | Matchup.                |
| GAME_ID  | character | Unique game identifier. |

## Details

[CUME Stats](https://www.nba.com/stats/cumestats)

     nba_cumestatsplayer()

[CUME Stats](https://www.nba.com/stats/cumestats)

     nba_cumestatsplayergames(player_id = '2544')

[CUME Stats](https://www.nba.com/stats/cumestats)

     nba_cumestatsteam(game_ids = '0022201094', season = '2022-23', team_id = '1610612739')

[CUME Stats](https://www.nba.com/stats/cumestats)

     nba_cumestatsteamgames(team_id = 1610612739, season = year_to_season(most_recent_nba_season() - 2))

## Author

Saiem Gilani
