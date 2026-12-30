# **Load NBA team play-type ratings**

Loads the `nba_playtype` release: one row per team per season, with
opponent-adjusted points per possession by Synergy play type and the
offense's play-type frequencies.
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md)
reads the raw Synergy splits. Matches the sportsdataverse-py
`load_nba_playtype()` loader.

## Usage

``` r
load_nba_playtype(
  seasons = most_recent_nba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_playtype` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_playtype>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit season-ending years (`2026` = 2025-26). Published
  coverage runs from 2016 (2015-16) to the current season, with no gaps;
  the default
  [`most_recent_nba_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_nba_season.md)
  falls back to the newest published season with a message. Pass
  `seasons = TRUE` for every published season. (Min: 2016)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per team per season. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | NBA season, ending year (2026 = 2025-26). Regular season only. |
| team_id | integer | NBA stats team id. |
| team_abbreviation | character | Team abbreviation from the team game log (its latest game that season). |
| adj_off | numeric | Opponent-adjusted offense, points per 100 Synergy-tracked possessions: the sum over play types of off_freq x adj_off_ppp x 100. Higher = better offense. Never `NA`. |
| adj_def | numeric | Opponent-adjusted defense, points allowed per 100 Synergy-tracked defensive possessions, weighted by the team's defensive play-type mix (the seven types with defensive data). Lower = better defense. Never `NA`. |
| adj_net | numeric | adj_off minus adj_def, per 100 Synergy possessions. adj_off covers all 11 play types and adj_def only the 7 with defensive data, so the league mean is positive (+4.8 in 2026): rank teams against each other, not against 0. |
| adj_off_ppp_Cut | numeric | Opponent-adjusted offensive points per possession on cuts (off-ball cuts to the basket): the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_Handoff | numeric | Opponent-adjusted offensive points per possession on hand-offs: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_Isolation | numeric | Opponent-adjusted offensive points per possession on isolations: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_Misc | numeric | Opponent-adjusted offensive points per possession on miscellaneous possessions (Synergy's catch-all): the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_OffRebound | numeric | Opponent-adjusted offensive points per possession on offensive-rebound putbacks: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_OffScreen | numeric | Opponent-adjusted offensive points per possession on plays coming off an off-ball screen: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_PRBallHandler | numeric | Opponent-adjusted offensive points per possession on pick-and-roll ball-handler plays: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_PRRollMan | numeric | Opponent-adjusted offensive points per possession on pick-and-roll roll-man plays: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_Postup | numeric | Opponent-adjusted offensive points per possession on post-ups: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_Spotup | numeric | Opponent-adjusted offensive points per possession on spot-ups: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_off_ppp_Transition | numeric | Opponent-adjusted offensive points per possession on transition plays: the team's raw PPP shifted by the league PPP minus its opponents' adjusted defensive PPP on the same play type, recentered so the possession-weighted league mean is unchanged. `NA` when the team has no Synergy row for it. |
| adj_def_ppp_Cut | numeric | Opponent-adjusted points allowed per possession on cuts (off-ball cuts to the basket). Always `NA`: Synergy publishes no defensive rows for this play type. |
| adj_def_ppp_Handoff | numeric | Opponent-adjusted points allowed per possession on hand-offs (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_Isolation | numeric | Opponent-adjusted points allowed per possession on isolations (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_Misc | numeric | Opponent-adjusted points allowed per possession on miscellaneous possessions (Synergy's catch-all). Always `NA`: Synergy publishes no defensive rows for this play type. |
| adj_def_ppp_OffRebound | numeric | Opponent-adjusted points allowed per possession on offensive-rebound putbacks. Always `NA`: Synergy publishes no defensive rows for this play type. |
| adj_def_ppp_OffScreen | numeric | Opponent-adjusted points allowed per possession on plays coming off an off-ball screen (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_PRBallHandler | numeric | Opponent-adjusted points allowed per possession on pick-and-roll ball-handler plays (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_PRRollMan | numeric | Opponent-adjusted points allowed per possession on pick-and-roll roll-man plays (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_Postup | numeric | Opponent-adjusted points allowed per possession on post-ups (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_Spotup | numeric | Opponent-adjusted points allowed per possession on spot-ups (lower = better defense), adjusted for the offenses faced. `NA` when the team has no defensive Synergy row for it. |
| adj_def_ppp_Transition | numeric | Opponent-adjusted points allowed per possession on transition plays. Always `NA`: Synergy publishes no defensive rows for this play type. |
| off_freq_Cut | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were cuts (off-ball cuts to the basket); the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_Handoff | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were hand-offs; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_Isolation | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were isolations; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_Misc | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were miscellaneous possessions (Synergy's catch-all); the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_OffRebound | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were offensive-rebound putbacks; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_OffScreen | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were plays coming off an off-ball screen; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_PRBallHandler | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were pick-and-roll ball-handler plays; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_PRRollMan | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were pick-and-roll roll-man plays; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_Postup | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were post-ups; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_Spotup | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were spot-ups; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |
| off_freq_Transition | numeric | Share (0-1) of the team's Synergy-tracked offensive possessions that were transition plays; the 11 shares sum to 1. Team totals are summed player rows, so players under Synergy's listing minimum are missing. |

## See also

Other Model Dataset loader functions:
[`load_mbb_adjusted_breakdowns()`](https://hoopR.sportsdataverse.org/reference/load_mbb_adjusted_breakdowns.md),
[`load_mbb_team_adjustment_ledger()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_adjustment_ledger.md),
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md),
[`load_nba_play_context`](https://hoopR.sportsdataverse.org/reference/load_nba_play_context.md),
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
[`load_nba_shot_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_value.md),
[`load_nba_shot_xfg()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_xfg.md),
[`load_nba_team_power_index()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_power_index.md),
[`load_nba_tracking_value()`](https://hoopR.sportsdataverse.org/reference/load_nba_tracking_value.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_nba_playtype(seasons = 2026))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 30 × 39
#>    season    team_id team_abbreviation adj_off adj_def adj_net adj_off_ppp_Cut
#>     <int>      <int> <chr>               <dbl>   <dbl>   <dbl>           <dbl>
#>  1   2026 1610612737 ATL                 103.     95.1    7.55            1.30
#>  2   2026 1610612738 BOS                 105.     95.8    9.02            1.37
#>  3   2026 1610612739 CLE                 105.     98.8    5.99            1.29
#>  4   2026 1610612740 NOP                 101.     97.5    3.20            1.36
#>  5   2026 1610612741 CHI                 102.     99.0    2.55            1.34
#>  6   2026 1610612742 DAL                  98.9    96.5    2.37            1.25
#>  7   2026 1610612743 DEN                 110.     97.7   12.1             1.32
#>  8   2026 1610612744 GSW                 102.     98.2    3.61            1.39
#>  9   2026 1610612745 HOU                 101.     95.2    5.64            1.27
#> 10   2026 1610612746 LAC                 106.     96.7    9.07            1.41
#> # ℹ 20 more rows
#> # ℹ 32 more variables: adj_off_ppp_Handoff <dbl>, adj_off_ppp_Isolation <dbl>,
#> #   adj_off_ppp_Misc <dbl>, adj_off_ppp_OffRebound <dbl>,
#> #   adj_off_ppp_OffScreen <dbl>, adj_off_ppp_PRBallHandler <dbl>,
#> #   adj_off_ppp_PRRollMan <dbl>, adj_off_ppp_Postup <dbl>,
#> #   adj_off_ppp_Spotup <dbl>, adj_off_ppp_Transition <dbl>,
#> #   adj_def_ppp_Cut <dbl>, adj_def_ppp_Handoff <dbl>, …
# }
```
