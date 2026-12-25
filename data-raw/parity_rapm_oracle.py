r"""Write the nba_rapm() parity fixture with sportsdataverse-py.

    Rscript -e 'devtools::load_all(); d <- "tests/testthat/fixtures/nba_engine"; \
      p <- lapply(strsplit("0022200001 0022300001", " ")[[1]], function(g) { b <- readRDS(file.path(d, paste0("pbp_", g, ".rds"))); \
      .attach_possession_lineups(.build_possessions(b), b) }); \
      write.csv(do.call(rbind, p)[c(paste0("off_player_", 1:5), paste0("def_player_", 1:5), "points")], \
      "poss.csv", row.names = FALSE)'
    python data-raw/parity_rapm_oracle.py poss.csv

Run it with sportsdataverse-py installed, and record its commit in the fixture's README.
"""

import sys

import polars as pl
from sportsdataverse.nba.nba_rapm import RAPM_PENALTY, nba_rapm

LEAGUE = "00"
OUT = "tests/testthat/fixtures/nba_engine/rapm_sdvpy.csv"

possessions = pl.read_csv(sys.argv[1])
# The league's own penalty, and a light one, where the ratings are far from 0.
pl.concat(
    nba_rapm(possessions, alpha=alpha).select(pl.lit(alpha).alias("alpha"), pl.all())
    for alpha in (RAPM_PENALTY[LEAGUE], 100.0)
).write_csv(OUT)
