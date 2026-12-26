# **Get P. LEAGUE+ Player Season Stats**

Player season averages and totals of one season and stage: shooting,
rebounds, assists and fouls.

Endpoint:
`GET https://pleagueofficial.com/stat-player/{season slug}/{stage_sn}`

## Usage

``` r
pleague_stat_player(season, stage_sn)
```

## Arguments

- season:

  Required. Season END year (2025 = the site's slug '2024-25'). The slug
  is `<season - 1>-<yy>` (yy: the last two digits of season). The first
  season is 2020-21 (`season=2021`); earlier slugs redirect.

- stage_sn:

  Required. Stage select value of the player table: 2 = regular season,
  3 = playoffs, 4 = finals.

## Value

A `hoopR_data` tibble with one row per player. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "pleague_stat_player")`) and in the
searchable [return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`pleague_schedule()`](https://hoopR.sportsdataverse.org/reference/pleague_schedule.md).

## See also

[family_p_league](https://hoopR.sportsdataverse.org/reference/family_p_league.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(pleague_stat_player(season = 2025, stage_sn = 2))
#> ── P. LEAGUE+ Player Stats from pleagueofficial.com ───────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 05:07:08 UTC
#> # A tibble: 66 × 44
#>    season season_slug stage_sn stage player_page_id name_zh jersey team_zh games
#>     <int> <chr>          <int> <chr> <chr>          <chr>   <chr>  <chr>   <int>
#>  1   2025 2024-25            2 regu… 0Bx7ebZ2       葛拉漢  24     桃園璞園領航…    16
#>  2   2025 2024-25            2 regu… 0AxfLxhc       沃特斯  1      臺北富邦勇士…    21
#>  3   2025 2024-25            2 regu… 00EyPr3Z       威爾    62     高雄鋼鐵人……    10
#>  4   2025 2024-25            2 regu… 0s67qUMZ       謝宗融  13     台鋼獵鷹……    23
#>  5   2025 2024-25            2 regu… 0NXRwbFv       白曜誠  30     桃園璞園領航…    24
#>  6   2025 2024-25            2 regu… 08rizejx       白薩    6      台鋼獵鷹……    24
#>  7   2025 2024-25            2 regu… 1imawJqL       周桂羽  8      臺北富邦勇士…    21
#>  8   2025 2024-25            2 regu… 0VvhuhkF       洪楷傑  11     臺北富邦勇士…    24
#>  9   2025 2024-25            2 regu… 09J2HvwV       谷毛唯嘉…… 3      台鋼獵鷹……    24
#> 10   2025 2024-25            2 regu… 0AHuDd0Q       莫巴耶  00     臺北富邦勇士…    10
#> # ℹ 56 more rows
#> # ℹ 35 more variables: minutes_avg <chr>, minutes_total <chr>,
#> #   fg2_made_avg <dbl>, fg2_made_total <int>, fg2_att_avg <dbl>,
#> #   fg2_att_total <int>, fg3_made_avg <dbl>, fg3_made_total <int>,
#> #   fg3_att_avg <dbl>, fg3_att_total <int>, ft_made_avg <dbl>,
#> #   ft_made_total <int>, ft_att_avg <dbl>, ft_att_total <int>,
#> #   points_avg <dbl>, points_total <int>, reb_off_avg <dbl>, …
# }
```
