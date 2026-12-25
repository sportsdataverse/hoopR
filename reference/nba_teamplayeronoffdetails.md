# **Get NBA Stats API Teams**

**\[deprecated\]**

NBA Stats no longer returns stable data for this endpoint. This function
is deprecated and now errors when called. Use
[`nba_franchiseleaders()`](https://hoopR.sportsdataverse.org/reference/nba_franchisehistory.md)
instead.

**\[deprecated\]**

NBA Stats no longer returns stable data for this endpoint. This function
is deprecated and now errors when called. Use `nba_teamgamelogs()`
instead.

## Usage

``` r
nba_teams(...)

nba_teamdetails(team_id = "1610612749", ...)

nba_teamestimatedmetrics(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  ...
)

nba_teamgamelog(
  date_from = "",
  date_to = "",
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  team_id = "1610612749",
  ...
)

nba_teamgamelogs(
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
  player_id = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  team_id = "1610612749",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_teamhistoricalleaders(
  league_id = "00",
  season_id = "22022",
  team_id = "1610612749",
  ...
)

nba_teaminfocommon(
  league_id = "00",
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  team_id = "1610612749",
  ...
)

nba_teamplayeronoffdetails(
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
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1610612749",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_teamplayeronoffsummary(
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
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1610612749",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_teamplayerdashboard(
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
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1610612749",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_teamyearbyyearstats(
  league_id = "00",
  per_mode = "Totals",
  season_type = "Regular Season",
  team_id = "1610612749",
  ...
)

nba_teamvsplayer(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "",
  plus_minus = "N",
  rank = "N",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1610612749",
  vs_conference = "",
  vs_division = "",
  vs_player_id = "2544",
  ...
)

nba_teamandplayersvsplayers(
  team_id,
  vs_team_id,
  player_id1,
  player_id2,
  player_id3,
  player_id4,
  player_id5,
  vs_player_id1,
  vs_player_id2,
  vs_player_id3,
  vs_player_id4,
  vs_player_id5,
  season = year_to_season(most_recent_nba_season() - 2),
  season_type = "Regular Season",
  measure_type = "Base",
  per_mode = "Totals",
  plus_minus = "N",
  pace_adjust = "N",
  rank = "N",
  league_id = "00",
  last_n_games = 0,
  month = 0,
  opponent_team_id = 0,
  period = 0,
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
  game_segment = "",
  location = "",
  outcome = "",
  season_segment = "",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

nba_teamgamestreakfinder(
  active_streaks_only = "",
  active_teams_only = "",
  btr_opp_ast = "",
  btr_opp_blk = "",
  btr_opp_dreb = "",
  btr_opp_fg3a = "",
  btr_opp_fg3m = "",
  btr_opp_fg3_pct = "",
  btr_opp_fga = "",
  btr_opp_fgm = "",
  btr_opp_fg_pct = "",
  btr_opp_fta = "",
  btr_opp_ftm = "",
  btr_opp_ft_pct = "",
  btr_opp_oreb = "",
  btr_opp_pf = "",
  btr_opp_pts = "",
  btr_opp_pts2nd_chance = "",
  btr_opp_pts_fb = "",
  btr_opp_pts_off_tov = "",
  btr_opp_pts_paint = "",
  btr_opp_reb = "",
  btr_opp_stl = "",
  btr_opp_tov = "",
  conference = "",
  date_from = "",
  date_to = "",
  division = "",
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
  eq_opp_pts2nd_chance = "",
  eq_opp_pts_fb = "",
  eq_opp_pts_off_tov = "",
  eq_opp_pts_paint = "",
  et_oreb = "",
  et_pf = "",
  et_pts = "",
  eq_pts2nd_chance = "",
  eq_pts_fb = "",
  eq_pts_off_tov = "",
  eq_pts_paint = "",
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
  gt_opp_ast = "",
  gt_opp_blk = "",
  gt_opp_dreb = "",
  gt_opp_fg3a = "",
  gt_opp_fg3m = "",
  gt_opp_fg3_pct = "",
  gt_opp_fga = "",
  gt_opp_fgm = "",
  gt_opp_fg_pct = "",
  gt_opp_fta = "",
  gt_opp_ftm = "",
  gt_opp_ft_pct = "",
  gt_opp_oreb = "",
  gt_opp_pf = "",
  gt_opp_pts = "",
  gt_opp_pts2nd_chance = "",
  gt_opp_pts_fb = "",
  gt_opp_pts_off_tov = "",
  gt_opp_pts_paint = "",
  gt_opp_reb = "",
  gt_opp_stl = "",
  gt_opp_tov = "",
  gt_oreb = "",
  gt_pf = "",
  gt_pts = "",
  gt_pts2nd_chance = "",
  gt_pts_fb = "",
  gt_pts_off_tov = "",
  gt_pts_paint = "",
  gt_reb = "",
  gt_stl = "",
  gt_td = "",
  gt_tov = "",
  lstreak = "",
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
  lt_opp_ast = "",
  lt_opp_blk = "",
  lt_opp_dreb = "",
  lt_opp_fg3a = "",
  lt_opp_fg3m = "",
  lt_opp_fg3_pct = "",
  lt_opp_fga = "",
  lt_opp_fgm = "",
  lt_opp_fg_pct = "",
  lt_opp_fta = "",
  lt_opp_ftm = "",
  lt_opp_ft_pct = "",
  lt_opp_oreb = "",
  lt_opp_pf = "",
  lt_opp_pts = "",
  lt_opp_pts2nd_chance = "",
  lt_opp_pts_fb = "",
  lt_opp_pts_off_tov = "",
  lt_opp_pts_paint = "",
  lt_opp_reb = "",
  lt_opp_stl = "",
  lt_opp_tov = "",
  lt_oreb = "",
  lt_pf = "",
  lt_pts = "",
  lt_pts2nd_chance = "",
  lt_pts_fb = "",
  lt_pts_off_tov = "",
  lt_pts_paint = "",
  lt_reb = "",
  lt_stl = "",
  lt_td = "",
  lt_tov = "",
  min_games = "",
  outcome = "",
  po_round = "",
  season = year_to_season(most_recent_nba_season() - 2),
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  vs_team_id = "",
  wstreak = "",
  wrs_opp_ast = "",
  wrs_opp_blk = "",
  wrs_opp_dreb = "",
  wrs_opp_fg3a = "",
  wrs_opp_fg3m = "",
  wrs_opp_fg3_pct = "",
  wrs_opp_fga = "",
  wrs_opp_fgm = "",
  wrs_opp_fg_pct = "",
  wrs_opp_fta = "",
  wrs_opp_ftm = "",
  wrs_opp_ft_pct = "",
  wrs_opp_oreb = "",
  wrs_opp_pf = "",
  wrs_opp_pts = "",
  wrs_opp_pts2nd_chance = "",
  wrs_opp_pts_fb = "",
  wrs_opp_pts_off_tov = "",
  wrs_opp_pts_paint = "",
  wrs_opp_reb = "",
  wrs_opp_stl = "",
  wrs_opp_tov = "",
  ...
)
```

## Arguments

- ...:

  Additional arguments passed to an underlying function like httr.

- team_id:

  team_id

- league_id:

  league_id

- season:

  season

- season_type:

  season_type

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

- per_mode:

  per_mode

- period:

  period

- player_id:

  Player ID

- season_segment:

  season_segment

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- season_id:

  season_id

- pace_adjust:

  pace_adjust

- plus_minus:

  plus_minus

- rank:

  rank

- shot_clock_range:

  shot_clock_range

- vs_player_id:

  vs_player_id

- vs_team_id:

  Opponent Team ID to compare against

- player_id1:

  Player ID 1 for team lineup

- player_id2:

  Player ID 2 for team lineup

- player_id3:

  Player ID 3 for team lineup

- player_id4:

  Player ID 4 for team lineup

- player_id5:

  Player ID 5 for team lineup

- vs_player_id1:

  Opponent Player ID 1 for comparison lineup

- vs_player_id2:

  Opponent Player ID 2 for comparison lineup

- vs_player_id3:

  Opponent Player ID 3 for comparison lineup

- vs_player_id4:

  Opponent Player ID 4 for comparison lineup

- vs_player_id5:

  Opponent Player ID 5 for comparison lineup

- conference:

  Conference filter - 'East', 'West', or ”

- division:

  Division filter

- active_streaks_only:

  active_streaks_only

- active_teams_only:

  active_teams_only

- btr_opp_ast:

  btr_opp_ast

- btr_opp_blk:

  btr_opp_blk

- btr_opp_dreb:

  btr_opp_dreb

- btr_opp_fg3a:

  btr_opp_fg3a

- btr_opp_fg3m:

  btr_opp_fg3m

- btr_opp_fg3_pct:

  btr_opp_fg3_pct

- btr_opp_fga:

  btr_opp_fga

- btr_opp_fgm:

  btr_opp_fgm

- btr_opp_fg_pct:

  btr_opp_fg_pct

- btr_opp_fta:

  btr_opp_fta

- btr_opp_ftm:

  btr_opp_ftm

- btr_opp_ft_pct:

  btr_opp_ft_pct

- btr_opp_oreb:

  btr_opp_oreb

- btr_opp_pf:

  btr_opp_pf

- btr_opp_pts:

  btr_opp_pts

- btr_opp_pts2nd_chance:

  btr_opp_pts2nd_chance

- btr_opp_pts_fb:

  btr_opp_pts_fb

- btr_opp_pts_off_tov:

  btr_opp_pts_off_tov

- btr_opp_pts_paint:

  btr_opp_pts_paint

- btr_opp_reb:

  btr_opp_reb

- btr_opp_stl:

  btr_opp_stl

- btr_opp_tov:

  btr_opp_tov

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

- eq_opp_pts2nd_chance:

  eq_opp_pts2nd_chance

- eq_opp_pts_fb:

  eq_opp_pts_fb

- eq_opp_pts_off_tov:

  eq_opp_pts_off_tov

- eq_opp_pts_paint:

  eq_opp_pts_paint

- et_oreb:

  et_oreb

- et_pf:

  et_pf

- et_pts:

  et_pts

- eq_pts2nd_chance:

  eq_pts2nd_chance

- eq_pts_fb:

  eq_pts_fb

- eq_pts_off_tov:

  eq_pts_off_tov

- eq_pts_paint:

  eq_pts_paint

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

- gt_opp_ast:

  gt_opp_ast

- gt_opp_blk:

  gt_opp_blk

- gt_opp_dreb:

  gt_opp_dreb

- gt_opp_fg3a:

  gt_opp_fg3a

- gt_opp_fg3m:

  gt_opp_fg3m

- gt_opp_fg3_pct:

  gt_opp_fg3_pct

- gt_opp_fga:

  gt_opp_fga

- gt_opp_fgm:

  gt_opp_fgm

- gt_opp_fg_pct:

  gt_opp_fg_pct

- gt_opp_fta:

  gt_opp_fta

- gt_opp_ftm:

  gt_opp_ftm

- gt_opp_ft_pct:

  gt_opp_ft_pct

- gt_opp_oreb:

  gt_opp_oreb

- gt_opp_pf:

  gt_opp_pf

- gt_opp_pts:

  gt_opp_pts

- gt_opp_pts2nd_chance:

  gt_opp_pts2nd_chance

- gt_opp_pts_fb:

  gt_opp_pts_fb

- gt_opp_pts_off_tov:

  gt_opp_pts_off_tov

- gt_opp_pts_paint:

  gt_opp_pts_paint

- gt_opp_reb:

  gt_opp_reb

- gt_opp_stl:

  gt_opp_stl

- gt_opp_tov:

  gt_opp_tov

- gt_oreb:

  gt_oreb

- gt_pf:

  gt_pf

- gt_pts:

  gt_pts

- gt_pts2nd_chance:

  gt_pts2nd_chance

- gt_pts_fb:

  gt_pts_fb

- gt_pts_off_tov:

  gt_pts_off_tov

- gt_pts_paint:

  gt_pts_paint

- gt_reb:

  gt_reb

- gt_stl:

  gt_stl

- gt_td:

  gt_td

- gt_tov:

  gt_tov

- lstreak:

  lstreak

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

- lt_opp_ast:

  lt_opp_ast

- lt_opp_blk:

  lt_opp_blk

- lt_opp_dreb:

  lt_opp_dreb

- lt_opp_fg3a:

  lt_opp_fg3a

- lt_opp_fg3m:

  lt_opp_fg3m

- lt_opp_fg3_pct:

  lt_opp_fg3_pct

- lt_opp_fga:

  lt_opp_fga

- lt_opp_fgm:

  lt_opp_fgm

- lt_opp_fg_pct:

  lt_opp_fg_pct

- lt_opp_fta:

  lt_opp_fta

- lt_opp_ftm:

  lt_opp_ftm

- lt_opp_ft_pct:

  lt_opp_ft_pct

- lt_opp_oreb:

  lt_opp_oreb

- lt_opp_pf:

  lt_opp_pf

- lt_opp_pts:

  lt_opp_pts

- lt_opp_pts2nd_chance:

  lt_opp_pts2nd_chance

- lt_opp_pts_fb:

  lt_opp_pts_fb

- lt_opp_pts_off_tov:

  lt_opp_pts_off_tov

- lt_opp_pts_paint:

  lt_opp_pts_paint

- lt_opp_reb:

  lt_opp_reb

- lt_opp_stl:

  lt_opp_stl

- lt_opp_tov:

  lt_opp_tov

- lt_oreb:

  lt_oreb

- lt_pf:

  lt_pf

- lt_pts:

  lt_pts

- lt_pts2nd_chance:

  lt_pts2nd_chance

- lt_pts_fb:

  lt_pts_fb

- lt_pts_off_tov:

  lt_pts_off_tov

- lt_pts_paint:

  lt_pts_paint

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

- wstreak:

  wstreak

- wrs_opp_ast:

  wrs_opp_ast

- wrs_opp_blk:

  wrs_opp_blk

- wrs_opp_dreb:

  wrs_opp_dreb

- wrs_opp_fg3a:

  wrs_opp_fg3a

- wrs_opp_fg3m:

  wrs_opp_fg3m

- wrs_opp_fg3_pct:

  wrs_opp_fg3_pct

- wrs_opp_fga:

  wrs_opp_fga

- wrs_opp_fgm:

  wrs_opp_fgm

- wrs_opp_fg_pct:

  wrs_opp_fg_pct

- wrs_opp_fta:

  wrs_opp_fta

- wrs_opp_ftm:

  wrs_opp_ftm

- wrs_opp_ft_pct:

  wrs_opp_ft_pct

- wrs_opp_oreb:

  wrs_opp_oreb

- wrs_opp_pf:

  wrs_opp_pf

- wrs_opp_pts:

  wrs_opp_pts

- wrs_opp_pts2nd_chance:

  wrs_opp_pts2nd_chance

- wrs_opp_pts_fb:

  wrs_opp_pts_fb

- wrs_opp_pts_off_tov:

  wrs_opp_pts_off_tov

- wrs_opp_pts_paint:

  wrs_opp_pts_paint

- wrs_opp_reb:

  wrs_opp_reb

- wrs_opp_stl:

  wrs_opp_stl

- wrs_opp_tov:

  wrs_opp_tov

## Value

A tibble with one row per team.

|  |  |  |
|----|----|----|
| col_name | types | description |
| league_id | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| season_id | character | Unique season identifier. |
| team_id | character | Unique team identifier. |
| team_city | character | Team city or region (e.g. 'Boston'). |
| team_name | character | Full team display name (e.g. 'Boston Celtics'). |
| team_slug | character | URL-safe team identifier (e.g. 'boston-celtics' / 'celtics'). |
| conference | character | Conference. |
| division | character | Team division. |
| team_abbreviation | character | Short team abbreviation (e.g. 'BOS'). |
| team_name_full | character | Team name full. |
| season | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| espn_team_id | integer | Unique identifier for espn team. |
| abbreviation | character | Short abbreviation. |
| display_name | character | Display name. |
| mascot | character | Team mascot. |
| nickname | character | Team or athlete nickname. |
| team | character | Team-side label or team identifier. |
| color | character | Primary color (hex without leading '#'). |
| alternate_color | character | Alternate color (hex without leading '#'). |
| logo | character | Team or league logo URL. |
| logo_dark | character | Logo dark. |
| logos_href_3 | character | Logos href 3. |
| logos_href_4 | character | Logos href 4. |
| nba_logo_svg | character | Nba logo svg. |

A named list of tibbles: `TeamBackground`, `TeamHistory`,
`TeamSocialSites`, `TeamAwardsChampionships`, `TeamAwardsConf`,
`TeamAwardsDiv`, `TeamHof`, `TeamRetired`.

**TeamBackground**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| ABBREVIATION | character | Short abbreviation. |
| NICKNAME | character | Team or athlete nickname. |
| YEARFOUNDED | character | Year the team was founded. |
| CITY | character | City. |
| ARENA | character | Arena. |
| ARENACAPACITY | character | Seating capacity of the arena. |
| OWNER | character | Owner of the team. |
| GENERALMANAGER | character | Team general manager. |
| HEADCOACH | character | Team head coach. |
| DLEAGUEAFFILIATION | character | Name of the team's G League affiliate; empty when there is none. |

**TeamHistory**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| CITY | character | City. |
| NICKNAME | character | Team or athlete nickname. |
| YEARFOUNDED | character | First year of the team under this city and nickname. |
| YEARACTIVETILL | character | Last year of the team under this city and nickname. |

**TeamSocialSites**

|              |           |                                                    |
|--------------|-----------|----------------------------------------------------|
| col_name     | types     | description                                        |
| ACCOUNTTYPE  | character | Social network, such as "Facebook" or "Instagram". |
| WEBSITE_LINK | character | Address of the team's page on that network.        |

**TeamAwardsChampionships**

|              |           |                                |
|--------------|-----------|--------------------------------|
| col_name     | types     | description                    |
| YEARAWARDED  | character | Year the championship was won. |
| OPPOSITETEAM | character | Team beaten in the finals.     |

**TeamAwardsConf**

|              |         |                                                     |
|--------------|---------|-----------------------------------------------------|
| col_name     | types   | description                                         |
| YEARAWARDED  | integer | Year the title was won.                             |
| OPPOSITETEAM | integer | Opponent; empty for conference and division titles. |

**TeamAwardsDiv**

|              |         |                                |
|--------------|---------|--------------------------------|
| col_name     | types   | description                    |
| YEARAWARDED  | integer | Year the championship was won. |
| OPPOSITETEAM | integer | Team beaten in the finals.     |

**TeamHof**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYERID | character | Playerid. |
| PLAYER | character | Player. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| JERSEY | character | Jersey number worn by the player. |
| SEASONSWITHTEAM | character | Seasons the player spent with the team, such as "2007-2014". |
| YEAR | character | 4-digit year. |

**TeamRetired**

Same columns as the **TeamHof** table above.

A named list of tibbles: `TeamEstimatedMetrics`.

**TeamEstimatedMetrics**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ID | character | Unique team identifier. |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Winning percentage (0-1). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated offensive rating: points scored per 100 possessions. |
| E_DEF_RATING | character | Estimated defensive rating: points allowed per 100 possessions. |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| E_PACE | character | Estimated pace: possessions per game. |
| E_AST_RATIO | character | Estimated assists per 100 possessions used. |
| E_OREB_PCT | character | Estimated share of available offensive rebounds grabbed (0-1). |
| E_DREB_PCT | character | Estimated share of available defensive rebounds grabbed (0-1). |
| E_REB_PCT | character | Estimated share of available rebounds grabbed (0-1). |
| E_TM_TOV_PCT | character | Estimated turnovers as a share of possessions (0-1). |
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
| E_TM_TOV_PCT_RANK | character | Rank by estimated turnover percentage among the rows of this table (1 = lowest). |
| E_PACE_RANK | character | Rank by estimated pace among the rows of this table (1 = highest). |

A named list of tibbles: `TeamGameLog`.

**TeamGameLog**

|           |           |                                          |
|-----------|-----------|------------------------------------------|
| col_name  | types     | description                              |
| Team_ID   | character | Unique team identifier.                  |
| Game_ID   | character | Unique game identifier.                  |
| GAME_DATE | character | Game date (YYYY-MM-DD).                  |
| MATCHUP   | character | Matchup.                                 |
| WL        | character | Wl.                                      |
| W         | character | Wins.                                    |
| L         | character | Losses.                                  |
| W_PCT     | character | Winning percentage (0-1).                |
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

A named list of tibbles: `TeamGameLogs`.

**TeamGameLogs**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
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

A named list of tibbles: `CareerLeadersByTeam`.

**CareerLeadersByTeam**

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
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |

A named list of tibbles: `TeamInfoCommon`, `TeamSeasonRanks`,
`AvailableSeasons`.

**TeamInfoCommon**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_CONFERENCE | character | Conference the team plays in, such as "West". |
| TEAM_DIVISION | character | Division the team plays in, such as "Pacific". |
| TEAM_CODE | character | Team code the site uses, such as "lakers". |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'boston-celtics' / 'celtics'). |
| W | character | Wins. |
| L | character | Losses. |
| PCT | character | Pct. |
| CONF_RANK | character | Team's rank in its conference that season (1 = best record). |
| DIV_RANK | character | Team's rank in its division that season (1 = best record). |
| MIN_YEAR | character | First season of the team. |
| MAX_YEAR | character | Latest season of the team. |

