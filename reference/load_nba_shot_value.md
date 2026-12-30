# **Load NBA shot-value (shooting above expectation) ratings**

Loads the `nba_shot_value` release's season table: one row per shooter
per season (regular-season located field-goal attempts, players with 50
or more), with makes and points above the shot-make model's expectation,
regressed shooting talent and shot-selection quality.
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md)
reads the per-attempt scores behind it.

The shot-make booster was trained on the 2022-23 to 2024-25 regular
seasons and its walk-forward check starts in 2018-19, so `xfg` before
then is not validated (recentering still matches each season's make
rate). It reads the play-by-play shot label, so it credits part of the
shooter's skill to the shot. Matches the sportsdataverse-py
`load_nba_shot_value()` loader.

## Usage

``` r
load_nba_shot_value(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_shot_value` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_shot_value>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit season-ending years (`2026` = 2025-26). Published
  coverage runs from 1997 (1996-97) to the current season, with no gaps;
  the default
  [`most_recent_nba_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_season.md)
  falls back to the newest published season with a message. Pass
  `seasons = TRUE` for every published season. (Min: 1997)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per shooter per season. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). |
| player_id | integer | NBA stats person id of the shooter. |
| player_name | character | Shooter's surname as the shots table writes it (diacritics kept), from their last attempt for team_id. |
| team_id | integer | Team with the player's most regular-season attempts (lowest team id on a tie). |
| n_att | integer | Regular-season located field-goal attempts (two and three; only players with 50 or more are listed). |
| actual_makes | integer | Field goals made on those attempts. |
| exp_makes | numeric | Expected makes: the sum of each attempt's xfg (the shot-make model, recentered to the season's regular-season make rate). |
| points_above_expected | numeric | Field-goal points scored minus xpoints over the attempts (free throws excluded). Positive = scored more than the shots' make chances imply. |
| raw_above_pct | numeric | Makes above expected per attempt, (actual_makes - exp_makes) / n_att, as a fraction (0.05 = 5 points of FG%). |
| talent_pct | numeric | raw_above_pct shrunk toward 0 by n_att / (n_att + 58.1): the regressed shooting-talent estimate, a fraction. Positive = better shooter than their shots' make chances. |
| xev_per_shot | numeric | Mean expected points per attempt (xfg x shot value): the value of the looks they take, independent of makes. |
| league_xev_per_shot | numeric | League mean expected points per regular-season attempt that season (every shooter, not only the listed ones); the same on every row. |
| selection_quality | numeric | xev_per_shot minus league_xev_per_shot, points per shot. Positive = higher-value looks than the league average (rim and three heavy). The model reads the shot type, so this also credits shot type. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_playtype()`](https://hoopR.sportsdataverse.org/reference/load_nba_playtype.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_shot_value(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 477 × 13
#>    season player_id player_name           team_id n_att actual_makes exp_makes
#>     <int>     <int> <chr>                   <int> <int>        <int>     <dbl>
#>  1   2026    203999 Jokić              1610612743  1132          644      531.
#>  2   2026   1628379 Kennard            1610612737   443          236      191.
#>  3   2026    201142 Durant             1610612745  1376          716      599.
#>  4   2026   1628983 Gilgeous-Alexander 1610612760  1321          731      623.
#>  5   2026   1629028 Ayton              1610612747   601          403      355.
#>  6   2026   1630568 Garza              1610612738   357          206      176.
#>  7   2026   1642875 Raynaud            1610612758   671          383      333.
#>  8   2026   1629029 Dončić             1610612747  1457          693      590.
#>  9   2026   1627751 Poeltl             1610612761   310          217      192.
#> 10   2026    204456 McConnell          1610612754   450          242      208.
#> # ℹ 467 more rows
#> # ℹ 6 more variables: points_above_expected <dbl>, raw_above_pct <dbl>,
#> #   talent_pct <dbl>, xev_per_shot <dbl>, league_xev_per_shot <dbl>,
#> #   selection_quality <dbl>
# }
```
