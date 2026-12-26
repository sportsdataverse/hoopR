# CRAN readiness checklist

Go through this once per submission, on the exact commit that will be submitted. A result
from an earlier commit doesn't count once `R/`, `man/`, `tests/`, `data/` or `DESCRIPTION`
has changed. Each row says what to run and what a pass looks like. The maintainer submits
and answers CRAN's confirmation email; nobody else does.

The checklist works for any R package here: `tools/cran_check.sh <package-dir>`.

## 1. Is it time?

| # | Check | How | Pass |
|---|---|---|---|
| 1.1 | CRAN is taking submissions | <https://cran.r-project.org/submit.html> | no closed notice |
| 1.2 | Long enough since the last release | `Published` on the package's CRAN page | a month or two at least, unless CRAN asked for a fix |
| 1.3 | The current CRAN version is healthy | the package's CRAN check results page | no ERROR or WARNING, no deadline; otherwise the new version fixes it and `cran-comments.md` says so |
| 1.4 | Dependencies are on CRAN | every `Imports` and `Suggests` floor against CRAN's versions | all available, at the versions asked for |

## 2. Does it check clean?

| # | Check | How | Pass |
|---|---|---|---|
| 2.1 | Full check as CRAN runs it | `tools/cran_check.sh` | 0 errors, 0 warnings, every NOTE understood (section 3) |
| 2.2 | R-devel on Linux and Windows | dispatch `rhub.yaml` with `config: linux,windows` | `Status: OK` |
| 2.3 | R release on macOS | the R-CMD-check workflow on the same commit | `Status: OK` |
| 2.4 | Tests on CRAN's settings | the `[ FAIL ...]` line of 2.1 | 0 failures, 0 warnings |
| 2.5 | PDF manual | 2.1 on a machine with LaTeX, or `R CMD Rd2pdf` | builds |
| 2.6 | Examples | the slow-example list of 2.1 | nothing uses more than 5 s of CPU; elapsed time over 5 s is network wait and is named in `cran-comments.md` |
| 2.7 | Generated files are current | `roxygen2::roxygenise()`, then `git status` | no changes |
| 2.8 | Links | the url-check workflow on the same commit | passes, and its annotations name only sites listed in section 3 (it passes with 403s, which it reports as warnings) |
| 2.9 | Spelling | `spelling::spell_check_package()` | DESCRIPTION is clean; read the rest for real misspellings, most hits are API column names |

## 3. NOTEs that need no fix

Check the text matches before treating a NOTE as one of these. Name in `cran-comments.md`
those CRAN's machines will see too.

| NOTE | Why |
|---|---|
| "possibly invalid URLs", 403 from kenpom.com, www.nba.com, barttorvik.com, orcid.org or r-universe.dev | those sites refuse some scripts; the links open in a browser |
| the same, 403 from github.com, in a cloud container only | the container's proxy refuses repositories it was not given; CRAN won't see it. Confirm that 2.8's annotations don't name the same link |
| examples over 5 s elapsed with little CPU | network wait in `\donttest{}` examples |
| "unable to verify current time" | the time server did not answer |

## 4. Does it keep to the policies?

Read <https://cran.r-project.org/web/packages/policies.html> again: it changes.

| # | Check | Pass |
|---|---|---|
| 4.1 | Tarball size | 10 MB or less, and data and documentation 5 MB or less each |
| 4.2 | Installed size | reported and explained in `cran-comments.md` when over 5 MB |
| 4.3 | Network use | tests and examples fail gracefully with the network off; live tests call `skip_on_cran()` or need a variable CRAN does not set |
| 4.4 | Files | nothing writes outside `tempdir()` in examples, tests or by default |
| 4.5 | Cores | at most two |
| 4.6 | Other packages | no `:::` into another package |

## 5. Does it say what changed?

| # | Check | Pass |
|---|---|---|
| 5.1 | Version | higher than CRAN's in `DESCRIPTION`, the same as the top heading of `NEWS.md` |
| 5.2 | NEWS | every breaking change is under its own heading, with what to do about it |
| 5.3 | `cran-comments.md` | names the commit checked, and every number in it (sizes, exports, tests, run links) comes from that commit |
| 5.4 | Reverse dependencies | `tools::package_dependencies("<pkg>", reverse = TRUE, which = "all")` run the same week; each one checked, or none |
| 5.5 | Our own packages that depend on this one | they still pass with the new version, on CRAN or not |

## 6. Submit

1. The maintainer says go for this package and this commit.
2. In a clean checkout of that commit: `devtools::submit_cran()`. The maintainer runs it.
3. The maintainer confirms the email from CRAN.
4. After CRAN accepts: tag, GitHub release, and a new development heading in `NEWS.md`.

Leave `R/` alone between step 1 and CRAN's answer, or go back to section 2.
