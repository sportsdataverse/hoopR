# **Get ESPN MBB News**

**Get ESPN MBB News**

**Get ESPN Men's College Basketball News**

**Get ESPN NBA News**

**Get ESPN NBA News**

## Usage

``` r
espn_mbb_news(limit = 50)

espn_nba_news(limit = 50)
```

## Arguments

- limit:

  integer. Maximum number of articles to return. Default `50`.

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

Retrieve ESPN men's college basketball news. Uses
`getOption("hoopR.proxy")` or `http_proxy`/`https_proxy` environment
variables for proxy configuration (per-call proxy override is not
supported for ESPN wrappers).

Retrieve ESPN NBA news. Uses `getOption("hoopR.proxy")` or
`http_proxy`/`https_proxy` environment variables for proxy configuration
(per-call proxy override is not supported for ESPN wrappers).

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
  espn_mbb_news(limit = 5)
#> ── ESPN MENS-COLLEGE-BASKETBALL News from ESPN.com ────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-31 13:41:09 UTC
#> # A tibble: 5 × 8
#>         id type    headline     description published premium link_web league_id
#>      <int> <chr>   <chr>        <chr>       <chr>     <lgl>   <chr>    <chr>    
#> 1 50928112 Preview UNC Ashevil… UNC Ashevi… 2026-12-… FALSE   http://… 41       
#> 2 50928111 Preview Smiley, Bel… UIC Flames… 2026-12-… FALSE   http://… 41       
#> 3 50928110 Preview Saint Peter… Saint Pete… 2026-12-… FALSE   http://… 41       
#> 4 50928107 Preview Siena hosts… Iona Gaels… 2026-12-… FALSE   http://… 41       
#> 5 50928106 Preview Gardner-Web… Gardner-We… 2026-12-… FALSE   http://… 41       
# }
# \donttest{
  espn_nba_news(limit = 5)
#> ── ESPN NBA News from ESPN.com ────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-31 13:41:09 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.08e7 Story The big… As the cal… 2026-12-… FALSE   Zach … https:/… 46       
#> 2  5.09e7 Story Nigeria… There have… 2026-12-… FALSE   Colin… https:/… 600      
#> 3  5.09e7 Head… Sixers'… Jaylen Bro… 2026-12-… FALSE   Kris … https:/… 46       
#> 4  5.09e7 Prev… Boston … Boston Cel… 2026-12-… FALSE   NA     http://… 46       
#> 5  5.09e7 Prev… New Orl… Los Angele… 2026-12-… FALSE   NA     http://… 46       
# }
```
