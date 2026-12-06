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
#> ℹ Data updated: 2026-12-06 10:43:12 UTC
#> # A tibble: 5 × 8
#>         id type    headline     description published premium link_web league_id
#>      <int> <chr>   <chr>        <chr>       <chr>     <lgl>   <chr>    <chr>    
#> 1 50700938 Preview Oklahoma pl… Alabama St… 2026-12-… FALSE   http://… 41       
#> 2 50700937 Preview William & M… William & … 2026-12-… FALSE   http://… 41       
#> 3 50700936 Preview McNeese hos… Incarnate … 2026-12-… FALSE   http://… 41       
#> 4 50700935 Preview No. 19 Indi… Indiana Ho… 2026-12-… FALSE   http://… 41       
#> 5 50700933 Preview VCU takes h… North Caro… 2026-12-… FALSE   http://… 41       
# }
# \donttest{
  espn_nba_news(limit = 5)
#> ── ESPN NBA News from ESPN.com ────────────────────────────────── hoopR 3.2.0 ──
#> ℹ Data updated: 2026-12-06 10:43:13 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.07e7 Prev… Randle,… Brooklyn N… 2026-12-… FALSE   NA     http://… 46       
#> 2  5.07e7 Prev… Charlot… Charlotte … 2026-12-… FALSE   NA     http://… 46       
#> 3  5.07e7 Prev… Golden … Golden Sta… 2026-12-… FALSE   NA     http://… 46       
#> 4  5.07e7 Prev… Miami f… Miami Heat… 2026-12-… FALSE   NA     http://… 46       
#> 5  4.96e7 Story 2026 NB… Here's eve… 2026-12-… FALSE   ESPN   https:/… 46       
# }
```
