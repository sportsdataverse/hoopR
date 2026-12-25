# **Get NBA Stats API League Game Log**

**Get NBA Stats API League Game Log**

**Get NBA Stats API League Game Log**

**Get NBA Stats API League Standings**

**Get NBA Stats API League Standings**

**Get NBA Stats API League Standings V3**

**Get NBA Stats API League Standings V3**

**Get NBA Stats API Playoff Picture**

**Get NBA Stats API Playoff Picture**

**Get NBA Stats API League Game Streak Finder**

**Get NBA Stats API League Game Streak Finder**

**Get NBA Stats API In-Season Tournament Standings**

**Get NBA Stats API In-Season Tournament Standings**

## Usage

``` r
nba_leaguegamelog(
  counter = 0,
  date_from = "",
  date_to = "",
  direction = "ASC",
  league_id = "00",
  player_or_team = "T",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  sorter = "DATE",
  ...
)

nba_leaguestandings(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  season_year = "",
  ...
)

nba_leaguestandingsv3(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  season_year = "",
  ...
)

nba_playoffpicture(league_id = "00", season_id = "22022", ...)

nba_leaguegamefinder(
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
  outcome = "",
  po_round = "",
  player_id = "",
  player_or_team = "T",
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

nba_iststandings(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  section = "group",
  ...
)
```

## Arguments

- counter:

  counter

- date_from:

  date_from

- date_to:

  date_to

- direction:

  direction

- league_id:

  League - default: '00'. Other options include '10': WNBA, '20':
  G-League

- player_or_team:

  player_or_team

- season:

  Season - format: '2023-24'

- season_type:

  season_type

- sorter:

  sorter

- ...:

  Additional arguments passed to an underlying function like httr.

- season_year:

  season_year

- season_id:

  season_id

- conference:

  conference

- division:

  division

- draft_year:

  draft_year

- draft_team_id:

  draft_team_id

- draft_round:

  draft_round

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

- game_id:

  game_id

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

- location:

  location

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

- outcome:

  outcome

- po_round:

  po_round

- player_id:

  player_id

- rookie_year:

  rookie_year

- season_segment:

  season_segment

- starter_bench:

  starter_bench

- team_id:

  team_id

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- vs_team_id:

  vs_team_id

- years_experience:

  years_experience

- section:

  Section filter - 'group' or 'knockout'

## Value

A named list of tibbles: `LeagueGameLog`.

**LeagueGameLog**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_ID | character | Unique season identifier. |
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
| STL | character | Steals. |
| BLK | character | Blocks. |
| TOV | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| VIDEO_AVAILABLE | character | Video available. |

A named list of tibbles: `Standings`.

