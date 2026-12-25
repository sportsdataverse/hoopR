# **Get NBA Stats API Draft Board**

**Get NBA Stats API Draft Board**

**Get NBA Stats API Draft Board**

**Get NBA Stats API Draft Combine Stats**

**Get NBA Stats API Draft Combine Stats**

**Get NBA Stats API Draft Combine Drill Results**

**Get NBA Stats API Draft Combine Non-Stationary Shooting**

**Get NBA Stats API Draft Combine Player Anthropological Measurements**

**Get NBA Stats API Draft Combine - Spot Shooting**

**Get NBA Stats API Draft History**

## Usage

``` r
nba_draftboard(season = most_recent_nba_season() - 1, ...)

nba_draftcombinestats(
  league_id = "00",
  season_year = most_recent_nba_season() - 1,
  ...
)

nba_draftcombinedrillresults(
  league_id = "00",
  season_year = most_recent_nba_season() - 1,
  ...
)

nba_draftcombinenonstationaryshooting(
  league_id = "00",
  season_year = most_recent_nba_season() - 1,
  ...
)

nba_draftcombineplayeranthro(
  league_id = "00",
  season_year = most_recent_nba_season() - 1,
  ...
)

nba_draftcombinespotshooting(
  league_id = "00",
  season_year = most_recent_nba_season() - 1,
  ...
)

nba_drafthistory(
  league_id = "00",
  college = "",
  overall_pick = "",
  round_pick = "",
  round_num = "",
  season = most_recent_nba_season() - 1,
  team_id = "",
  top_x = "",
  ...
)
```

## Arguments

- season:

  season

- ...:

  Additional arguments passed to an underlying function like httr.

- league_id:

  league_id

- season_year:

  season_year

- college:

  college

- overall_pick:

  overall_pick

- round_pick:

  round_pick

- round_num:

  round_num

- team_id:

  team_id

- top_x:

  top_x

## Value

A named list of tibbles: `Picks`, `TeamsWithoutPicks`, `LiveDetails`.

**Picks**

|  |  |  |
|----|----|----|
| col_name | types | description |
| pick_number | integer | Pick number. |
| pick_details | character | Pick details. |
| team_id | integer | Unique team identifier. |
| team_type | character | Team type. |
| team_season | integer | Team season. |
| team_team_id | integer | Unique identifier for team team. |
| team_permalink | character | Team permalink. |
| team_app_url | character | URL for team app. |
| team_trade_details | list | Team trade details. |
| team_team_name | character | Team team name. |
| team_team_abbr | character | Team team abbr. |
| team_picked_first_round | logical | Team picked first round. |
| team_picked_second_round | logical | Team picked second round. |
| team_team_record_season | character | Team team record season. |
| team_team_record_wins_and_losses | character | Team team record wins and losses. |
| team_team_record_season_finish | character | Team team record season finish. |
| team_team_record_playoffs_finish | character | Team team record playoffs finish. |
| prospect_id | integer | Unique identifier for prospect. |
| prospect_type | character | Prospect type. |
| prospect_season | integer | Prospect season. |
| prospect_display_name | character | Prospect display name. |
| prospect_first_name | character | Prospect first name. |
| prospect_last_name | character | Prospect last name. |
| prospect_permalink | character | Prospect permalink. |
| prospect_app_url | character | URL for prospect app. |
| prospect_position | character | Prospect position. |
| prospect_weight_lbs | integer | Prospect weight lbs. |
| prospect_school | character | Prospect school. |
| prospect_status | character | Prospect status. |
| prospect_birthday | character | Prospect birthday. |
| prospect_country | character | Prospect country. |
| prospect_trade_details | list | Prospect trade details. |
| prospect_height_feet_and_inches | character | Prospect height feet and inches. |
| prospect_height_inches_only | integer | Prospect height inches only. |

**TeamsWithoutPicks**

|  |  |  |
|----|----|----|
| col_name | types | description |
| id | integer | Id. |
| type | character | Record type / category. |
| season | integer | Season identifier (4-digit year or 'YYYY-YY' string). |
| team_id | integer | Unique team identifier. |
| team_record | data.frame | Team record string (e.g. '8-3' or '8-3 Overall'). |
| permalink | character | Permalink. |
| app_url | character | URL for app. |
| trade_details | list | Trade details. |
| team_name | character | Full team display name (e.g. 'Boston Celtics'). |
| team_abbr | character | Team abbr. |
| picked_second_round | logical | Picked second round. |
| picked_first_round | logical | Picked first round. |

**LiveDetails**

