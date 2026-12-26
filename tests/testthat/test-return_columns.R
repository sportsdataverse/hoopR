# Offline checks on the `return_columns` dataset and the @return sections
# generated from it (data-raw/return_columns.csv -> .returns_rd()).

.rc_rd_db <- function() {
  # the coverage job runs the installed tests and names the checkout here
  root <- Sys.getenv("HOOPR_SOURCE_DIR", testthat::test_path("..", ".."))
  if (dir.exists(file.path(root, "man")) && file.exists(file.path(root, "DESCRIPTION"))) {
    tools::Rd_db(dir = root)
  } else {
    tools::Rd_db("hoopR")
  }
}

test_that("return_columns has its documented shape", {
  rc <- hoopR::return_columns
  expect_s3_class(rc, "data.frame")
  expect_named(rc, c("fn", "component", "col_name", "type", "description"))
  expect_false(anyNA(rc$fn))
  expect_false(anyNA(rc$col_name))
  expect_false(any(duplicated(rc[, c("fn", "component", "col_name")])))
})

test_that("a sportality table lists its columns in the order the function returns them", {
  rc <- hoopR::return_columns
  schemas <- hoopR:::.sportality_schemas
  for (route in intersect(paste0("sportality_", names(schemas)), rc$fn)) {
    want <- names(schemas[[sub("^sportality_", "", route)]])
    expect_identical(intersect(rc$col_name[rc$fn == route], want), want, label = route)
  }
})

test_that("every return_columns function exists in the namespace", {
  ns <- asNamespace("hoopR")
  fns <- unique(hoopR::return_columns$fn)
  missing <- fns[!vapply(fns, exists, NA, envir = ns, inherits = FALSE)]
  expect_identical(missing, character())
})

test_that("every exported function with a data return documents its columns", {
  rc <- hoopR::return_columns
  db <- .rc_rd_db()
  tag <- function(x) {
    t <- attr(x, "Rd_tag")
    if (is.null(t)) "" else t
  }
  has_tab <- function(x) {
    identical(tag(x), "\\tabular") || (is.list(x) && any(vapply(x, has_tab, NA)))
  }
  txt <- function(x) if (is.list(x)) paste(vapply(x, txt, ""), collapse = "") else as.character(x)
  aliases <- lapply(db, function(rd) unlist(lapply(rd[vapply(rd, tag, "") == "\\alias"], as.character)))
  rd_of <- stats::setNames(rep(names(db), lengths(aliases)), unlist(aliases))
  value <- lapply(db, function(rd) rd[vapply(rd, tag, "") == "\\value"])

  exports <- getNamespaceExports("hoopR")
  exports <- exports[vapply(exports, function(f) is.function(getExportedValue("hoopR", f)), NA)]
  exports <- intersect(exports, names(rd_of))
  v <- value[rd_of[exports]]
  data_return <- vapply(v, function(x) {
    grepl("tibble|data frame|data\\.frame|hoopR_data|data\\.table", txt(x), ignore.case = TRUE)
  }, NA)
  documented <- vapply(v, has_tab, NA) | exports %in% rc$fn
  undocumented <- sort(exports[data_return & !documented])

  # Functions whose columns were never tabulated. The list may only shrink:
  # a new function needs its rows in data-raw/return_columns.csv.
  known <- readLines(testthat::test_path("fixtures", "return_columns_undocumented.txt"))
  expect_identical(setdiff(undocumented, known), character())
  expect_identical(intersect(known, rc$fn), character())
})

test_that("every returned column has a description", {
  rc <- hoopR::return_columns
  blank <- rc[is.na(rc$description) | !nzchar(trimws(rc$description)), ]
  expect_identical(paste(blank$fn, blank$component, blank$col_name), character())
})

test_that("the descriptions give NBA and college examples, not WNBA ones", {
  # rows ported from wehoop came with its teams, its league id and its 40-minute rates
  d <- hoopR::return_columns$description
  wnba <- "Las Vegas|\\bAces\\b|'LAS'|A[.] Wilson|'10' = WNBA[)]|WNBA Stats|per 40 minutes played"
  expect_identical(unique(grep(wnba, d, value = TRUE)), character())
})

