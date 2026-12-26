# **Genius Schedule (Embed)**

Every match of a competition from the JSON-wrapped embed page (orgs
whose plain pages answer 500).

Endpoint:
`GET https://hosted.dcd.shared.geniussports.com/embednf/{org}/en/competition/{comp_id}/schedule?roundNumber={round_number}`

The same columns and rules as
[`genius_schedule()`](https://hoopR.sportsdataverse.org/reference/genius_schedule.md),
read from the `/embednf/` `{css, js, html}` envelope.

## Usage

``` r
genius_schedule_embed(org, comp_id, round_number = -1, return_parsed = TRUE)
```

## Arguments

- org:

  Genius ORG code of the league (ESAKE, CEBL, BNXT, SLB, ...); see
  [`genius_competitions()`](https://hoopR.sportsdataverse.org/reference/genius_competitions.md).

- comp_id:

  Genius competition id: one per org competition-season (`comp_id` of
  [`genius_competitions()`](https://hoopR.sportsdataverse.org/reference/genius_competitions.md)),
  e.g. 49915.

- round_number:

  Round to list; -1 (default) lists every round of the competition.

- return_parsed:

  Parse into a tibble (default `TRUE`); `FALSE` returns the parsed body
  or page record (a list): `data.json` as served plus `_request` (the
  ids asked for), or the record parsed from an HTML page.

## Value

A `hoopR_data` tibble with one row per game. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "genius_schedule_embed")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

**Access.** The Genius hosts publish no robots.txt and no terms.
CloudFront refuses datacenter IPs on the LiveStats and hosted hosts:
from a server set `options(hoopR.proxy = ...)` or the `GENIUS_PROXY`
environment variable to an http(s) proxy URL (never printed or logged).
Requests are spaced at least one second apart per host; keep crawls slow
and incremental. Some league sites (the NZ NBL) forbid AI crawlers in
their own robots.txt, which does not cover these hosts. Unofficial use
of a public source.

**Org and season.** Every competition is an ORG code plus a competition
id (`comp_id`):
[`genius_competitions()`](https://hoopR.sportsdataverse.org/reference/genius_competitions.md)
lists an org's competitions with the sdv END-year `season` (a START-year
org lists 2025-26 as season 2026),
[`genius_match_competition()`](https://hoopR.sportsdataverse.org/reference/genius_match_competition.md)
maps a game to its competition, and `data.json` itself names no date,
competition or season. The hosted ORG can differ from the LiveStats ORG
of `/u/` (NZNBL vs NZN). Match ids are one global sequence across every
Genius customer. `data.json` carries no global team or player id: `tno`
(1 or 2) and `pno` are in-game numbers; only finished games are read.

**Leagues without a game list.** Not every league can be listed. BSN
(Puerto Rico), CBFFE (Czechia), LNBP (Mexico), NBL (Australia) and POL
(Poland) had no usable season list in October 2026, so a game needs a
match id you already know, or one from the short window of recent games
of
[`genius_competition_games()`](https://hoopR.sportsdataverse.org/reference/genius_competition_games.md)
(Poland's competition is 50175). HKS (Croatia) lists its games only when
you pass a `comp_id`;
[`genius_competitions()`](https://hoopR.sportsdataverse.org/reference/genius_competitions.md)
fails for it. The ids of its top men's league, the Premijer liga, by END
year: 11905 (2017, then named A-1 liga), 21732 (2019), 25444 (2020),
28342 (2021), 30793 (2022), 34595 (2023), 36838 (2024), 39516 (2025),
42186 (2026) and 49925 (2027). The site's menu lacks 2017-18 and has
nothing before 2016-17; 49946 is the second tier, 2026-27.

**Errors** (classed conditions, all inheriting `hoopR_error`):
`hoopR_no_data` when Genius has nothing for the request (HTTP 404, the
S3 `AccessDenied` 403, an empty 200 from the hosted host, an empty
recent-games window, a schedule or widget with no matches);
`hoopR_bad_request` for HTTP 400 / 422 or a URL that is not a Genius
route (e.g. a non-numeric id); `hoopR_asset_fetch` when the answer is
unknown: the CloudFront "Request blocked" 403, a rate limit or 5xx, the
intermittent HTTP 500 "A website error has occurred" page
(`transient = TRUE`: retry later), a dead connection, an error envelope,
a cut-off page, an unfinished game, or a body for another match,
competition or ORG. An HTTP 204 or 205 is a frame with zero rows (with
`return_parsed = FALSE`, an empty list).

     genius_schedule_embed(org = "HKS", comp_id = 49946)

## See also

Other Genius Functions:
[`bal_competition`](https://hoopR.sportsdataverse.org/reference/bal_competition.md),
[`esake_competition`](https://hoopR.sportsdataverse.org/reference/esake_competition.md),
[`genius_competition_games()`](https://hoopR.sportsdataverse.org/reference/genius_competition_games.md),
[`genius_competitions()`](https://hoopR.sportsdataverse.org/reference/genius_competitions.md),
[`genius_game()`](https://hoopR.sportsdataverse.org/reference/genius_game.md),
[`genius_game_crosswalk()`](https://hoopR.sportsdataverse.org/reference/genius_game_crosswalk.md),
[`genius_match_competition()`](https://hoopR.sportsdataverse.org/reference/genius_match_competition.md),
[`genius_pbp()`](https://hoopR.sportsdataverse.org/reference/genius_pbp.md),
[`genius_player_box()`](https://hoopR.sportsdataverse.org/reference/genius_player_box.md),
[`genius_schedule()`](https://hoopR.sportsdataverse.org/reference/genius_schedule.md),
[`genius_shots()`](https://hoopR.sportsdataverse.org/reference/genius_shots.md),
[`genius_team_box()`](https://hoopR.sportsdataverse.org/reference/genius_team_box.md),
[`genius_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/genius_team_crosswalk.md),
[`genius_widget_games()`](https://hoopR.sportsdataverse.org/reference/genius_widget_games.md),
[`lnbm_competition`](https://hoopR.sportsdataverse.org/reference/lnbm_competition.md),
[`lub_competition`](https://hoopR.sportsdataverse.org/reference/lub_competition.md),
[`nznbl_competition`](https://hoopR.sportsdataverse.org/reference/nznbl_competition.md),
[`slb_competition`](https://hoopR.sportsdataverse.org/reference/slb_competition.md)
