# **RotoWire NBA Injury Report**

**Get the current NBA injury report from
[RotoWire](https://www.rotowire.com/basketball/news.php?view=injuries).**

One row per injured player with team, position, the injury, the current
designation (Out / Doubtful / Questionable / GTD / Day-To-Day) and a
link to the player's RotoWire page. The projected return date is
RotoWire subscriber-only content and is returned as `NA` for
non-subscribers.

This is the live replacement for the defunct RotoWorld injuries feed.
See also
[`bref_injuries()`](https://hoopR.sportsdataverse.org/reference/bref_injuries.md)
for the Basketball-Reference injury report.

## Usage

``` r
rotowire_injuries()
```

## Value

A `hoopR_data` tibble with one row per injured player. Its columns are
listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "rotowire_injuries")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Examples

``` r
# \donttest{
  try(rotowire_injuries())
#> ── NBA injury report from rotowire.com ────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-04 05:16:35 UTC
#> # A tibble: 5 × 10
#>   player_id player first_name last_name team  position injury status return_date
#>   <chr>     <chr>  <chr>      <chr>     <chr> <chr>    <chr>  <chr>  <chr>      
#> 1 5151      LaMel… LaMelo     Ball      MIN   G        Ankle  Quest… NA         
#> 2 5700      Paolo… Paolo      Banchero  ORL   F        Ankle  Doubt… NA         
#> 3 5390      Scott… Scottie    Barnes    TOR   F        Knee   Quest… NA         
#> 4 4767      RJ Ba… RJ         Barrett   TOR   F        Hamst… Out    NA         
#> 5 3303      Bradl… Bradley    Beal      LAC   G        Knee   Doubt… NA         
#> # ℹ 1 more variable: url <chr>
# }
```