test_that("the NCAA RAPM rows state each file's own sign", {
  # The releases compute league-wide rapm_net = orapm + drapm and within-team
  # rapm_net = rapm_off - rapm_def (rapm_def is points allowed). This pins the
  # documented wording only; the gated live tests in test-load_ncaa_mbb.R check
  # the data.
  rc <- hoopR::return_columns
  desc <- function(fn, col) rc$description[rc$fn == fn & rc$col_name == col]
  expect_match(desc("load_ncaa_mbb_rapm", "rapm_net"), "orapm + drapm", fixed = TRUE)
  expect_match(desc("load_ncaa_mbb_rapm", "drapm"), "positive is good", fixed = TRUE)
  expect_match(desc("load_ncaa_mbb_rapm_within_team", "rapm_net"), "rapm_off - rapm_def", fixed = TRUE)
  expect_match(desc("load_ncaa_mbb_rapm_within_team", "rapm_def"), "lower is better", fixed = TRUE)
})

test_that("the column descriptions speak R, not polars", {
  # the rows ported from sportsdataverse-py came with its type names and null. "The wire's null" is the JSON one
  d <- hoopR::return_columns$description
  d <- gsub("(wire's|sent|sends 1 /|echo it as a string or) null|null counts", "", d)
  polars <- "\\b(Int64|Int32|Float64|Utf8|dtype|float|null|Null)\\b|\\b(True|False) (when|while|for|on|once)\\b"
  expect_identical(grep(polars, d, value = TRUE, perl = TRUE), character())
})

test_that("every inline return table on disk is what return_columns.csv gives today", {
  # the coverage job runs the installed tests and names the checkout here
  root <- Sys.getenv("HOOPR_SOURCE_DIR", testthat::test_path("..", ".."))
  skip_if_not(file.exists(file.path(root, "data-raw", "return_columns.csv")), "package sources not available")
  tags <- unlist(lapply(list.files(file.path(root, "R"), "[.]R$", full.names = TRUE), function(f) {
    grep("^#' @eval [.]returns_rd[(].*[)]$", readLines(f, warn = FALSE), value = TRUE)
  }))
  calls <- unique(sub("^#' @eval ", "", tags))
  expect_gt(length(calls), 500L)
  # the text of an Rd node's tables, without white space
  tag <- function(x) if (is.null(attr(x, "Rd_tag"))) "" else attr(x, "Rd_tag")
  tables <- function(node) {
    if (!is.list(node)) return(character())
    if (tag(node) == "\\tabular") return(gsub("[[:space:]]+", "", paste(unlist(node[[2]]), collapse = "")))
    unlist(lapply(node, tables))
  }
  rds <- list.files(file.path(root, "man"), "[.]Rd$", full.names = TRUE)
  topics <- new.env()
  for (f in rds) {
    aliases <- grep("^\\\\alias[{]", readLines(f, warn = FALSE), value = TRUE)
    for (a in gsub("^\\\\alias[{]|[}]$", "", aliases)) assign(a, f, envir = topics)
  }
  old <- setwd(root)
  on.exit(setwd(old))
  rm(list = ls(.returns_cache), envir = .returns_cache)
  stale <- character()
  for (call in calls) {
    lines <- eval(parse(text = call))
    expect_match(lines[[1]], "^@return ")
    fn <- sub('^[.]returns_rd[(]"([^"]+)".*$', "\\1", call)
    if (!any(grepl("tabular", lines, fixed = TRUE))) {
      expect_true(any(grepl("return_columns", lines, fixed = TRUE)), label = call)
      next
    }
    want <- tables(tools::parse_Rd(textConnection(lines[-1]), fragment = TRUE))
    if (is.null(topics[[fn]])) next   # an internal function has no page
    page <- tools::parse_Rd(file.path("man", basename(topics[[fn]])))
    value <- Filter(function(x) tag(x) == "\\value", page)
    if (!all(want %in% tables(value))) stale <- c(stale, fn)
  }
  expect_identical(stale, character())
  expect_error(.returns_rd("no_such_function"), "no return_columns rows")
})
