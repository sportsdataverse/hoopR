# **Get ESPN MBB Team News**

**Get ESPN MBB Team News**

**Get ESPN Men's College Basketball Team News**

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

|  |  |  |
|----|----|----|
| col_name | types | description |
| id | character | Id. |
| type | character | Record type / category. |
| headline | character | News headline. |
| description | character | Long-form description text. |
| published | character | Publication timestamp (ISO 8601). |
| premium | logical | Whether the article is for ESPN+ subscribers. |
| byline | character | News article byline / author. |
| link_web | character | Web link / URL. |
| league_id | character | ESPN league identifier ('41' = men's college basketball). |

A `hoopR_data` tibble with one row per news article.

|             |           |                                               |
|-------------|-----------|-----------------------------------------------|
| col_name    | types     | description                                   |
| id          | character | Id.                                           |
| type        | character | Record type / category.                       |
| headline    | character | News headline.                                |
| description | character | Long-form description text.                   |
| published   | character | Publication timestamp (ISO 8601).             |
| premium     | logical   | Whether the article is for ESPN+ subscribers. |
| byline      | character | News article byline / author.                 |
| link_web    | character | Web link / URL.                               |
| league_id   | character | ESPN league identifier ('46' = NBA).          |

## Details

Retrieve ESPN men's college basketball news for a specific team. Uses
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
#> ℹ Data updated: 2026-12-30 08:35:56 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.06e7 Story Men's c… The update… 2026-12-… FALSE   Doug … https:/… 41       
#> 2  3.03e7 Etic… NCAA Br… The Longho… 2026-12-… FALSE   Joe L… https:/… 41       
#> 3  5.09e7 Story Tiering… The ACC ha… 2026-12-… FALSE   Joe L… https:/… 41       
#> 4  5.09e7 Prev… No. 6 D… Duke Blue … 2026-12-… FALSE   NA     http://… 41       
#> 5  5.09e7 Story Men's P… The Wildca… 2026-12-… FALSE   Jeff … https:/… 41       
# }
# \donttest{
  espn_nba_team_news(team_id = "13", limit = 5)
#> ── ESPN NBA Team News (team_id=13) from ESPN.com ──────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-30 08:35:56 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.09e7 Media Houston… Houston Ro… 2026-12-… FALSE   NA     https:/… 46       
#> 2  5.09e7 Recap Luka Do… — Luka Don… 2026-12-… FALSE   NA     http://… 46       
#> 3  4.16e7 Story Which N… In 2024, B… 2026-12-… FALSE   Keith… https:/… NA       
#> 4  5.09e7 Head… Victor … The Spurs'… 2026-12-… FALSE   NA     https:/… 46       
#> 5  4.37e7 Story Anthony… The NBA ha… 2026-12-… FALSE   ESPN … https:/… 46       
# }
```
