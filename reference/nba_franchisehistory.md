# **Get NBA Stats API Franchise Leaders**

**Get NBA Stats API Franchise Leaders**

**Get NBA Stats API Franchise Leaders**

**Get NBA Stats API Franchise Leaders with Rank**

**Get NBA Stats API Franchise Leaders with Rank**

**Get NBA Stats API Franchise Players**

**Get NBA Stats API Franchise Players**

**Get NBA Stats API Franchise History**

**Get NBA Stats API Franchise History**

## Usage

``` r
nba_franchiseleaders(league_id = "00", team_id = "1610612739", ...)

nba_franchiseleaderswrank(
  league_id = "00",
  per_mode = "Totals",
  season_type = "Regular Season",
  team_id = "1610612739",
  ...
)

nba_franchiseplayers(
  league_id = "00",
  per_mode = "Totals",
  season_type = "Regular Season",
  team_id = "1610612739",
  ...
)

nba_franchisehistory(league_id = "00", ...)
```

## Arguments

- league_id:

  league_id

- team_id:

  team_id

- ...:

  Additional arguments passed to an underlying function like httr.

- per_mode:

  per_mode

- season_type:

  season_type

## Value

A named list of tibbles: `FranchiseLeaders`.

**FranchiseLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| PTS | character | Points scored. |
| PTS_PERSON_ID | character | Player id of the franchise's career leader in points. |
| PTS_PLAYER | character | Name of the franchise's career leader in points. |
| AST | character | Assists. |
| AST_PERSON_ID | character | Player id of the franchise's career leader in assists. |
| AST_PLAYER | character | Name of the franchise's career leader in assists. |
| REB | character | Total rebounds. |
| REB_PERSON_ID | character | Player id of the franchise's career leader in rebounds. |
| REB_PLAYER | character | Name of the franchise's career leader in rebounds. |
| BLK | character | Blocks. |
| BLK_PERSON_ID | character | Player id of the franchise's career leader in blocks. |
| BLK_PLAYER | character | Name of the franchise's career leader in blocks. |
| STL | character | Steals. |
| STL_PERSON_ID | character | Player id of the franchise's career leader in steals. |
| STL_PLAYER | character | Name of the franchise's career leader in steals. |

A named list of tibbles: `FranchiseLeaderswRank`.

**FranchiseLeaderswRank**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM | character | Team-side label or team identifier. |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| PLAYER | character | Player. |
| SEASON_TYPE | character | Season type (1=pre-season, 2=regular season, 3=postseason, 4=off-season for ESPN; or string label for NBA Stats). |
| ACTIVE_WITH_TEAM | character | 1 when the player is active with the team, otherwise 0. |
| GP | character | Games played. |
| MINUTES | character | Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). |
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
| PF | character | Personal fouls. |
| STL | character | Steals. |
| TOV | character | Turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| F_RANK_GP | character | Player's rank in franchise history by games played (1 = most). |
| F_RANK_MINUTES | character | Player's rank in franchise history by minutes (1 = most). |
| F_RANK_FGM | character | Player's rank in franchise history by field goals made (1 = most). |
| F_RANK_FGA | character | Player's rank in franchise history by field goal attempts (1 = most). |
| F_RANK_FG_PCT | character | Player's rank in franchise history by field goal percentage (1 = highest); empty for a player below the minimum attempts. |
| F_RANK_FG3M | character | Player's rank in franchise history by three-point field goals made (1 = most). |
| F_RANK_FG3A | character | Player's rank in franchise history by three-point field goal attempts (1 = most). |
| F_RANK_FG3_PCT | character | Player's rank in franchise history by three-point percentage (1 = highest); empty for a player below the minimum attempts. |
| F_RANK_FTM | character | Player's rank in franchise history by free throws made (1 = most). |
| F_RANK_FTA | character | Player's rank in franchise history by free throw attempts (1 = most). |
| F_RANK_FT_PCT | character | Player's rank in franchise history by free throw percentage (1 = highest); empty for a player below the minimum attempts. |
| F_RANK_OREB | character | Player's rank in franchise history by offensive rebounds (1 = most). |
| F_RANK_DREB | character | Player's rank in franchise history by defensive rebounds (1 = most). |
| F_RANK_REB | character | Player's rank in franchise history by total rebounds (1 = most). |
| F_RANK_AST | character | Player's rank in franchise history by assists (1 = most). |
| F_RANK_PF | character | Player's rank in franchise history by personal fouls committed (1 = most). |
| F_RANK_STL | character | Player's rank in franchise history by steals (1 = most). |
| F_RANK_TOV | character | Player's rank in franchise history by turnovers (1 = most). |
| F_RANK_BLK | character | Player's rank in franchise history by blocks (1 = most). |
| F_RANK_PTS | character | Player's rank in franchise history by points (1 = most). |

A named list of tibbles: `FranchisePlayers`.

**FranchisePlayers**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM | character | Team-side label or team identifier. |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| PLAYER | character | Player. |
| SEASON_TYPE | character | Season type (1=pre-season, 2=regular season, 3=postseason, 4=off-season for ESPN; or string label for NBA Stats). |
| ACTIVE_WITH_TEAM | character | 1 when the player is active with the team, otherwise 0. |
| GP | character | Games played. |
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
| PF | character | Personal fouls. |
| STL | character | Steals. |
| TOV | character | Turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |

A named list of tibbles: `FranchiseHistory`, `DefunctTeams`.

**FranchiseHistory**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| START_YEAR | character | First year the row covers. |
| END_YEAR | character | Last year the row covers. |
| YEARS | character | Years. |
| GAMES | character | Games played in the span. |
| WINS | character | Total wins. |
| LOSSES | character | Total losses. |
| WIN_PCT | character | Win percentage (0-1 decimal). |
| PO_APPEARANCES | character | Number of playoff appearances. |
| DIV_TITLES | character | Number of division titles. |
| CONF_TITLES | character | Number of conference titles. |
| LEAGUE_TITLES | character | Number of league championships. |

**DefunctTeams**

Same columns as the **FranchiseHistory** table above.

## Details

[Franchise
Leaders](https://www.nba.com/stats/team/1610612737/franchise-leaders)

     nba_franchiseleaders(league_id = '00', team_id = '1610612739')

[Franchise
Players](https://www.nba.com/stats/team/1610612739/franchise-leaders)

     nba_franchiseleaderswrank(league_id = '00', team_id = '1610612739')
     nba_franchiseleaderswrank(league_id = '00', season_type = 'Playoffs', team_id = '1610612739')

[Franchise
Players](https://www.nba.com/stats/team/1610612739/franchise-leaders)

     nba_franchiseplayers(league_id = '00', team_id = '1610612739')
     nba_franchiseplayers(league_id = '00', season_type = 'Playoffs', team_id = '1610612739')

[Franchise History](https://www.nba.com/stats/history)

     nba_franchisehistory(league_id = '00')
     nba_franchisehistory(league_id = '01')
     nba_franchisehistory(league_id = '10')
     nba_franchisehistory(league_id = '20')

## Author

Saiem Gilani