**TeamSeasonRanks**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('00' = NBA, '20' = G League, '15' = Summer League). |
| SEASON_ID | character | Unique season identifier. |
| TEAM_ID | character | Unique team identifier. |
| PTS_RANK | character | Team's league rank by points per game (1 = most). |
| PTS_PG | character | Points scored per game. |
| REB_RANK | character | Team's league rank by rebounds per game (1 = most). |
| REB_PG | character | Rebounds per game. |
| AST_RANK | character | Team's league rank by assists per game (1 = most). |
| AST_PG | character | Assists per game. |
| OPP_PTS_RANK | character | Team's league rank by points allowed per game (1 = fewest). |
| OPP_PTS_PG | character | Points allowed per game. |

**AvailableSeasons**

|           |           |                           |
|-----------|-----------|---------------------------|
| col_name  | types     | description               |
| SEASON_ID | character | Unique season identifier. |

A named list of tibbles: `OverallTeamPlayerOnOffDetails`,
`PlayersOnCourtTeamPlayerOnOffDetails`,
`PlayersOffCourtTeamPlayerOnOffDetails`.

**OverallTeamPlayerOnOffDetails**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| GROUP_VALUE | character | Season the row covers, such as "2023-24". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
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

**PlayersOnCourtTeamPlayerOnOffDetails**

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

