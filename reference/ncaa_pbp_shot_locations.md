# **Add the shot chart's location to each field goal of the NCAA play-by-play**

Each two- or three-point attempt of
[`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
(`shot_value` 2 or 3, `made` or `missed`) is paired with one shot of
[`load_ncaa_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md),
in two passes. It is the R port of `sportsdataverse-py`'s
`ncaa_pbp_shot_locations()`, and gives the same values on the same rows.

1.  **time**: the same contest, period, seconds left (from the
    play-by-play's `clock`), result and point value; the n-th such
    attempt goes with the n-th such shot. A pair whose two shooter ids
    disagree is dropped.

2.  **sequence**, for what pass 1 left: the same contest, shooter,
    result and point value, in game order. It is the only pass for the
    seasons whose shots carry no timing (2019-2026 as released).

Of the field goals in contests the chart covers, 2027 (timed) pairs
99.9%; 2019-2026, by sequence alone, 91.8-95.5%. Under a minute the
chart keeps tenths of a second and the play-by-play clock whole seconds,
so the time key is the chart's floor. Free throws, other plays and
unpaired field goals get `NA`.

## Usage

``` r
ncaa_pbp_shot_locations(pbp, shots)
```

## Arguments

- pbp:

  A data frame of
  [`load_ncaa_mbb_pbp()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  rows: whole contests, in the release's row order (game order). A
  contest missing some of its field goals shifts the n-th pairing onto
  the wrong attempts.

- shots:

  A data frame of
  [`load_ncaa_mbb_shots()`](https://hoopR.sportsdataverse.org/reference/load_ncaa_mbb_lineups.md)
  rows: every charted shot of the same contests. Timed shots are put in
  game order by period and seconds left; untimed ones are taken in the
  order given, which in the release is game order.

## Value

A data frame.

|  |  |  |
|----|----|----|
| col_name | types | description |
| shot_x | numeric | Shot location across the court, in feet from the basket, in the shot chart's frame (`shot_x` of the `ncaa_{mbb,wbb}_shots` release); null on a non-field-goal row and on a field goal not paired with a charted shot. |
| shot_y | numeric | Shot location along the court, in feet from the basket, in the shot chart's frame (`shot_y` of the shots release); null where `shot_x` is. |
| shot_distance | numeric | Shot distance in feet (the shots release's `dist_ft`, under the NBA release's name); null where `shot_x` is. |
| shot_zone | character | Shot zone from the shots release, a distance band: `rim`, `paint`, `mid`, `corner3` or `abovebreak3` (`paint` is a distance, not the painted lane); null where `shot_x` is. |
| shot_match | character | How the field goal was paired with its charted shot: `time` (contest, period, whole seconds left, result and point value, shooter ids not disagreeing) or `sequence` (contest, shooter, result and point value, in the order the shots are given: game order in the release, the only order untimed shots have); null when unpaired or not a field goal. |

The input's own columns come first, in its row order; the table lists
the columns appended after them (a column of the same name is replaced,
so the function can run twice).

## See also

Other canonical play-by-play functions:
[`nba_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_canonical.md),
[`nba_pbp_possession_flags()`](https://hoopR.sportsdataverse.org/reference/nba_pbp_possession_flags.md),
[`nba_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/nba_possessions_canonical.md),
[`ncaa_pbp_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_pbp_canonical.md),
[`ncaa_possessions_canonical()`](https://hoopR.sportsdataverse.org/reference/ncaa_possessions_canonical.md)

## Examples

``` r
# Downloads a season of play-by-play and of shots.
pbp <- load_ncaa_mbb_pbp(2026)
shots <- load_ncaa_mbb_shots(2026)
game <- pbp$contest_id[1]
pbp <- ncaa_pbp_shot_locations(pbp[pbp$contest_id == game, ], shots[shots$contest_id == game, ])
table(pbp$shot_zone, pbp$shot_match)
#>              
#>               sequence
#>   abovebreak3       42
#>   corner3            6
#>   mid                2
#>   paint             37
#>   rim               16
```
