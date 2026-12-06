# **Get LBA Teams**

Teams of a season, one row per team-season with the stable club id.

Endpoint: `GET https://www.legabasket.it/api/teams/get-teams`
(`items=50&year=<season>`)

## Usage

``` r
lba_teams(season = NULL)
```

## Arguments

- season:

  Season END year (2027 = 2026-27). Omitted = the site's default season
  (unverified).

## Value

A `hoopR_data` tibble with one row per team-season with the stable club
id. Its columns are listed in
[return_columns](https://hoopR.sportsdataverse.org/reference/return_columns.md)
(`subset(return_columns, fn == "lba_teams")`) and in the searchable
[return
columns](https://hoopR.sportsdataverse.org/articles/return-columns.html)
article.

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`lba_championships()`](https://hoopR.sportsdataverse.org/reference/lba_championships.md).

## See also

[family_lba](https://hoopR.sportsdataverse.org/reference/family_lba.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(lba_teams(season = 2027))
#> ── LBA Teams from legabasket.it ───────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-06 09:07:43 UTC
#> # A tibble: 16 × 9
#>    season team_id name     year club_id club_code updated_at logo_key short_code
#>     <int>   <int> <chr>   <int>   <int> <chr>     <chr>      <chr>    <chr>     
#>  1   2027    1765 Acqua …  2026      12 CNT       2026-09-2… cszFkDr… CAN       
#>  2   2027    1771 APU Ol…  2026      57 UD        2026-09-2… PdkXq2W… UDI       
#>  3   2027    1751 Armani…  2026      28 MIO       2026-07-0… e5xdeyc… MIL       
#>  4   2027    1761 BC Roma  2026     246 RMB       2026-09-2… gxrVRq4… BCR       
#>  5   2027    1752 Bertra…  2026     111 BDBT      2026-09-2… LQkDL6W… TOR       
#>  6   2027    1763 Dolomi…  2026     104 TN        2026-09-2… iQJMb4i… TRN       
#>  7   2027    1768 Longob…  2026      50 SCF       2026-09-2… jEWc31d… SCA       
#>  8   2027    1762 Maxima…  2026     247 RMX       2026-09-2… YzevUx1… MXR       
#>  9   2027    1772 Napoli…  2026      42 PZZ       2026-08-1… 48PaXiF… NAP       
#> 10   2027    1764 Nutrib…  2026     107 TVU       2026-09-2… Y6Kc6v8… TVB       
#> 11   2027    1766 Openjo…  2026      60 VA        2026-09-2… dvvAgKm… VAR       
#> 12   2027    1767 Pallac…  2026     106 TSS       2026-11-0… T5zGJQ7… TRI       
#> 13   2027    1769 Tezeni…  2026      63 VR        2026-09-2… FCHwHiU… VER       
#> 14   2027    1753 Umana …  2026      61 VE        2026-07-0… EGx6Svr… VEN       
#> 15   2027    1760 UNA Ho…  2026      44 RE        2026-09-2… tBq5sA3… REM       
#> 16   2027    1750 Virtus…  2026       6 BOV       2026-09-1… tcKLhHt… BOL       
# }
```
