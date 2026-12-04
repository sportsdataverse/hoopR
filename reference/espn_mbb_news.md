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
#> ℹ Data updated: 2026-12-04 05:10:06 UTC
#> # A tibble: 5 × 8
#>         id type  headline       description published premium link_web league_id
#>      <int> <chr> <chr>          <chr>       <chr>     <lgl>   <chr>    <chr>    
#> 1 50681731 Recap Gibson's 21 l… — Christia… 2026-12-… FALSE   http://… 41       
#> 2 50681573 Recap Idaho State s… — Malachi … 2026-12-… FALSE   http://… 41       
#> 3 50681510 Media Weber State W… Weber Stat… 2026-12-… FALSE   https:/… 41       
#> 4 50681469 Recap Clark's 16 he… — Jordan C… 2026-12-… FALSE   http://… 41       
#> 5 50681389 Media UT Rio Grande… UT Rio Gra… 2026-12-… FALSE   https:/… 41       
# }
# \donttest{
  espn_nba_news(limit = 5)
#> ── ESPN NBA News from ESPN.com ────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-04 05:10:06 UTC
#> # A tibble: 5 × 8
#>         id type        headline description published premium link_web league_id
#>      <int> <chr>       <chr>    <chr>       <chr>     <lgl>   <chr>    <chr>    
#> 1 50681408 Recap       Allen a… — Jarrett … 2026-12-… FALSE   http://… 46       
#> 2 50681223 Media       Clevela… Cleveland … 2026-12-… FALSE   https:/… 46       
#> 3 50681055 Media       Washing… Washington… 2026-12-… FALSE   https:/… 46       
#> 4 50680978 Recap       Heat er… — Giannis … 2026-12-… FALSE   http://… 46       
#> 5 50680914 HeadlineNe… Klay Th… Klay Thomp… 2026-12-… FALSE   https:/… 46       
# }
```