**Standings**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LeagueID | character | League identifier: "00" for the NBA, "20" for the G League, "15" for Summer League. |
| SeasonID | character | Season type digit followed by the year, such as "22023". |
| TeamID | character | Teamid. |
| TeamCity | character | Teamcity. |
| TeamName | character | Teamname. |
| Conference | character | Conference. |
| ConferenceRecord | character | Win-loss record against the team's own conference, such as "7-3". |
| PlayoffRank | character | Playoff seeding position. |
| ClinchIndicator | character | Code for what the team has clinched, such as " - x" for a playoff berth; blank when nothing. |
| Division | character | Team division. |
| DivisionRecord | character | Win-loss record against the team's own division, such as "7-3". |
| DivisionRank | character | Standing in the division; 0 when the league has no divisions. |
| WINS | character | Total wins. |
| LOSSES | character | Total losses. |
| WinPCT | character | Winning percentage (0-1). |
| LeagueRank | character | Standing in the whole league. |
| Record | character | Record string (e.g. '12-4'). |
| HOME | character | Home. |
| ROAD | character | Road. |
| L10 | character | Win-loss record in the last 10 games, such as "7-3". |
| Last10Home | character | Win-loss record in the last 10 home games, such as "7-3". |
| Last10Road | character | Win-loss record in the last 10 road games, such as "7-3". |
| OT | character | Ot. |
| ThreePTSOrLess | character | Win-loss record in games decided by 3 points or fewer, such as "7-3". |
| TenPTSOrMore | character | Win-loss record in games decided by 10 points or more, such as "7-3". |
| LongHomeStreak | character | Longest home streak in games; positive for wins, negative for losses. |
| strLongHomeStreak | character | Longest home streak as text, such as "W 3" or "L 1". |
| LongRoadStreak | character | Longest road streak in games; positive for wins, negative for losses. |
| strLongRoadStreak | character | Longest road streak as text, such as "W 3" or "L 1". |
| LongWinStreak | character | Longest winning streak, in games. |
| LongLossStreak | character | Longest losing streak, in games. |
| CurrentHomeStreak | character | Current home streak in games; positive for wins, negative for losses. |
| strCurrentHomeStreak | character | Current home streak as text, such as "W 3" or "L 1". |
| CurrentRoadStreak | character | Current road streak in games; positive for wins, negative for losses. |
| strCurrentRoadStreak | character | Current road streak as text, such as "W 3" or "L 1". |
| CurrentStreak | character | Current streak in games; positive for wins, negative for losses. |
| strCurrentStreak | character | Current streak as text, such as "W 2" or "L 1". |
| ConferenceGamesBack | character | Games behind the conference leader. |
| DivisionGamesBack | character | Games behind the division leader. |
| ClinchedConferenceTitle | character | 1 when the team has clinched the conference title, otherwise 0. |
| ClinchedDivisionTitle | character | 1 when the team has clinched the division title, otherwise 0. |
| ClinchedPlayoffBirth | character | 1 when the team has clinched a playoff berth, otherwise 0 (the API spells it Birth). |
| EliminatedConference | character | 1 when the team is out of the conference race, otherwise 0. |
| EliminatedDivision | character | 1 when the team is out of the division race, otherwise 0. |
| AheadAtHalf | character | Win-loss record when ahead at halftime, such as "7-3". |
| BehindAtHalf | character | Win-loss record when behind at halftime, such as "7-3". |
| TiedAtHalf | character | Win-loss record when tied at halftime, such as "7-3". |
| AheadAtThird | character | Win-loss record when ahead after three quarters, such as "7-3". |
| BehindAtThird | character | Win-loss record when behind after three quarters, such as "7-3". |
| TiedAtThird | character | Win-loss record when tied after three quarters, such as "7-3". |
| Score100PTS | character | Win-loss record when scoring 100 points or more, such as "7-3". |
| OppScore100PTS | character | Win-loss record when the opponent scores 100 points or more, such as "7-3". |
| OppOver500 | character | Win-loss record against teams with a winning record, such as "7-3". |
| LeadInFGPCT | character | Win-loss record when shooting a better field goal percentage than the opponent, such as "7-3". |
| LeadInReb | character | Win-loss record when outrebounding the opponent, such as "7-3". |
| FewerTurnovers | character | Win-loss record when committing fewer turnovers than the opponent, such as "7-3". |
| PointsPG | character | Points scored per game. |
| OppPointsPG | character | Points allowed per game. |
| DiffPointsPG | character | Point differential per game. |
| vsEast | character | Win-loss record against the Eastern Conference, such as "7-3". |
| vsAtlantic | character | Win-loss record against the Atlantic Division, such as "7-3". |
| vsCentral | character | Win-loss record against the Central Division, such as "7-3". |
| vsSoutheast | character | Win-loss record against the Southeast Division, such as "7-3". |
| vsWest | character | Win-loss record against the Western Conference, such as "7-3". |
| vsNorthwest | character | Win-loss record against the Northwest Division, such as "7-3". |
| vsPacific | character | Win-loss record against the Pacific Division, such as "7-3". |
| vsSouthwest | character | Win-loss record against the Southwest Division, such as "7-3". |
| Jan | character | Win-loss record in January; empty when the team played no games that month. |
| Feb | character | Win-loss record in February; empty when the team played no games that month. |
| Mar | character | Win-loss record in March; empty when the team played no games that month. |
| Apr | character | Win-loss record in April; empty when the team played no games that month. |
| May | character | Win-loss record in May; empty when the team played no games that month. |
| Jun | character | Win-loss record in June; empty when the team played no games that month. |
| Jul | character | Win-loss record in July; empty when the team played no games that month. |
| Aug | character | Win-loss record in August; empty when the team played no games that month. |
| Sep | character | Win-loss record in September; empty when the team played no games that month. |
| Oct | character | Win-loss record in October; empty when the team played no games that month. |
| Nov | character | Win-loss record in November; empty when the team played no games that month. |
| Dec | character | Win-loss record in December; empty when the team played no games that month. |
| PreAS | character | Win-loss record before the All-Star break, such as "43-12". |
| PostAS | character | Win-loss record after the All-Star break, such as "14-13". |

A named list of tibbles: `Standings`.

