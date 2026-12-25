# **Fit a Ridge-Regression RAPM Model from Possession Data**

**Fit a Ridge-Regression RAPM Model from Possession Data**

**Fit a Ridge-Regression RAPM Model from Possession Data**

## Usage

``` r
nba_rapm(possessions, alpha = NULL, ...)
```

## Arguments

- possessions:

  A possession-level stint matrix as produced by
  [`nba_possession_lineups()`](https://hoopR.sportsdataverse.org/reference/nba_possession_lineups.md),
  with columns `off_player_1` through `off_player_5`, `def_player_1`
  through `def_player_5` (integer NBA Stats person IDs), and `points`
  (numeric, points scored on that possession).

- alpha:

  Ridge penalty to fit at, a single positive number. `NULL` (the
  default) picks one for these possessions by cross-validation, so the
  scale of the ratings changes from one set of possessions to the next.
  sportsdataverse-py uses one fixed penalty for every season, about
  `2682.7` for the NBA: pass it to compare seasons, or to match its
  ratings.

- ...:

  Reserved for future keyword arguments (currently ignored).

## Value

A `hoopR_data` tibble with one row per player.

|  |  |  |
|----|----|----|
| col_name | types | description |
| player_id | integer | NBA Stats person ID. Rows are sorted ascending by player_id. |
| o_rapm | numeric | Offensive RAPM (per-100-possession points added on offense). Positive = better offensive player. |
| d_rapm | numeric | Defensive RAPM (per-100-possession points saved on defense). Positive = better defensive player (sign is flipped so good defense is positive). |
| rapm | numeric | Total RAPM = o_rapm + d_rapm. Positive = net positive impact. |
| off_poss | integer | Number of possessions the player appeared on offense. |
| def_poss | integer | Number of possessions the player appeared on defense. |

Returns a 0-row frame with the same schema when input is empty or all
possessions have NA lineup cells (never-raise).

**Note:** RAPM is expressed in per-100-possession units. A **full
season** of possessions (~5,000-8,000) is needed for statistically
meaningful estimates. Results from a single game (~150-250 possessions)
are highly unstable and are provided here for pipeline illustration
only.

Values are relative to average: an unpenalized intercept absorbs the
mean points per possession, and the ridge penalty applies equally to the
raw player indicators (no standardization), the same model as
sportsdataverse-py. The default penalties differ: this function chooses
one by cross-validation, sportsdataverse-py uses a fixed one. At the
same `alpha` the two return the same ratings. The data do not fix the
overall level of the offensive or defensive block (nor, therefore, of
`rapm`); the equal penalty sets it so that the plain average of `o_rapm`
over players, and of `d_rapm`, is 0. Possession-weighted means are not
fixed by the model: if playing time is correlated with player quality
they can be well away from 0. On the 2025-26 NBA regular season they
were +0.30 (O-RAPM) and +0.07 (D-RAPM).

Results are **deterministic**: the cross-validation uses fixed,
construction-based folds (not random), so repeated calls on the same
possessions return identical output with no need to set a seed.

## Details

     poss <- nba_possession_lineups(game_id = "0022200001")
     nba_rapm(poss)

## See also

Other NBA Lineup Functions:
[`nba_boxscoretraditionalv3()`](https://hoopR.sportsdataverse.org/reference/nba_boxscoretraditionalv3.md),
[`nba_fantasywidget()`](https://hoopR.sportsdataverse.org/reference/nba_fantasywidget.md),
[`nba_possession_lineups()`](https://hoopR.sportsdataverse.org/reference/nba_possession_lineups.md),
[`nba_shot_zones()`](https://hoopR.sportsdataverse.org/reference/nba_shot_zones.md),
[`nba_shotchartdetail()`](https://hoopR.sportsdataverse.org/reference/nba_shotchartdetail.md),
[`nba_teamdashboardbyclutch()`](https://hoopR.sportsdataverse.org/reference/nba_teamdashboard.md)

## Author

Saiem Gilani