**PlayersOffCourtTeamPlayerOnOffDetails**

Same columns as the **PlayersOnCourtTeamPlayerOnOffDetails** table
above.

A named list of tibbles: `OverallTeamPlayerOnOffSummary`,
`PlayersOnCourtTeamPlayerOnOffSummary`,
`PlayersOffCourtTeamPlayerOnOffSummary`.

**OverallTeamPlayerOnOffSummary**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| GROUP_VALUE | character | Season the row covers, such as "2023-24". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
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

**PlayersOnCourtTeamPlayerOnOffSummary**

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
| MIN | character | Minutes played. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| OFF_RATING | character | Offensive rating (points produced per 100 possessions). |
| DEF_RATING | character | Defensive rating (points allowed per 100 possessions). |
| NET_RATING | character | Net rating (off rating - def rating). |

**PlayersOffCourtTeamPlayerOnOffSummary**

Same columns as the **PlayersOnCourtTeamPlayerOnOffSummary** table
above.

A named list of tibbles: `TeamOverall`, `PlayersSeasonTotals`.

**TeamOverall**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| GROUP_VALUE | character | Season the row covers, such as "2023-24". |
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

**PlayersSeasonTotals**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Players". |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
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

A named list of tibbles: `TeamStats`.

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| YEAR | character | 4-digit year. |
| GP | character | Games played. |
| WINS | character | Total wins. |
| LOSSES | character | Total losses. |
| WIN_PCT | character | Win percentage (0-1 decimal). |
| CONF_RANK | character | Team's rank in its conference that season (1 = best record). |
| DIV_RANK | character | Team's rank in its division that season (1 = best record). |
| PO_WINS | character | Playoff games won that season. |
| PO_LOSSES | character | Playoff losses. |
| CONF_COUNT | character | Number of teams in the conference that season. |
| DIV_COUNT | character | Number of teams in the division that season. |
| NBA_FINALS_APPEARANCE | character | League finals result: "LEAGUE CHAMPION", "FINALS APPEARANCE" or "N/A". |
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
| PTS_RANK | character | Team's league rank by points that season (1 = most). |

