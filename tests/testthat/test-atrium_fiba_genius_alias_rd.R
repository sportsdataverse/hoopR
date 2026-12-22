# Every minted competition alias (atrium, fiba, genius) is named in its competition Rd's
# \value with a link to the base wrapper, whose columns are in return_columns.

alias_rd_routes <- function() {
  ns <- asNamespace("hoopR")
  reg <- ns$.intl_basketball_competitions
  routes <- list()
  add <- function(prefix, suffix, base) {
    routes[[length(routes) + 1L]] <<- list(topic = paste0(prefix, "_competition"),
                                           alias = paste0(prefix, "_", suffix), base = base)
  }
  for (e in reg$atrium) for (s in names(ns$.atrium_alias_specs)) add(e$prefix, s, ns$.atrium_alias_specs[[s]]$base)
  for (e in reg$fiba) for (s in ns$.FIBA_ALIASES) add(e$prefix, s$suffix, s$base)
  for (e in reg$genius) {
    add(e$prefix, "competitions", "genius_competitions")
    add(e$prefix, "schedule", "genius_schedule")
    for (s in names(ns$.GENIUS_ALIAS_GAMES)) add(e$prefix, s, ns$.GENIUS_ALIAS_GAMES[[s]])
  }
  routes
}

# The parsed Rd of `topic`: the source man/ under devtools::test(), the installed Rd db otherwise.
alias_rd_parse <- local({
  root <- testthat::test_path("..", "..")
  db <- NULL
  function(topic) {
    file <- file.path(root, "man", paste0(topic, ".Rd"))
    if (file.exists(file)) return(tools::parse_Rd(file))
    if (is.null(db)) db <<- tools::Rd_db("hoopR")
    db[[paste0(topic, ".Rd")]]
  }
})

rd_tag <- function(x) attr(x, "Rd_tag") %||% ""
rd_text <- function(x) paste(unlist(x), collapse = "")

rd_find <- function(x, tag) {
  if (rd_tag(x) == tag) return(list(x))
  if (is.list(x)) return(unlist(lapply(x, rd_find, tag = tag), recursive = FALSE))
  list()
}

rd_value <- function(rd) Filter(function(x) rd_tag(x) == "\\value", rd)[[1]]

test_that("every competition alias Rd links its base wrapper's returns table", {
  routes <- alias_rd_routes()
  expect_length(routes, 148L)
  for (r in routes) {
    # The base wrapper's columns live in return_columns; its \value links there.
    expect_gt(sum(hoopR::return_columns$fn == r$base), 0L)
    base_links <- vapply(rd_find(rd_value(alias_rd_parse(r$base)), "\\link"), rd_text, "")
    expect_true("return_columns" %in% base_links, label = paste0(r$base, "() links return_columns"))
    value <- rd_value(alias_rd_parse(r$topic))
    links <- vapply(rd_find(value, "\\link"), function(x) attr(x, "Rd_option") %||% "", "")
    expect_true(paste0("=", r$base) %in% links, label = paste0(r$alias, "() links ", r$base, "()"))
    expect_match(rd_text(value), paste0(r$alias, "()"), fixed = TRUE)
  }
})

test_that("competition alias Rds show their calls as a details code block, not a run example", {
  for (topic in unique(vapply(alias_rd_routes(), `[[`, "", "topic"))) {
    rd <- alias_rd_parse(topic)
    expect_length(Filter(function(x) rd_tag(x) == "\\examples", rd), 0L)
    details <- Filter(function(x) rd_tag(x) == "\\details", rd)
    expect_length(details, 1L)
    expect_length(rd_find(details[[1]], "\\preformatted"), 1L)
  }
})

# --- the generators behind those pages, run against what is committed --------------------------

competition_rd_generators <- function() {
  ns <- asNamespace("hoopR")
  list(atrium = ns$.atrium_competition_rd, fiba = ns$.fiba_competition_rd, genius = ns$.genius_competition_rd)
}

competition_prefixes <- function(family) {
  vapply(hoopR:::.intl_basketball_competitions[[family]], `[[`, "", "prefix")
}

# Markup, quotes and spacing dropped, so markdown and its Rd rendering compare equal. Signs,
# decimal points and `=` stay: they change what a default means.
plain <- function(x) gsub("[^A-Za-z0-9.=-]", "", paste(x, collapse = ""))

rd_section <- function(rd, tag) Filter(function(x) rd_tag(x) == tag, rd)

test_that("each competition page on disk is what its generator writes from today's registry", {
  gens <- competition_rd_generators()
  for (family in names(gens)) {
    for (prefix in competition_prefixes(family)) {
      lines <- unlist(strsplit(gens[[family]](prefix), "\n", fixed = TRUE))
      rd <- alias_rd_parse(paste0(prefix, "_competition"))
      tag_values <- function(tag) sub(paste0("^@", tag, " "), "", lines[startsWith(lines, paste0("@", tag, " "))])

      # Usage: the same calls, in the same order.
      from <- which(startsWith(lines, "@usage"))
      calls <- sub("^@usage ?", "", lines[from:length(lines)])
      calls <- calls[startsWith(calls, paste0(prefix, "_")) & grepl(")$", calls)]
      calls <- calls[!duplicated(calls)]
      expect_identical(plain(calls), plain(rd_text(rd_section(rd, "\\usage"))), label = paste(prefix, "usage"))

      # Every documented argument, with its text.
      items <- rd_find(rd_section(rd, "\\arguments"), "\\item")
      for (p in tag_values("param")) {
        name <- sub(" .*", "", p)
        item <- Filter(function(i) identical(trimws(rd_text(i[[1]])), name), items)
        expect_length(item, 1L)
        expect_identical(plain(rd_text(item[[1]][[2]])), plain(sub("^[^ ]+ ", "", p)),
                         label = paste0(prefix, " @param ", name))
      }

      # Every minted function is an alias of the page and an exported function.
      page <- vapply(rd_section(rd, "\\alias"), function(x) trimws(rd_text(x)), "")
      fns <- unique(sub("[(].*", "", calls))
      expect_setequal(page, c(paste0(prefix, "_competition"), fns))
      expect_true(all(fns %in% getNamespaceExports("hoopR")), label = paste(prefix, "functions are exported"))
      expect_identical(trimws(rd_section(rd, "\\name")[[1]][[1]][1]), paste0(prefix, "_competition"))
    }
  }
})

test_that("a site this package's registry does not carry gets no help page", {
  expect_identical(hoopR:::.atrium_competition_rd("no_such_site"), "@noRd")
  expect_identical(hoopR:::.fiba_competition_rd("fiba_none"), "@noRd")
})

test_that("minting the aliases again gives the functions the package exports", {
  ns <- asNamespace("hoopR")
  mint <- list(
    atrium = list(run = ns$.atrium_mint_aliases, exports = ns$.atrium_competition_exports()),
    fiba = list(run = ns$.fiba_mint_aliases, exports = paste0("export(", ns$.fiba_alias_names(), ")")),
    genius = list(run = ns$.genius_mint_aliases, exports = ns$.genius_alias_exports())
  )
  for (family in names(mint)) {
    env <- new.env(parent = ns)
    mint[[family]]$run(env)
    fns <- sort(ls(env))
    expect_identical(sort(mint[[family]]$exports), paste0("export(", fns, ")"), label = paste(family, "exports"))
    for (fn in fns) {
      expect_identical(formals(env[[fn]]), formals(getExportedValue("hoopR", fn)), label = fn)
      expect_identical(deparse(body(env[[fn]])), deparse(body(getExportedValue("hoopR", fn))), label = fn)
    }
  }
})
