# The large families keep one index page each (R/families.R), written by .family_index() from the
# `@concept` tags in R/. It reads the sources, so this runs from a source checkout only.

test_that("each family index page lists the functions its concept tags name today", {
  # the coverage job runs the installed tests and names the checkout here
  root <- Sys.getenv("HOOPR_SOURCE_DIR", testthat::test_path("..", ".."))
  src <- file.path(root, "R", "families.R")
  skip_if_not(file.exists(src), "package sources not available")
  l <- readLines(src, warn = FALSE)
  at <- grep("^#' @eval [.]family_index", l)
  families <- sub('.*[(]"(.*)"[)]$', "\\1", l[at])
  topics <- vapply(at, function(i) sub("^#' @name ", "", utils::tail(grep("^#' @name ", l[seq_len(i)], value = TRUE), 1)), "")
  expect_gt(length(families), 0L)

  local_wd <- function(dir, env = parent.frame()) {
    old <- setwd(dir)
    do.call(on.exit, list(bquote(setwd(.(old))), add = TRUE), envir = env)
  }
  local_wd(root)
  for (k in seq_along(families)) {
    out <- .family_index(families[k])
    generated <- sub("^[*] \\[(.*)[(][)]\\]$", "\\1", grep("^[*] \\[", out, value = TRUE))
    rd <- paste(readLines(file.path("man", paste0(topics[k], ".Rd")), warn = FALSE), collapse = "\n")
    listed <- regmatches(rd, gregexpr("\\\\code\\{\\\\link\\{[^}]+\\}|\\\\link\\[=[^]]+\\]", rd))[[1]]
    listed <- unique(gsub(".*\\{|\\}|.*\\[=|\\]", "", listed))
    expect_setequal(generated, listed)
    expect_match(out[2], paste0("(", length(generated), ")"), fixed = TRUE)
  }
  expect_error(.family_index("No Such Family"), "no function carries")
})
