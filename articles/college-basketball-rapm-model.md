# College Basketball RAPM Model: Regularized Adjusted Plus-Minus for NCAA Men's Players

**Regularized adjusted plus-minus (RAPM) asks one question of every
possession: given the ten players on the floor, how many points did it
produce, and how much of that belongs to each player?** Solve that
jointly over a whole season and each player’s coefficient is his
estimated effect on a possession, controlling for every teammate and
opponent he shared the floor with. `hoopR` serves two college RAPM
datasets built this way,
[`load_ncaa_mbb_rapm()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
(league-wide) and
[`load_ncaa_mbb_rapm_within_team()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
(within-team), and its
[`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
function lets you fit the same kind of model yourself. This article
explains all three.

The official model card for the college ratings is
[rapm.md](https://github.com/sportsdataverse/ncaa-mbb-hoops-data/blob/main/docs/models/rapm.md)
in the `ncaa-mbb-hoops-data` repository. Numbers below are either
computed in this article from the published releases or quoted from the
card and labeled “as reported in the model card”.

## Plus-minus, APM and RAPM

- **Plus-minus** is a team’s point differential while a player is on the
  floor. It is easy to compute and badly confounded: a bench player who
  always plays beside an All-American looks great.
- **Adjusted plus-minus (APM)** fixes the confounding with a regression.
  Each row is a possession (or a stint of possessions), each player gets
  an indicator column, and the outcome is points scored. The
  coefficients separate each player’s contribution from his teammates’
  and opponents’.
- **Regularized APM (RAPM)** adds a ridge penalty. Plain APM is wildly
  unstable because players who share the floor are nearly collinear and
  many have few possessions. The ridge penalty shrinks every coefficient
  toward zero, more strongly the less data a player has, trading a
  little bias for a large drop in variance.

## Two estimands, never merged

|  | League-wide RAPM | Within-team RAPM |
|----|----|----|
| Loader | [`load_ncaa_mbb_rapm()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md) | [`load_ncaa_mbb_rapm_within_team()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md) |
| Fit | One ridge regression over all Division I possessions of a season | One fit per team, over that team’s own possessions |
| Scale | Points per 100 possessions, comparable across teams | Apportions one team’s performance across its players; not comparable across teams |
| Columns | `orapm`, `drapm`, `rapm_net`, `off_poss`, `def_poss`, `estimand` | `rapm_off`, `rapm_def`, `rapm_net`, `team_off_poss`, `num_players` |
| Sign | A positive `drapm` is good; `rapm_net = orapm + drapm` | `rapm_def` is points allowed, so a negative value is good; `rapm_net = rapm_off - rapm_def` |
| Coverage | Seasons 2011 on (2010 fails the possession gate) | Seasons 2010 on |

Every league-wide row carries `estimand = "league"` so the two cannot be
silently mixed.

## How is the league-wide model fit?

As described in the model card:

- **Design.** Each row is a possession. Each player has two columns, one
  set when he is on offense and one when he is on defense, plus an
  intercept (the league’s points per 100 possessions) and a home-court
  term. Offensive and defensive components are estimated jointly;
  `rapm_net = orapm + drapm`.
- **Penalty.** Ridge regression with lambda = 1000, fixed by a
  validation program and asserted at run time, so a fit that silently
  ran unregularized cannot be published.
- **Inputs.** Possessions compiled by the SportsDataverse NCAA
  play-by-play engine from stats.ncaa.org, team rosters, and a
  name-change table that keeps a player in one column across transfers
  and spelling variants. Season 2010 fails the usable-possession gate
  and is excluded.
- **Feature engineering lives in the possessions.** Substitution
  windows, possession trimming, and free-throw and end-of-period edge
  cases are handled when possessions are built, not in the regression.

## What do the inputs look like?

The possession and stint frames the model is built from are published
too. Each possession row lists both teams’ five players, points, and
flags such as garbage time:

``` r

library(hoopR)
library(dplyr)
library(ggplot2)

season <- 2026
poss <- load_ncaa_mbb_possessions(seasons = season)
stints <- load_ncaa_mbb_matchup_stints(seasons = season)

tibble(
  possessions = nrow(poss),
  games = n_distinct(poss$contest_id),
  points_per_100 = round(100 * mean(poss$pts, na.rm = TRUE), 1),
  garbage_time_share = round(mean(poss$is_garbage_time == 1, na.rm = TRUE), 3),
  n_stints = nrow(stints),
  median_stint_possessions = median(stints$n_possessions, na.rm = TRUE)
)
#> # A tibble: 1 × 6
#>   possessions games points_per_100 garbage_time_share n_stints
#>         <int> <int>          <dbl>              <dbl>    <int>
#> 1      873510  6297           108.              0.033   210508
#> # ℹ 1 more variable: median_stint_possessions <dbl>
```

A **stint** is a stretch during which the same ten players are on the
floor. Stints are short, which is exactly why RAPM needs a full season
and a penalty.

## What does the league-wide rating look like?

``` r

rapm <- load_ncaa_mbb_rapm(seasons = season)

rapm |>
  summarise(
    players = n(),
    median_off_poss = median(off_poss),
    mean_rapm_net = round(mean(rapm_net), 3),
    sd_rapm_net = round(sd(rapm_net), 2)
  )
#> # A tibble: 1 × 4
#>   players median_off_poss mean_rapm_net sd_rapm_net
#>     <int>           <dbl>         <dbl>       <dbl>
#> 1    4976            764.        -0.085        2.87
```

Shrinkage is visible directly: players with few possessions sit near
zero because the data cannot separate them from their lineups, and the
spread widens as possessions accumulate.

``` r

ggplot(rapm, aes(off_poss, rapm_net)) +
  geom_hline(yintercept = 0, colour = "grey70") +
  geom_point(alpha = 0.2, size = 0.8, colour = "#2C3D50") +
  labs(
    title = "Ridge shrinkage: low-possession players are pulled toward zero",
    subtitle = "League-wide NCAA men's RAPM, 2025-26",
    x = "Offensive possessions", y = "RAPM (points per 100 possessions)",
    caption = "Data: hoopR::load_ncaa_mbb_rapm()"
  ) +
  theme_minimal()
```

![Scatter plot of league-wide college RAPM against offensive possessions
for 2025-26, showing estimates near zero for low-possession players and
a wider spread for high-possession
players.](college-basketball-rapm-model_files/figure-html/shrinkage-1.png)

The leaders, with a possession floor so the list is not dominated by
noise:

``` r

rapm |>
  filter(off_poss >= 800) |>
  arrange(desc(rapm_net)) |>
  select(player, team, off_poss, orapm, drapm, rapm_net) |>
  mutate(across(orapm:rapm_net, \(x) round(x, 2))) |>
  head(15)
#> # A tibble: 15 × 6
#>    player           team           off_poss orapm drapm rapm_net
#>    <chr>            <chr>             <int> <dbl> <dbl>    <dbl>
#>  1 HENRI.VEESAAR    North Carolina     1667  7.24  6.76    14   
#>  2 YAXEL.LENDEBORG  Michigan           2128  9.02  4.88    13.9 
#>  3 ROBBIE.AVILA     Saint Louis        1649  8.52  4.27    12.8 
#>  4 JAKOBI.GILLESPIE Tennessee          2175 10.1   2.64    12.8 
#>  5 FLORY.BIDUNGA    Kansas             1869  4.17  8.05    12.2 
#>  6 JOSEPH.TUGLER    Houston            1417  5.44  6.08    11.5 
#>  7 PRYCE.SANDFORT   Nebraska           1962  7.93  3.02    11.0 
#>  8 ALEX.KARABAN     UConn              2241  6.66  4.2     10.9 
#>  9 MILAN.MOMCILOVIC Iowa St.           1934  4.78  5.7     10.5 
#> 10 JAXON.KOHLER     Michigan St.       1630  5.16  5.2     10.4 
#> 11 JOSHUA.JEFFERSON Iowa St.           1854  6.26  4.08    10.3 
#> 12 JADEN.BRADLEY    Arizona            2146  4.88  5.36    10.2 
#> 13 THOMAS.HAUGH     Florida            2057  5.62  4.52    10.1 
#> 14 ISAIAH.EVANS     Duke               1779  6.41  3.58     9.99
#> 15 JOHN.BLACKWELL   Wisconsin          1981  6.39  3.43     9.82
```

### Standard errors

The model card documents ridge posterior standard errors in `orapm_se`,
`drapm_se` and `rapm_net_se`, so `rapm_net ± 2 * rapm_net_se` gives a
deliberately cautious band. The asset `load_ncaa_mbb_rapm(2026)`
returned when this article was built includes these columns. As reported
in the model card, the posterior SE is about 4 points per 100 for
high-possession players and about 5 for the lowest-possession players,
and a split-half test shows it is conservative by roughly 2.5 times
relative to how much an estimate moves between two halves of a season.
At the top of the leaderboard the bands overlap almost entirely: treat
it as a tier, not a ranking.

### Within-team versus league-wide

The within-team fit answers a different question, so the two should
agree only partly:

``` r

within <- load_ncaa_mbb_rapm_within_team(seasons = season)

# The two files use opposite defensive signs (see the table above).
c(
  league_net_is_orapm_plus_drapm =
    isTRUE(all.equal(rapm$rapm_net, rapm$orapm + rapm$drapm)),
  within_net_is_off_minus_def =
    isTRUE(all.equal(within$rapm_net, within$rapm_off - within$rapm_def))
)
#> league_net_is_orapm_plus_drapm    within_net_is_off_minus_def 
#>                           TRUE                           TRUE

both <- rapm |>
  select(player_id, player, team, off_poss, rapm_net) |>
  inner_join(within |> select(player_id, rapm_net_within = rapm_net), by = "player_id") |>
  filter(off_poss >= 500)

c(players = nrow(both), r = round(cor(both$rapm_net, both$rapm_net_within), 3))
#> players       r 
#> 3042.00    0.79
```

## How well does it validate?

RAPM has no ground truth to score against, so validation checks that the
fit is on the right scale and that it aggregates to sensible team
strengths.

**As reported in the model card**, every season 2011-2026 passes
publish-blocking gates: at least 65% of possessions usable (observed
minimum 0.7414); an intercept between 95 and 112 points per 100
(observed 99.24 to 107.97); a home-court term between 1 and 4 points;
and a Spearman correlation between a possession-weighted team aggregate
and Bart Torvik’s adjusted efficiency margin of 0.943 to 0.978 by
season. The intercept and home-court bands catch scale bugs that a rank
correlation cannot see.

We can run a similar team-level check here against the SportsDataverse’s
own opponent-adjusted team ratings
([`load_mbb_ratings()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md),
explained in the [team ratings
article](https://hoopR.sportsdataverse.org/articles/college-basketball-team-ratings-model.md)).
Each team’s possession-weighted mean of player RAPM is a rough proxy for
team strength; the possession file maps NCAA team names to ESPN team
ids:

``` r

ratings <- load_mbb_ratings(seasons = season)

if (nrow(ratings) > 0) {
  team_map <- poss |>
    distinct(team = poss_team, team_id = as.character(poss_team_espn_team_id)) |>
    filter(!is.na(team_id))

  proxy <- rapm |>
    group_by(team) |>
    summarise(team_rapm = weighted.mean(rapm_net, off_poss + def_poss), .groups = "drop") |>
    inner_join(team_map, by = "team") |>
    inner_join(ratings |> transmute(team_id = as.character(team_id), adj_em), by = "team_id")

  c(teams = nrow(proxy),
    spearman = round(cor(proxy$team_rapm, proxy$adj_em, method = "spearman"), 3))
}
#>    teams spearman 
#>  365.000    0.985
```

This proxy is not the model card’s gate statistic, and the reference
ratings are a different model, so treat it as a sanity check rather than
a validation result. It validates team-level aggregation, not the
ordering of individual players.

## Fit your own RAPM in R with nba_rapm()

`hoopR` also ships an in-package RAPM fitter,
[`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md),
that works on any possession frame with `off_player_1` to
`off_player_5`, `def_player_1` to `def_player_5` and `points`. Its
design, read directly from the code:

- **Design matrix:** for P players, 2P sparse indicator columns. Column
  *j* is 1 when player *j* is on offense; column P + *j* is 1 when he is
  on defense. Possessions with any missing lineup slot are dropped.
- **Model:** ridge regression (`glmnet`, `alpha = 0`) with an
  unpenalized intercept, which absorbs the league-average points per
  possession. The penalty is chosen by 10-fold cross-validation at
  `lambda.min`, with deterministic folds (every tenth possession), so
  results are reproducible without a seed.
- **Output:** `o_rapm` is the offensive coefficient times 100, `d_rapm`
  is minus the defensive coefficient times 100 (so good defense is
  positive), `rapm = o_rapm + d_rapm`, plus possession counts.

The SportsDataverse’s NBA possession frame,
[`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md),
has exactly those columns, so a full NBA regular season fits offline in
seconds. (Note this loader takes the season’s **start** year; `game_id`s
starting with `002` are regular-season games.)
[`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
needs the `glmnet` and `Matrix` packages.

``` r

nba_poss <- load_nba_stats_possessions(seasons = 2025) |>
  filter(substr(game_id, 1, 3) == "002")

c(possessions = nrow(nba_poss), games = n_distinct(nba_poss$game_id))
#> possessions       games 
#>      245661        1230

fit_time <- system.time(my_rapm <- nba_rapm(nba_poss))
round(fit_time[["elapsed"]], 1)
#> [1] 10.5

my_rapm |>
  summarise(players = n(),
            wmean_o_rapm = weighted.mean(o_rapm, off_poss),
            wmean_d_rapm = weighted.mean(d_rapm, def_poss)) |>
  mutate(across(-players, \(x) round(x, 2)))
#> # A tibble: 1 × 3
#>   players wmean_o_rapm wmean_d_rapm
#>     <int>        <dbl>        <dbl>
#> 1     582         0.31         0.08
```

Two properties of this design show up immediately:

1.  **Values are relative to average.** The intercept carries the
    roughly one point per possession that every possession scores, and
    on this season the possession-weighted means of `o_rapm` and
    `d_rapm` are within a few tenths of zero. The data cannot tell
    either block’s overall level from the intercept, so the penalty
    settles it: the plain average over players is exactly zero. The
    possession-weighted average is not guaranteed to be. (Before hoopR
    3.2.0
    [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
    had no intercept, and that average leaked into the players: `o_rapm`
    sat about 10 points above zero and `d_rapm` about 10 below.)
2.  **Low-minute players are shrunk toward zero.** The ridge penalizes
    every player’s raw coefficient equally (no standardization, as in
    sportsdataverse-py), and `lambda.min` is chosen for predicting
    possession outcomes. A player with a few dozen possessions has
    little data to move the estimate off zero, so the value says little
    either way. Use a possession floor when ranking.

Compare with the published suite’s RAPM for the same season:

``` r

published <- load_nba_player_impact(seasons = 2026) |>
  filter(season_type == "Regular Season") |>
  select(player_id, player_name, rapm_published = rapm)

compare <- my_rapm |>
  inner_join(published, by = "player_id")

compare |>
  mutate(floor = if_else(off_poss >= 1000, "1,000+ possessions", "under 1,000")) |>
  group_by(floor) |>
  summarise(players = n(), r_with_published = round(cor(rapm, rapm_published), 3))
#> # A tibble: 2 × 3
#>   floor              players r_with_published
#>   <chr>                <int>            <dbl>
#> 1 1,000+ possessions     385            0.998
#> 2 under 1,000            197            0.999
```

``` r

compare |>
  filter(off_poss >= 1000) |>
  ggplot(aes(rapm_published, rapm)) +
  geom_abline(colour = "grey70", linetype = "dashed") +
  geom_point(alpha = 0.6, colour = "#2C3D50") +
  labs(
    title = "nba_rapm() vs the published RAPM, 2025-26 regular season",
    subtitle = "Players with 1,000+ offensive possessions",
    x = "Published RAPM (load_nba_player_impact)", y = "nba_rapm() fit",
    caption = "Data: hoopR::load_nba_stats_possessions(), hoopR::load_nba_player_impact()"
  ) +
  theme_minimal()
```

![Scatter plot comparing RAPM fitted with nba_rapm() against the
published NBA player impact RAPM for players with at least 1,000
offensive possessions in
2025-26.](college-basketball-rapm-model_files/figure-html/compare_plot-1.png)

The two agree closely for regulars. To control the penalty yourself,
build the design and call
[`glmnet::glmnet()`](https://glmnet.stanford.edu/reference/glmnet.html)
with your own `lambda`.

For a single game you can build the possession frame from live NBA Stats
play-by-play with
[`nba_possession_lineups()`](https://hoopR.sportsdataverse.org/reference/nba_possession_lineups.md).
It calls stats.nba.com, so it is not run here, and one game (about 200
possessions) is far too few for a meaningful RAPM:

``` r

one_game <- nba_possession_lineups(game_id = "0022200001")
nba_rapm(one_game)   # pipeline illustration only
```

The same approach works for college:
[`load_ncaa_mbb_possessions()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
lists the ten players by stats.ncaa.org player id (`home_1_player_id` …
`away_5_player_id`) with `pts` and `poss_team`, which you can reshape
into offense/defense columns.

## Limitations

- **Retrodictive, not predictive.** RAPM describes what happened on the
  floor. As reported in the model card, single-season college RAPM
  predicts next season’s RAPM for returning players only modestly
  (Spearman about 0.31 for the single-season baseline).
- **Collinearity.** Players who always share the floor are separated
  only by the prior.
- **Low-possession shrinkage.** Low-minute players are pulled toward
  zero; a near-zero RAPM can mean “average” or “unknown”.
- **Not luck-adjusted.** Opponent three-point shooting luck is not
  removed from the target yet.
- **Within-team is not cross-team.** Do not compare
  [`load_ncaa_mbb_rapm_within_team()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  values between teams.
- **Names and ids.** League-wide `player` is `LAST.FIRST`; join on
  `player_id` (stats.ncaa.org) or `person_id` (stable across seasons and
  teams).

## Where to go next

- [NBA player impact
  model](https://hoopR.sportsdataverse.org/articles/nba-player-impact-model.md):
  RAPM with SPM priors, BPM, DARKO-style projections and WAR.
- [College basketball player value
  model](https://hoopR.sportsdataverse.org/articles/college-basketball-player-value-model.md):
  the box-score counterpart to RAPM.
- [College basketball player rating
  model](https://hoopR.sportsdataverse.org/articles/college-basketball-player-rating-model.md):
  the box score and on-court results in one rating.
- [College basketball team ratings
  model](https://hoopR.sportsdataverse.org/articles/college-basketball-team-ratings-model.md)
  and [win probability
  model](https://hoopR.sportsdataverse.org/articles/college-basketball-win-probability-model.md).
- [Basketball advanced
  metrics](https://hoopR.sportsdataverse.org/articles/basketball-advanced-metrics.md)
  for possessions and ratings.
- Reference: the [NCAA engine
  loaders](https://hoopR.sportsdataverse.org/reference/index.html#ncaa-men-s-college-basketball-play-by-play-engine-data-loaders)
  and
  [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md).
