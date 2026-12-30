# **Load men's college basketball game-by-game opponent adjustments**

Loads the `mbb_team_adjustment_ledger` release: how each game adds up to
a team's season rating in
[`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md).
One row per team per game, with the game's efficiency, the opponent's
season rating, the home edge and the game's own opponent-adjusted
offense, defense and margin (`game_adj_em`). A team's `adj_em` is the
mean of its `game_adj_em`.

Two columns answer different questions. `contribution_em` is the game's
share of `adj_em` (a team's shares add up to it). `loo_influence` is how
far the game moved `adj_em`: the rating minus what it would be without
that game.

The season ratings here (`adj_o`, `adj_d`, `adj_em`) leave out the
preseason prior, like the same columns of
[`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md).
The two agree to about 0.001, except in 2021, when few games linked some
conferences to the rest and they differ by up to 0.03. In the current
season they can also differ when one file was rebuilt after the other. A
team with no schedule link to the other teams is left out of its season.
Ids are integer: `game_id` and `team_id` join
[`load_mbb_team_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md).
[`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
has `team_id` as character.

The files are Parquet, so this function needs the `arrow` package.

## Usage

``` r
load_mbb_team_adjustment_ledger(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `mbb_team_adjustment_ledger` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/mbb_team_adjustment_ledger>,
published by <https://github.com/sportsdataverse/hoopR-mbb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2005 (2004-05). Pass `seasons = TRUE` for
  every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per team per game. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, as the year it ends in (2025 = 2024-25). |
| game_id | integer | ESPN game id. |
| date | Date | Calendar day the game was played (ESPN's `game_date`). |
| team_id | integer | ESPN id of the team this row describes. |
| opp_team_id | integer | ESPN id of its opponent. |
| is_home | logical | `TRUE` when the team is the home side. |
| neutral_site | logical | `TRUE` for a neutral-site game (no home edge). |
| poss | numeric | Possessions in the game (box-score estimate averaged over both teams). |
| off_eff | numeric | Points scored per 100 possessions in the game. |
| def_eff | numeric | Points allowed per 100 possessions in the game. |
| league_avg | numeric | The season's mean `off_eff` over every game row, the ratings' baseline. |
| home_term | numeric | Home edge on the net rating for this row: positive at home, the same amount negative away, 0 at a neutral site. Half of it goes to the offense term and half to the defense term. |
| opp_adj_o | numeric | The opponent's season adjusted offensive efficiency (`adj_o`). |
| opp_adj_d | numeric | The opponent's season adjusted defensive efficiency (`adj_d`). |
| opp_adj_em | numeric | The opponent's season adjusted efficiency margin (`adj_em`). |
| game_adj_o | numeric | The game's adjusted offense: off_eff - (opp_adj_d - league_avg) - home_term / 2. The team's `adj_o` is the mean of these over its games. |
| game_adj_d | numeric | The game's adjusted defense: def_eff - (opp_adj_o - league_avg) + home_term / 2. The team's `adj_d` is the mean of these over its games. |
| game_adj_em | numeric | The game's adjusted margin: game_adj_o - game_adj_d, the same as (off_eff - def_eff) + opp_adj_em - home_term. |
| games | integer | The team's rated games in the season. |
| weight | numeric | The game's weight in the team's season rating: 1 / games. |
| contribution_o | numeric | game_adj_o \* weight: the game's share of `adj_o`. A team's shares add up to it. |
| contribution_d | numeric | game_adj_d \* weight: the game's share of `adj_d`. A team's shares add up to it. |
| contribution_em | numeric | game_adj_em \* weight: the game's share of `adj_em`. A team's shares add up to it. How far the game moved the rating is `loo_influence`. |
| adj_o | numeric | The team's season adjusted offensive efficiency, without the preseason prior. |
| adj_d | numeric | The team's season adjusted defensive efficiency, without the preseason prior (lower is better). |
| adj_em | numeric | adj_o - adj_d: the team's season adjusted efficiency margin. |
| loo_influence | numeric | How far the game moved the team's `adj_em`: `adj_em` minus what it would be if the game had not been played. `NA` for a team whose only game it is. |
| team | character | The team's display name. |
| opponent | character | The opponent's display name. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Examples

``` r
# \donttest{
  try(load_mbb_team_adjustment_ledger(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 5,592 × 29
#>    season   game_id date       team_id opp_team_id is_home neutral_site  poss
#>     <int>     <int> <date>       <int>       <int> <lgl>   <lgl>        <dbl>
#>  1   2027 401925047 2026-11-07     100        2443 FALSE   FALSE         74.9
#>  2   2027 401926141 2026-11-02     101        2565 FALSE   FALSE         72.5
#>  3   2027 401927375 2026-11-19     101        2287 FALSE   FALSE         74.9
#>  4   2027 401909551 2026-11-03     103        2681 TRUE    FALSE         64.7
#>  5   2027 401909552 2026-11-06     103         113 TRUE    TRUE          56.8
#>  6   2027 401909553 2026-11-10     103        2379 TRUE    FALSE         59.6
#>  7   2027 401909554 2026-11-15     103         160 TRUE    FALSE         63.2
#>  8   2027 401909555 2026-11-18     103         108 FALSE   FALSE         63.4
#>  9   2027 401909556 2026-11-22     103        2885 TRUE    FALSE         60.9
#> 10   2027 401929282 2026-11-26     103        2116 FALSE   TRUE          66.8
#> # ℹ 5,582 more rows
#> # ℹ 21 more variables: off_eff <dbl>, def_eff <dbl>, league_avg <dbl>,
#> #   home_term <dbl>, opp_adj_o <dbl>, opp_adj_d <dbl>, opp_adj_em <dbl>,
#> #   game_adj_o <dbl>, game_adj_d <dbl>, game_adj_em <dbl>, games <int>,
#> #   weight <dbl>, contribution_o <dbl>, contribution_d <dbl>,
#> #   contribution_em <dbl>, adj_o <dbl>, adj_d <dbl>, adj_em <dbl>,
#> #   loo_influence <dbl>, team <chr>, opponent <chr>
# }
```
