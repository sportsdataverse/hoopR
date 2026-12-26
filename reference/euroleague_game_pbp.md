# **EuroLeague Game Play-by-Play**

**Get the play-by-play of one game from the live API, one row per
play.**

Endpoint:
`GET https://live.euroleague.net/api/PlayByPlay?gamecode={game_code}&seasoncode={season_code}`

The body carries one array per period (`FirstQuarter`, `SecondQuarter`,
`ThirdQuarter`, `ForthQuarter` (sic), `ExtraTime`) beside the two team
names and codes. The arrays are unrolled in game order with a leading
`quarter` column (1-4; 5 for the first overtime, 6 for the second and so
on: the body holds them all in `ExtraTime`) and the `team_a` / `team_b`
/ `code_team_a` / `code_team_b` header fields repeated on every row.
Team A is the home side as measured on one game.

`clock` / `clock_seconds` are the time left in the period; `markertime`
stays as the feed sends it. The two differ in older seasons. In EuroCup
up to 2014-15 the minute of `markertime` does not move after the first
period (`10:ss`), and in both competitions a play on the exact minute
prints one minute too high (`01:00` for the last second of a period) up
to 2015-16, and on a few plays since, so the minute is read from
`minute`. `NA` where the feed does not settle the time: rows without one
(`BP`, `EP`, `EG`, `ND`), a play on the exact minute that the plays
around it do not place (in a live game, until a later play does), and
every row of a game recorded without seconds (up to 2010-11, some
later). The time is the one the scorer recorded: where the scorer's
clock stood still or plays were entered late, many plays share one
second.

## Usage

``` r
euroleague_game_pbp(game_code, season_code)
```

## Arguments

- game_code:

  (*integer* required): Game number within the season (1-based; the
  `game_code` column of
  [`euroleague_games()`](https://hoopR.sportsdataverse.org/reference/euroleague_games.md)).

- season_code:

  (*character* required): Competition code + start year: `E2025`
  (EuroLeague 2025-26), `U2025` (EuroCup).

## Value

A `hoopR_data` tibble with one row per play. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "euroleague_game_pbp")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Unofficial, keyless API, not supported by Euroleague Basketball; hoopR
only wraps it. This function mirrors its sportsdataverse-py twin of the
same name: same arguments, defaults and snake_case columns, one row per
sportsdataverse-py row.

The live API's codes are space-padded fixed-width strings
(`TEAM = "IST "`); every string cell is stripped. Its "no such game"
answer is an **empty 200 body**, returned as a zero-row tibble with the
documented columns (not an error). A 404 raises `hoopR_no_data`, a 400 /
422 `hoopR_invalid_request`, any other failure `hoopR_fetch_error` (all
inherit `hoopR_error`). Requests to EuroLeague are at least four seconds
apart, over both hosts.

## See also

[family_euroleague](https://hoopR.sportsdataverse.org/reference/family_euroleague.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try({
    pbp <- euroleague_game_pbp(game_code = 1, season_code = "E2025")
    table(pbp$codeteam[pbp$playtype %in% c("2FGM", "3FGM", "FTM")])
  })
#> 
#> IST TEL 
#>  44  43 
# }
```