|                                |         |                                 |
|--------------------------------|---------|---------------------------------|
| col_name                       | types   | description                     |
| is_draft_live                  | logical | Is draft live.                  |
| live_draft_current_pick_number | numeric | Live draft current pick number. |

A named list of tibbles: `DraftCombineStats`.

**DraftCombineStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| PLAYER_NAME | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT_WO_SHOES | character | Height without shoes, in inches. |
| HEIGHT_WO_SHOES_FT_IN | character | Height without shoes as text in feet and inches, such as 6' 3.25”. |
| HEIGHT_W_SHOES | character | Height in shoes, in inches. |
| HEIGHT_W_SHOES_FT_IN | character | Height in shoes as text in feet and inches, such as 6' 4.50”. |
| WEIGHT | character | Player weight in pounds. |
| WINGSPAN | character | Wingspan, in inches. |
| WINGSPAN_FT_IN | character | Wingspan as text in feet and inches, such as 6' 9.25”. |
| STANDING_REACH | character | Standing reach, in inches. |
| STANDING_REACH_FT_IN | character | Standing reach as text in feet and inches, such as 8' 5.00”. |
| BODY_FAT_PCT | character | Body fat percentage. |
| HAND_LENGTH | character | Hand length, in inches. |
| HAND_WIDTH | character | Hand width, in inches. |
| STANDING_VERTICAL_LEAP | character | Vertical leap from a standstill, in inches. |
| MAX_VERTICAL_LEAP | character | Vertical leap with a running start, in inches. |
| LANE_AGILITY_TIME | character | Time in the lane agility drill, in seconds. |
| MODIFIED_LANE_AGILITY_TIME | character | Time in the modified lane agility drill (the shuttle run), in seconds. |
| THREE_QUARTER_SPRINT | character | Time in the three-quarter-court sprint, in seconds. |
| BENCH_PRESS | character | Bench press repetitions. |
| SPOT_FIFTEEN_CORNER_LEFT | character | Spot-up shooting from 15 feet, left corner, as made-attempted. |
| SPOT_FIFTEEN_BREAK_LEFT | character | Spot-up shooting from 15 feet, left wing, as made-attempted. |
| SPOT_FIFTEEN_TOP_KEY | character | Spot-up shooting from 15 feet, top of the key, as made-attempted. |
| SPOT_FIFTEEN_BREAK_RIGHT | character | Spot-up shooting from 15 feet, right wing, as made-attempted. |
| SPOT_FIFTEEN_CORNER_RIGHT | character | Spot-up shooting from 15 feet, right corner, as made-attempted. |
| SPOT_COLLEGE_CORNER_LEFT | character | Spot-up shooting from the college three-point line, left corner, as made-attempted. |
| SPOT_COLLEGE_BREAK_LEFT | character | Spot-up shooting from the college three-point line, left wing, as made-attempted. |
| SPOT_COLLEGE_TOP_KEY | character | Spot-up shooting from the college three-point line, top of the key, as made-attempted. |
| SPOT_COLLEGE_BREAK_RIGHT | character | Spot-up shooting from the college three-point line, right wing, as made-attempted. |
| SPOT_COLLEGE_CORNER_RIGHT | character | Spot-up shooting from the college three-point line, right corner, as made-attempted. |
| SPOT_NBA_CORNER_LEFT | character | Spot-up shooting from the NBA three-point line, left corner, as made-attempted. |
| SPOT_NBA_BREAK_LEFT | character | Spot-up shooting from the NBA three-point line, left wing, as made-attempted. |
| SPOT_NBA_TOP_KEY | character | Spot-up shooting from the NBA three-point line, top of the key, as made-attempted. |
| SPOT_NBA_BREAK_RIGHT | character | Spot-up shooting from the NBA three-point line, right wing, as made-attempted. |
| SPOT_NBA_CORNER_RIGHT | character | Spot-up shooting from the NBA three-point line, right corner, as made-attempted. |
| OFF_DRIB_FIFTEEN_BREAK_LEFT | character | Shooting off the dribble from 15 feet, left wing, as made-attempted. |
| OFF_DRIB_FIFTEEN_TOP_KEY | character | Shooting off the dribble from 15 feet, top of the key, as made-attempted. |
| OFF_DRIB_FIFTEEN_BREAK_RIGHT | character | Shooting off the dribble from 15 feet, right wing, as made-attempted. |
| OFF_DRIB_COLLEGE_BREAK_LEFT | character | Shooting off the dribble from the college three-point line, left wing, as made-attempted. |
| OFF_DRIB_COLLEGE_TOP_KEY | character | Shooting off the dribble from the college three-point line, top of the key, as made-attempted. |
| OFF_DRIB_COLLEGE_BREAK_RIGHT | character | Shooting off the dribble from the college three-point line, right wing, as made-attempted. |
| ON_MOVE_FIFTEEN | character | Shooting on the move from 15 feet, as made-attempted, such as "9-25". |
| ON_MOVE_COLLEGE | character | Shooting on the move from the college three-point line, as made-attempted, such as "9-25". |

