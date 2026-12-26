# The stats.ncaa.org box score tabs. Every fixture is a slice of the released
# season-2027 .rds (fixtures/derived/README.md).

.box_tabs <- paste0("ncaa_mbb_", c("linescore", "team_stats", "officials"))
.box_tab <- function(tag) readRDS(test_path("fixtures", "derived", paste0(tag, ".rds")))

test_that("each box tab loader reads its asset, columns and values", {
  # A single-season call asks for 2027 whatever today's season is.
  local_mocked_bindings(most_recent_mbb_season = function(...) 2027)
  for (tag in .box_tabs) {
    released <- .box_tab(tag)
    urls <- character()
    local_mocked_bindings(
      rds_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::as.data.table(released)
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(paste0("load_", tag), "hoopR")(2027)
    expect_s3_class(out, "hoopR_data")
    expect_identical(sub(".*/download/", "", urls), paste0(tag, "/", tag, "_2027.rds"))
    expect_identical(names(out), names(released), info = tag)
    ids <- intersect(c("espn_game_id", "team_espn_team_id", "away_team_espn_team_id", "home_team_espn_team_id"), names(released))
    for (id in ids) expect_identical(out[[id]], as.integer(released[[id]]), info = paste(tag, id))
    rest <- setdiff(names(released), ids)
    expect_identical(lapply(out, identity)[rest], lapply(released, identity)[rest], info = tag)

    doc <- hoopR::return_columns
    doc <- doc[doc$fn == paste0("load_", tag), ]
    expect_identical(names(out), doc$col_name, info = tag)
    expect_identical(unname(vapply(out, function(x) class(x)[1], "")), doc$type, info = tag)
  }
})

test_that("the box tab loaders start at the first published season", {
  local_mocked_bindings(
    most_recent_mbb_season = function(...) 2027,
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (tag in .box_tabs) {
    expect_error(getFromNamespace(paste0("load_", tag), "hoopR")(2026), "Published seasons: 2027", info = tag)
  }
})

test_that("a team's periods add up to its final score", {
  released <- .box_tab("ncaa_mbb_linescore")
  for (d in split(released, released$team)) expect_equal(sum(d$points), d$final[1])
})

test_that("the box tab releases load live", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()
  for (tag in .box_tabs) {
    out <- getFromNamespace(paste0("load_", tag), "hoopR")(2027)
    expect_in(names(.box_tab(tag)), names(out))
    expect_gt(nrow(out), 1000)
  }
})
