# **Load cleaned NCAA men's college basketball play-by-play from the data repo**

Loads season-level NCAA men's college basketball play-by-play. One row
per event, with reconstructed 5-man lineups, possession numbering, shot
context (transition/paint/second-chance), and an ESPN game-id crosswalk.
Produced by the sportsdataverse-py `ncaa_mbb` engine (stats.ncaa.org
play-by-play parsed, cleaned, and enriched); backed by the
`ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_pbp` release
tag as csv.gz/parquet/rds.

Loads shot-chart events for NCAA men's college basketball – one row per
field goal attempt, with court coordinates, distance, shot zone, and
made/missed result. Coordinates are only available from the 2019 season
onward (stats.ncaa.org did not publish shot-location data before then),
so `seasons` has a 2019 floor even though most sibling NCAA MBB datasets
start at 2010. Produced by the sportsdataverse-py `ncaa_mbb` engine;
backed by the `ncaa-mbb-hoops-data` pipeline, published to the
`ncaa_mbb_shots` release tag as csv.gz/parquet/rds.

Loads reconstructed 5-man lineup stints for NCAA men's college
basketball – one row per contiguous stretch a specific 5-player lineup
was on court for a team, with on/off scoring, shooting, and rebounding
splits plus the matching opponent (`opp_*`) splits. Produced by the
sportsdataverse-py `ncaa_mbb` engine's lineup reconstructor; backed by
the `ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_lineups`
release tag as csv.gz/parquet/rds.

Loads reconstructed 10-man matchup stints (the home 5-man lineup crossed
with the away 5-man lineup) for NCAA men's college basketball – one row
per contiguous stretch both lineups were on court together, with the
score at stint start/end and both team's lineup rosters. Produced by the
sportsdataverse-py `ncaa_mbb` engine's lineup reconstructor; backed by
the `ncaa-mbb-hoops-data` pipeline, published to the
`ncaa_mbb_matchup_stints` release tag as csv.gz/parquet/rds.

Loads possession-level data for NCAA men's college basketball – one row
per offensive possession, with the on-court 5-man lineups for both
teams, points scored, assist/transition/garbage-time flags, and the
possession's first and last event types. Produced by the
sportsdataverse-py `ncaa_mbb` engine's possession detector; backed by
the `ncaa-mbb-hoops-data` pipeline, published to the
`ncaa_mbb_possessions` release tag as csv.gz/parquet/rds.

Loads within-team regularized adjusted plus-minus (RAPM) ratings for
NCAA men's college basketball – one row per player-team-season, fit
against teammate lineup variation within that team's own possessions
(not a cross-team national RAPM). Produced by the sportsdataverse-py
`ncaa_mbb` engine's RAPM model on top of the reconstructed
lineup/possession data; backed by the `ncaa-mbb-hoops-data` pipeline,
published to the `ncaa_mbb_rapm_within_team` release tag as
csv.gz/parquet/rds. The default season falls back to the newest
published one, with a message, until its file is published. Its sign
convention differs from `load_ncaa_mbb_rapm()`: `rapm_def` is points
allowed, so a negative value is good, and
`rapm_net = rapm_off - rapm_def`; the league-wide file's positive
`drapm` is good and its `rapm_net = orapm + drapm`.

Loads league-wide regularized adjusted plus-minus (RAPM) ratings for
NCAA men's college basketball – one row per player-season, fit against
lineup variation across all Division I stints for that season (not a
within-team RAPM). Produced by the sportsdataverse-py `ncaa_mbb`
engine's league-wide stint-ridge RAPM solver (Torvik-gated to Division I
teams) on top of the reconstructed lineup/possession data; backed by the
`ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_rapm` release
tag as csv.gz/parquet/rds.

Loads advanced per-player, per-game box scores for NCAA men's college
basketball – one row per player-game, with shooting splits by zone
(rim/mid/3), transition and half-court splits, assisted-vs-unassisted
splits, and shot-zone efficiency rates. A superset of the traditional
box score (points/rebounds/assists/steals/blocks/turnovers/fouls are
included alongside the advanced splits). Produced by the
sportsdataverse-py `ncaa_mbb` engine; backed by the
`ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_player_box`
release tag as csv.gz/parquet/rds.