A named list of tibbles: `Overall`, `vsPlayerOverall`, `OnOffCourt`,
`ShotDistanceOverall`, `ShotDistanceOnCourt`, `ShotDistanceOffCourt`,
`ShotAreaOverall`, `ShotAreaOnCourt`, `ShotAreaOffCourt`.

**Overall**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| GROUP_VALUE | character | Name of the team the row covers. |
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

**vsPlayerOverall**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| GROUP_VALUE | character | Name of the opposing player. |
| PLAYER_ID | character | Unique player identifier. |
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
| L_RANK | character | Rank by losses among the rows of this table. |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table. |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table. |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table. |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |
| NBA_FANTASY_PTS_RANK | character | Rank by NBA fantasy points among the rows of this table (1 = most). |
| DD2_RANK | character | Rank by double-doubles among the rows of this table (1 = most). |
| TD3_RANK | character | Rank by triple-doubles among the rows of this table (1 = most). |
| WNBA_FANTASY_PTS_RANK | character | Rank by WNBA fantasy points among the rows of this table (1 = most). |

**OnOffCourt**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split the table holds. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| VS_PLAYER_ID | character | Id of the opposing player the split is measured against. |
| VS_PLAYER_NAME | character | Name of the opposing player the split is measured against. |
| COURT_STATUS | character | Whether the opposing player was on or off the court for the row. |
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

