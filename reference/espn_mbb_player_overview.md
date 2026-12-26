# **Get ESPN Women's College Basketball Athlete Overview**

**Get ESPN Women's College Basketball Athlete Overview**

**Get ESPN Women's College Basketball Athlete Overview**

**Get ESPN Women's College Basketball Athlete Stats**

**Get ESPN Women's College Basketball Athlete Gamelog**

**Get ESPN Women's College Basketball Athlete Splits**

**Get ESPN Women's College Basketball Athlete Eventlog**

**Get ESPN Women's College Basketball Athlete Statisticslog**

**Get ESPN NBA Athlete Overview**

**Get ESPN NBA Athlete Overview**

**Get ESPN NBA Athlete Stats**

**Get ESPN NBA Athlete Gamelog**

**Get ESPN NBA Athlete Splits**

**Get ESPN NBA Athlete Eventlog**

**Get ESPN NBA Athlete Statisticslog**

## Usage

``` r
espn_mbb_player_overview(athlete_id, season = most_recent_mbb_season(), ...)

espn_mbb_player_stats_v3(athlete_id, season = most_recent_mbb_season(), ...)

espn_mbb_player_gamelog(athlete_id, season = most_recent_mbb_season(), ...)

espn_mbb_player_splits(athlete_id, season = most_recent_mbb_season(), ...)

espn_mbb_player_eventlog(athlete_id, season = most_recent_mbb_season(), ...)

espn_mbb_player_statisticslog(
  athlete_id,
  season = most_recent_mbb_season(),
  ...
)

espn_nba_player_overview(athlete_id, season = most_recent_nba_season(), ...)

espn_nba_player_stats_v3(athlete_id, season = most_recent_nba_season(), ...)

espn_nba_player_gamelog(athlete_id, season = most_recent_nba_season(), ...)

espn_nba_player_splits(athlete_id, season = most_recent_nba_season(), ...)

espn_nba_player_eventlog(athlete_id, season = most_recent_nba_season(), ...)

espn_nba_player_statisticslog(
  athlete_id,
  season = most_recent_nba_season(),
  ...
)
```

## Arguments

- athlete_id:

  ESPN athlete identifier (character or numeric).

- season:

  Season year (numeric). Defaults to the most recent MBB season.

- ...:

  Additional arguments; currently unused.

## Value

A named list of `hoopR_data` tibbles: `Statistics`, `NextGame`,
`Last5Games`, `Headlines`, `FantasyOutlook`.

**Statistics**

|  |  |  |
|----|----|----|
| col_name | types | description |
| split_name | character | What the row covers, such as Regular Season or Career. |
| (statistics) | numeric | One column per statistic ESPN lists, such as `games_played` and `field_goal_pct`. |

**NextGame**

|            |           |                            |
|------------|-----------|----------------------------|
| col_name   | types     | description                |
| id         | character | Id.                        |
| date       | character | Date in YYYY-MM-DD format. |
| name       | character | Display name.              |
| short_name | character | Short display name.        |

**Last5Games**

|  |  |  |
|----|----|----|
| col_name | types | description |
| (game fields) | character | The game, team and opponent columns of the game log, such as `event_id`, `game_date`, `score`, `game_result` and `opponent_display_name`. |
| (statistics) | numeric | One column per statistic ESPN lists, such as `minutes` and `points`. |

**Headlines**

|             |           |                                      |
|-------------|-----------|--------------------------------------|
| col_name    | types     | description                          |
| headline    | character | News headline.                       |
| description | character | Long-form description text.          |
| published   | character | Publication timestamp (ISO 8601).    |
| byline      | character | Author of the story.                 |
| type        | character | Kind of story, such as HeadlineNews. |

**FantasyOutlook**

|  |  |  |
|----|----|----|
| col_name | types | description |
| outlook | character | ESPN fantasy outlook for the season, as text. |
| draft_rank | numeric | ESPN fantasy draft rank. |
| position_rank | numeric | ESPN fantasy rank at the position. |
| percent_owned | numeric | Percent of ESPN fantasy leagues in which the player is rostered. |
| last7_days | numeric | Change in `percent_owned` over the last seven days. |

