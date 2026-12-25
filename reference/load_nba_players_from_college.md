# **Load men's college seasons linked to the NBA**

`load_nba_players_from_college()` loads one row per NBA person: every
draft pick from 2003 on plus every undrafted player first seen in the
NBA from 2003-04 on, with the ESPN college id where one was found and
NBA regular-season totals. `load_nba_college_seasons()` loads one row
per men's college player and season on ESPN from 2002-03 on, with the
later draft slot and NBA totals where the player is linked.

ESPN hardly covers college basketball in 2002-03 and 2003-04, so those
drafts are mostly unlinked. A college player who was never linked has
missing NBA columns, which is not proof of never having played in the
NBA. Don't train a model on career totals where `first4_complete` is
`FALSE`. The ids are character: use `as.integer(nba_id)` to join
`player_id` in the `load_nba_stats_*()` loaders.

## Usage

``` r
load_nba_players_from_college(..., dbConnection = NULL, tablename = NULL)

load_nba_college_seasons(..., dbConnection = NULL, tablename = NULL)
```

## Source

The `nba_college_to_pro` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_college_to_pro>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- ...:

  Additional arguments passed to an underlying function that writes the
  data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per NBA person
(`load_nba_players_from_college()`). When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| nba_id | character | stats.nba.com player identifier as text; use [`as.integer()`](https://rdrr.io/r/base/integer.html) before joining to the `load_nba_stats_*()` loaders. |
| player_name | character | Player's full name. |
| draft_year | integer | Year of the NBA draft the player was picked in; `NA` if undrafted. |
| draft_round | integer | Draft round; `NA` if undrafted. |
| overall_pick | integer | Overall draft pick; `NA` if undrafted. |
| draft_team | character | Abbreviation of the team that made the pick; `NA` if undrafted. |
| organization | character | College, club or school the player was drafted from, as the NBA lists it. |
| organization_type | character | Kind of organization, e.g. 'College/University', 'Other Team/Club' or 'High School'. |
| country | character | Player's country as stats.nba.com lists it. |
| drafted | logical | `TRUE` if the player was picked in an NBA draft. |
| school | character | College stats.nba.com lists for the player; `NA` for a player who didn't go to one. |
| class_year | integer | Draft year, or for an undrafted player the year before the first NBA season. |
| college_espn_id | character | ESPN college player id as text (espn_id of load_nba_college_seasons); `NA` when not linked. |
| college_match | character | How the college and NBA player were linked: 'espn_id', 'draft_slot', 'name_school', 'name_variant' or 'name_only'; `NA` when not linked. |
| first_college_season | integer | First college season found (END year); `NA` when not linked. |
| last_college_season | integer | Last college season found (END year); `NA` when not linked. |
| college_history_complete | logical | `TRUE` when the first college season found is 2005-06 or later, so earlier ones can't be missing; `NA` when not linked. |
| first_nba_season | integer | First NBA regular season played (END year); `NA` if none. |
| last_nba_season | integer | Last NBA regular season played (END year); `NA` if none. |
| nba_seasons | integer | NBA regular seasons played, through the last finished one. |
| nba_games | integer | NBA regular-season games played. |
| nba_minutes | numeric | NBA regular-season minutes played. |
| nba_war | numeric | Wins above replacement summed over the NBA regular seasons, from load_nba_player_impact. |
| first4_minutes | numeric | NBA regular-season minutes in the four seasons after the class year. |
| first4_war | numeric | Wins above replacement in the four seasons after the class year. |
| best_adj_rapm | numeric | Best single-season adjusted plus-minus (adj_rapm of load_nba_player_impact) with at least 1,000 offensive possessions; `NA` without such a season. |
| first4_complete | logical | `TRUE` when all of the four seasons after the class year have been played. Don't train on career totals where it is `FALSE`. |

A `hoopR_data` tibble with one row per college player and season
(`load_nba_college_seasons()`). When both `dbConnection` and `tablename`
are supplied, the rows are appended to that table and `NULL` is returned
instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| espn_id | character | ESPN college player id as text. |
| college_name | character | Player's name on ESPN's college pages. |
| season | integer | College season END year (2025 for 2024-25). |
| team_id | character | ESPN college team id as text. |
| min | numeric | Minutes the box plus-minus covers; `NA` before 2005-06. |
| box_obpm | numeric | Offensive box plus-minus per 100 possessions, from load_mbb_player_value; `NA` before 2005-06. |
| box_dbpm | numeric | Defensive box plus-minus per 100 possessions, from load_mbb_player_value; `NA` before 2005-06. |
| box_bpm | numeric | Box plus-minus per 100 possessions, from load_mbb_player_value; `NA` before 2005-06. |
| gp | numeric | Games played in the season. |
| mpg | numeric | Minutes per game. |
| college_team | character | College team's full name on ESPN. |
| class_year | integer | Draft year, or for an undrafted player the year before the first NBA season; `NA` when not linked. |
| nba_id | character | stats.nba.com player identifier as text; `NA` when the player isn't linked to an NBA person. |
| drafted | logical | `TRUE` if the player was later picked in an NBA draft; `NA` when not linked. |
| draft_year | integer | Year of the NBA draft the player was picked in; `NA` if undrafted. |
| draft_round | integer | Draft round; `NA` if undrafted. |
| overall_pick | integer | Overall draft pick; `NA` if undrafted. |
| college_match | character | How the college and NBA player were linked: 'espn_id', 'draft_slot', 'name_school', 'name_variant' or 'name_only'; `NA` when not linked. |
| nba_seasons | integer | NBA regular seasons played, through the last finished one. |
| nba_games | integer | NBA regular-season games played. |
| nba_minutes | numeric | NBA regular-season minutes played. |
| nba_war | numeric | Wins above replacement summed over the NBA regular seasons, from load_nba_player_impact. |
| first4_minutes | numeric | NBA regular-season minutes in the four seasons after the class year. |
| first4_war | numeric | Wins above replacement in the four seasons after the class year. |
| first4_complete | logical | `TRUE` when all of the four seasons after the class year have been played. Don't train on career totals where it is `FALSE`. |
| best_adj_rapm | numeric | Best single-season adjusted plus-minus (adj_rapm of load_nba_player_impact) with at least 1,000 offensive possessions; `NA` without such a season. |
| years_before_class | integer | class_year minus season: 0 for the last season before the draft; `NA` when not linked. |

## See also

[`load_mbb_player_value()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
for the college box plus-minus,
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
for the NBA ratings, and the Python twins
`sportsdataverse.nba.load_nba_players_from_college()` /
`load_nba_college_seasons()`.

Other NBA career loader functions:
[`load_nba_best_stretches()`](https://hoopR.sportsdataverse.org/reference/load_nba_best_stretches.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_players_from_college())
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 2,124 × 27
#>    nba_id player_name      draft_year draft_round overall_pick draft_team
#>    <chr>  <chr>                 <int>       <int>        <int> <chr>     
#>  1 2544   LeBron James           2003           1            1 CLE       
#>  2 2545   Darko Milicic          2003           1            2 DET       
#>  3 2546   Carmelo Anthony        2003           1            3 DEN       
#>  4 2547   Chris Bosh             2003           1            4 TOR       
#>  5 2548   Dwyane Wade            2003           1            5 MIA       
#>  6 2549   Chris Kaman            2003           1            6 LAC       
#>  7 2550   Kirk Hinrich           2003           1            7 CHI       
#>  8 2551   T.J. Ford              2003           1            8 MIL       
#>  9 2552   Michael Sweetney       2003           1            9 NYK       
#> 10 2553   Jarvis Hayes           2003           1           10 WAS       
#> # ℹ 2,114 more rows
#> # ℹ 21 more variables: organization <chr>, organization_type <chr>,
#> #   country <chr>, drafted <lgl>, school <chr>, class_year <int>,
#> #   college_espn_id <chr>, college_match <chr>, first_college_season <int>,
#> #   last_college_season <int>, college_history_complete <lgl>,
#> #   first_nba_season <int>, last_nba_season <int>, nba_seasons <int>,
#> #   nba_games <int>, nba_minutes <dbl>, nba_war <dbl>, first4_minutes <dbl>, …
# }
# \donttest{
  try(load_nba_college_seasons())
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 166,078 × 27
#>    espn_id college_name     season team_id   min box_obpm box_dbpm box_bpm    gp
#>    <chr>   <chr>             <int> <chr>   <dbl>    <dbl>    <dbl>   <dbl> <dbl>
#>  1 10974   Tony Skinner       2003 2250       NA       NA       NA      NA    30
#>  2 3539    Blake Stepp        2003 2250       NA       NA       NA      NA    33
#>  3 3546    Kyle Bankhead      2003 2250       NA       NA       NA      NA    32
#>  4 3549    Zach Gourde        2003 2250       NA       NA       NA      NA    33
#>  5 3550    Cory Violette      2003 2250       NA       NA       NA      NA    32
#>  6 6578    Winston Brooks     2003 2250       NA       NA       NA      NA    33
#>  7 6580    Brian Michaelson   2003 2250       NA       NA       NA      NA    14
#>  8 6585    Ronny Turiaf       2003 2250       NA       NA       NA      NA    33
#>  9 8020    Joshua Reisman     2003 2250       NA       NA       NA      NA    30
#> 10 8021    Dustin Villepig…   2003 2250       NA       NA       NA      NA     4
#> # ℹ 166,068 more rows
#> # ℹ 18 more variables: mpg <dbl>, college_team <chr>, class_year <int>,
#> #   nba_id <chr>, drafted <lgl>, draft_year <int>, draft_round <int>,
#> #   overall_pick <int>, college_match <chr>, nba_seasons <int>,
#> #   nba_games <int>, nba_minutes <dbl>, nba_war <dbl>, first4_minutes <dbl>,
#> #   first4_war <dbl>, first4_complete <lgl>, best_adj_rapm <dbl>,
#> #   years_before_class <int>
# }
```