A named list of tibbles: `Results`.

**Results**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEMP_PLAYER_ID | character | Id the draft combine tables give the player. |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| PLAYER_NAME | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| STANDING_VERTICAL_LEAP | character | Vertical leap from a standstill, in inches. |
| MAX_VERTICAL_LEAP | character | Vertical leap with a running start, in inches. |
| LANE_AGILITY_TIME | character | Time in the lane agility drill, in seconds. |
| MODIFIED_LANE_AGILITY_TIME | character | Time in the modified lane agility drill (the shuttle run), in seconds. |
| THREE_QUARTER_SPRINT | character | Time in the three-quarter-court sprint, in seconds. |
| BENCH_PRESS | character | Bench press repetitions. |

A named list of tibbles: `Results`.

**Results**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEMP_PLAYER_ID | character | Id the draft combine tables give the player. |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| PLAYER_NAME | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| OFF_DRIB_FIFTEEN_BREAK_LEFT_MADE | character | 15-foot shots made off the dribble from the left wing. |
| OFF_DRIB_FIFTEEN_BREAK_LEFT_ATTEMPT | character | 15-foot shots attempted off the dribble from the left wing. |
| OFF_DRIB_FIFTEEN_BREAK_LEFT_PCT | character | Percentage of 15-foot shots made off the dribble from the left wing (0-1). |
| OFF_DRIB_FIFTEEN_TOP_KEY_MADE | character | 15-foot shots made off the dribble from the top of the key. |
| OFF_DRIB_FIFTEEN_TOP_KEY_ATTEMPT | character | 15-foot shots attempted off the dribble from the top of the key. |
| OFF_DRIB_FIFTEEN_TOP_KEY_PCT | character | Percentage of 15-foot shots made off the dribble from the top of the key (0-1). |
| OFF_DRIB_FIFTEEN_BREAK_RIGHT_MADE | character | 15-foot shots made off the dribble from the right wing. |
| OFF_DRIB_FIFTEEN_BREAK_RIGHT_ATTEMPT | character | 15-foot shots attempted off the dribble from the right wing. |
| OFF_DRIB_FIFTEEN_BREAK_RIGHT_PCT | character | Percentage of 15-foot shots made off the dribble from the right wing (0-1). |
| OFF_DRIB_COLLEGE_BREAK_LEFT_MADE | character | College three-point shots made off the dribble from the left wing. |
| OFF_DRIB_COLLEGE_BREAK_LEFT_ATTEMPT | character | College three-point shots attempted off the dribble from the left wing. |
| OFF_DRIB_COLLEGE_BREAK_LEFT_PCT | character | Percentage of college three-point shots made off the dribble from the left wing (0-1). |
| OFF_DRIB_COLLEGE_TOP_KEY_MADE | character | College three-point shots made off the dribble from the top of the key. |
| OFF_DRIB_COLLEGE_TOP_KEY_ATTEMPT | character | College three-point shots attempted off the dribble from the top of the key. |
| OFF_DRIB_COLLEGE_TOP_KEY_PCT | character | Percentage of college three-point shots made off the dribble from the top of the key (0-1). |
| OFF_DRIB_COLLEGE_BREAK_RIGHT_MADE | character | College three-point shots made off the dribble from the right wing. |
| OFF_DRIB_COLLEGE_BREAK_RIGHT_ATTEMPT | character | College three-point shots attempted off the dribble from the right wing. |
| OFF_DRIB_COLLEGE_BREAK_RIGHT_PCT | character | Percentage of college three-point shots made off the dribble from the right wing (0-1). |
| ON_MOVE_FIFTEEN_MADE | character | 15-foot shots made on the move. |
| ON_MOVE_FIFTEEN_ATTEMPT | character | 15-foot shots attempted on the move. |
| ON_MOVE_FIFTEEN_PCT | character | Percentage of 15-foot shots made on the move (0-1). |
| ON_MOVE_COLLEGE_MADE | character | College three-point shots made on the move. |
| ON_MOVE_COLLEGE_ATTEMPT | character | College three-point shots attempted on the move. |
| ON_MOVE_COLLEGE_PCT | character | Percentage of college three-point shots made on the move (0-1). |

A named list of tibbles: `Results`.