**Standings**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LeagueID | character | League identifier: "00" for the NBA, "20" for the G League, "15" for Summer League. |
| SeasonID | character | Season type digit followed by the year, such as "22023". |
| TeamID | character | Teamid. |
| TeamCity | character | Teamcity. |
| TeamName | character | Teamname. |
| TeamSlug | character | Lower-case team name used in site addresses, such as "celtics". |
| Conference | character | Conference. |
| ConferenceRecord | character | Win-loss record against the team's own conference, such as "7-3". |
| PlayoffRank | character | Playoff seeding position. |
| ClinchIndicator | character | Code for what the team has clinched, such as " - x" for a playoff berth; blank when nothing. |
| Division | character | Team division. |
| DivisionRecord | character | Win-loss record against the team's own division, such as "7-3". |
| DivisionRank | character | Standing in the division; 0 when the league has no divisions. |
| WINS | character | Total wins. |
| LOSSES | character | Total losses. |
| WinPCT | character | Winning percentage (0-1). |
| LeagueRank | character | Standing in the whole league. |
| Record | character | Record string (e.g. '12-4'). |
| HOME | character | Home. |
| ROAD | character | Road. |
| L10 | character | Win-loss record in the last 10 games, such as "7-3". |
| Last10Home | character | Win-loss record in the last 10 home games, such as "7-3". |
| Last10Road | character | Win-loss record in the last 10 road games, such as "7-3". |
| OT | character | Ot. |
| ThreePTSOrLess | character | Win-loss record in games decided by 3 points or fewer, such as "7-3". |
| TenPTSOrMore | character | Win-loss record in games decided by 10 points or more, such as "7-3". |
| LongHomeStreak | character | Longest home streak in games; positive for wins, negative for losses. |
| strLongHomeStreak | character | Longest home streak as text, such as "W 3" or "L 1". |
| LongRoadStreak | character | Longest road streak in games; positive for wins, negative for losses. |
| strLongRoadStreak | character | Longest road streak as text, such as "W 3" or "L 1". |
| LongWinStreak | character | Longest winning streak, in games. |
| LongLossStreak | character | Longest losing streak, in games. |
| CurrentHomeStreak | character | Current home streak in games; positive for wins, negative for losses. |
| strCurrentHomeStreak | character | Current home streak as text, such as "W 3" or "L 1". |
| CurrentRoadStreak | character | Current road streak in games; positive for wins, negative for losses. |
| strCurrentRoadStreak | character | Current road streak as text, such as "W 3" or "L 1". |
| CurrentStreak | character | Current streak in games; positive for wins, negative for losses. |
| strCurrentStreak | character | Current streak as text, such as "W 2" or "L 1". |
| ConferenceGamesBack | character | Games behind the conference leader. |
| DivisionGamesBack | character | Games behind the division leader. |
| ClinchedConferenceTitle | character | 1 when the team has clinched the conference title, otherwise 0. |
| ClinchedDivisionTitle | character | 1 when the team has clinched the division title, otherwise 0. |
| ClinchedPlayoffBirth | character | 1 when the team has clinched a playoff berth, otherwise 0 (the API spells it Birth). |
| ClinchedPlayIn | character | 1 when the team has clinched a play-in place, otherwise 0. |
| EliminatedConference | character | 1 when the team is out of the conference race, otherwise 0. |
| EliminatedDivision | character | 1 when the team is out of the division race, otherwise 0. |
| AheadAtHalf | character | Win-loss record when ahead at halftime, such as "7-3". |
| BehindAtHalf | character | Win-loss record when behind at halftime, such as "7-3". |
| TiedAtHalf | character | Win-loss record when tied at halftime, such as "7-3". |
| AheadAtThird | character | Win-loss record when ahead after three quarters, such as "7-3". |
| BehindAtThird | character | Win-loss record when behind after three quarters, such as "7-3". |
| TiedAtThird | character | Win-loss record when tied after three quarters, such as "7-3". |
| Score100PTS | character | Win-loss record when scoring 100 points or more, such as "7-3". |
| OppScore100PTS | character | Win-loss record when the opponent scores 100 points or more, such as "7-3". |
| OppOver500 | character | Win-loss record against teams with a winning record, such as "7-3". |
| LeadInFGPCT | character | Win-loss record when shooting a better field goal percentage than the opponent, such as "7-3". |
| LeadInReb | character | Win-loss record when outrebounding the opponent, such as "7-3". |
| FewerTurnovers | character | Win-loss record when committing fewer turnovers than the opponent, such as "7-3". |
| PointsPG | character | Points scored per game. |
| OppPointsPG | character | Points allowed per game. |
| DiffPointsPG | character | Point differential per game. |
| vsEast | character | Win-loss record against the Eastern Conference, such as "7-3". |
| vsAtlantic | character | Win-loss record against the Atlantic Division, such as "7-3". |
| vsCentral | character | Win-loss record against the Central Division, such as "7-3". |
| vsSoutheast | character | Win-loss record against the Southeast Division, such as "7-3". |
| vsWest | character | Win-loss record against the Western Conference, such as "7-3". |
| vsNorthwest | character | Win-loss record against the Northwest Division, such as "7-3". |
| vsPacific | character | Win-loss record against the Pacific Division, such as "7-3". |
| vsSouthwest | character | Win-loss record against the Southwest Division, such as "7-3". |
| Jan | character | Win-loss record in January; empty when the team played no games that month. |
| Feb | character | Win-loss record in February; empty when the team played no games that month. |
| Mar | character | Win-loss record in March; empty when the team played no games that month. |
| Apr | character | Win-loss record in April; empty when the team played no games that month. |
| May | character | Win-loss record in May; empty when the team played no games that month. |
| Jun | character | Win-loss record in June; empty when the team played no games that month. |
| Jul | character | Win-loss record in July; empty when the team played no games that month. |
| Aug | character | Win-loss record in August; empty when the team played no games that month. |
| Sep | character | Win-loss record in September; empty when the team played no games that month. |
| Oct | character | Win-loss record in October; empty when the team played no games that month. |
| Nov | character | Win-loss record in November; empty when the team played no games that month. |
| Dec | character | Win-loss record in December; empty when the team played no games that month. |
| Score_80_Plus | character | Win-loss record when scoring 80 points or more, such as "7-3". |
| Opp_Score_80_Plus | character | Win-loss record when the opponent scores 80 points or more, such as "7-3". |
| Score_Below_80 | character | Win-loss record when scoring fewer than 80 points, such as "7-3". |
| Opp_Score_Below_80 | character | Win-loss record when the opponent scores fewer than 80 points, such as "7-3". |
| TotalPoints | character | Total points scored. |
| OppTotalPoints | character | Total points allowed. |
| DiffTotalPoints | character | Total point differential. |

