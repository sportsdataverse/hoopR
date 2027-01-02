# **Get ESPN Men's College Basketball Athletes Index**

**Get ESPN Men's College Basketball Athletes Index**

**Get ESPN Men's College Basketball Athletes Index**

**Get ESPN NBA Athletes Index**

**Get ESPN NBA Athletes Index**

## Usage

``` r
espn_mbb_athletes_index(
  season = most_recent_mbb_season(),
  active = TRUE,
  limit = 25000L,
  ...
)

espn_nba_athletes_index(
  season = most_recent_nba_season(),
  active = TRUE,
  limit = 5000L,
  ...
)
```

## Arguments

- season:

  Season year (numeric, e.g. 2025). Defaults to the most recent MBB
  season.

- active:

  Not used: ESPN's list has no such filter. Filter the result by its
  `status` column.

- limit:

  integer. Maximum number of rows to return. Default 25000. MBB can
  return 6,000-12,000 athletes per season; increase if needed. Pass a
  small value (e.g. `limit = 50`) in tests to keep execution fast.

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(hoopR.proxy = ...)` – see
  [`?hoopR`](https://hoopR.sportsdataverse.org/reference/hoopR-package.md)
  for details.

## Value

A `hoopR_data` tibble with one row per athlete.

|  |  |  |
|----|----|----|
| col_name | types | description |
| athlete_id | character | Unique athlete identifier (ESPN). |
| full_name | character | Player's full name. |
| jersey | character | Jersey number on the player's latest team. |
| position | character | Position of the player, abbreviated (G, F, C, ...). |
| team_id | character | ESPN id of the player's latest team, which may not be the team of `season`. |
| headshot | character | Address of the player's headshot; `NA` when ESPN has none. |
| status | character | Status of the player today: `active`, `inactive` or `free-agent`. |
| link | character | Address of the player's page on ESPN.com. |
| ref_url | character | Address of the player's record in ESPN's API. |

A `hoopR_data` tibble with one row per athlete.

|  |  |  |
|----|----|----|
| col_name | types | description |
| athlete_id | character | Unique athlete identifier (ESPN). |
| full_name | character | Player's full name. |
| jersey | character | Jersey number on the player's latest team. |
| position | character | Position of the player, abbreviated (G, F, C, ...). |
| team_id | character | ESPN id of the player's latest team, which may not be the team of `season`. |
| headshot | character | Address of the player's headshot; `NA` when ESPN has none. |
| status | character | Status of the player today: `active`, `inactive` or `free-agent`. |
| link | character | Address of the player's page on ESPN.com. |
| ref_url | character | Address of the player's record in ESPN's API. |

## Details

ESPN lists only links, so each athlete is a request of its own, ten at a
time. A full college season is 6,000 or more athletes and takes about a
minute; a small `limit` is quick. ESPN answers every NBA season with
today's players, about 800, in a few seconds.

`team_id`, `jersey` and `status` are ESPN's latest, not those of
`season`. For the team a player had in a season use
[`load_mbb_player_box()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
or
[`load_nba_player_box()`](https://hoopR.sportsdataverse.org/reference/load_nba_pbp.md).

## See also

[family_espn_mbb](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md)
lists every function in this family.

[family_espn_nba](https://hoopR.sportsdataverse.org/reference/family_espn_nba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_mbb_athletes_index(season = 2025, limit = 50)
#> Fetching 50 athletes for mens-college-basketball (season=2025)...
#> ── ESPN MENS-COLLEGE-BASKETBALL Athletes Index from ESPN.com ──── hoopR 3.2.0 ──
#> ℹ Data updated: 2027-01-02 05:11:51 UTC
#> # A tibble: 50 × 9
#>    athlete_id full_name    jersey position team_id headshot status link  ref_url
#>    <chr>      <chr>        <chr>  <chr>    <chr>   <chr>    <chr>  <chr> <chr>  
#>  1 2571       Kevin Welch  54     C        2083    NA       inact… http… http:/…
#>  2 23574      Marcus Wats… 21     G        2296    https:/… inact… http… http:/…
#>  3 50600      Joe Comer    4      G        2698    NA       inact… http… http:/…
#>  4 71520      Corliss Wil… NA     F        8       NA       inact… http… http:/…
#>  5 71896      Jeff Sheppa… NA     G        96      NA       inact… http… http:/…
#>  6 71897      Tony Delk    NA     G        96      NA       inact… http… http:/…
#>  7 71898      Glen Rice    NA     F        130     NA       inact… http… http:/…
#>  8 71899      Keith Smart  NA     G        84      NA       inact… http… http:/…
#>  9 71900      Pervis Elli… NA     F        97      NA       inact… http… http:/…
#> 10 71901      Ed Pinckney  NA     F        222     NA       inact… http… http:/…
#> # ℹ 40 more rows
# }
# \donttest{
  espn_nba_athletes_index(season = 2025, limit = 50)
#> Fetching 50 athletes for nba (season=2025)...
#> ── ESPN NBA Athletes Index from ESPN.com ──────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2027-01-02 05:11:52 UTC
#> # A tibble: 50 × 9
#>    athlete_id full_name    jersey position team_id headshot status link  ref_url
#>    <chr>      <chr>        <chr>  <chr>    <chr>   <chr>    <chr>  <chr> <chr>  
#>  1 4431679    Precious Ac… 9      F        18      https:/… active http… http:/…
#>  2 5142620    Darius Acuf… 5      G        23      https:/… active http… http:/…
#>  3 6576       Quincy Acy   NA     F        6       https:/… inact… http… http:/…
#>  4 2991235    Steven Adams 12     C        10      https:/… active http… http:/…
#>  5 4066261    Bam Adebayo  13     C        14      https:/… active http… http:/…
#>  6 4397018    Ochai Agbaji 30     G        28      https:/… free-… http… http:/…
#>  7 4593815    Rashaun Agee 19     F        5       https:/… free-… http… http:/…
#>  8 4684682    Jonas Aidoo  13     C        26      https:/… active http… http:/…
#>  9 5176517    Michael Aja… 10     F        30      https:/… active http… http:/…
#> 10 4683730    Jaden Akins  14     G        18      https:/… active http… http:/…
#> # ℹ 40 more rows
# }
```
