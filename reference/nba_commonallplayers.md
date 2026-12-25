# **Get NBA Stats API All Players**

**Get NBA Stats API All Players**

**Get NBA Stats API All Players**

**Get NBA Stats API Player Info**

**Get NBA Stats API Player Info**

**Get NBA Stats API Playoff Series**

**Get NBA Stats API Playoff Series**

**Get NBA Stats API Team Roster**

**Get NBA Stats API Team Roster**

**Get NBA Stats API Common Team Years**

**Get NBA Stats API Common Team Years**

## Usage

``` r
nba_commonallplayers(
  is_only_current_season = 0,
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  ...
)

nba_commonplayerinfo(league_id = "00", player_id = "2544", ...)

nba_commonplayoffseries(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  series_id = "",
  ...
)

nba_commonteamroster(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  team_id = "1610612739",
  ...
)

nba_commonteamyears(league_id = "00", ...)
```

## Arguments

- is_only_current_season:

  is_only_current_season

- league_id:

  league_id

- season:

  season

- ...:

  Additional arguments passed to an underlying function like httr.

- player_id:

  player_id

- series_id:

  series_id

- team_id:

  team_id

## Value

A named list of tibbles: `CommonAllPlayers`.

**CommonAllPlayers**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| DISPLAY_LAST_COMMA_FIRST | character | Player name, last name first, such as "James, LeBron". |
| DISPLAY_FIRST_LAST | character | Player name, such as "LeBron James". |
| ROSTERSTATUS | character | 1 when the player is on a roster, otherwise 0. |
| FROM_YEAR | character | First season the player appeared in. |
| TO_YEAR | character | Most recent season the player appeared in. |
| PLAYERCODE | character | Player code the site uses, such as "tariq_abdul-wahad"; older players can carry a "HISTADD\_" prefix. |
| PLAYER_SLUG | character | URL-safe player identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CODE | character | Team code the site uses, such as "knicks"; blank for a player without a team. |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'boston-celtics' / 'celtics'). |
| GAMES_PLAYED_FLAG | character | "Y" when the player has appeared in a game, otherwise "N". |
| OTHERLEAGUE_EXPERIENCE_CH | character | Two-character code for experience in another league, such as "00", "01" or "11". |

A named list of tibbles: `CommonPlayerInfo`, `PlayerHeadlineStats`,
`AvailableSeasons`.

**CommonPlayerInfo**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| DISPLAY_FIRST_LAST | character | Player name, such as "LeBron James". |
| DISPLAY_LAST_COMMA_FIRST | character | Player name, last name first, such as "James, LeBron". |
| DISPLAY_FI_LAST | character | First initial and last name, such as "L. James". |
| PLAYER_SLUG | character | URL-safe player identifier. |
| BIRTHDATE | character | Player's date of birth. |
| SCHOOL | character | Player's school / college (when distinct from 'college'). |
| COUNTRY | character | Country (full name or code). |
| LAST_AFFILIATION | character | Last affiliation and country, such as "Maryland/USA". |
| HEIGHT | character | Player height (string e.g. '6-2' or inches). |
| WEIGHT | character | Player weight in pounds. |
| SEASON_EXP | character | Seasons of experience. |
| JERSEY | character | Jersey number worn by the player. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| ROSTERSTATUS | character | Roster status, such as "Active". |
| GAMES_PLAYED_CURRENT_SEASON_FLAG | character | "Y" when the player has appeared in a game this season, otherwise "N". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CODE | character | Team code the site uses, such as "lakers". |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| PLAYERCODE | character | Player code the site uses, such as "lebron_james". |
| FROM_YEAR | character | First season the player appeared in. |
| TO_YEAR | character | Most recent season the player appeared in. |
| DLEAGUE_FLAG | character | "Y" when the player has played in the G League, otherwise "N". |
| NBA_FLAG | character | "Y" when the player has played in the NBA, otherwise "N". |
| GAMES_PLAYED_FLAG | character | "Y" when the player has appeared in a game, otherwise "N". |
| DRAFT_YEAR | character | Draft year (4-digit). |
| DRAFT_ROUND | character | Round of the draft selection. |
| DRAFT_NUMBER | character | Overall pick at which the player was drafted, or "Undrafted". |
| GREATEST_75_FLAG | character | "Y" for a member of the NBA 75th Anniversary Team, otherwise "N". |

**PlayerHeadlineStats**

|             |           |                                                     |
|-------------|-----------|-----------------------------------------------------|
| col_name    | types     | description                                         |
| PLAYER_ID   | character | Unique player identifier.                           |
| PLAYER_NAME | character | Player name.                                        |
| TimeFrame   | character | Season the headline stats cover, such as "2025-26". |
| PTS         | character | Points scored.                                      |
| AST         | character | Assists.                                            |
| REB         | character | Total rebounds.                                     |
| PIE         | character | Player Impact Estimate (0-1).                       |

**AvailableSeasons**

|           |           |                           |
|-----------|-----------|---------------------------|
| col_name  | types     | description               |
| SEASON_ID | character | Unique season identifier. |

A named list of tibbles: `PlayoffSeries`.

**PlayoffSeries**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| HOME_TEAM_ID | character | Unique identifier for the home team. |
| VISITOR_TEAM_ID | character | Id of the visiting team. |
| SERIES_ID | character | Unique playoff series identifier; the game id without its last digit. |
| GAME_NUM | character | Number of the game within the series. |

A named list of tibbles: `CommonTeamRoster`, `Coaches`.

**CommonTeamRoster**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TeamID | character | Teamid. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| LeagueID | character | League identifier: "00" for the NBA, "20" for the G League, "15" for Summer League. |
| PLAYER | character | Player. |
| NICKNAME | character | Team or athlete nickname. |
| PLAYER_SLUG | character | URL-safe player identifier. |
| NUM | character | Jersey number, as text. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT | character | Player height (string e.g. '6-2' or inches). |
| WEIGHT | character | Player weight in pounds. |
| BIRTH_DATE | character | Date of birth (YYYY-MM-DD). |
| AGE | character | Player age (in years). |
| EXP | character | Exp. |
| SCHOOL | character | Player's school / college (when distinct from 'college'). |
| PLAYER_ID | character | Unique player identifier. |
| HOW_ACQUIRED | character | How the team got the player, such as "Signed on 07/06/23" or "Traded from UTA on 02/09/23". |

**Coaches**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| COACH_ID | character | Id of the coach on the league site. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| COACH_NAME | character | Full name of the coach. |
| IS_ASSISTANT | character | Code for the kind of coach (1 = head coach, 3 = trainer); not a yes or no flag. |
| COACH_TYPE | character | Kind of coach, such as "Head Coach" or "Trainer". |
| SORT_SEQUENCE | character | Order in which the site lists the coach. |
| SUB_SORT_SEQUENCE | character | Order within coaches of the same kind. |

A named list of tibbles: `TeamYears`.

**TeamYears**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| TEAM_ID | character | Unique team identifier. |
| MIN_YEAR | character | First season of the team, as its starting year. |
| MAX_YEAR | character | Latest season of the team, as its starting year. |
| ABBREVIATION | character | Short abbreviation. |

## Details

All Players (www.nba.com/players)

      nba_commonallplayers(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Player Info](https://www.nba.com/stats/player/2544)

     nba_commonplayerinfo(league_id = '00', player_id = '2544')

     nba_commonplayoffseries(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[Team Roster](https://www.nba.com/stats/team/1610612756)

     nba_commonteamroster(season = year_to_season(most_recent_nba_season() - 2), team_id = '1610612739')

     nba_commonteamyears(league_id = '00')

## Author

Saiem Gilani
