# **Get BNXT League UI Strings**

UI string tables of the site in English, French and Dutch (one row per
language and key).

Endpoint: `GET https://bnxt.sportpress.info/api/v1/server-config`

## Usage

``` r
sportpress_ui_strings()
```

## Value

A `hoopR_data` tibble with one row per language and key. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "sportpress_ui_strings")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

- Unofficial and unsupported: the Sportpress API is the JSON backend of
  bnxtleague.com, not a documented public API. Every route needs a
  header key; it is public (hard-coded in the site bundle),
  `bnxt_runtime` reads it from the bundle at run time, falls back to a
  documented value when the bundle cannot be read, and never prints or
  logs it. A 401 raises AssetFetchError (`key rotated?`). robots.txt
  allows everything; requests are spaced at least 1 s apart.

- Season key: the END year (`season=2026` is 2025-26), the API's own key
  on the season routes. Every other route is keyed by the competition id
  (one per season: 1 = 2021-22, 2 = 2020-21, 3 = 2022-23, 12 = 2023-24,
  22 = 2024-25, 24 = 2025-26, 25 = 2026-27), the competition-team id
  (new every season; `uu_team_id` is the stable club), the roster id
  (player x team x season) or the game id (unique across seasons).
  `sportpress_phases(season)` maps a season to its competition id.

- Coverage: schedule, rosters, box scores and play-by-play ('film', with
  court x/y) from 2021-22 (2020-21 is empty); standings and averages for
  2021-22 and 2024-25 on. The play-by-play of 2022-23 to 2025-26 and the
  box scores of 2022-23 and 2023-24 were empty until late 2026. The game
  routes (box score, film, overview) refuse a game that is not finished
  (`hoopR_asset_fetch`).

- Play-by-play notes: on a period marker (`event_code` 1101) `team_side`
  can disagree with the team, in some 2022-23 and 2023-24 games. A line
  can lack its player (15 of 14,142 sampled lines).

- Data notes: a team's box total can differ from the schedule final
  score on about 18 of 1,246 sampled team boxes (mostly 2024-25, by 2-21
  points); the frames report what the API serves. `nationality_code` is
  dirty (lower case, `USA/BEL` pairs, empty, `HOL`). Names differ by
  language and sponsor: join on ids. Contact and social fields are
  dropped; only a player's public birth date is kept. The sibling
  tenants sopron.sportpress.info and beac.sportpress.info are not
  wrapped.

- Errors are classed conditions: `hoopR_no_data` (HTTP 404, an empty
  `data` list: an unknown id or a season without data, an empty
  ranking), `hoopR_bad_request` (an id or season that is not an integer,
  HTTP 400 / 422) and `hoopR_asset_fetch` (a rejected key after one
  renewal, any other non-200, a non-JSON or empty body, an error or
  changed envelope, a game that is not finished, a body for another
  season, competition, team or game), all inheriting `hoopR_error`.
  Wrappers raise; they never return an empty frame for a failed request
  (an HTTP 204 or 205 is a frame with zero rows). Whole doubles (`24`)
  are accepted for integer arguments.

     sportpress_ui_strings()

## See also

[family_bnxt_league](https://hoopR.sportsdataverse.org/reference/family_bnxt_league.md)
lists every function in this family.
