# KenPom pages

Real pages for `test-kenpom_offline.R`, one gzipped body per URL in `index.json`. They are
the minimal excerpts sportsdataverse-py publishes in `tests/fixtures/kenpom/` (commit
`485d631b`): captured with a live subscription on 2026-10-07 and 2026-12-15, cut to about
three rows per table, with the account bar blanked. Nothing is requested from kenpom.com to
build them; `data-raw/http_fixtures/import_kenpom.R` copies them.

`summary_logged_out.html` answers both login requests: `login()` reads the form from it and
does not read the reply to its post.

The defensive pages of `kp_teamstats()` and `kp_opptracker()` were never captured.
