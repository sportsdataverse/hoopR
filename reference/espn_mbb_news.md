# **Get ESPN MBB News**

**Get ESPN MBB News**

**Get ESPN Women's College Basketball News**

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

Retrieve ESPN women's college basketball news. Uses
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
#> ℹ Data updated: 2026-11-30 08:41:50 UTC
#> # A tibble: 5 × 8
#>         id type  headline       description published premium link_web league_id
#>      <int> <chr> <chr>          <chr>       <chr>     <lgl>   <chr>    <chr>    
#> 1 50640922 Recap Casmir Chavis… — Casmir C… 2026-11-… FALSE   http://… 41       
#> 2 50640916 Media Norfolk State… Norfolk St… 2026-11-… FALSE   https:/… 41       
#> 3 50640904 Recap LeJuan Watts,… — LeJuan W… 2026-11-… FALSE   http://… 41       
#> 4 50640736 Recap Fresno State … — Bradey H… 2026-11-… FALSE   http://… 41       
#> 5 50640430 Recap Quel'Ron Hous… — Quel’Ron… 2026-11-… FALSE   http://… 41       
# }
# \donttest{
  espn_nba_news(limit = 5)
#> ── ESPN NBA News from ESPN.com ────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-11-30 08:41:51 UTC
#> # A tibble: 5 × 8
#>         id type    headline     description published premium link_web league_id
#>      <int> <chr>   <chr>        <chr>       <chr>     <lgl>   <chr>    <chr>    
#> 1 50642489 Preview Suns face t… Los Angele… 2026-11-… FALSE   http://… 46       
#> 2 50642488 Preview Thompson an… Denver Nug… 2026-11-… FALSE   http://… 46       
#> 3 50642487 Preview Cavaliers f… Indiana Pa… 2026-11-… FALSE   http://… 46       
#> 4 50642486 Preview Hawks face … Atlanta Ha… 2026-11-… FALSE   http://… 46       
#> 5 50642485 Preview San Antonio… San Antoni… 2026-11-… FALSE   http://… 46       
# }
```
