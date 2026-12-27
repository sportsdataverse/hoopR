# Trim real release files into tests/testthat/fixtures/pbp_db/<league>.rds, for
# the play-by-play database builders' tests. Two seasons a league, whose
# published columns differ: 4 schedule rows (2 games with play-by-play and 2
# without) and the first 3 plays of each game with play-by-play.
# Run from the package root: Rscript data-raw/pbp_db_fixtures.R
pkgload::load_all(quiet = TRUE)
leagues <- list(
  mbb = list(tag = "espn_mens_college_basketball", seasons = c(2003L, 2027L)),
  nba = list(tag = "espn_nba", seasons = c(2002L, 2027L))
)
base <- "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/"
for (lg in names(leagues)) {
  seasons <- leagues[[lg]]$seasons
  tag <- leagues[[lg]]$tag
  out <- list(schedule = list(), pbp = list())
  for (s in seasons) {
    sch <- rds_from_url(paste0(base, tag, "_schedules/", lg, "_schedule_", s, ".rds"))
    sch <- sch[, c("id", "date", "season", "season_type", "status_type_completed", "PBP", "game_id"), with = FALSE]
    keep <- c(which(sch$PBP)[1:2], which(!sch$PBP)[1:2])
    sch <- sch[keep[!is.na(keep)], ]
    plays <- parquet_from_url(paste0(base, tag, "_pbp/play_by_play_", s, ".parquet"))
    plays <- do.call(rbind, lapply(sch$game_id[sch$PBP], function(g) utils::head(plays[plays$game_id == g, ], 3)))
    out$schedule[[as.character(s)]] <- as.data.frame(sch)
    out$pbp[[as.character(s)]] <- as.data.frame(plays)
  }
  dir.create("tests/testthat/fixtures/pbp_db", showWarnings = FALSE)
  saveRDS(out, paste0("tests/testthat/fixtures/pbp_db/", lg, ".rds"), version = 2, compress = "xz")
}