**ShotDistanceOverall**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Shot Distance (5ft)". |
| GROUP_VALUE | character | Shot distance range, such as "Less Than 5 ft." or "5-9 ft.". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotDistanceOnCourt**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split the table holds. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| VS_PLAYER_ID | character | Id of the opposing player the split is measured against. |
| VS_PLAYER_NAME | character | Name of the opposing player the split is measured against. |
| COURT_STATUS | character | Whether the opposing player was on or off the court for the row. |
| GROUP_VALUE | character | Shot distance range, such as "Less Than 5 ft." or "5-9 ft.". |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotDistanceOffCourt**

Same columns as the **ShotDistanceOnCourt** table above.

**ShotAreaOverall**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Shot Area". |
| GROUP_VALUE | character | Shot area, such as "Restricted Area" or "Mid-Range". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotAreaOnCourt**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split the table holds. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| VS_PLAYER_ID | character | Id of the opposing player the split is measured against. |
| VS_PLAYER_NAME | character | Name of the opposing player the split is measured against. |
| COURT_STATUS | character | Whether the opposing player was on or off the court for the row. |
| GROUP_VALUE | character | Shot area, such as "Restricted Area" or "Mid-Range". |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |

**ShotAreaOffCourt**

Same columns as the **ShotAreaOnCourt** table above.