A named list of tibbles: `EastConfPlayoffPicture`,
`WestConfPlayoffPicture`, `EastConfStandings`, `WestConfStandings`,
`EastConfRemainingGames`, `WestConfRemainingGames`.

**EastConfPlayoffPicture**

|  |  |  |
|----|----|----|
| col_name | types | description |
| CONFERENCE | character | Conference. |
| HIGH_SEED_RANK | character | Seed of the higher-seeded team in the matchup. |
| HIGH_SEED_TEAM | character | City or region of the higher-seeded team. |
| HIGH_SEED_TEAM_ID | character | Id of the higher-seeded team. |
| LOW_SEED_RANK | character | Seed of the lower-seeded team in the matchup. |
| LOW_SEED_TEAM | character | City or region of the lower-seeded team. |
| LOW_SEED_TEAM_ID | character | Id of the lower-seeded team. |
| HIGH_SEED_SERIES_W | character | Games the higher seed has won against the lower seed this season. |
| HIGH_SEED_SERIES_L | character | Games the higher seed has lost against the lower seed this season. |
| HIGH_SEED_SERIES_REMAINING_G | character | Regular-season games the two teams still have to play against each other. |
| HIGH_SEED_SERIES_REMAINING_HOME_G | character | Those remaining games that the higher seed plays at home. |
| HIGH_SEED_SERIES_REMAINING_AWAY_G | character | Those remaining games that the higher seed plays on the road. |

**WestConfPlayoffPicture**

Same columns as the **EastConfPlayoffPicture** table above.

**EastConfStandings**

