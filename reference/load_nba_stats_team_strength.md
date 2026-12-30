# **Load hoopR NBA Stats team strength**

Loads the `nba_stats_team_strength` release: one row per team per
season, regular season only, with possession-adjusted offensive,
defensive and net ratings (a ridge regression with a home-court term),
strength of schedule (`sos`) and of victory (`sov`), raw ratings, pace
and the four factors for and against. Every metric has three companions:
`_rank` (1 = best), `_pct` (percentile) and `_n` (its sample size).
Built from the NBA Stats possessions and schedules with
sportsdataverse-py's `nba_team_strength()`; the current season is as of
the last nightly refresh. `team_id` joins the other NBA Stats loaders.

## Usage

``` r
load_nba_stats_team_strength(
  seasons = most_recent_nba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `nba_stats_team_strength` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/nba_stats_team_strength>,
published by <https://github.com/sportsdataverse/hoopR-nba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years – the season's **START** year (e.g. `2024`
  for the 2024-25 season). Published coverage starts at 1996 (1996-97).
  Pass `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per team per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | END year of the NBA season (2026 = 2025-26), the asset's own stamp: one more than the `seasons` argument. |
| team_id | integer | stats.nba.com team id (the 10-digit franchise id). |
| games | integer | Games with at least one possession in the season (from the possession release). |
| wins | integer | Wins in the season type's completed games (the schedule's final scores). |
| losses | integer | Losses in the season type's completed games. |
| poss | integer | Offensive possessions in the season, counted from possession rows. |
| opp_poss | integer | Defensive possessions in the season (the opponents' offensive possessions). |
| pts | integer | Points scored on the team's offensive possessions in the season. Counted from each possession's made shots and free throws. |
| opp_pts | integer | Points allowed on the team's defensive possessions in the season. |
| adj_off_rtg | numeric | Adjusted offensive rating: points per 100 possessions against an average defense on a neutral court. The ridge intercept plus the team's offense coefficient (points per 100 on each possession on offense, defense and home terms; penalty RIDGE_LAMBDA). |
| adj_def_rtg | numeric | Adjusted defensive rating: points allowed per 100 possessions against an average offense on a neutral court. The ridge intercept plus the team's defense coefficient; lower is better. |
| adj_net_rtg | numeric | Adjusted net rating: adj_off_rtg minus adj_def_rtg. |
| sos | numeric | Strength of schedule: the mean adj_net_rtg of the opponents of the team's completed games, one weight per game (an opponent met four times counts four times). |
| sov | numeric | Strength of victory: the mean adj_net_rtg of the opponents the team beat, one weight per win; `NA` with no win. |
| off_rtg | numeric | Offensive rating: points scored per 100 offensive possessions. |
| def_rtg | numeric | Defensive rating: points allowed per 100 defensive possessions. |
| net_rtg | numeric | Net rating: off_rtg minus def_rtg. |
| pace | numeric | Pace: possessions per 48 minutes (40 with league_id="10", the WNBA), the mean of poss and opp_poss over the game clock those possessions used. |
| efg_pct | numeric | Effective field-goal percentage, (FGM + 0.5 \* 3PM) / FGA, as a fraction. |
| tov_pct | numeric | Turnovers per offensive possession, as a fraction. |
| orb_pct | numeric | Offensive rebound rate: offensive rebounds over offensive-rebound chances (own OREB plus the defense's DREB), as a fraction. |
| ft_rate | numeric | Free-throw rate, FTA / FGA. |
| opp_efg_pct | numeric | Opponents' effective field-goal percentage, (FGM + 0.5 \* 3PM) / FGA, as a fraction. |
| opp_tov_pct | numeric | Opponents' turnovers per possession (turnovers forced), as a fraction. |
| opp_orb_pct | numeric | Opponents' offensive rebound rate, as a fraction (one minus the team's defensive rebound rate). |
| opp_ft_rate | numeric | Opponents' free-throw rate, FTA / FGA. |
| adj_off_rtg_rank | numeric | Rank of adj_off_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| adj_def_rtg_rank | numeric | Rank of adj_def_rtg within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| adj_net_rtg_rank | numeric | Rank of adj_net_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| sos_rank | numeric | Rank of sos within the season (the highest value ranks 1; the hardest schedule ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| sov_rank | numeric | Rank of sov within the season (the highest value ranks 1; the strongest wins rank 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| off_rtg_rank | numeric | Rank of off_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose off_rtg_n is at least 1,300 offensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| def_rtg_rank | numeric | Rank of def_rtg within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose def_rtg_n is at least 2,000 defensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| net_rtg_rank | numeric | Rank of net_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose net_rtg_n is at least 2,000 possessions (offense plus defense) (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| pace_rank | numeric | Rank of pace within the season (the highest value ranks 1; pace has no better direction; ties average), among teams that played at least half the most games any team played in the season, whose pace_n is at least 5 games (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| efg_pct_rank | numeric | Rank of efg_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose efg_pct_n is at least 1,200 field-goal attempts (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| tov_pct_rank | numeric | Rank of tov_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose tov_pct_n is at least 1,400 offensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| orb_pct_rank | numeric | Rank of orb_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose orb_pct_n is at least 410 offensive-rebound chances (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| ft_rate_rank | numeric | Rank of ft_rate within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose ft_rate_n is at least 1,300 field-goal attempts (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_efg_pct_rank | numeric | Rank of opp_efg_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_efg_pct_n is at least 1,900 opponent field-goal attempts (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_tov_pct_rank | numeric | Rank of opp_tov_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_tov_pct_n is at least 960 defensive possessions (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_orb_pct_rank | numeric | Rank of opp_orb_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_orb_pct_n is at least 1,200 opponent offensive-rebound chances (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_ft_rate_rank | numeric | Rank of opp_ft_rate within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_ft_rate_n is at least 1,500 opponent field-goal attempts (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| adj_off_rtg_pct | numeric | Percentile of adj_off_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| adj_def_rtg_pct | numeric | Percentile of adj_def_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| adj_net_rtg_pct | numeric | Percentile of adj_net_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| sos_pct | numeric | Percentile of sos within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| sov_pct | numeric | Percentile of sov within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| off_rtg_pct | numeric | Percentile of off_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| def_rtg_pct | numeric | Percentile of def_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| net_rtg_pct | numeric | Percentile of net_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| pace_pct | numeric | Percentile of pace within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| efg_pct_pct | numeric | Percentile of efg_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| tov_pct_pct | numeric | Percentile of tov_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| orb_pct_pct | numeric | Percentile of orb_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| ft_rate_pct | numeric | Percentile of ft_rate within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_efg_pct_pct | numeric | Percentile of opp_efg_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_tov_pct_pct | numeric | Percentile of opp_tov_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_orb_pct_pct | numeric | Percentile of opp_orb_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_ft_rate_pct | numeric | Percentile of opp_ft_rate within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| adj_off_rtg_n | integer | Sample size of adj_off_rtg: the team's offensive possessions in the season. |
| adj_def_rtg_n | integer | Sample size of adj_def_rtg: the team's defensive possessions in the season. |
| adj_net_rtg_n | integer | Sample size of adj_net_rtg: the team's offensive plus defensive possessions in the season. |
| sos_n | integer | Sample size of sos: the completed games against a rated opponent. |
| sov_n | integer | Sample size of sov: the wins against a rated opponent. |
| off_rtg_n | integer | Sample size of off_rtg: the team's offensive possessions in the season. |
| def_rtg_n | integer | Sample size of def_rtg: the team's defensive possessions in the season. |
| net_rtg_n | integer | Sample size of net_rtg: the team's offensive plus defensive possessions in the season. |
| pace_n | integer | Sample size of pace: the game clock the season's possessions used, in regulation games (48 minutes, 40 in the WNBA and college), rounded: about the games played, overtime adding a little. |
| efg_pct_n | integer | Sample size of efg_pct: the team's field-goal attempts in the season. |
| tov_pct_n | integer | Sample size of tov_pct: the team's offensive possessions in the season. |
| orb_pct_n | integer | Sample size of orb_pct: the team's offensive-rebound chances in the season. |
| ft_rate_n | integer | Sample size of ft_rate: the team's field-goal attempts in the season. |
| opp_efg_pct_n | integer | Sample size of opp_efg_pct: the opponents' field-goal attempts in the season. |
| opp_tov_pct_n | integer | Sample size of opp_tov_pct: the team's defensive possessions in the season. |
| opp_orb_pct_n | integer | Sample size of opp_orb_pct: the opponents' offensive-rebound chances in the season. |
| opp_ft_rate_n | integer | Sample size of opp_ft_rate: the opponents' field-goal attempts in the season. |

## See also

The publishing pipeline,
<https://github.com/sportsdataverse/hoopR-nba-stats-data>, and the
Python twin `sportsdataverse.nba.load_nba_stats_team_strength()`.

Other NBA Stats loader functions:
[`load_nba_stats_coaches()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
[`load_nba_stats_draft_combine`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_draft_combine.md),
[`load_nba_stats_dunk_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_dunk_scores.md),
[`load_nba_stats_game_hustle()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_hustle.md),
[`load_nba_stats_game_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_matchups.md),
[`load_nba_stats_game_report_moments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_moments.md),
[`load_nba_stats_game_report_shots()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_shots.md),
[`load_nba_stats_game_report_spotlights()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_report_spotlights.md),
[`load_nba_stats_game_rotations()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_game_rotations.md),
[`load_nba_stats_handle_scores()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_handle_scores.md),
[`load_nba_stats_hustle`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_hustle.md),
[`load_nba_stats_injury_report()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_injury_report.md),
[`load_nba_stats_l2m()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_l2m.md),
[`load_nba_stats_leaguedash()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_leaguedash.md),
[`load_nba_stats_matchups()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_matchups.md),
[`load_nba_stats_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_metric_curves.md),
[`load_nba_stats_referee_assignments()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_referee_assignments.md),
[`load_nba_stats_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_rolling_windows.md),
[`load_nba_stats_shooting()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shooting.md),
[`load_nba_stats_shot_quality()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_shot_quality.md),
[`load_nba_stats_synergy()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_synergy.md),
[`load_nba_stats_zone_defense()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_zone_defense.md)

## Examples

``` r
# \donttest{
  try(load_nba_stats_team_strength(seasons = most_recent_nba_stats_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 30 × 77
#>    season    team_id games  wins losses  poss opp_poss   pts opp_pts adj_off_rtg
#>     <int>      <int> <int> <int>  <int> <int>    <int> <int>   <int>       <dbl>
#>  1   2027 1610612737    32    19     13  3205     3216  3628    3586        114.
#>  2   2027 1610612738    32    24      8  3116     3111  3673    3340        117.
#>  3   2027 1610612739    33    15     18  3263     3260  3818    3860        116.
#>  4   2027 1610612740    34     8     26  3430     3426  3800    4017        112.
#>  5   2027 1610612741    32    13     19  3239     3225  3693    3793        114.
#>  6   2027 1610612742    31    20     11  3026     3032  3548    3452        116.
#>  7   2027 1610612743    31    18     13  3080     3090  3593    3539        116.
#>  8   2027 1610612744    33    16     17  3246     3238  3717    3742        114.
#>  9   2027 1610612745    32    22     10  3094     3102  3762    3521        119.
#> 10   2027 1610612746    32     6     26  3171     3174  3477    3720        111.
#> # ℹ 20 more rows
#> # ℹ 67 more variables: adj_def_rtg <dbl>, adj_net_rtg <dbl>, sos <dbl>,
#> #   sov <dbl>, off_rtg <dbl>, def_rtg <dbl>, net_rtg <dbl>, pace <dbl>,
#> #   efg_pct <dbl>, tov_pct <dbl>, orb_pct <dbl>, ft_rate <dbl>,
#> #   opp_efg_pct <dbl>, opp_tov_pct <dbl>, opp_orb_pct <dbl>, opp_ft_rate <dbl>,
#> #   adj_off_rtg_rank <dbl>, adj_def_rtg_rank <dbl>, adj_net_rtg_rank <dbl>,
#> #   sos_rank <dbl>, sov_rank <dbl>, off_rtg_rank <dbl>, def_rtg_rank <dbl>, …
# }
```