A named list of tibbles: `PlayersVsPlayers`, `TeamPlayersVsPlayersOn`,
`TeamPlayersVsPlayersOff`, `TeamVsPlayers`, `TeamVsPlayersOff`.

**PlayersVsPlayers**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split the table holds. |
| TITLE_DESCRIPTION | character | Heading the league site gives the table's rows. |
| DESCRIPTION | character | Long-form description text. |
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

**TeamPlayersVsPlayersOn**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split the table holds. |
| TITLE_DESCRIPTION | character | Heading the league site gives the table's rows. |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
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

**TeamPlayersVsPlayersOff**

Same columns as the **TeamPlayersVsPlayersOn** table above.

**TeamVsPlayers**

Same columns as the **PlayersVsPlayers** table above.

**TeamVsPlayersOff**

Same columns as the **PlayersVsPlayers** table above.

A named list of tibbles: `TeamGameStreakFinderParametersResults`.

**TeamGameStreakFinderParametersResults**

|              |           |                                                 |
|--------------|-----------|-------------------------------------------------|
| col_name     | types     | description                                     |
| TEAM_NAME    | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ID      | character | Unique team identifier.                         |
| GAMESTREAK   | character | Length of the streak, in games.                 |
| STARTDATE    | character | Date the streak began.                          |
| ENDDATE      | character | Date of the last game in the streak.            |
| ACTIVESTREAK | character | 1 when the streak is still active, otherwise 0. |
| NUMSEASONS   | character | Number of seasons the streak spans.             |
| LASTSEASON   | character | Season of the last game in the streak.          |
| FIRSTSEASON  | character | Season the streak began.                        |
| ABBREVIATION | character | Short abbreviation.                             |