**Results**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEMP_PLAYER_ID | character | Id the draft combine tables give the player. |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| PLAYER_NAME | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT_WO_SHOES | character | Height without shoes, in inches. |
| HEIGHT_WO_SHOES_FT_IN | character | Height without shoes as text in feet and inches, such as 6' 3.25”. |
| HEIGHT_W_SHOES | character | Height in shoes, in inches. |
| HEIGHT_W_SHOES_FT_IN | character | Height in shoes as text in feet and inches, such as 6' 4.50”. |
| WEIGHT | character | Player weight in pounds. |
| WINGSPAN | character | Wingspan, in inches. |
| WINGSPAN_FT_IN | character | Wingspan as text in feet and inches, such as 6' 9.25”. |
| STANDING_REACH | character | Standing reach, in inches. |
| STANDING_REACH_FT_IN | character | Standing reach as text in feet and inches, such as 8' 5.00”. |
| BODY_FAT_PCT | character | Body fat percentage. |
| HAND_LENGTH | character | Hand length, in inches. |
| HAND_WIDTH | character | Hand width, in inches. |

A named list of tibbles: `Results`.

**Results**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEMP_PLAYER_ID | character | Id the draft combine tables give the player. |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| PLAYER_NAME | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| FIFTEEN_CORNER_LEFT_MADE | character | 15-foot shots made from the left corner in the spot-up shooting drill. |
| FIFTEEN_CORNER_LEFT_ATTEMPT | character | 15-foot shots attempted from the left corner in the spot-up shooting drill. |
| FIFTEEN_CORNER_LEFT_PCT | character | Percentage of 15-foot shots made from the left corner in the spot-up shooting drill (0-1). |
| FIFTEEN_BREAK_LEFT_MADE | character | 15-foot shots made from the left wing in the spot-up shooting drill. |
| FIFTEEN_BREAK_LEFT_ATTEMPT | character | 15-foot shots attempted from the left wing in the spot-up shooting drill. |
| FIFTEEN_BREAK_LEFT_PCT | character | Percentage of 15-foot shots made from the left wing in the spot-up shooting drill (0-1). |
| FIFTEEN_TOP_KEY_MADE | character | 15-foot shots made from the top of the key in the spot-up shooting drill. |
| FIFTEEN_TOP_KEY_ATTEMPT | character | 15-foot shots attempted from the top of the key in the spot-up shooting drill. |
| FIFTEEN_TOP_KEY_PCT | character | Percentage of 15-foot shots made from the top of the key in the spot-up shooting drill (0-1). |
| FIFTEEN_BREAK_RIGHT_MADE | character | 15-foot shots made from the right wing in the spot-up shooting drill. |
| FIFTEEN_BREAK_RIGHT_ATTEMPT | character | 15-foot shots attempted from the right wing in the spot-up shooting drill. |
| FIFTEEN_BREAK_RIGHT_PCT | character | Percentage of 15-foot shots made from the right wing in the spot-up shooting drill (0-1). |
| FIFTEEN_CORNER_RIGHT_MADE | character | 15-foot shots made from the right corner in the spot-up shooting drill. |
| FIFTEEN_CORNER_RIGHT_ATTEMPT | character | 15-foot shots attempted from the right corner in the spot-up shooting drill. |
| FIFTEEN_CORNER_RIGHT_PCT | character | Percentage of 15-foot shots made from the right corner in the spot-up shooting drill (0-1). |
| COLLEGE_CORNER_LEFT_MADE | character | College three-point shots made from the left corner in the spot-up shooting drill. |
| COLLEGE_CORNER_LEFT_ATTEMPT | character | College three-point shots attempted from the left corner in the spot-up shooting drill. |
| COLLEGE_CORNER_LEFT_PCT | character | Percentage of college three-point shots made from the left corner in the spot-up shooting drill (0-1). |
| COLLEGE_BREAK_LEFT_MADE | character | College three-point shots made from the left wing in the spot-up shooting drill. |
| COLLEGE_BREAK_LEFT_ATTEMPT | character | College three-point shots attempted from the left wing in the spot-up shooting drill. |
| COLLEGE_BREAK_LEFT_PCT | character | Percentage of college three-point shots made from the left wing in the spot-up shooting drill (0-1). |
| COLLEGE_TOP_KEY_MADE | character | College three-point shots made from the top of the key in the spot-up shooting drill. |
| COLLEGE_TOP_KEY_ATTEMPT | character | College three-point shots attempted from the top of the key in the spot-up shooting drill. |
| COLLEGE_TOP_KEY_PCT | character | Percentage of college three-point shots made from the top of the key in the spot-up shooting drill (0-1). |
| COLLEGE_BREAK_RIGHT_MADE | character | College three-point shots made from the right wing in the spot-up shooting drill. |
| COLLEGE_BREAK_RIGHT_ATTEMPT | character | College three-point shots attempted from the right wing in the spot-up shooting drill. |
| COLLEGE_BREAK_RIGHT_PCT | character | Percentage of college three-point shots made from the right wing in the spot-up shooting drill (0-1). |
| COLLEGE_CORNER_RIGHT_MADE | character | College three-point shots made from the right corner in the spot-up shooting drill. |
| COLLEGE_CORNER_RIGHT_ATTEMPT | character | College three-point shots attempted from the right corner in the spot-up shooting drill. |
| COLLEGE_CORNER_RIGHT_PCT | character | Percentage of college three-point shots made from the right corner in the spot-up shooting drill (0-1). |
| NBA_CORNER_LEFT_MADE | character | NBA three-point shots made from the left corner in the spot-up shooting drill. |
| NBA_CORNER_LEFT_ATTEMPT | character | NBA three-point shots attempted from the left corner in the spot-up shooting drill. |
| NBA_CORNER_LEFT_PCT | character | Percentage of NBA three-point shots made from the left corner in the spot-up shooting drill (0-1). |
| NBA_BREAK_LEFT_MADE | character | NBA three-point shots made from the left wing in the spot-up shooting drill. |
| NBA_BREAK_LEFT_ATTEMPT | character | NBA three-point shots attempted from the left wing in the spot-up shooting drill. |
| NBA_BREAK_LEFT_PCT | character | Percentage of NBA three-point shots made from the left wing in the spot-up shooting drill (0-1). |
| NBA_TOP_KEY_MADE | character | NBA three-point shots made from the top of the key in the spot-up shooting drill. |
| NBA_TOP_KEY_ATTEMPT | character | NBA three-point shots attempted from the top of the key in the spot-up shooting drill. |
| NBA_TOP_KEY_PCT | character | Percentage of NBA three-point shots made from the top of the key in the spot-up shooting drill (0-1). |
| NBA_BREAK_RIGHT_MADE | character | NBA three-point shots made from the right wing in the spot-up shooting drill. |
| NBA_BREAK_RIGHT_ATTEMPT | character | NBA three-point shots attempted from the right wing in the spot-up shooting drill. |
| NBA_BREAK_RIGHT_PCT | character | Percentage of NBA three-point shots made from the right wing in the spot-up shooting drill (0-1). |
| NBA_CORNER_RIGHT_MADE | character | NBA three-point shots made from the right corner in the spot-up shooting drill. |
| NBA_CORNER_RIGHT_ATTEMPT | character | NBA three-point shots attempted from the right corner in the spot-up shooting drill. |
| NBA_CORNER_RIGHT_PCT | character | Percentage of NBA three-point shots made from the right corner in the spot-up shooting drill (0-1). |