A named list of tibbles, one per category ESPN sends, under ESPN's name
for it: `Regular Season Averages`, `Regular Season Totals` and
`Regular Season Misc Totals`. Each has one row per season and team
(`season`, `team_id`, `team_slug`, `position`) for the player's whole
career, and one numeric column per statistic; a made-attempted pair is
two columns. The list also keeps the elements `General`, `Offensive`,
`Defensive`, `Rebounding`, `Shooting` and `Misc`, which are empty unless
ESPN sends a category of that name.

A single tibble with one row per game, newest first as ESPN lists them:
the game (`event_id`, `game_date`, `score`, `game_result`), the player's
team (`team_*`), the opponent (`opponent_*`), the part of the season
(`season_type_name`), and one numeric column per statistic, such as
`minutes`, `points` and `field_goals_made`. A made-attempted pair is two
columns. The statistics are the ones ESPN lists for the season.

A single tibble with one row per split: `category` (the kind of split,
such as Month or Opponent), `split_name`, `split_abbreviation`, and one
numeric column per statistic, such as `avg_points`. A made-attempted
pair is two columns.

A `hoopR_data` tibble with one row per event appearance.

|                 |           |                                              |
|-----------------|-----------|----------------------------------------------|
| col_name        | types     | description                                  |
| event_ref       | character | Reference link to the originating event.     |
| competition_ref | character | Link to the competition.                     |
| team_ref        | character | Link to the team the player played for.      |
| statistics_ref  | character | Link to the player's statistics in the game. |
| team_id         | character | ESPN team identifier.                        |
| played          | logical   | Whether the player played in the game.       |

Per-event `statistics.$ref` URLs from the ESPN core-v2 API are returned
as the character column `statistics_ref` and are NOT resolved.
Similarly, `event_ref`, `competition_ref`, and `team_ref` are returned
as character columns.

A `hoopR_data` tibble with one row per statistics entry.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season year (4 digits). |
| type | character | `total` for the whole season, `team` for the part played with one team. |
| team_id | character | ESPN team identifier; `NA` on a `total` row. |
| statistics_ref | character | Link to the statistics. |

The player's whole career, whatever the `season`: each season has a
`total` row and one row per team played for. `statistics_ref` is a link
to the statistics, which are not fetched.

A named list of `hoopR_data` tibbles: `Statistics`, `NextGame`,
`Last5Games`, `Headlines`, `FantasyOutlook`.

**Statistics**

|  |  |  |
|----|----|----|
| col_name | types | description |
| split_name | character | What the row covers, such as Regular Season or Career. |
| (statistics) | numeric | One column per statistic ESPN lists, such as `games_played` and `field_goal_pct`. |

**NextGame**

|            |           |                            |
|------------|-----------|----------------------------|
| col_name   | types     | description                |
| id         | character | Id.                        |
| date       | character | Date in YYYY-MM-DD format. |
| name       | character | Display name.              |
| short_name | character | Short display name.        |

**Last5Games**

|  |  |  |
|----|----|----|
| col_name | types | description |
| (game fields) | character | The game, team and opponent columns of the game log, such as `event_id`, `game_date`, `score`, `game_result` and `opponent_display_name`. |
| (statistics) | numeric | One column per statistic ESPN lists, such as `minutes` and `points`. |

**Headlines**

|             |           |                                      |
|-------------|-----------|--------------------------------------|
| col_name    | types     | description                          |
| headline    | character | News headline.                       |
| description | character | Long-form description text.          |
| published   | character | Publication timestamp (ISO 8601).    |
| byline      | character | Author of the story.                 |
| type        | character | Kind of story, such as HeadlineNews. |

**FantasyOutlook**

|  |  |  |
|----|----|----|
| col_name | types | description |
| outlook | character | ESPN fantasy outlook for the season, as text. |
| draft_rank | numeric | ESPN fantasy draft rank. |
| position_rank | numeric | ESPN fantasy rank at the position. |
| percent_owned | numeric | Percent of ESPN fantasy leagues in which the player is rostered. |
| last7_days | numeric | Change in `percent_owned` over the last seven days. |

