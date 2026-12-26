test_that("ESPN - Get NBA teams", {
  skip_on_cran()
  skip_espn_test()

  x <- espn_nba_teams()
  # zero rows is also what the function returns when it cannot read the answer: skip only when ESPN itself lists no team
  if (NROW(x) == 0) {
    url <- "http://site.api.espn.com/apis/site/v2/sports/basketball/nba/teams?limit=1000"
    listed <- tryCatch(
      length(purrr::pluck(jsonlite::fromJSON(.resp_text(.retry_request(url)), simplifyVector = FALSE),
                          "sports", 1, "leagues", 1, "teams")),
      error = function(e) 0L
    )
    skip_if(listed == 0, "ESPN listed no teams at test time")
  }

  cols <- c(
    "team_id",
    "abbreviation",
    "display_name",
    "short_name",
    "mascot",
    "nickname",
    "team",
    "color",
    "alternate_color",
    "logo",
    "logo_dark"
  )
  expect_in(sort(cols), sort(colnames(x)))
  expect_s3_class(x, "data.frame")

})