## Details

     nba_teams()

     nba_teamdetails(team_id = '1610612749')

[Team Estimated
Metrics](https://www.nba.com/stats/teams/estimated-advanced)

     nba_teamestimatedmetrics()

[Teams Game Log](https://www.nba.com/stats/team/1610612749/boxscores)

     nba_teamgamelog(team_id = '1610612749')

[Teams Game Log](https://www.nba.com/stats/team/1610612749/boxscores)

     nba_teamgamelogs(team_id = '1610612749')

     nba_teamhistoricalleaders(team_id = '1610612749')

     nba_teaminfocommon(team_id = '1610612749')

     nba_teamplayeronoffdetails(team_id = '1610612749')

     nba_teamplayeronoffsummary(team_id = '1610612749')

     nba_teamplayerdashboard(team_id = '1610612749')

[Team Year by Year
Stats](https://www.nba.com/stats/team/1610612756/seasons)

     nba_teamyearbyyearstats(team_id = '1610612749')

     nba_teamvsplayer(team_id = '1610612749', vs_player_id = '2544')

     nba_teamandplayersvsplayers(
       team_id = '1610612739',
       vs_team_id = '1610612765',
       player_id1 = '202681', player_id2 = '203078',
       player_id3 = '203507', player_id4 = '201567',
       player_id5 = '203954',
       vs_player_id1 = '201566', vs_player_id2 = '201939',
       vs_player_id3 = '201935', vs_player_id4 = '201142',
       vs_player_id5 = '203076',
       season = '2019-20')

     nba_teamgamestreakfinder()

## See also

Other NBA Team Functions:
[`nba_leaguedashoppptshot()`](https://hoopR.sportsdataverse.org/reference/nba_leaguedashoppptshot.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md)

Other NBA Game Finder Functions:
[`nba_leaguegamelog()`](https://hoopR.sportsdataverse.org/reference/nba_iststandings.md),
[`nba_playerindex()`](https://hoopR.sportsdataverse.org/reference/nba_infographicfanduelplayer.md)

## Author

Saiem Gilani