A named list of tibbles, one per category ESPN sends, under ESPN's name
for it: `Regular Season Averages`, `Regular Season Totals` and
`Regular Season Misc Totals`. Each has one row per season and team
(`season`, `team_id`, `team_slug`, `position`) for the player's whole
career, and one numeric column per statistic; a made-attempted pair is
two columns. The list also keeps the elements `General`, `Offensive`,
`Defensive`, `Rebounding`, `Shooting` and `Misc`, which are empty unless
ESPN sends a category of that name.

A single tibble with one row per game, newest first as ESPN lists them:
the game (`event_id`, `game_date`, `score`, `game_result`), the player's
team (`team_*`), the opponent (`opponent_*`), the part of the season
(`season_type_name`), and one numeric column per statistic, such as
`minutes`, `points` and `field_goals_made`. A made-attempted pair is two
columns. The statistics are the ones ESPN lists for the season.

A single tibble with one row per split: `category` (the kind of split,
such as Month or Opponent), `split_name`, `split_abbreviation`, and one
numeric column per statistic, such as `avg_points`. A made-attempted
pair is two columns.

A `hoopR_data` tibble with one row per event appearance.

|                 |           |                                              |
|-----------------|-----------|----------------------------------------------|
| col_name        | types     | description                                  |
| event_ref       | character | Reference link to the originating event.     |
| competition_ref | character | Link to the competition.                     |
| team_ref        | character | Link to the team the player played for.      |
| statistics_ref  | character | Link to the player's statistics in the game. |
| team_id         | character | ESPN team identifier.                        |
| played          | logical   | Whether the player played in the game.       |

Per-event `statistics.$ref` URLs from the ESPN core-v2 API are returned
as the character column `statistics_ref` and are NOT resolved.
Similarly, `event_ref`, `competition_ref`, and `team_ref` are returned
as character columns.

A `hoopR_data` tibble with one row per statistics entry.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season year (4 digits). |
| type | character | `total` for the whole season, `team` for the part played with one team. |
| team_id | character | ESPN team identifier; `NA` on a `total` row. |
| statistics_ref | character | Link to the statistics. |

The player's whole career, whatever the `season`: each season has a
`total` row and one row per team played for. `statistics_ref` is a link
to the statistics, which are not fetched.

## See also

[family_espn_mbb](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md)
lists every function in this family.