Loads advanced per-team, per-game box scores for NCAA men's college
basketball – one row per team-game, with offensive/defensive ratings,
shot-zone rates and efficiency (rim/mid/3), rebounding/assist/turnover
rates, and the matching opponent (`d_*`) splits. Produced by the
sportsdataverse-py `ncaa_mbb` engine; backed by the
`ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_team_box`
release tag as csv.gz/parquet/rds.

Loads a lightweight season roster for NCAA men's college basketball –
one row per player-team-season with a games-played count. For the fuller
roster (jersey, class, position, height, hometown, high school), use
`load_ncaa_mbb_team_rosters()`. Produced by the sportsdataverse-py
`ncaa_mbb` engine; backed by the `ncaa-mbb-hoops-data` pipeline,
published to the `ncaa_mbb_rosters` release tag as csv.gz/parquet/rds.

Loads the full season roster for NCAA men's college basketball – one row
per player-team-season with jersey number, class year, position, height,
hometown, high school, and games played/started. Produced by the
sportsdataverse-py `ncaa_mbb` engine; backed by the
`ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_team_rosters`
release tag as csv.gz/parquet/rds.

Loads season schedules/results for NCAA men's college basketball – one
row per game with home/away teams and final scores. Produced by the
sportsdataverse-py `ncaa_mbb` engine; backed by the
`ncaa-mbb-hoops-data` pipeline, published to the `ncaa_mbb_schedule`
release tag as csv.gz/parquet/rds.

Loads the season-level stats.ncaa.org team-id / conference crosswalk for
NCAA men's college basketball – one row per team-season. Useful for
joining `ncaa_team_id` columns on the other `ncaa_mbb_*` datasets back
to a team name and conference. Produced by the sportsdataverse-py
`ncaa_mbb` engine; backed by the `ncaa-mbb-hoops-data` pipeline,
published to the `ncaa_mbb_team_ids` release tag as csv.gz/parquet/rds.

## Usage

``` r
load_ncaa_mbb_pbp(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_shots(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_lineups(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_matchup_stints(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_possessions(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_rapm_within_team(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_rapm(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_player_box(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_team_box(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_rosters(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_team_rosters(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_schedule(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_mbb_team_ids(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `ncaa_mbb_pbp` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_pbp>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_shots` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_shots>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_lineups` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_lineups>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_matchup_stints` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_matchup_stints>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_possessions` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_possessions>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_rapm_within_team` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_rapm_within_team>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_rapm` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_rapm>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_player_box` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_player_box>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_team_box` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_team_box>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_rosters` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_rosters>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_team_rosters` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_team_rosters>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_schedule` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_schedule>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

The `ncaa_mbb_team_ids` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_team_ids>,
published by <https://github.com/sportsdataverse/ncaa-mbb-hoops-data>.

## Arguments

- seasons:

  A vector of 4-digit season-ending years for NCAA men's college
  basketball (e.g. `2024` for the 2023-24 season). Published coverage
  runs 2010 through the most recent season, with no gaps. Pass
  `seasons = TRUE` for every published season. (Min: 2010)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per play-by-play event. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_pbp")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per shot attempt. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_shots")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per lineup stint. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_lineups")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per matchup stint. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_matchup_stints")`) and in
the searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per possession. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_possessions")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per player-team-season. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_rapm_within_team")`) and
in the searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per player-season. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_rapm")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per player-game. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_player_box")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per team-game. Its columns are listed
in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_team_box")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per player-team-season. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_rosters")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per player-team-season. Its columns
are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_team_rosters")`) and in
the searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_schedule")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

A `hoopR_data` tibble with one row per team-season. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "load_ncaa_mbb_team_ids")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

League-wide regularized adjusted plus-minus – a single ridge fit over
all Division I stints per season, distinct from
`load_ncaa_mbb_rapm_within_team()`'s within-team fit. Published coverage
starts with the 2011 season. The default season falls back to the newest
published one, with a message, until its file is published.

## See also

