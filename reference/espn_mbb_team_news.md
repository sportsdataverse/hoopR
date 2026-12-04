# **Get ESPN MBB Team News**

**Get ESPN MBB Team News**

**Get ESPN Women's College Basketball Team News**

**Get ESPN NBA Team News**

**Get ESPN NBA Team News**

## Usage

``` r
espn_mbb_team_news(team_id, limit = 25)

espn_nba_team_news(team_id, limit = 25)
```

## Arguments

- team_id:

  character or integer. ESPN team ID (e.g. `2509` for UConn).

- limit:

  integer. Maximum number of articles to return. Default `25`.

## Value

A `hoopR_data` tibble with one row per news article.

|             |           |                                   |
|-------------|-----------|-----------------------------------|
| col_name    | types     | description                       |
| id          | character | Id.                               |
| type        | character | Record type / category.           |
| headline    | character | News headline.                    |
| description | character | Long-form description text.       |
| published   | character | Publication timestamp (ISO 8601). |
| premium     | logical   |                                   |
| byline      | character | News article byline / author.     |
| link_web    | character | Web link / URL.                   |
| league_id   | character | League identifier ('10' = WNBA).  |

A `hoopR_data` tibble with one row per news article.

|             |           |                                   |
|-------------|-----------|-----------------------------------|
| col_name    | types     | description                       |
| id          | character | Id.                               |
| type        | character | Record type / category.           |
| headline    | character | News headline.                    |
| description | character | Long-form description text.       |
| published   | character | Publication timestamp (ISO 8601). |
| premium     | logical   |                                   |
| byline      | character | News article byline / author.     |
| link_web    | character | Web link / URL.                   |
| league_id   | character | League identifier ('10' = WNBA).  |

## Details

Retrieve ESPN women's college basketball news for a specific team. Uses
`getOption("hoopR.proxy")` or `http_proxy`/`https_proxy` environment
variables for proxy configuration (per-call proxy override is not
supported for ESPN wrappers).

Retrieve ESPN NBA news for a specific team. Uses
`getOption("hoopR.proxy")` or `http_proxy`/`https_proxy` environment
variables for proxy configuration (per-call proxy override is not
supported for ESPN wrappers).

## See also

[family_espn_mbb](https://hoopR.sportsdataverse.org/reference/family_espn_mbb.md)
lists every function in this family.

[family_espn_nba](https://hoopR.sportsdataverse.org/reference/family_espn_nba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_mbb_team_news(team_id = "150", limit = 5)
#> ── ESPN MENS-COLLEGE-BASKETBALL Team News (team_id=150) from ESPN.com ──────────
#> ℹ Data updated: 2026-12-04 05:10:37 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.07e7 Story Men's P… Unbeaten H… 2026-12-… FALSE   Jeff … https:/… 41       
#> 2  5.06e7 Story 2027 NB… Which top … 2026-12-… FALSE   Jerem… https:/… 46       
#> 3  5.07e7 Prev… Harvard… Harvard Cr… 2026-12-… FALSE   NA     http://… 41       
#> 4  2.41e7 Etic… Jimmy V… Coach Jim … 2026-12-… FALSE   Ashle… https:/… 41       
#> 5  5.07e7 Media Duke Bl… Duke Blue … 2026-12-… FALSE   NA     https:/… 41       
# }
# \donttest{
  espn_nba_team_news(team_id = "13", limit = 5)
#> ── ESPN NBA Team News (team_id=13) from ESPN.com ──────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-04 05:10:37 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  4.16e7 Story Which N… In 2024, B… 2026-12-… FALSE   Keith… https:/… NA       
#> 2  5.06e7 Story 2027 NB… Which top … 2026-12-… FALSE   Jerem… https:/… 46       
#> 3  5.07e7 Head… Luka Do… Lakers sta… 2026-12-… FALSE   NA     https:/… 46       
#> 4  5.07e7 Recap Luka Do… — Luka Don… 2026-12-… FALSE   NA     http://… 46       
#> 5  5.07e7 Media Los Ang… Los Angele… 2026-12-… FALSE   NA     https:/… 46       
# }
```
