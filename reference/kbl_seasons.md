# **Get KBL Seasons**

Every KBL regular season (1997 to the next one) with its competition key
and date range, newest first.

Endpoint: `GET https://api.kbl.or.kr/season/list`

## Usage

``` r
kbl_seasons()
```

## Value

A `hoopR_data` tibble with one row per season. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "kbl_seasons")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

- Unofficial and unsupported: these wrappers read api.kbl.or.kr, the
  data API behind the www.kbl.or.kr React site (stats vendor sports2i).
  No key, cookie or proxy is needed, but two request headers must be
  present (Channel and TeamCode; the runtime sends WEB and XX).
  www.kbl.or.kr/robots.txt returns the SPA's HTML and
  api.kbl.or.kr/robots.txt a 500 error envelope, so no policy or
  Crawl-delay is published (checked 2026-10-12); the site's terms
  (/terms/list) were not reviewed for data reuse. The runtime waits at
  least 1 s before every request, retries included.

- Not wrapped: the site's /record/\* and `/player/player/{pcode}` pages
  are rendered by the sports2i widget from two other hosts
  (kbl-api.sports2i.com and api-stats.kbl.or.kr: team four factors,
  clutch, hustle, shot dashboards, all-time leaders). WKBL (the women's
  league) is not covered.

- Seasons are END years (2026 = 2025-26). KBL numbers seasons AND
  D-League (reserve league) editions with one sequential seasonCode;
  division picks 'kbl' or 'd_league' and game_code the competition
  inside the season, and the wrapper sends the API's glkey. The playoff
  routes take the REGULAR-SEASON key; the old route serves seasonCode
  below 45 and the new one 45 on, and the wrapper picks it.

- Ids: gmkey `S{seasonCode}G{gameCode}N{gameNo}` (a string, an object
  only inside the new playoff bracket), team_code (two-digit string with
  a leading zero, not stable across ownership changes) and pcode
  (six-digit string, the same on every route). The play-by-play carries
  no pcode: join its player_name to the game's box score on name and
  team_code. isEnded is unreliable (0 on every finished game through
  2005-06), so a game is final when isEnded is 1 or when it is dated
  before today (KST), both teams scored and its play-by-play reached the
  game-end row; anything else raises `hoopR_asset_fetch`. The first game
  call also fetches the header (and, for such a game, the play-by-play)
  once; the answer is cached for the process.

- Coverage: box scores and play-by-play from the first season (1997);
  shot x/y from 2006-07 (an earlier game's shot chart is empty: a
  zero-row tibble); advanced rates are filled from 1997-98 on (the
  vendor computes them from the box); screen assists and deflections are
  0 before the recent seasons. fg is TWO-point field goals made (dunks
  included), fgt all field goals, and a made dunk is its own row in the
  play-by-play. Shot x/y are pixels on the site's 726 x 412 full-court
  image; basket names the target end and teams switch at half-time, so
  normalize with basket before stacking shots.

- Shot charts: a chart can file a player under his former club, which
  can also be the other club of the game.
  [`kbl_shots()`](https://hoopR.sportsdataverse.org/reference/kbl_shots.md)
  gives each shooter the club that the box score has him in (the chart's
  own when the box score does not list him), for one more request, and
  refuses a game whose shooters are of neither club.

- Older plays are not always complete: the running score often misses
  the final score in games up to 2012-13, and in most of the games up to
  2005-06. Trust the box score for totals there.

- Errors are classed conditions, all inheriting `hoopR_error`:
  `hoopR_no_data` (HTTP 404, or the API has nothing for the request: an
  empty list, a final game with no box score, no playoff bracket, no
  rounds, no schedule rows in the window), `hoopR_bad_request` (a
  malformed gmkey, a season that is not an END year between 1997 and
  2027, an unknown division or game_code, or bad schedule dates, raised
  before any request; also an HTTP 400 or 422) and `hoopR_asset_fetch`
  (any other non-2xx including the unknown-id HTTP 500, the KBL error
  envelope, an empty or non-JSON body, a game that is not final, or a
  body for another game, season or window than the one asked for). HTTP
  500 is the API's deterministic answer to an unknown id and is not
  retried. Wrappers raise; they never warn and return empty.

## See also

[family_kbl](https://hoopR.sportsdataverse.org/reference/family_kbl.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(kbl_seasons())
#> ── KBL Seasons from api.kbl.or.kr ─────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 10:18:16 UTC
#> # A tibble: 31 × 10
#>    season season_code glkey  season_name season_name_full season_grade
#>     <int>       <int> <chr>  <chr>       <chr>                   <int>
#>  1   2027          49 S49G01 2026-2027   1군시즌                     1
#>  2   2026          47 S47G01 2025-2026   1군시즌                     1
#>  3   2025          45 S45G01 2024-2025   1군시즌                     1
#>  4   2024          43 S43G01 2023-2024   1군시즌                     1
#>  5   2023          41 S41G01 2022-2023   1군시즌                     1
#>  6   2022          39 S39G01 2021-2022   1군시즌                     1
#>  7   2021          37 S37G01 2020-2021   1군시즌                     1
#>  8   2020          35 S35G01 2019-2020   1군시즌                     1
#>  9   2019          33 S33G01 2018-2019   1군시즌                     1
#> 10   2018          31 S31G01 2017-2018   1군시즌                     1
#> # ℹ 21 more rows
#> # ℹ 4 more variables: season_category <chr>, game_code <chr>,
#> #   start_date <date>, end_date <date>
# }
```