A named list of tibbles: `DraftHistory`.

**DraftHistory**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| PLAYER_NAME | character | Player name. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| ROUND_NUMBER | character | Numeric round. |
| ROUND_PICK | character | Pick within the round. |
| OVERALL_PICK | character | Pick in the whole draft. |
| DRAFT_TYPE | character | Kind of draft, such as "Draft". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Boston'). |
| TEAM_NAME | character | Full team display name (e.g. 'Boston Celtics'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'BOS'). |
| ORGANIZATION | character | College, club or team the player was drafted from. |
| ORGANIZATION_TYPE | character | Kind of organization the player was drafted from, such as "College/University" or "Other Team/Club". |
| PLAYER_PROFILE_FLAG | character | 1 when the player has a profile page on the league site, otherwise 0. |

## Details

      nba_draftboard(season = most_recent_nba_season() - 1)

     nba_draftcombinestats(season_year = most_recent_nba_season() - 1)

[Draft Combine](https://www.nba.com/stats/draft/combine)

     nba_draftcombinedrillresults(season_year = most_recent_nba_season() - 1)

[Draft Combine Non-stationary
Shooting](https://www.nba.com/stats/draft/combine-non-stationary)

     nba_draftcombinenonstationaryshooting(season_year = most_recent_nba_season() - 1)

[Draft Combine Player Anthro](https://www.nba.com/stats/draft/combine)

     nba_draftcombineplayeranthro(season_year = most_recent_nba_season() - 1)

[Draft Combine Spot
Shooting](https://www.nba.com/stats/draft/combine-spot-up)

     nba_draftcombinespotshooting(season_year = most_recent_nba_season() - 1)

[Draft History](https://www.nba.com/stats/draft/history)

     nba_drafthistory(season = most_recent_nba_season() - 1)

## Author

Saiem Gilani
