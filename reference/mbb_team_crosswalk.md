# **Get the MBB cross-source team crosswalk**

Build a wide, one-row-per-team-per-season crosswalk linking ESPN, Fox
Sports (Bifrost), Bart Torvik (barttorvik.com), and KenPom
([`hoopR::teams_links`](https://hoopR.sportsdataverse.org/reference/teams_links.md)
bundled data) men's college basketball team identities, keyed on
`espn_team_id`. Yahoo columns are NA placeholders. ESPN is deduped by
`team_id` (first occurrence kept).

Fox is joined on the full normalized mascot name (with a curated alias
bridge for cases where Fox and ESPN differ). Torvik and KenPom are each
joined on the normalized school/location name after a curated alias pass
for common divergences (e.g. "UConn" / "Connecticut", "Ole Miss" /
"Mississippi", "LIU" / "Long Island University"). No authentication is
required for any source.

Every source is read **as of `season`**:

- The team list is that season's Division I: the teams in the SDV
  conference reference
  ([`load_mbb_team_group_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_team_group_seasons.md)
  and
  [`load_mbb_group_seasons()`](https://hoopR.sportsdataverse.org/reference/load_mbb_group_seasons.md)),
  the teams in ESPN's Division I group for the season that play at least
  ten games on
  [`load_mbb_schedule()`](https://hoopR.sportsdataverse.org/reference/load_mbb_pbp.md)
  (scheduled games count), and any team with at least ten distinct games
  under a Division I conference on its own side of that schedule. A new
  season's schedule is published in October; until then the season
  raises an error.

- `espn_conference` is the conference each team was in that season,
  under that season's name, from the same reference; NA for a team
  outside a Division I conference that season.

- `espn_abbreviation`, `espn_display_name`, `espn_short_name`,
  `espn_location` and `espn_mascot` are ESPN's current names, which the
  Fox, Torvik and KenPom joins follow; a program ESPN no longer lists
  keeps that season's names.

- `fox_section` comes from Fox's per-conference standings for that
  season (`league/standings?groupId=&season=`), which start in 2017-18:
  earlier seasons get NA `fox_*`. Fox lists teams under the conference
  they joined the NEXT season, so `fox_section` is set to NA where it
  disagrees with `espn_conference`, and for any Fox conference with
  fewer than two agreeing teams that stay put the next season.
  `fox_team_id` is kept.

- `bart_*` comes from Torvik's `{season}_team_results.csv` (2008 on;
  earlier seasons get NA `bart_*`).

- `kp_*` comes from `teams_links` for that season (2002-2027); a season
  it does not carry gets NA `kp_*`.

The NCAA, ESPN play-by-play, Warren Nolan, 247Sports and
Sports-Reference names (`ncaa_team` through `sref_team`) come from
[mbb_team_names](https://hoopR.sportsdataverse.org/reference/mbb_team_names.md),
joined on `espn_team_id`. They are **not** read as of `season`: each
team has one set of names (as the 2023 source recorded them, so some
predate a rename), applied to every season. A name that is not known is
NA, never a guess.

A source that fails raises an error instead of returning a crosswalk
whose columns are silently all NA. Torvik answering with no teams
(blocked or empty) for a season it covers, Fox returning no standings
for the season, a missing conference reference, an incomplete ESPN
Division I index, an empty or malformed schedule and a missing season
profile raise an error of class `crosswalk_source_error`.

## Usage

``` r
mbb_team_crosswalk(season = most_recent_mbb_season(), fox = NULL)
```

## Arguments

- season:

  Season year (4-digit, ending year, e.g. `2025` = 2024-25). Defaults to
  [`most_recent_mbb_season()`](https://hoopR.sportsdataverse.org/reference/most_recent_mbb_season.md).

- fox:

  An already-fetched frame with `fox_team_id`, `fox_team_name` and
  `fox_section`, or `NULL` (default) to fetch `season`'s Fox standings
  live. Pass an empty
  [`data.frame()`](https://rdrr.io/r/base/data.frame.html) to skip Fox.

## Value

A `hoopR_data` tibble with one row per ESPN team.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season year. |
| espn_team_id | integer | ESPN team id (canonical key). |
| espn_abbreviation | character | ESPN abbreviation. |
| espn_display_name | character | ESPN display name (school + mascot). |
| espn_short_name | character | ESPN short name. |
| espn_location | character | ESPN school/location only. |
| espn_mascot | character | ESPN mascot/nickname. |
| espn_conference | character | Conference that season, under that season's name (NA if not in a Division I conference). |
| fox_team_id | character | Fox Bifrost team id (NA if unmatched). |
| fox_team_name | character | Fox team name (NA if unmatched). |
| fox_section | character | Fox conference that season (NA if unmatched or unconfirmed). |
| bart_team | character | Torvik team name (NA if unmatched). |
| bart_conf | character | Torvik conference abbreviation (NA if unmatched). |
| kp_team | character | KenPom team name (NA if unmatched). |
| kp_conf | character | KenPom conference abbreviation (NA if unmatched). |
| ncaa_team | character | NCAA (stats.ncaa.org) team name; same for every season (NA if unknown). |
| espn_pbp_name | character | Team name as ESPN play-by-play prints it; same for every season (NA if unknown). |
| warren_nolan_team | character | Warren Nolan team name; same for every season (NA if unknown). |
| team_247 | character | 247Sports team name; same for every season (NA if unknown). |
| sref_slug | character | Sports-Reference school URL slug (`/cbb/schools/<slug>/`); same for every season (NA if unknown). |
| sref_team | character | Sports-Reference school name; same for every season (NA if unknown). |
| yahoo_team_id | character | Yahoo team id (NA placeholder). |
| yahoo_team_name | character | Yahoo team name (NA placeholder). |
| fox_match_confidence | numeric | 1 for matched, NA for unmatched. |
| bart_match_confidence | numeric | 1 for matched, NA for unmatched. |
| kp_match_confidence | numeric | 1 for matched, NA for unmatched. |
| match_method | character | Combination of matched sources, e.g. "fox+bart+kp" / "fox+bart" / "bart+kp" / "fox_only" / "bart_only" / "kp_only" / "espn_only". |

## See also

Other MBB Crosswalk Functions:
[`load_mbb_ncaa_espn_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_mbb_ncaa_espn_team_crosswalk.md),
[`load_nba_team_crosswalk()`](https://hoopR.sportsdataverse.org/reference/load_nba_team_crosswalk.md),
[`mbb_player_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_player_crosswalk.md),
[`mbb_schedule_crosswalk()`](https://hoopR.sportsdataverse.org/reference/mbb_schedule_crosswalk.md)

## Examples

``` r
# \donttest{
  # Builds from ESPN, Torvik and one Fox request per conference (about 30).
  try(mbb_team_crosswalk(season = 2025))
#> ── MBB team crosswalk (ESPN / Fox / Torvik / KenPom) ──────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-26 02:10:19 UTC
#> # A tibble: 364 × 27
#>    season espn_team_id espn_abbreviation espn_display_name    espn_short_name
#>     <int>        <int> <chr>             <chr>                <chr>          
#>  1   2025          248 HOU               Houston Cougars      Houston        
#>  2   2025         2116 UCF               UCF Knights          UCF            
#>  3   2025          150 DUKE              Duke Blue Devils     Duke           
#>  4   2025            2 AUB               Auburn Tigers        Auburn         
#>  5   2025          222 VILL              Villanova Wildcats   Villanova      
#>  6   2025          158 NEB               Nebraska Cornhuskers Nebraska       
#>  7   2025           30 USC               USC Trojans          USC            
#>  8   2025          300 UCI               UC Irvine Anteaters  UC Irvine      
#>  9   2025         2132 CIN               Cincinnati Bearcats  Cincinnati     
#> 10   2025           46 GTWN              Georgetown Hoyas     Georgetown     
#> # ℹ 354 more rows
#> # ℹ 22 more variables: espn_location <chr>, espn_mascot <chr>,
#> #   espn_conference <chr>, fox_team_id <chr>, fox_team_name <chr>,
#> #   fox_section <chr>, bart_team <chr>, bart_conf <chr>, kp_team <chr>,
#> #   kp_conf <chr>, ncaa_team <chr>, espn_pbp_name <chr>,
#> #   warren_nolan_team <chr>, team_247 <chr>, sref_slug <chr>, sref_team <chr>,
#> #   yahoo_team_id <chr>, yahoo_team_name <chr>, fox_match_confidence <dbl>, …
# }
```
