# **Load blended men's college basketball player ratings**

Loads the `ncaa_mbb_blended_rating` release: men's college basketball
players rated season by season, in points per 100 possessions against an
average Division I player, from the box score and on-court results
together. `offense`, `defense` and `rating` are all better when higher.
One row per player per season; those under 1,000 possessions have no
rating (`has_rating` is `FALSE`).

`person_id` follows a player from season to season, though about 2 in
100 returning players have a new one. `player_id` and `team_id` are the
stats.ncaa.org ids, which are new every season; they are integers, as in
the other `load_ncaa_mbb_*()` loaders.
[`load_ncaa_mbb_rapm()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
is a different rating that reads on-court results only, so don't rank
the two together.

The 2027 file is a snapshot of games through December 23, 2026 and is
not updated daily.

## Usage

``` r
load_ncaa_mbb_blended_rating(
  seasons = most_recent_mbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `ncaa_mbb_blended_rating` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_mbb_blended_rating>,
published by <https://github.com/sportsdataverse/sportsdataverse-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2013 (2012-13). Pass `seasons = TRUE` for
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

A `hoopR_data` tibble with one row per player-season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its 4-digit ending year (2026 = 2025-26). |
| person_id | character | Id that follows a player from season to season and team to team, linked by name, height and class on the rosters of consecutive seasons. A few links are missed (a skipped season, a namesake, a changed name), so about 2 in 100 returning players have a new id. A player no roster lists has an id made from the season, team and name instead ('name:2013:Brown:...'), good for that season only. |
| player_id | integer | stats.ncaa.org player id. The site gives a player a new one every season; NA when there is no roster entry for the player. |
| player | character | Player name, from the season's roster where it lists the player. |
| team_id | integer | stats.ncaa.org team id, which is new every season. It is not an ESPN team id. |
| team | character | Team name on stats.ncaa.org. |
| class | character | Class that season as the roster lists it, for example 'Fr.' or 'Sr.'; '—' where the roster leaves it out, NA when there is no roster entry. |
| position | character | Position that season as the roster lists it, for example 'G' or 'F'; empty text where the roster leaves it out, NA when there is no roster entry. |
| minutes | numeric | Minutes played in the season. |
| off_poss | integer | Offensive possessions the player was on the court for. |
| def_poss | integer | Defensive possessions the player was on the court for. |
| has_rating | logical | TRUE when the player has a rating: at least 1,000 possessions, offense and defense together. |
| offense | numeric | Points per 100 possessions the player adds on offense, against an average Division I player; higher is better. NA when has_rating is FALSE. |
| defense | numeric | Points per 100 possessions the player prevents on defense, against an average Division I player; higher is better here too. NA when has_rating is FALSE. |
| rating | numeric | offense plus defense: points per 100 possessions against an average Division I player, from the box score and on-court results together. A different rating from rapm_net in load_ncaa_mbb_rapm, which reads on-court results only. NA when has_rating is FALSE. |
| low_80 | numeric | Low end of the 80 percent range for where the rating will stand at the end of the season in progress. Filled only in files built from February 1 to the end of March of that season; NA in every file published in December 2026. |
| high_80 | numeric | High end of the same 80 percent range as low_80, NA whenever low_80 is. |
| team_rating | numeric | The team's own rating that season, in points per 100 possessions on the same scale; the same for every player on the team. |

## See also

Other NCAA MBB loader functions:
[`load_ncaa_mbb_linescore()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_linescore.md),
[`load_ncaa_mbb_metric_curves()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_metric_curves.md),
[`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)

## Examples

``` r
# \donttest{
  try(load_ncaa_mbb_blended_rating(seasons = most_recent_mbb_season()))
#> ───────────────────────────────────────────────────────────────── hoopR 3.2.0 ──
#> # A tibble: 5,238 × 18
#>    season person_id     player_id player    team_id team  class position minutes
#>     <int> <chr>             <int> <chr>       <int> <chr> <chr> <chr>      <dbl>
#>  1   2027 pa460bb65ae77  11476490 Motiejus…  627281 Ariz… Sr.   C           374.
#>  2   2027 p282bb9c701d5  11483673 Joseph T…  627491 Hous… Sr.   F           342.
#>  3   2027 p6e9d93df6890  11472863 Tyler Ta…  627338 Vand… Jr.   G           407.
#>  4   2027 p03d42c777736  12153533 Quentin …  627426 Illi… Fr.   G           299.
#>  5   2027 pc8ae48b0f1ad  11474067 Mason Fa…  627335 Utah… Sr.   G           405.
#>  6   2027 p84819e723ecc  11479278 Alex Con…  627525 Flor… Sr.   F           385.
#>  7   2027 p2da7dc01781c  11482217 Matas Vo…  627324 Texas Jr.   C           340 
#>  8   2027 p46f6b552205c  11474170 Malachi …  627242 Kent… So.   C           352.
#>  9   2027 p9bfbc94435be  11482596 Tomislav…  627426 Illi… Sr.   C           264.
#> 10   2027 pf6cc44c8a43d  11472980 Mercy Mi…  627491 Hous… Jr.   G           356.
#> # ℹ 5,228 more rows
#> # ℹ 9 more variables: off_poss <int>, def_poss <int>, has_rating <lgl>,
#> #   offense <dbl>, defense <dbl>, rating <dbl>, low_80 <dbl>, high_80 <dbl>,
#> #   team_rating <dbl>
# }
```
