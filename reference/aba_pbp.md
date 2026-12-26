# **ABA League Play-by-Play**

Play-by-play of one finished game (2017-18 on), in game order: shots,
rebounds, fouls, substitutions, timeouts and period markers.

Endpoint:
`GET https://www.aba-liga.com/match/{game_no}/{sez}/{lea}/Overview`
`sez = season - 2001`; `league = "aba2"` reads
`https://druga.aba-liga.com` with `lea = 2`.

## Usage

``` r
aba_pbp(game_no, season, league = "aba")
```

## Arguments

- game_no:

  Required. Game number within the season AND league (it restarts at 1
  for every season and league), e.g. 6; `game_no` in aba_calendar.
  Playoff games that were not needed leave gaps.

- season:

  Required. Season END year (2026 = 2025-26). the wrapper sends the
  site's START-year key `sez = season - 2001` (25). The ABA League's
  first season is 2001-02 (`season=2002`).

- league:

  League: `aba` (ABA League, www.aba-liga.com, site code lea=1) or
  `aba2` (ABA League 2, druga.aba-liga.com, lea=2). Both sites serve one
  database; the runtime asks the league's own host. Default `"aba"`.

## Value

A `hoopR_data` tibble with one row per event. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "aba_pbp")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Unofficial use of a public source: these wrappers read the leagues' own
PHP sites (www.aba-liga.com, druga.aba-liga.com), keyless, with no bot
wall. No terms page was found. Both hosts' robots.txt ask for 2 s
between requests (Crawl-delay: 2), and the runtime waits that long
before every request to a host. They also disallow
/live-match/rezultati-1718/, the folder
[`aba_shots()`](https://hoopR.sportsdataverse.org/reference/aba_shots.md),
[`aba_score_flow()`](https://hoopR.sportsdataverse.org/reference/aba_score_flow.md)
and
[`aba_score_difference()`](https://hoopR.sportsdataverse.org/reference/aba_score_difference.md)
read (robots.txt read 2026-12-25).

Coverage: box scores from 2001-02; play-by-play, the starter and
on-court markers, the shot chart and the minute-by-minute score from
2017-18 (earlier games answer an empty pbp and `hoopR_no_data` for the
helpers). A game is keyed by (game_no, season, league_id): game_no
restarts at 1 for every season and league. Team and player ids are
global; the calendar carries club names only. Club names are the club's
CURRENT name on every season: join on team_id.

Only finished games are served: an unplayed game, or one whose period
scores, team totals or play-by-play do not add up to the final score,
raises `hoopR_asset_fetch` (when only the site's running score or only
its made shots miss the final score, the game is served and `aba_pbp()`
warns), as does a page for another game, season or league than asked.
The three live-match helpers echo nothing about the game, so the runtime
fetches the same game's match page first (one extra request) and checks
the helper against it.

Times: `CET` means Central European wall-clock time including summer
time (the label never changes); ABA League 2 prints `Local time`.
Officials appear by name only; the player bio (birth date and place,
nationality) is the public player profile.

Errors: `hoopR_no_data` when the site has nothing for the request (HTTP
404, an unknown game redirected to /match-not-defined/, a season the
site does not hold or before 2001-02, a live-match helper with no data
before 2017-18); `hoopR_bad_request` for an invalid argument (a
non-integer id or season, a `league` other than `aba` / `aba2`) or HTTP
400 / 422; `hoopR_asset_fetch` when the fetch failed (any other non-200,
a connection failure after three attempts, a redirect off the ABA sites)
or the answer is not the one asked for (a page for another game, season
or league, an unfinished game, a helper that does not belong to the
game, layout drift). All inherit `hoopR_error`.

## See also

Other ABA Functions:
[`aba_box_players()`](https://hoopR.sportsdataverse.org/reference/aba_box_players.md),
[`aba_box_teams()`](https://hoopR.sportsdataverse.org/reference/aba_box_teams.md),
[`aba_calendar()`](https://hoopR.sportsdataverse.org/reference/aba_calendar.md),
[`aba_game()`](https://hoopR.sportsdataverse.org/reference/aba_game.md),
[`aba_periods()`](https://hoopR.sportsdataverse.org/reference/aba_periods.md),
[`aba_player()`](https://hoopR.sportsdataverse.org/reference/aba_player.md),
[`aba_player_games()`](https://hoopR.sportsdataverse.org/reference/aba_player_games.md),
[`aba_score_difference()`](https://hoopR.sportsdataverse.org/reference/aba_score_difference.md),
[`aba_score_flow()`](https://hoopR.sportsdataverse.org/reference/aba_score_flow.md),
[`aba_shots()`](https://hoopR.sportsdataverse.org/reference/aba_shots.md),
[`aba_standings()`](https://hoopR.sportsdataverse.org/reference/aba_standings.md)

## Examples

``` r
# \donttest{
  # Interactive only: parsing the play-by-play page takes 2-4 s.
  try(aba_pbp(game_no = 6, season = 2026))
#> ── ABA League Play-by-Play ────────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 06:03:03 UTC
#> # A tibble: 659 × 18
#>    game_no season league_id league   seq period clock seconds_left home_score
#>      <int>  <int>     <int> <chr>  <int>  <int> <chr>        <int>      <int>
#>  1       6   2026         1 aba        1      1 NA              NA         NA
#>  2       6   2026         1 aba        2      1 NA              NA         NA
#>  3       6   2026         1 aba        3      1 NA              NA         NA
#>  4       6   2026         1 aba        4      1 NA              NA         NA
#>  5       6   2026         1 aba        5      1 NA              NA         NA
#>  6       6   2026         1 aba        6      1 NA              NA         NA
#>  7       6   2026         1 aba        7      1 NA              NA         NA
#>  8       6   2026         1 aba        8      1 NA              NA         NA
#>  9       6   2026         1 aba        9      1 NA              NA         NA
#> 10       6   2026         1 aba       10      1 NA              NA         NA
#> # ℹ 649 more rows
#> # ℹ 9 more variables: away_score <int>, side <chr>, team_id <int>,
#> #   jersey <int>, player_id <int>, player_name <chr>, text <chr>, action <chr>,
#> #   qualifier <chr>
# }
```