|  |  |  |
|----|----|----|
| col_name | types | description |
| CONFERENCE | character | Conference. |
| RANK | character | Rank. |
| TEAM | character | Team-side label or team identifier. |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'boston-celtics' / 'celtics'). |
| TEAM_ID | character | Unique team identifier. |
| WINS | character | Total wins. |
| LOSSES | character | Total losses. |
| PCT | character | Pct. |
| DIV | character | Win-loss record against the team's own division, such as "15-2". |
| CONF | character | character. |
| HOME | character | Home. |
| AWAY | character | Win-loss record on the road, such as "27-14". |
| GB | character | Games behind the conference leader. |
| GR_OVER_500 | character | Games left against teams with a winning record. |
| GR_OVER_500_HOME | character | Home games left against teams with a winning record. |
| GR_OVER_500_AWAY | character | Road games left against teams with a winning record. |
| GR_UNDER_500 | character | Games left against teams with a losing record. |
| GR_UNDER_500_HOME | character | Home games left against teams with a losing record. |
| GR_UNDER_500_AWAY | character | Road games left against teams with a losing record. |
| RANKING_CRITERIA | character | Code the league site sends with the ranking; its meaning is not documented. |
| CLINCHED_PLAYOFFS | character | 1 when the team has clinched a playoff berth, otherwise 0. |
| CLINCHED_CONFERENCE | character | 1 when the team has clinched the conference title, otherwise 0. |
| CLINCHED_DIVISION | character | 1 when the team has clinched the division title, otherwise 0. |
| ELIMINATED_PLAYOFFS | character | 1 when the team can no longer reach the playoffs, otherwise 0. |
| SOSA_REMAINING | character | Strength of the remaining schedule; empty in the responses checked. |

**WestConfStandings**

Same columns as the **EastConfStandings** table above.

**EastConfRemainingGames**

|                  |           |                                         |
|------------------|-----------|-----------------------------------------|
| col_name         | types     | description                             |
| TEAM             | character | Team-side label or team identifier.     |
| TEAM_ID          | character | Unique team identifier.                 |
| REMAINING_G      | character | Regular-season games left to play.      |
| REMAINING_HOME_G | character | Regular-season home games left to play. |
| REMAINING_AWAY_G | character | Regular-season road games left to play. |

**WestConfRemainingGames**

Same columns as the **EastConfRemainingGames** table above.

A named list of tibbles: `LeagueGameFinderResults`.

**LeagueGameFinderResults**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_ID | character | Unique season identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| GAME_ID | character | Unique game identifier. |
| GAME_DATE | character | Game date (YYYY-MM-DD). |
| MATCHUP | character | Matchup. |
| WL | character | Wl. |
| MIN | character | Minutes played. |
| PTS | character | Points scored. |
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
| PLUS_MINUS | character | Plus/minus point differential while on court. |

A named list of `hoopR_data` tibbles: `Standings`.

**Standings**

|  |  |  |
|----|----|----|
| col_name | types | description |
| league_id | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| season_year | character | Season year string ('YYYY-YY' format). |
| team_id | character | Unique team identifier. |
| team_city | character | Team city or region (e.g. 'Boston'). |
| team_name | character | Full team display name (e.g. 'Boston Celtics'). |
| team_abbreviation | character | Short team abbreviation (e.g. 'BOS'). |
| team_slug | character | URL-safe team identifier (e.g. 'boston-celtics' / 'celtics'). |
| conference | character | Conference. |
| ist_group | character | Ist group. |
| clinch_indicator | character | Playoff clinch indicator (e.g. 'x' clinched playoff, 'e' eliminated). |
| clinched_ist_knockout | character | Clinched ist knockout. |
| clinched_ist_group | character | Clinched ist group. |
| clinched_ist_wildcard | character | Clinched ist wildcard. |
| ist_wildcard_rank | character | League/season rank for ist wildcard. |
| ist_group_rank | character | League/season rank for ist group. |
| ist_knockout_rank | character | League/season rank for ist knockout. |
| wins | character | Total wins. |
| losses | character | Total losses. |
| pct | character | Pct. |
| ist_group_gb | character | Ist group gb. |
| ist_wildcard_gb | character | Ist wildcard gb. |
| diff | character | Diff. |
| pts | character | Points scored. |
| opp_pts | character | Opponent points. |

## Details

[Player/Team Boxscores](https://www.nba.com/stats/players/boxscores)

     nba_leaguegamelog(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[League Standings](https://www.nba.com/standings)

     nba_leaguestandings(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

[League Standings](https://www.nba.com/standings)

     nba_leaguestandingsv3(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

     nba_playoffpicture(league_id = '00', season_id = paste0(2, most_recent_nba_season() - 2))

     nba_leaguegamefinder(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

     nba_iststandings(league_id = '00', season = year_to_season(most_recent_nba_season() - 2))

## See also

Other NBA League Functions:
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md),
[`nba_leaguedashoppptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md)

Other NBA Game Finder Functions:
[`nba_playerindex()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md),
[`nba_teams()`](https://hoopR.sportsdataverse.org/reference/nba_teamplayeronoffdetails.md)

## Author

Saiem Gilani
