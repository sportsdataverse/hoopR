# **Load the officials of men's college basketball by season**

Loads the `espn_mens_college_basketball_official_seasons` release: how
the regular-season men's college basketball games each official worked
were played (fouls, free throws, pace, home results). It describes the
games, not the official's calls, and the officials of a game share its
numbers. ESPN names the officials without an id, so `official_id` is
`NA`: match seasons on `official_name`.

## Usage

``` r
load_mbb_official_seasons(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_mens_college_basketball_official_seasons` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_mens_college_basketball_official_seasons>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2005 (2004-05). 2009, 2010 are left out:
  ESPN names the officials of too few games in those seasons. Pass
  `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `hoopR_data` tibble with one row per official per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| official_id | integer | ESPN official id where the officials release carries one (WNBA, WBB); NA where it has names only (NBA, MBB). |
| official_name | character | Official's name, whitespace-normalized; the key when official_id is NA. |
| games | integer | Completed games of the season type the officials table lists the official on. |
| fouls_per_game | numeric | Both teams' fouls per game (ESPN team box fouls), over fouls_per_game_n games. |
| fouls_per_game_n | integer | Games with a two-team box behind fouls_per_game. |
| fta_per_game | numeric | Both teams' free-throw attempts per game, over fta_per_game_n games. |
| fta_per_game_n | integer | Games with a two-team box behind fta_per_game. |
| pace | numeric | Possessions (FGA - ORB + TOV + 0.44 FTA, averaged over the two teams) per regulation length (48 minutes NBA, 40 otherwise), over the games' minutes including overtime. |
| pace_n | integer | Games with a box possession estimate and a known last period behind pace. |
| home_win_pct | numeric | Share of the official's non-neutral-site games with a recorded winner that the home team won. |
| home_win_pct_n | integer | Non-neutral-site games with a recorded home winner behind home_win_pct. |
| home_minus_away_fouls | numeric | Home team's fouls minus the away team's, per non-neutral-site game. |
| home_minus_away_fouls_n | integer | Non-neutral-site games with a two-team box behind home_minus_away_fouls. |

## See also

Other hoopR Loader Functions:
[`load_mbb_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_player_splits.md),
[`load_mbb_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_mbb_game_team_splits.md),
[`load_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md),
[`load_mbb_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_mbb_percentiles.md),
[`load_mbb_rolling_windows()`](https://hoopR.sportsdataverse.org/reference/load_mbb_rolling_windows.md),
[`load_nba_depthcharts()`](https://hoopR.sportsdataverse.org/reference/load_nba_depthcharts.md),
[`load_nba_game_on_off()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_on_off.md),
[`load_nba_game_player_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_player_splits.md),
[`load_nba_game_stints()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_stints.md),
[`load_nba_game_team_splits()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_team_splits.md),
[`load_nba_game_units()`](https://hoopR.sportsdataverse.org/reference/load_nba_game_units.md),
[`load_nba_injuries()`](https://hoopR.sportsdataverse.org/reference/load_nba_injuries.md),
[`load_nba_official_seasons()`](https://hoopR.sportsdataverse.org/reference/load_nba_official_seasons.md),
[`load_nba_pbp()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md),
[`load_nba_percentiles()`](https://hoopR.sportsdataverse.org/reference/load_nba_percentiles.md),
[`load_nba_shot_lineups()`](https://hoopR.sportsdataverse.org/reference/load_nba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_mbb_official_seasons(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 747 × 14
#>    season official_id official_name      games fouls_per_game fouls_per_game_n
#>     <int>       <int> <chr>              <int>          <dbl>            <int>
#>  1   2027          NA Kipp Kissinger        52           34.3               52
#>  2   2027          NA Roger Ayers           48           31.5               48
#>  3   2027          NA Tony Padilla          47           38.8               47
#>  4   2027          NA Clarence Armstrong    46           35.4               46
#>  5   2027          NA Doug Sirmons          46           32.3               46
#>  6   2027          NA Marques Pettigrew     45           36.7               45
#>  7   2027          NA Ron Groover           45           34.8               45
#>  8   2027          NA Gregory Nixon         43           41.9               43
#>  9   2027          NA A.J. Desai            42           34.9               42
#> 10   2027          NA Chance Moore          42           35.2               42
#> # ℹ 737 more rows
#> # ℹ 8 more variables: fta_per_game <dbl>, fta_per_game_n <int>, pace <dbl>,
#> #   pace_n <int>, home_win_pct <dbl>, home_win_pct_n <int>,
#> #   home_minus_away_fouls <dbl>, home_minus_away_fouls_n <int>
# }
```