Other NCAA MBB loader functions:
[`load_ncaa_mbb_blended_rating()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_blended_rating.md),
[`load_ncaa_mbb_linescore()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_linescore.md),
[`load_ncaa_mbb_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_metric_curves.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  # One season is a ~80 MB download.
  try(load_ncaa_mbb_pbp(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 1,393,062 × 150
#>    game_date  home       away  period clock game_time game_seconds home_score
#>    <chr>      <chr>      <chr>  <int> <chr> <chr>            <int>      <int>
#>  1 12/05/2026 Lindenwood Omaha      1 19:59 00:01                1          0
#>  2 12/05/2026 Lindenwood Omaha      1 19:59 00:01                1          0
#>  3 12/05/2026 Lindenwood Omaha      1 19:35 00:25               25          0
#>  4 12/05/2026 Lindenwood Omaha      1 19:18 00:42               42          0
#>  5 12/05/2026 Lindenwood Omaha      1 19:18 00:42               42          0
#>  6 12/05/2026 Lindenwood Omaha      1 19:18 00:42               42          1
#>  7 12/05/2026 Lindenwood Omaha      1 19:18 00:42               42          2
#>  8 12/05/2026 Lindenwood Omaha      1 18:53 01:07               67          2
#>  9 12/05/2026 Lindenwood Omaha      1 18:48 01:12               72          2
#> 10 12/05/2026 Lindenwood Omaha      1 18:42 01:18               78          2
#> # ℹ 1,393,052 more rows
#> # ℹ 142 more variables: away_score <int>, event_team <chr>,
#> #   event_description <chr>, player_1 <chr>, player_2 <chr>, event_type <chr>,
#> #   event_result <chr>, shot_value <int>, event_length <int>, poss_num <int>,
#> #   poss_team <chr>, poss_length <int>, is_transition <lgl>, home_1 <chr>,
#> #   home_2 <chr>, home_3 <chr>, home_4 <chr>, home_5 <chr>, away_1 <chr>,
#> #   away_2 <chr>, away_3 <chr>, away_4 <chr>, away_5 <chr>, status <chr>, …
# }
# \donttest{
  # One season is a ~10 MB download.
  try(load_ncaa_mbb_shots(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 328,508 × 19
#>    season team_id    shooter_id  shot_x shot_y dist_ft shot_zone shot_type made 
#>     <int> <chr>      <chr>        <dbl>  <dbl>   <dbl> <chr>     <chr>     <lgl>
#>  1   2027 Omaha      DeThompson    9     25.1    26.6  abovebre… unknown   TRUE 
#>  2   2027 Omaha      JuBolis     -17.5   19.4    26.2  abovebre… unknown   FALSE
#>  3   2027 Lindenwood MaDiouf      -1.5    2.52    2.93 rim       unknown   FALSE
#>  4   2027 Omaha      IsOndekane    0      5.34    5.34 paint     unknown   FALSE
#>  5   2027 Lindenwood MaDiouf       2      1.58    2.55 rim       unknown   TRUE 
#>  6   2027 Omaha      GrStubblef…  18.5   16.6    24.9  abovebre… unknown   FALSE
#>  7   2027 Lindenwood MaMason       2      1.58    2.55 rim       unknown   FALSE
#>  8   2027 Omaha      DeThompson   -5     24.1    24.7  abovebre… unknown   TRUE 
#>  9   2027 Lindenwood MaDiouf       1.50  24.1    24.2  abovebre… unknown   FALSE
#> 10   2027 Omaha      DeThompson   10.0   23.2    25.3  abovebre… unknown   FALSE
#> # ℹ 328,498 more rows
#> # ℹ 10 more variables: point_value <int>, period <int>, sec_left <dbl>,
#> #   source <chr>, contest_id <chr>, ncaa_team_id <chr>, espn_team_id <int>,
#> #   shooter_player_id <chr>, shooter_clean_name <chr>, espn_game_id <int>
# }
# \donttest{
  # One season is a ~20 MB download.
  try(load_ncaa_mbb_lineups(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 129,279 × 77
#>    lineup_key   date  location_type team  team_year opponent lineup_id start_min
#>    <chr>        <chr> <chr>         <chr>     <int> <chr>    <chr>         <dbl>
#>  1 961358b60a4… 2026… Home          Lind…      2026 Omaha    DoClay_M…      0   
#>  2 da2321b56af… 2026… Home          Lind…      2026 Omaha    DoClay_M…      9.88
#>  3 efa550dcd8b… 2026… Home          Lind…      2026 Omaha    MaDiop_M…     11.2 
#>  4 540d0d5d06a… 2026… Home          Lind…      2026 Omaha    MaDiouf_…     12.1 
#>  5 e60f36443df… 2026… Home          Lind…      2026 Omaha    DeRollin…     12.9 
#>  6 851a0e49236… 2026… Home          Lind…      2026 Omaha    DeRollin…     15.5 
#>  7 d898a2a6a61… 2026… Home          Lind…      2026 Omaha    DeRollin…     16.9 
#>  8 8cf8f182a6c… 2026… Home          Lind…      2026 Omaha    MaArchie…     17.8 
#>  9 fb294a27d19… 2026… Home          Lind…      2026 Omaha    DeRollin…     19.4 
#> 10 540d0d5d06a… 2026… Home          Lind…      2026 Omaha    MaDiouf_…     20   
#> # ℹ 129,269 more rows
#> # ℹ 69 more variables: end_min <dbl>, duration_mins <dbl>, player_1 <chr>,
#> #   player_2 <chr>, player_3 <chr>, player_4 <chr>, player_5 <chr>,
#> #   players_in <chr>, players_out <chr>, start_scored <int>,
#> #   start_allowed <int>, end_scored <int>, end_allowed <int>, start_diff <int>,
#> #   end_diff <int>, player_count_error <lgl>, poss <int>, pts <int>,
#> #   plus_minus <int>, fga <int>, fgm <int>, rima <int>, rimm <int>, …
# }
# \donttest{
  # One season is a ~12 MB download.
  try(load_ncaa_mbb_matchup_stints(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 110,222 × 33
#>    contest_id season game_date  home   away  game_stint_num period start_seconds
#>    <chr>       <int> <chr>      <chr>  <chr>          <int>  <int>         <int>
#>  1 6607169      2027 12/05/2026 Linde… Omaha              1      1             1
#>  2 6607169      2027 12/05/2026 Linde… Omaha              2      1           163
#>  3 6607169      2027 12/05/2026 Linde… Omaha              3      1           181
#>  4 6607169      2027 12/05/2026 Linde… Omaha              4      1           247
#>  5 6607169      2027 12/05/2026 Linde… Omaha              5      1           270
#>  6 6607169      2027 12/05/2026 Linde… Omaha              6      1           304
#>  7 6607169      2027 12/05/2026 Linde… Omaha              7      1           357
#>  8 6607169      2027 12/05/2026 Linde… Omaha              8      1           377
#>  9 6607169      2027 12/05/2026 Linde… Omaha              9      1           387
#> 10 6607169      2027 12/05/2026 Linde… Omaha             10      1           593
#> # ℹ 110,212 more rows
#> # ℹ 25 more variables: end_seconds <int>, duration_seconds <int>,
#> #   matchup_key <chr>, home_lineup_key <chr>, away_lineup_key <chr>,
#> #   home_lineup <chr>, away_lineup <chr>, end_home_score <int>,
#> #   end_away_score <int>, n_events <int>, n_possessions <int>,
#> #   start_home_score <int>, start_away_score <int>, home_pts <int>,
#> #   away_pts <int>, home_1 <chr>, home_2 <chr>, home_3 <chr>, home_4 <chr>, …
# }
# \donttest{
  # One season is a ~17 MB download.
  try(load_ncaa_mbb_possessions(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 391,598 × 56
#>    game_date  home   away  period poss_num poss_team home_1 home_2 home_3 home_4
#>    <chr>      <chr>  <chr>  <int>    <int> <chr>     <chr>  <chr>  <chr>  <chr> 
#>  1 12/05/2026 Linde… Omaha      1        1 Omaha     MAKHA… MARSA… NOAH.… SHAMI…
#>  2 12/05/2026 Linde… Omaha      1        2 Lindenwo… MAKHA… MARSA… NOAH.… SHAMI…
#>  3 12/05/2026 Linde… Omaha      1        3 Omaha     MAKHA… MARSA… NOAH.… SHAMI…
#>  4 12/05/2026 Linde… Omaha      1        4 Lindenwo… MAKHA… MARSA… NOAH.… SHAMI…
#>  5 12/05/2026 Linde… Omaha      1        5 Omaha     MAKHA… MARSA… NOAH.… SHAMI…
#>  6 12/05/2026 Linde… Omaha      1        6 Lindenwo… MAKHA… MARSA… NOAH.… SHAMI…
#>  7 12/05/2026 Linde… Omaha      1        7 Omaha     MAKHA… MARSA… NOAH.… SHAMI…
#>  8 12/05/2026 Linde… Omaha      1        8 Lindenwo… MAKHA… MARSA… NOAH.… SHAMI…
#>  9 12/05/2026 Linde… Omaha      1        9 Omaha     MAKHA… MARSA… NOAH.… SHAMI…
#> 10 12/05/2026 Linde… Omaha      1       10 Lindenwo… MAKHA… MARSA… NOAH.… SHAMI…
#> # ℹ 391,588 more rows
#> # ℹ 46 more variables: home_5 <chr>, away_1 <chr>, away_2 <chr>, away_3 <chr>,
#> #   away_4 <chr>, away_5 <chr>, home_score <int>, away_score <int>, pts <int>,
#> #   is_assisted <int>, is_transition <int>, is_garbage_time <int>,
#> #   start_event_type <chr>, first_shot_time <int>, first_shot_type <chr>,
#> #   last_event_time <int>, last_event_type <chr>, contest_id <chr>,
#> #   home_ncaa_team_id <chr>, home_espn_team_id <int>, …
# }
# \donttest{
  try(load_ncaa_mbb_rapm_within_team(seasons = most_recent_mbb_season()))
#> Warning: Failed to read
#> <https://github.com/sportsdataverse/sportsdataverse-data/releases/download/ncaa_mbb_rapm_within_team/ncaa_mbb_rapm_within_team_2027.rds>
#> after 1 attempt.
#> ! The result is incomplete: it is missing this file.
#> ✖ cannot open the connection to
#>   'https://github.com/sportsdataverse/sportsdataverse-data/releases/download/ncaa_mbb_rapm_within_team/ncaa_mbb_rapm_within_team_2027.rds';
#>   cannot open URL
#>   'https://github.com/sportsdataverse/sportsdataverse-data/releases/download/ncaa_mbb_rapm_within_team/ncaa_mbb_rapm_within_team_2027.rds':
#>   HTTP status was '404 Not Found'
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 0 × 0
# }
# \donttest{
  try(load_ncaa_mbb_rapm(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 5,164 × 14
#>    season player_id person_id     player     team  orapm drapm rapm_net off_poss
#>     <int> <chr>     <chr>         <chr>      <chr> <dbl> <dbl>    <dbl>    <int>
#>  1   2027 11476490  pa460bb65ae77 MOTIEJUS.… Ariz…  6.50  6.89    13.4       691
#>  2   2027 11475953  p846ff4eb8f1e PRYCE.SAN… Nebr…  9.53  2.83    12.4       713
#>  3   2027 11472863  p6e9d93df6890 TYLER.TAN… Vand…  5.53  5.82    11.4       717
#>  4   2027 11483673  p282bb9c701d5 JOSEPH.TU… Hous…  6.11  5.09    11.2       536
#>  5   2027 11956217  p2004c1baf42d ADAM.CLARK Ole …  4.14  6.40    10.5       716
#>  6   2027 11479671  p0fec10ae4c09 ANDREJ.ST… Illi…  7.79  2.17     9.96      528
#>  7   2027 11956201  pc795a21e83de FLORY.BID… Loui…  4.06  5.77     9.83      658
#>  8   2027 11478793  pe5cb03de1ae3 BRADEN.HU… Gonz…  5.09  4.54     9.63      596
#>  9   2027 11476878  pe706f0f5f849 THOMAS.HA… Flor…  6.66  2.85     9.50      708
#> 10   2027 11638858  p28cf4217a661 DEDAN.THO… Hous…  5.52  3.84     9.36      660
#> # ℹ 5,154 more rows
#> # ℹ 5 more variables: def_poss <int>, estimand <chr>, orapm_se <dbl>,
#> #   drapm_se <dbl>, rapm_net_se <dbl>
# }
# \donttest{
  # One season is a ~10 MB download.
  try(load_ncaa_mbb_player_box(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 61,618 × 125
#>    game_date home  away  team  player  mins o_poss   pts   orb   drb   ast   stl
#>    <chr>     <chr> <chr> <chr> <chr>  <dbl>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#>  1 12/05/20… Lind… Omaha Lind… DEREK… 11.9      22     2     0     1     0     1
#>  2 12/05/20… Lind… Omaha Lind… DOM.C… 19.4      38     7     3     1     0     3
#>  3 12/05/20… Lind… Omaha Lind… KELLE… 15.7      30     2     0     0     2     0
#>  4 12/05/20… Lind… Omaha Lind… MAKHA… 26.2      50    10     1     4     2     2
#>  5 12/05/20… Lind… Omaha Lind… MALEK…  6.7      12     2     1     0     1     0
#>  6 12/05/20… Lind… Omaha Lind… MARSA… 17.3      32     8     2     4     0     1
#>  7 12/05/20… Lind… Omaha Lind… MATAR…  3.42      6     0     0     0     0     0
#>  8 12/05/20… Lind… Omaha Lind… NOAH.… 19.0      35     0     1     2     0     0
#>  9 12/05/20… Lind… Omaha Lind… PARKE… 18.5      33    14     4     2     1     0
#> 10 12/05/20… Lind… Omaha Lind… SHAMI… 31.7      57    18     1     1     1     2
#> # ℹ 61,608 more rows
#> # ℹ 113 more variables: blk <dbl>, tov <dbl>, pf <dbl>, ts_pct <dbl>,
#> #   efg_pct <dbl>, fgm <dbl>, fga <dbl>, fg_pct <dbl>, tpm <dbl>, tpa <dbl>,
#> #   tp_pct <dbl>, ftm <dbl>, fta <dbl>, ft_pct <dbl>, rimm <dbl>, rima <dbl>,
#> #   rim_pct <dbl>, midm <dbl>, mida <dbl>, mid_pct <dbl>, pbackm <dbl>,
#> #   pbacka <dbl>, pback_pct <dbl>, blk_rim <dbl>, blk_mid <dbl>,
#> #   blk_three <dbl>, pct_fga_trans <dbl>, pct_tpa_trans <dbl>, …
# }
# \donttest{
  try(load_ncaa_mbb_team_box(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 5,520 × 81
#>    home   away  team   mins o_mins d_mins o_poss d_poss  ortg  drtg netrtg   pts
#>    <chr>  <chr> <chr> <dbl>  <dbl>  <dbl>  <dbl>  <dbl> <dbl> <dbl>  <dbl> <dbl>
#>  1 Linde… Omaha Lind…  39.3   19.8   19.6     71     70 100   120   -20       71
#>  2 Linde… Omaha Omaha  39.3   19.6   19.8     70     71 120   100    20       84
#>  3 Linde… NIU   Lind…  39.3   17.1   22.2     69     70  97.1  87.1   9.96    67
#>  4 Linde… NIU   NIU    39.3   22.2   17.1     70     69  87.1  97.1  -9.96    61
#>  5 Linde… East… East…  39.4   25.4   13.9     73     72  60.3 160.  -99.4     44
#>  6 Linde… East… Lind…  39.4   13.9   25.4     72     73 160.   60.3  99.4    115
#>  7 Linde… West… Lind…  39.7   14.0   25.7     78     78 133.   61.5  71.8    104
#>  8 Linde… West… West…  39.7   25.7   14.0     78     78  61.5 133.  -71.8     48
#>  9 Linde… Miss… Lind…  39.4   17.1   22.4     80     79 136.   75.9  60.3    109
#> 10 Linde… Miss… Miss…  39.4   22.4   17.1     79     80  75.9 136.  -60.3     60
#> # ℹ 5,510 more rows
#> # ℹ 69 more variables: d_pts <dbl>, fga <dbl>, d_fga <dbl>, fgm <dbl>,
#> #   d_fgm <dbl>, tpa <dbl>, d_tpa <dbl>, tpm <dbl>, d_tpm <dbl>, fta <dbl>,
#> #   d_fta <dbl>, ftm <dbl>, d_ftm <dbl>, rima <dbl>, d_rima <dbl>, rimm <dbl>,
#> #   d_rimm <dbl>, orb <dbl>, d_orb <dbl>, drb <dbl>, d_drb <dbl>, blk <dbl>,
#> #   d_blk <dbl>, to <dbl>, d_to <dbl>, ast <dbl>, d_ast <dbl>, e_poss <dbl>,
#> #   fg_pct <dbl>, d_fg_pct <dbl>, tpp <dbl>, d_tpp <dbl>, ftp <dbl>, …
# }
# \donttest{
  try(load_ncaa_mbb_rosters(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 10,329 × 4
#>    season team               player                  games
#>     <int> <chr>              <chr>                   <int>
#>  1   2027 A&M-Corpus Christi BEAU.BILLINGSLEY           13
#>  2   2027 A&M-Corpus Christi BINAEL.BASIL               13
#>  3   2027 A&M-Corpus Christi BRYSON.WHEATFALL            9
#>  4   2027 A&M-Corpus Christi CEDRIC.HORTON               3
#>  5   2027 A&M-Corpus Christi CJ.WORSHAM                 12
#>  6   2027 A&M-Corpus Christi DAMARION.WINSTON           12
#>  7   2027 A&M-Corpus Christi DAN.MUKUNA                 13
#>  8   2027 A&M-Corpus Christi DANIEL.MICHELINIJACKSON    13
#>  9   2027 A&M-Corpus Christi DESMOND.KENT               13
#> 10   2027 A&M-Corpus Christi ISAIAH.LEWIS               13
#> # ℹ 10,319 more rows
# }
# \donttest{
  try(load_ncaa_mbb_team_rosters(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 5,587 × 16
#>    season team_id team   player_id player clean_name name  jersey class position
#>     <int> <chr>   <chr>  <chr>     <chr>  <chr>      <chr> <chr>  <chr> <chr>   
#>  1   2027 627267  A&M-C… 11590498  BEAU.… Beau Bill… Beau… 5      Fr.   G       
#>  2   2027 627267  A&M-C… 11590515  BINAE… Binael Ba… Bina… 22     Jr.   F       
#>  3   2027 627267  A&M-C… 11472830  BRYSO… Bryson Wh… Brys… 4      So.   G       
#>  4   2027 627267  A&M-C… 11590534  CJ.WO… CJ Worsham CJ W… 42     Jr.   F       
#>  5   2027 627267  A&M-C… 11478109  CEDRI… Cedric Ho… Cedr… 14     So.   G       
#>  6   2027 627267  A&M-C… 11590494  DAMAR… Damarion … Dama… 2      Jr.   G       
#>  7   2027 627267  A&M-C… 11590496  DAN.M… Dan Mukuna Dan … 3      Sr.   F       
#>  8   2027 627267  A&M-C… 11479265  DANIE… Daniel Mi… Dani… 10     Sr.   G       
#>  9   2027 627267  A&M-C… 11590536  DESMO… Desmond K… Desm… 12     Jr.   G       
#> 10   2027 627267  A&M-C… 11640102  ISAIA… Isaiah Le… Isai… 9      Sr.   G       
#> # ℹ 5,577 more rows
#> # ℹ 6 more variables: height <chr>, ht_inches <int>, hometown <chr>,
#> #   high_school <chr>, gp <chr>, gs <chr>
# }
# \donttest{
  try(load_ncaa_mbb_schedule(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 2,760 × 7
#>    contest_id game_date  home       away            home_score away_score season
#>    <chr>      <chr>      <chr>      <chr>                <int>      <int>  <int>
#>  1 6607169    12/05/2026 Lindenwood Omaha                   71         84   2027
#>  2 6607172    12/12/2026 Lindenwood NIU                     67         61   2027
#>  3 6607173    11/07/2026 Lindenwood East-West U.           115         44   2027
#>  4 6607175    12/15/2026 Lindenwood Westminster (M…        104         48   2027
#>  5 6607197    12/08/2026 Lindenwood Mission U.             109         60   2027
#>  6 6607592    11/02/2026 TCU        Lindenwood              98         59   2027
#>  7 6607593    11/11/2026 Nebraska   Lindenwood              94         60   2027
#>  8 6607594    11/13/2026 Omaha      Lindenwood              67         56   2027
#>  9 6607597    11/17/2026 UNI        Lindenwood              81         74   2027
#> 10 6607601    11/24/2026 Lindenwood New Haven               60         63   2027
#> # ℹ 2,750 more rows
# }
# \donttest{
  try(load_ncaa_mbb_team_ids(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 365 × 4
#>    team               conference id     season
#>    <chr>              <chr>      <chr>   <int>
#>  1 A&M-Corpus Christi Southland  627267   2027
#>  2 Abilene Christian  WAC        627272   2027
#>  3 Air Force          MWC        627332   2027
#>  4 Akron              MAC        627413   2027
#>  5 Alabama            SEC        627275   2027
#>  6 Alabama A&M        SWAC       627273   2027
#>  7 Alabama St.        SWAC       627274   2027
#>  8 Alcorn             SWAC       627277   2027
#>  9 American           Patriot    627278   2027
#> 10 App State          Sun Belt   627279   2027
#> # ℹ 355 more rows
# }
```