[family_espn_nba](https://hoopR.sportsdataverse.org/reference/family_espn_nba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_mbb_player_overview(athlete_id = "4593919", season = 2025)
#> $Statistics
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Overview Statistics from ESPN.com ──────
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 3 × 13
#>   split_name games_played avg_minutes field_goal_pct three_point_field_goal_pct
#>   <chr>             <dbl>       <dbl>          <dbl>                      <dbl>
#> 1 2021-22              25        22.1           44.9                       32  
#> 2 2020-21              21        24.8           37.4                       14.3
#> 3 2019-20              29        13             42.7                        5.9
#> # ℹ 8 more variables: free_throw_pct <dbl>, avg_rebounds <dbl>,
#> #   avg_assists <dbl>, avg_blocks <dbl>, avg_steals <dbl>, avg_fouls <dbl>,
#> #   avg_turnovers <dbl>, avg_points <dbl>
#> 
#> $NextGame
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Overview NextGame from ESPN.com ────────
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 1 × 4
#>   id        date                          name                        short_name
#>   <chr>     <chr>                         <chr>                       <chr>     
#> 1 401920885 2026-12-31T20:00:00.000+00:00 Jacksonville Dolphins at U… JAX @ UTA 
#> 
#> $Last5Games
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Overview Last5Games from ESPN.com ──────
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 5 × 37
#>   id       week  at_vs game_date score home_team_id away_team_id home_team_score
#>   <chr>    <chr> <chr> <chr>     <chr> <chr>        <chr>        <chr>          
#> 1 4014034… 17    vs    2022-03-… 67-64 309          250          67             
#> 2 4013675… 16    @     2022-02-… 62-52 6            250          62             
#> 3 4013675… 16    @     2022-02-… 59-53 2653         250          59             
#> 4 4013675… 15    vs    2022-02-… 58-49 250          2032         49             
#> 5 4013675… 15    vs    2022-02-… 85-70 250          2031         85             
#> # ℹ 29 more variables: away_team_score <chr>, game_result <chr>,
#> #   league_name <chr>, league_abbreviation <chr>, league_short_name <chr>,
#> #   event_note <chr>, team_id <chr>, team_uid <chr>, team_abbreviation <chr>,
#> #   team_logo <chr>, team_is_all_star <chr>, opponent_id <chr>,
#> #   opponent_uid <chr>, opponent_display_name <chr>,
#> #   opponent_abbreviation <chr>, opponent_logo <chr>, opponent_logo_dark <chr>,
#> #   event_id <chr>, minutes <dbl>, field_goal_pct <dbl>, …
#> 
#> $Headlines
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Overview Headlines from ESPN.com ───────
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 13 × 5
#>    headline                                   description published byline type 
#>    <chr>                                      <chr>       <chr>     <chr>  <chr>
#>  1 Tulsa's Brent Moss released after ICE det… "Tulsa gua… 2026-12-… Myron… Head…
#>  2 How a student petition helped revive Bost… "Boston Co… 2026-12-… J.J. … Story
#>  3 Men's Power Rankings: Kentucky returns, I… "The Wildc… 2026-12-… Jeff … Story
#>  4 Who are the winningest NCAA basketball co… "UConn's G… 2026-12-… Keith… Story
#>  5 Marquette's Nigel James out with right ha… "Marquette… 2026-12-… NA     Head…
#>  6 Texas A&M hiring UConn athletic director … "Texas A&M… 2026-12-… Pete … Head…
#>  7 Villanova's Devin Royal arrested after 14… "Villanova… 2026-12-… Myron… Head…
#>  8 UCLA coach Mick Cronin rips 'discriminato… "UCLA men'… 2026-12-… NA     Head…
#>  9 UConn's Silas Demary Jr. set for hand sur… "UConn gua… 2026-12-… NA     Head…
#> 10 LSU (12-0) beats Louisiana-Lafayette in f… "Playing w… 2026-12-… NA     Head…
#> 11 NCAA says PCSA clears disputed athletes t… "Athletes … 2026-12-… Dan M… Head…
#> 12 Sources: Duke's jersey patch deal believe… "Duke's ne… 2026-12-… Jeff … Head…
#> 13 Brenen Lorient, Javan Buchanan sit out We… "West Virg… 2026-12-… NA     Head…
#> 
#> $FantasyOutlook
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Overview FantasyOutlook from ESPN.com ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
# }
# \donttest{
  espn_mbb_player_stats_v3(athlete_id = "4593919", season = 2025)
#> $`Season Averages`
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 3 × 25
#>   season team_id team_slug       position games_played games_started avg_minutes
#>    <int> <chr>   <chr>           <chr>           <dbl>         <dbl>       <dbl>
#> 1   2020 250     ut-arlington-m… G                  29             2        13  
#> 2   2021 250     ut-arlington-m… G                  21            13        24.8
#> 3   2022 250     ut-arlington-m… G                  25            10        22.1
#> # ℹ 18 more variables: avg_field_goals_made <dbl>,
#> #   avg_field_goals_attempted <dbl>, field_goal_pct <dbl>,
#> #   avg_three_point_field_goals_made <dbl>,
#> #   avg_three_point_field_goals_attempted <dbl>,
#> #   three_point_field_goal_pct <dbl>, avg_free_throws_made <dbl>,
#> #   avg_free_throws_attempted <dbl>, free_throw_pct <dbl>,
#> #   avg_offensive_rebounds <dbl>, avg_defensive_rebounds <dbl>, …
#> 
#> $`Season Totals`
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 3 × 22
#>   season team_id team_slug       position field_goals_made field_goals_attempted
#>    <int> <chr>   <chr>           <chr>               <dbl>                 <dbl>
#> 1   2020 250     ut-arlington-m… G                      32                    75
#> 2   2021 250     ut-arlington-m… G                      55                   147
#> 3   2022 250     ut-arlington-m… G                      83                   185
#> # ℹ 16 more variables: field_goal_pct <dbl>,
#> #   three_point_field_goals_made <dbl>,
#> #   three_point_field_goals_attempted <dbl>, three_point_field_goal_pct <dbl>,
#> #   free_throws_made <dbl>, free_throws_attempted <dbl>, free_throw_pct <dbl>,
#> #   offensive_rebounds <dbl>, defensive_rebounds <dbl>, total_rebounds <dbl>,
#> #   assists <dbl>, blocks <dbl>, steals <dbl>, fouls <dbl>, turnovers <dbl>,
#> #   points <dbl>
#> 
#> $`Season Misc Totals`
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 3 × 15
#>   season team_id team_slug              position double_double triple_double
#>    <int> <chr>   <chr>                  <chr>            <dbl>         <dbl>
#> 1   2020 250     ut-arlington-mavericks G                    0             0
#> 2   2021 250     ut-arlington-mavericks G                    0             0
#> 3   2022 250     ut-arlington-mavericks G                    0             0
#> # ℹ 9 more variables: disqualifications <dbl>, ejections <dbl>,
#> #   technical_fouls <dbl>, flagrant_fouls <dbl>, assist_turnover_ratio <dbl>,
#> #   steal_turnover_ratio <dbl>, rating <dbl>, scoring_efficiency <dbl>,
#> #   shooting_efficiency <dbl>
#> 
#> $General
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
#> $Offensive
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
#> $Defensive
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
#> $Rebounding
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
#> $Shooting
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
#> $Misc
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ───── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
#> 
# }
# \donttest{
  espn_mbb_player_gamelog(athlete_id = "4593919", season = 2025)
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Gamelog from ESPN.com ─── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:27 UTC
#> # A tibble: 0 × 0
# }
# \donttest{
  espn_mbb_player_splits(athlete_id = "4593919", season = 2025)
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Splits from ESPN.com ──── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
# }
# \donttest{
  espn_mbb_player_eventlog(athlete_id = "4593919", season = 2025)
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Eventlog from ESPN.com ── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
# }
# \donttest{
  espn_mbb_player_statisticslog(athlete_id = "4593919", season = 2025)
#> ── ESPN MENS-COLLEGE-BASKETBALL Athlete Statisticslog from ESPN.com ────────────
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 6 × 4
#>   season type  team_id statistics_ref                                           
#>    <int> <chr> <chr>   <chr>                                                    
#> 1   2022 total NA      http://sports.core.api.espn.com/v2/sports/basketball/lea…
#> 2   2022 team  250     http://sports.core.api.espn.com/v2/sports/basketball/lea…
#> 3   2021 total NA      http://sports.core.api.espn.com/v2/sports/basketball/lea…
#> 4   2021 team  250     http://sports.core.api.espn.com/v2/sports/basketball/lea…
#> 5   2020 total NA      http://sports.core.api.espn.com/v2/sports/basketball/lea…
#> 6   2020 team  250     http://sports.core.api.espn.com/v2/sports/basketball/lea…
# }
# \donttest{
  espn_nba_player_overview(athlete_id = "1966", season = 2024)
#> $Statistics
#> ── ESPN NBA Athlete Overview Statistics from ESPN.com ─────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 2 × 13
#>   split_name     games_played avg_minutes field_goal_pct three_point_pct
#>   <chr>                 <dbl>       <dbl>          <dbl>           <dbl>
#> 1 Regular Season           24        32.8           51.4            41.9
#> 2 Career                 1645        37.6           50.7            34.9
#> # ℹ 8 more variables: free_throw_pct <dbl>, avg_rebounds <dbl>,
#> #   avg_assists <dbl>, avg_blocks <dbl>, avg_steals <dbl>, avg_fouls <dbl>,
#> #   avg_turnovers <dbl>, avg_points <dbl>
#> 
#> $NextGame
#> ── ESPN NBA Athlete Overview NextGame from ESPN.com ───────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 1 × 4
#>   id        date                          name                        short_name
#>   <chr>     <chr>                         <chr>                       <chr>     
#> 1 401909099 2026-12-25T22:00:00.000+00:00 Philadelphia 76ers at Los … PHI @ LAL 
#> 
#> $Last5Games
#> ── ESPN NBA Athlete Overview Last5Games from ESPN.com ─────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 5 × 35
#>   id        at_vs game_date      score home_team_id away_team_id home_team_score
#>   <chr>     <chr> <chr>          <chr> <chr>        <chr>        <chr>          
#> 1 401909099 @     2026-12-25T22… 126-… 13           20           104            
#> 2 401910159 @     2026-12-22T00… 107-… 30           20           107            
#> 3 401910131 vs    2026-12-18T00… 111-… 20           6            111            
#> 4 401910106 @     2026-12-15T00… 133-… 19           20           133            
#> 5 401910092 vs    2026-12-13T00… 118-… 20           19           100            
#> # ℹ 28 more variables: away_team_score <chr>, game_result <chr>,
#> #   league_name <chr>, league_abbreviation <chr>, league_short_name <chr>,
#> #   team_id <chr>, team_uid <chr>, team_abbreviation <chr>, team_logo <chr>,
#> #   team_is_all_star <chr>, opponent_id <chr>, opponent_uid <chr>,
#> #   opponent_display_name <chr>, opponent_abbreviation <chr>,
#> #   opponent_logo <chr>, opponent_logo_dark <chr>, event_id <chr>,
#> #   minutes <dbl>, field_goal_pct <dbl>, three_point_pct <dbl>, …
#> 
#> $Headlines
#> ── ESPN NBA Athlete Overview Headlines from ESPN.com ──────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 13 × 5
#>    headline                                   description published byline type 
#>    <chr>                                      <chr>       <chr>     <chr>  <chr>
#>  1 Which NBA father-son duos have the most p… In 2024, B… 2026-12-… Keith… Story
#>  2 Which NBA players have the most triple-do… Russell We… 2026-12-… Keith… Story
#>  3 LeBron James gets mixed reception but ref… LeBron Jam… 2026-12-… Kris … Head…
#>  4 NBA Christmas Day: LeBron James, Victor W… The top fi… 2026-12-… ESPN … Story
#>  5 Bronny James defends LeBron, bests dad in… Bronny Jam… 2026-12-… Dave … Head…
#>  6 Philadelphia 76ers vs. Los Angeles Lakers… Philadelph… 2026-12-… NA     Media
#>  7 LeBron 'ultra proud' of Bronny after Chri… LeBron 'ul… 2026-12-… NA     Media
#>  8 LeBron, Bronny face off for first father-… LeBron, Br… 2026-12-… NA     Media
#>  9 LeBron James rocks the rim with fierce jam LeBron Jam… 2026-12-… NA     Media
#> 10 LeBron welcomed back to L.A. with tribute… LeBron wel… 2026-12-… NA     Media
#> 11 NBA Christmas jerseys: Why they're gone a… For a brie… 2026-12-… Brian… Story
#> 12 NBA on Christmas Day: Key storylines, bol… Here's eve… 2026-12-… NBA I… Story
#> 13 LeBron James dissolving interest in compe… LeBron Jam… 2026-12-… Kris … Head…
#> 
#> $FantasyOutlook
#> ── ESPN NBA Athlete Overview FantasyOutlook from ESPN.com ─────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 1 × 5
#>   outlook                      draft_rank position_rank percent_owned last7_days
#>   <chr>                             <dbl>         <dbl>         <dbl>      <dbl>
#> 1 James willingly accepted a …         38            11          99.2       0.02
#> 
# }
# \donttest{
  espn_nba_player_stats_v3(athlete_id = "1966", season = 2024)
#> $`Regular Season Averages`
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 24 × 25
#>    season team_id team_slug      position games_played games_started avg_minutes
#>     <int> <chr>   <chr>          <chr>           <dbl>         <dbl>       <dbl>
#>  1   2004 5       cleveland-cav… F                  79            79        39.5
#>  2   2005 5       cleveland-cav… F                  80            80        42.4
#>  3   2006 5       cleveland-cav… F                  79            79        42.5
#>  4   2007 5       cleveland-cav… F                  78            78        40.9
#>  5   2008 5       cleveland-cav… F                  75            74        40.4
#>  6   2009 5       cleveland-cav… F                  81            81        37.7
#>  7   2010 5       cleveland-cav… F                  76            76        39  
#>  8   2011 14      miami-heat     F                  79            79        38.8
#>  9   2012 14      miami-heat     F                  62            62        37.5
#> 10   2013 14      miami-heat     F                  76            76        37.9
#> # ℹ 14 more rows
#> # ℹ 18 more variables: avg_field_goals_made <dbl>,
#> #   avg_field_goals_attempted <dbl>, field_goal_pct <dbl>,
#> #   avg_three_point_field_goals_made <dbl>,
#> #   avg_three_point_field_goals_attempted <dbl>,
#> #   three_point_field_goal_pct <dbl>, avg_free_throws_made <dbl>,
#> #   avg_free_throws_attempted <dbl>, free_throw_pct <dbl>, …
#> 
#> $`Regular Season Totals`
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 24 × 22
#>    season team_id team_slug      position field_goals_made field_goals_attempted
#>     <int> <chr>   <chr>          <chr>               <dbl>                 <dbl>
#>  1   2004 5       cleveland-cav… F                     622                  1492
#>  2   2005 5       cleveland-cav… F                     795                  1684
#>  3   2006 5       cleveland-cav… F                     875                  1823
#>  4   2007 5       cleveland-cav… F                     772                  1621
#>  5   2008 5       cleveland-cav… F                     794                  1642
#>  6   2009 5       cleveland-cav… F                     789                  1613
#>  7   2010 5       cleveland-cav… F                     768                  1528
#>  8   2011 14      miami-heat     F                     758                  1485
#>  9   2012 14      miami-heat     F                     621                  1169
#> 10   2013 14      miami-heat     F                     765                  1354
#> # ℹ 14 more rows
#> # ℹ 16 more variables: field_goal_pct <dbl>,
#> #   three_point_field_goals_made <dbl>,
#> #   three_point_field_goals_attempted <dbl>, three_point_field_goal_pct <dbl>,
#> #   free_throws_made <dbl>, free_throws_attempted <dbl>, free_throw_pct <dbl>,
#> #   offensive_rebounds <dbl>, defensive_rebounds <dbl>, total_rebounds <dbl>,
#> #   assists <dbl>, blocks <dbl>, steals <dbl>, fouls <dbl>, turnovers <dbl>, …
#> 
#> $`Regular Season Misc Totals`
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 24 × 14
#>    season team_id team_slug           position double_double triple_double
#>     <int> <chr>   <chr>               <chr>            <dbl>         <dbl>
#>  1   2004 5       cleveland-cavaliers F                   12             0
#>  2   2005 5       cleveland-cavaliers F                   25             4
#>  3   2006 5       cleveland-cavaliers F                   21             5
#>  4   2007 5       cleveland-cavaliers F                   16             1
#>  5   2008 5       cleveland-cavaliers F                   31             7
#>  6   2009 5       cleveland-cavaliers F                   29             7
#>  7   2010 5       cleveland-cavaliers F                   31             4
#>  8   2011 14      miami-heat          F                   31             4
#>  9   2012 14      miami-heat          F                   23             0
#> 10   2013 14      miami-heat          F                   36             4
#> # ℹ 14 more rows
#> # ℹ 8 more variables: disqualifications <dbl>, ejections <dbl>,
#> #   technical_fouls <dbl>, flagrant_fouls <dbl>, assist_turnover_ratio <dbl>,
#> #   steal_turnover_ratio <dbl>, scoring_efficiency <dbl>,
#> #   shooting_efficiency <dbl>
#> 
#> $General
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
#> 
#> $Offensive
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
#> 
#> $Defensive
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
#> 
#> $Rebounding
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
#> 
#> $Shooting
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
#> 
#> $Misc
#> ── ESPN NBA Athlete Stats from ESPN.com ───────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:28 UTC
#> # A tibble: 0 × 0
#> 
# }
# \donttest{
  espn_nba_player_gamelog(athlete_id = "1966", season = 2024)
#> ── ESPN NBA Athlete Gamelog from ESPN.com ─────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:29 UTC
#> # A tibble: 82 × 43
#>    id        at_vs game_date     score home_team_id away_team_id home_team_score
#>    <chr>     <chr> <chr>         <chr> <chr>        <chr>        <chr>          
#>  1 401655085 @     2024-04-30T0… 108-… 7            13           108            
#>  2 401655084 vs    2024-04-28T0… 119-… 13           7            119            
#>  3 401655083 vs    2024-04-26T0… 112-… 13           7            105            
#>  4 401655082 @     2024-04-23T0… 101-… 7            13           101            
#>  5 401654758 @     2024-04-21T0… 114-… 7            13           114            
#>  6 401654655 @     2024-04-16T2… 110-… 3            13           106            
#>  7 401585823 @     2024-04-14T1… 124-… 3            13           108            
#>  8 401585805 @     2024-04-13T0… 123-… 29           13           120            
#>  9 401585783 vs    2024-04-10T0… 134-… 13           9            120            
#> 10 401585755 vs    2024-04-06T1… 116-… 13           5            116            
#> # ℹ 72 more rows
#> # ℹ 36 more variables: away_team_score <chr>, game_result <chr>,
#> #   league_name <chr>, league_abbreviation <chr>, league_short_name <chr>,
#> #   event_note <chr>, team_id <chr>, team_uid <chr>, team_abbreviation <chr>,
#> #   team_logo <chr>, team_is_all_star <chr>, opponent_id <chr>,
#> #   opponent_uid <chr>, opponent_display_name <chr>,
#> #   opponent_abbreviation <chr>, opponent_logo <chr>, …
# }
# \donttest{
  espn_nba_player_splits(athlete_id = "1966", season = 2024)
#> ── ESPN NBA Athlete Splits from ESPN.com ──────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:30 UTC
#> # A tibble: 53 × 23
#>    category split_name     split_abbreviation games_played avg_minutes
#>    <chr>    <chr>          <chr>                     <dbl>       <dbl>
#>  1 split    All Splits     Total                        71        35.3
#>  2 split    Home           Home                         39        34.5
#>  3 split    Road           Road                         32        36.2
#>  4 split    vs. Division   vs. Div.                     15        37.5
#>  5 split    vs. Conference vs. Conf.                    44        35.5
#>  6 split    3+ Days Rest   3+ Days Re                   10        34.7
#>  7 Month    October        October                       4        34  
#>  8 Month    November       November                     15        33.3
#>  9 Month    December       December                     12        35.3
#> 10 Month    January        January                      13        35.9
#> # ℹ 43 more rows
#> # ℹ 18 more variables: avg_field_goals_made <dbl>,
#> #   avg_field_goals_attempted <dbl>, field_goal_pct <dbl>,
#> #   avg_three_point_field_goals_made <dbl>,
#> #   avg_three_point_field_goals_attempted <dbl>,
#> #   three_point_field_goal_pct <dbl>, avg_free_throws_made <dbl>,
#> #   avg_free_throws_attempted <dbl>, free_throw_pct <dbl>, …
# }
# \donttest{
  espn_nba_player_eventlog(athlete_id = "1966", season = 2024)
#> ── ESPN NBA Athlete Eventlog from ESPN.com ────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:30 UTC
#> # A tibble: 85 × 6
#>    event_ref              competition_ref team_ref statistics_ref team_id played
#>    <chr>                  <chr>           <chr>    <chr>          <chr>   <lgl> 
#>  1 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#>  2 http://sports.core.ap… http://sports.… http://… NA             13      FALSE 
#>  3 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#>  4 http://sports.core.ap… http://sports.… http://… NA             13      FALSE 
#>  5 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#>  6 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#>  7 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#>  8 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#>  9 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#> 10 http://sports.core.ap… http://sports.… http://… http://sports… 13      TRUE  
#> # ℹ 75 more rows
# }
# \donttest{
  espn_nba_player_statisticslog(athlete_id = "1966", season = 2024)
#> ── ESPN NBA Athlete Statisticslog from ESPN.com ───────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:20:30 UTC
#> # A tibble: 48 × 4
#>    season type  team_id statistics_ref                                          
#>     <int> <chr> <chr>   <chr>                                                   
#>  1   2027 total NA      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  2   2027 team  20      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  3   2026 total NA      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  4   2026 team  13      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  5   2025 total NA      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  6   2025 team  13      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  7   2024 total NA      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  8   2024 team  13      http://sports.core.api.espn.com/v2/sports/basketball/le…
#>  9   2023 total NA      http://sports.core.api.espn.com/v2/sports/basketball/le…
#> 10   2023 team  13      http://sports.core.api.espn.com/v2/sports/basketball/le…
#> # ℹ 38 more rows
# }
```
