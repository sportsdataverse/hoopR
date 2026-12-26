# **Get Basketligaen Schedule**

Schedule and results of one season + series + game type.

Endpoint: `GET https://www.basketligaen.dk/api/sports-v2/game-schedule`

## Usage

``` r
sportality_schedule(season, game_type = "regular")
```

## Arguments

- season:

  (required) Season END year (2026 = 2025/26). Mapped to the provider's
  ssgt through /statistics-v2/layout- info (Basketligaen 2002/03 on); a
  season it does not list raises `hoopR_no_data`.

- game_type:

  (default `"regular"`) Game type: regular (the league season) or finals
  (the playoffs, Slutspil).

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "sportality_schedule")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

- Unofficial: the JSON API behind www.basketligaen.dk, the Danish men's
  basketball league (Basketligaen, series code DBL). The site runs on
  the Sportality platform (the vendor behind the SHL and
  HockeyAllsvenskan wrappers). The terms page was not read; check it
  before you republish the data.

- Stats provider: genius-basketball, a relay of Genius Sports LiveStats.
  The Genius match, team and person ids in play-by-play, box scores and
  stats tables (game_id, team_id, player_id, all integer) join the
  genius family; the platform uuids (game, team, athlete, ssgt) are not
  Genius ids and exist only on this site. The Genius ORG code of Denmark
  is not exposed.

- Season = the END year (2026 = 2025/26) everywhere; the runtime maps
  it, with game_type ('regular' or 'finals', the playoffs), to the
  site's ssgt (season + series + game type) through layout-info.
  Schedules, standings and season tables start in 2002/03; game-level
  data (play-by-play with shot x/y, box scores, team stats) starts in
  2023/24.

- Source defects the runtime refuses (`hoopR_asset_fetch`): an
  unfinished game or a truncated play-by-play feed, a box score or feed
  that names another game, a cut stats table. The 2002/03 regular-season
  schedule lists 109 finished games where its own standings count 110: a
  source gap.

- Personal data is removed from every body: birth dates, e-mail
  addresses, phone numbers, addresses and contact blocks.

- No women's league: Dameligaen has its own domain (dameligaen.dk),
  which answers 401 to anonymous requests.

- Errors are classed conditions: `hoopR_no_data` (404, an empty gameday
  body, [`{}`](https://rdrr.io/r/base/Paren.html) / `[]`, a table with
  no rows, a season or game type layout-info does not list),
  `hoopR_bad_request` (a bad argument, a 400 / 422) and
  `hoopR_asset_fetch` (an error envelope or non-JSON 200, a body for
  another game / team / athlete / ssgt, an unfinished game or truncated
  play-by-play, a cut stats table, any other non-2xx; a 500 is the
  site's answer for an unknown uuid and is not retried), all inheriting
  `hoopR_error`. Wrappers raise; they never return an empty frame.

## See also

[family_basketligaen](https://hoopR.sportsdataverse.org/reference/family_basketligaen.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(sportality_schedule(season = 2026))
#> ── Basketligaen Schedule from basketligaen.dk ─────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 11:31:07 UTC
#> # A tibble: 192 × 42
#>    game_uuid  raw_start_date_time      start_date_time   state overtime shootout
#>    <chr>      <chr>                    <chr>             <chr> <lgl>    <chr>   
#>  1 tzos88ce7j 2025-09-18T17:00:00.000Z 2025-09-18 19:00… post… FALSE    NA      
#>  2 e6c9q8kxrz 2025-09-23T17:00:00.000Z 2025-09-23 19:00… post… FALSE    NA      
#>  3 ncfteyungm 2025-09-23T17:00:00.000Z 2025-09-23 19:00… post… FALSE    NA      
#>  4 ok9xf6gpvq 2025-09-24T17:00:00.000Z 2025-09-24 19:00… post… FALSE    NA      
#>  5 fi5lbggu0d 2025-09-25T16:30:00.000Z 2025-09-25 18:30… post… FALSE    NA      
#>  6 e2nbu189d7 2025-09-25T17:15:00.000Z 2025-09-25 19:15… post… FALSE    NA      
#>  7 wnpaoqq9fv 2025-09-27T13:30:00.000Z 2025-09-27 15:30… post… FALSE    NA      
#>  8 uobq25luqy 2025-09-27T15:00:00.000Z 2025-09-27 17:00… post… FALSE    NA      
#>  9 gmsti5d0tg 2025-09-28T13:00:00.000Z 2025-09-28 15:00… post… FALSE    NA      
#> 10 ia97u0jb4u 2025-09-28T14:00:00.000Z 2025-09-28 16:00… post… FALSE    NA      
#> # ℹ 182 more rows
#> # ℹ 36 more variables: ssgt_uuid <chr>, home_team_status <chr>,
#> #   home_team_uuid <chr>, home_team_owner_instance_id <chr>,
#> #   home_team_code <chr>, home_team_names_code <chr>,
#> #   home_team_names_short <chr>, home_team_names_long <chr>,
#> #   home_team_names_full <chr>, home_team_names_code_site <chr>,
#> #   home_team_names_short_site <chr>, home_team_names_full_site <chr>, …
# }
```
