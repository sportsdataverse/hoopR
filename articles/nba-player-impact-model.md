# NBA Player Impact Model: RAPM, SPM, BPM, DARKO-Style Projections and WAR

**How much better does a team play with a given player on the floor,
after accounting for everyone else out there?** That is the question
every player-impact metric tries to answer.
[`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
returns the SportsDataverse’s answer for every NBA player-season since
1997: six estimates side by side, from a pure on/off regression (RAPM)
to a box-score model (BPM), a forward-looking projection (DARKO-style)
and a wins figure (WAR). This article explains what each column
estimates, how the suite is built, how well it validates, and where it
is weakest.

The official model card, with the full evaluation, lives in the data
repository:
[player_impact.md](https://github.com/sportsdataverse/hoopR-nba-stats-data/blob/main/docs/models/player_impact.md).
Numbers below are either computed in this article from the published
release, or quoted from the card and labeled “as reported in the model
card”.

## What does the dataset contain?

One row per player, season and season type (regular season and
playoffs), on a per-100-possession scale where noted.

| Engine | Columns | What it estimates |
|----|----|----|
| RAPM | `o_rapm`, `d_rapm`, `rapm`, `off_poss`, `def_poss` | Regularized adjusted plus-minus: a ridge regression of possession outcomes on who was on the floor. Points added per 100 possessions on offense and saved on defense. |
| adj-RAPM | `o_adj_rapm`, `d_adj_rapm`, `adj_rapm` | RAPM shrunk toward a box-score prior (the previous season’s SPM) instead of toward zero. |
| SPM | `ospm`, `dspm`, `spm` | Statistical plus-minus: a ridge regression that predicts RAPM from per-100 box-score stats. |
| BPM 2.0 | `obpm`, `dbpm`, `bpm` | Box plus-minus from box-score logs and listed positions. |
| DARKO-style | `boban_filtered_skill`, `boban_projected_rating`, `boban_projected_sd` | A Kalman filter over each player’s RAPM history with an aging curve: a current skill estimate and a projection for next season. |
| WAR | `war` | Wins above replacement: RAPM times a calibrated points-per-win factor, relative to a replacement level of -2.0. |

Plus identifiers and playing time: `player_id` (NBA Stats person id),
`player_name`, `team_id`, `team_abbreviation`, `teams`, `season`,
`season_type`, `min` and `gp`.

``` r

library(hoopR)
library(dplyr)
library(ggplot2)

impact <- load_nba_player_impact(seasons = 2024:2026)

impact |>
  count(season, season_type) |>
  tidyr::pivot_wider(names_from = season_type, values_from = n)
#> # A tibble: 3 × 3
#>   season Playoffs `Regular Season`
#>    <int>    <int>            <int>
#> 1   2024      214              572
#> 2   2025      219              569
#> 3   2026      230              582
```

## How is the suite built?

The model card describes the pipeline; in summary:

1.  **Possessions.** Every game’s NBA Stats play-by-play, rotation and
    box-score data are compiled into possessions with the ten players on
    the floor. This is the same kind of possession frame
    [`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
    publishes.
2.  **RAPM.** A ridge regression over those possessions, one column per
    player on offense and on defense, estimates each player’s offensive
    and defensive effect. The ridge penalty shrinks players with little
    playing time toward zero, which is what keeps RAPM stable enough to
    use. In the published data, `o_rapm` and `d_rapm` are centered:
    their mean over a season is zero.
3.  **SPM.** Once per season, a ridge regression is fit with box-score
    rates as inputs and the regular-season RAPM as the target. Playoffs
    are not used to fit it: a short playoff sample would train noise on
    noise.
4.  **adj-RAPM.** RAPM refit with a prior: instead of shrinking toward
    zero, each player shrinks toward the previous season’s
    possession-weighted blend of his regular-season and playoff SPM. A
    gap season breaks the chain on purpose.
5.  **BPM 2.0.** An independent box-score model using box logs and
    listed positions.
6.  **DARKO-style projection.** A per-season Kalman filter step over the
    RAPM panel with an aging curve. Playoff form enters as a
    possession-weighted blend, not as a second time step, so a season of
    aging is not applied twice.
7.  **WAR.** RAPM converted to wins with a calibrated points-per-win
    factor, against a replacement level of -2.0.

Seasons are built in order, earliest first, because SPM, adj-RAPM and
DARKO carry information forward from one season to the next.

## How do the engines relate to each other?

RAPM and adj-RAPM should agree closely (the prior stabilizes, it does
not overwrite), the box-score engines should agree with each other, and
each family should agree only partly with the other.

``` r

rs_2026 <- impact |>
  filter(season == 2026, season_type == "Regular Season")

rs_2026 |>
  select(rapm, adj_rapm, spm, bpm, boban_filtered_skill, war) |>
  cor(use = "pairwise.complete.obs") |>
  round(2)
#>                      rapm adj_rapm  spm  bpm boban_filtered_skill  war
#> rapm                 1.00     0.91 0.44 0.42                 1.00 0.85
#> adj_rapm             0.91     1.00 0.52 0.46                 0.90 0.80
#> spm                  0.44     0.52 1.00 0.86                 0.43 0.45
#> bpm                  0.42     0.46 0.86 1.00                 0.42 0.45
#> boban_filtered_skill 1.00     0.90 0.43 0.42                 1.00 0.83
#> war                  0.85     0.80 0.45 0.45                 0.83 1.00
```

In the 2025-26 regular season, RAPM and adj-RAPM correlate at r = 0.909
across 582 players (the model card reports 0.913 for the same
comparison).

``` r

rs_2026 |>
  filter(min >= 1000) |>
  ggplot(aes(bpm, rapm)) +
  geom_hline(yintercept = 0, colour = "grey80") +
  geom_vline(xintercept = 0, colour = "grey80") +
  geom_point(aes(size = min), alpha = 0.5, colour = "#2C3D50") +
  geom_smooth(method = "lm", se = FALSE, colour = "#A7C6E6") +
  scale_size_area(max_size = 3, guide = "none") +
  labs(
    title = "On/off impact vs box-score impact, 2025-26 regular season",
    subtitle = "Players with 1,000+ minutes; point size is minutes",
    x = "BPM (box plus-minus)", y = "RAPM (points per 100 possessions)",
    caption = "Data: hoopR::load_nba_player_impact()"
  ) +
  theme_minimal()
```

![Scatter plot of RAPM against BPM for NBA players with at least 1,000
minutes in the 2025-26 regular season, showing a positive but loose
relationship.](nba-player-impact-model_files/figure-html/rapm_vs_bpm-1.png)

## What does the SPM model lean on?

The fitted SPM coefficients are published beside the release as
`nba_player_impact_spm_coefficients.json`, one record per season.
Because the coefficients apply to per-100 rates with very different
spreads, multiplying each coefficient by its feature’s standard
deviation gives a comparable measure of importance:

``` r

spm_url <- paste0(
  "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
  "nba_player_impact/nba_player_impact_spm_coefficients.json"
)
spm <- tryCatch(jsonlite::fromJSON(spm_url), error = function(e) NULL)

if (!is.null(spm)) {
  rec <- spm$records
  i <- which(rec$season == 2026)
  coefs <- tibble(
    feature = rec$feature_names[[i]],
    o_coef = rec$o_coef[[i]],
    d_coef = rec$d_coef[[i]],
    feature_sd = rec$feature_sd[[i]]
  ) |>
    mutate(o_importance = abs(o_coef) * feature_sd,
           d_importance = abs(d_coef) * feature_sd) |>
    arrange(desc(o_importance + d_importance))

  cat("2026 fit:", rec$n_players_fit[i], "regular-season players, ridge alpha =",
      rec$ridge_alpha[i], ", train r(SPM, RAPM) =", round(rec$train_r_spm_vs_rapm[i], 3), "\n")
  coefs |> mutate(across(where(is.numeric), \(x) round(x, 3)))
}
#> 2026 fit: 582 regular-season players, ridge alpha = 100 , train r(SPM, RAPM) = 0.436
#> # A tibble: 11 × 6
#>    feature o_coef d_coef feature_sd o_importance d_importance
#>    <chr>    <dbl>  <dbl>      <dbl>        <dbl>        <dbl>
#>  1 pts      0.11   0.004      7.30         0.803        0.033
#>  2 fga     -0.049 -0.022      4.97         0.244        0.11 
#>  3 ast      0.089  0.025      2.71         0.242        0.068
#>  4 tov     -0.161 -0.054      1.29         0.207        0.07 
#>  5 dreb     0.03   0.068      2.75         0.083        0.186
#>  6 blk     -0.067  0.201      0.951        0.063        0.191
#>  7 stl      0.02   0.215      0.878        0.017        0.189
#>  8 oreb     0.053  0.049      1.90         0.101        0.093
#>  9 fg3m     0.006  0.081      1.57         0.01         0.127
#> 10 pf      -0.019 -0.044      1.64         0.032        0.072
#> 11 fta      0.004 -0.011      2.89         0.013        0.033
```

Scoring volume drives the offensive side and steals, blocks and
defensive rebounds the defensive side, which is the usual shape of a
box-score plus-minus. The training correlation between SPM and its RAPM
target is moderate by design: the box score misses much of what RAPM
sees (screens, spacing, help defense).

## How well does it validate?

### Year-over-year reliability

A rating that measures something real about a player should persist from
one season to the next. We correlate each player’s regular-season RAPM
with his RAPM the following season:

``` r

rs <- impact |>
  filter(season_type == "Regular Season") |>
  distinct(player_id, season, .keep_all = TRUE)

pairs <- rs |>
  select(player_id, season, rapm, bpm, boban_projected_rating) |>
  inner_join(rs |> transmute(player_id, season = season - 1, rapm_next = rapm, bpm_next = bpm),
             by = c("player_id", "season"))

pairs |>
  group_by(season) |>
  summarise(
    n = n(),
    rapm_yoy = cor(rapm, rapm_next),
    bpm_yoy = cor(bpm, bpm_next),
    boban_forward_r = cor(boban_projected_rating, rapm_next),
    boban_forward_mae = mean(abs(boban_projected_rating - rapm_next)),
    carry_forward_mae = mean(abs(rapm - rapm_next))
  ) |>
  mutate(across(-c(season, n), \(x) round(x, 3)))
#> # A tibble: 2 × 7
#>   season     n rapm_yoy bpm_yoy boban_forward_r boban_forward_mae
#>    <dbl> <int>    <dbl>   <dbl>           <dbl>             <dbl>
#> 1   2024   447    0.367   0.346           0.36               1.56
#> 2   2025   464    0.366   0.37            0.353              1.65
#> # ℹ 1 more variable: carry_forward_mae <dbl>
```

Here `season` is the season the projection was made in. Single-season
RAPM is noisy: its year-over-year correlation is modest. The box-score
BPM is somewhat more stable in these seasons, because box-score rates
stabilize faster than on/off differentials. Over the full 1997-2026
history, as reported in the model card, RAPM’s year-over-year
reliability is 0.357 across 11,272 player pairs.

### DARKO-style forward validation

`boban_projected_rating` is made with information through season *t*
only, so comparing it with realized RAPM in season *t + 1* is an honest
out-of-sample test. The table above includes that test for the seasons
loaded here, plus a “carry-forward” baseline that simply assumes next
season’s RAPM equals this season’s. As reported in the model card:

- The possession-weighted mean forward correlation is 0.362 over 28
  season pairs.
- Much of the shortfall is target noise: holding the projection and
  players fixed and averaging the target over two or three future
  seasons lifts the correlation from about 0.37 to about 0.44.
- The projection does not beat carry-forward RAPM on *ranking* (their
  correlations are within about 0.01), but it has lower mean absolute
  error against every target. Read `boban_projected_rating` as a
  better-calibrated magnitude, not a better ordering.

### Agreement with an external RAPM

As reported in the model card, over the 14 seasons 2010-2023 the suite’s
RAPM correlates with Ryan Davis’s published single-season RAPM at r =
0.948 to 0.990, and beats a minutes-played baseline by 0.60 to 0.75
correlation points. Those observations are frozen as publish floors, so
a release whose RAPM drifted from them would be blocked.

## Who rated highest in 2025-26?

``` r

rs_2026 |>
  filter(min >= 500) |>
  arrange(desc(war)) |>
  select(player_name, team_abbreviation, gp, min, rapm, adj_rapm, bpm, war) |>
  mutate(min = round(min), across(rapm:war, \(x) round(x, 2))) |>
  head(15)
#> # A tibble: 15 × 8
#>    player_name          team_abbreviation    gp   min  rapm adj_rapm   bpm   war
#>    <chr>                <chr>             <int> <dbl> <dbl>    <dbl> <dbl> <dbl>
#>  1 Shai Gilgeous-Alexa… OKC                  68  2261  6.88     7.97 11.1  11.1 
#>  2 Dyson Daniels        ATL                  76  2523  5.43     4.96  1.5  10.4 
#>  3 Derrick White        BOS                  77  2623  5.42     5.31  3.39 10.2 
#>  4 Amen Thompson        HOU                  79  2954  4.4      4.25  3.05 10.0 
#>  5 Victor Wembanyama    SAS                  64  1867  7.3      7.93  7.88  9.58
#>  6 Nikola Jokić         DEN                  65  2265  5.36     7.63 14.0   9.29
#>  7 Kawhi Leonard        LAC                  65  2087  6.38     6.17  5.84  9.24
#>  8 Chet Holmgren        OKC                  69  1997  6.42     6.18  3.7   9.2 
#>  9 Bam Adebayo          MIA                  73  2363  4.74     5.02  0.8   8.96
#> 10 Cade Cunningham      DET                  64  2172  4.59     4.65  6.61  7.84
#> 11 Donte DiVincenzo     MIN                  82  2497  3.61     3.18  1.31  7.75
#> 12 Julian Champagnie    SAS                  82  2267  4.08     3.35  0.73  7.62
#> 13 Donovan Mitchell     CLE                  70  2341  3.75     4.15  4.55  7.49
#> 14 OG Anunoby           NYK                  67  2226  4.18     3.62  1.34  7.4 
#> 15 Scottie Barnes       TOR                  80  2681  2.77     3.14  4.2   6.95
```

Read the leaderboard as tiers, not a strict ranking (see the uncertainty
note below).

## A rating for a date: `load_nba_current_impact()`

A season rating looks back over the whole season. In the opening weeks
it has almost nothing to go on, and in a test of a betting or lineup
idea it gives away games that hadn’t been played yet.
[`load_nba_current_impact()`](https://hoopR.sportsdataverse.org/reference/load_nba_current_impact.md)
is dated: once a week from opening night, it rates every player with a
game in the past year, from the games before that day and none after it.

It starts from the player’s box scores over the past 365 days, then
corrects that guess with how the team did while the player was on the
floor. The scale is points per 100 possessions, and a positive defensive
rating is good defense.

``` r

current <- load_nba_current_impact(seasons = 2026)

names <- impact |>
  filter(season == 2026, season_type == "Regular Season") |>
  distinct(player_id, player_name)

current |>
  filter(as_of == max(as_of)) |>
  inner_join(names, by = "player_id") |>
  slice_max(current_impact, n = 10) |>
  select(player_name, as_of, o_current_impact, d_current_impact, current_impact) |>
  mutate(across(where(is.double) & !as_of, \(x) round(x, 2)))
#> # A tibble: 10 × 5
#>    player_name       as_of      o_current_impact d_current_impact current_impact
#>    <chr>             <date>                <dbl>            <dbl>          <dbl>
#>  1 Nikola Jokić      2026-04-07             8.67             1.87          10.6 
#>  2 Shai Gilgeous-Al… 2026-04-07             7.1              2.12           9.22
#>  3 Kawhi Leonard     2026-04-07             6.12             1.95           8.07
#>  4 Victor Wembanyama 2026-04-07             2.43             5.64           8.07
#>  5 Giannis Antetoko… 2026-04-07             5.28             1.34           6.62
#>  6 Joel Embiid       2026-04-07             3.02             2.88           5.9 
#>  7 Luka Dončić       2026-04-07             5.48             0.17           5.65
#>  8 Cade Cunningham   2026-04-07             4.39             1.02           5.41
#>  9 Jayson Tatum      2026-04-07             2.89             2.26           5.15
#> 10 Jimmy Butler III  2026-04-07             3.63             1.48           5.11
```

In the test behind it, each rating predicted the points of every
possession in the next 28 days, once a week from 2014 to 2026. The error
is the average squared miss per possession. The gaps are small because
one possession is mostly chance, but the 95% range of each is above
zero.

| Rating                                                  | Error    |
|---------------------------------------------------------|----------|
| Current impact                                          | 1.369589 |
| This season’s possessions, with the same starting guess | 1.369780 |
| Box score guess alone                                   | 1.370099 |
| This season’s possessions and box scores only           | 1.370142 |

It beat each of the other three in all 13 seasons. Its lead over the
last row was biggest in the first four weeks. The whole test is in the
[sportsdataverse-py
write-up](https://py.sportsdataverse.org/docs/guides/models/current-player-impact).

**Never use a row dated after the decision you are testing.** The
settings were fitted on 2007 to 2013, so test an idea on 2014 and later.

## How do I reproduce or extend it?

- **Use the published ratings:**
  `load_nba_player_impact(seasons = 1997:2026)` or `seasons = TRUE` for
  every season.
- **Fit RAPM yourself:**
  [`load_nba_stats_possessions()`](https://hoopR.sportsdataverse.org/reference/load_nba_stats_coaches.md)
  publishes the possession frame with the ten players on the floor, and
  [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  fits a ridge RAPM on it in a few seconds. The [RAPM model
  article](https://hoopR.sportsdataverse.org/articles/college-basketball-rapm-model.html#fit-your-own-rapm-in-r-with-nba_rapm)
  walks through that fit and compares it with this release. Its design
  differs from the suite’s (see that section), so expect close but not
  identical numbers.
- **Join to other data:** `player_id` is the NBA Stats person id, the
  same key as `load_nba_stats_*()` and `nba_*()` functions; the
  [crosswalk
  functions](https://hoopR.sportsdataverse.org/reference/index.html#cross-source-crosswalks)
  map it to ESPN ids.

## Limitations

- **No intervals yet.** No engine ships a standard error. As reported in
  the model card, a prototype that resampled whole games over the
  2023-24 regular season (25 replicates) found a median RAPM standard
  error of 2.60 per 100 possessions for players with 1,000+ possessions,
  wider than the 1.41 cross-sectional standard deviation of RAPM in the
  same group. Single-season RAPM differences between two good players
  are usually not meaningful.
- **Collinearity.** Players who almost always share the floor are hard
  to separate; the ridge penalty splits credit between them rather than
  resolving it.
- **Box-score blind spots.** SPM and BPM only see what reaches the box
  score.
- **WAR inherits RAPM’s noise.** It is a rescaling of RAPM, not an
  independent estimate.
- **Season types.** Play-in games are not modeled as a separate season
  type.

## Where to go next

- [College basketball RAPM
  model](https://hoopR.sportsdataverse.org/articles/college-basketball-rapm-model.md),
  including a hands-on
  [`nba_rapm()`](https://hoopR.sportsdataverse.org/reference/nba_rapm.md)
  fit.
- [Basketball advanced
  metrics](https://hoopR.sportsdataverse.org/articles/basketball-advanced-metrics.md)
  for the box-score rates SPM and BPM are built from.
- [College basketball player value
  model](https://hoopR.sportsdataverse.org/articles/college-basketball-player-value-model.md),
  the college box plus-minus.
- [Getting Started with
  hoopR](https://hoopR.sportsdataverse.org/articles/getting-started-hoopR.md)
  and the [NBA
  cookbook](https://hoopR.sportsdataverse.org/articles/nba-cookbook.md).
- Reference:
  [`load_nba_player_impact()`](https://hoopR.sportsdataverse.org/reference/load_mbb_player_value.md)
  in the [Model Dataset
  Loaders](https://hoopR.sportsdataverse.org/reference/index.html#model-dataset-loaders)
  section.
