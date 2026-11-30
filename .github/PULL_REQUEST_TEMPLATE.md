<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**  *generated with [DocToc](https://github.com/thlorenz/doctoc)*

- [Pull Request](#pull-request)
- [Summary](#summary)
- [Type of Change](#type-of-change)
- [Related Issues](#related-issues)
- [Background & Context](#background-context)
- [Changes Made](#changes-made)
- [Submission Checklist](#submission-checklist)
- [Testing](#testing)
- [Screenshots / Output](#screenshots-output)
- [Reviewer Checklist](#reviewer-checklist)
- [Additional Notes](#additional-notes)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# Pull Request

## Summary
<!-- Provide a brief, clear summary of what this PR does (2-3 sentences max) -->

## Type of Change

- [ ] `feat`: New feature
- [ ] `fix`: Bug fix
- [ ] `docs`: Documentation only
- [ ] `test`: Adding or updating tests
- [ ] `refactor`: Code refactoring (no functional change)
- [ ] `chore`: Maintenance / tooling
- [ ] `perf`: Performance improvement

## Related Issues

<!-- Link related issues: Closes #123, Fixes #456 -->

## Background & Context
<!--
Help future team members understand the full picture:
- What problem or need prompted this change?
- What was the previous state/behavior?
- Link to any relevant Discord threads, or discussions
- Are there any known limitations or technical debt introduced?
-->


## Changes Made
<!--
List ALL changes in detail. Be specific - assume the reader has no prior context.
Example format:
- Modified `R/pipeline_x.R`: Added retry logic to handle API timeouts
- Updated `R/query_sales.R`: Changed join from LEFT to INNER to exclude null records
- Created `R/validation.R`: New module for data quality checks
-->

| File/Resource | Change Description |
| ------------- | ------------------ |
|               |                    |
|               |                    |
|               |                    |



## Submission Checklist

- [ ] Code follows tidyverse style (`snake_case`, 2-space indent)
- [ ] `devtools::document()` has been run (NAMESPACE updated)
- [ ] New/changed functions have roxygen docs with `@export` and `@family` (or `@concept` in the `R/families.R` families). Data-returning functions use `@eval .returns_rd()` backed by `data-raw/return_columns.csv` rows; functions that return something else (for example `login()`) keep a hand-written `@return`
- [ ] Tests added/updated in `tests/testthat/`
- [ ] No `tryCatch(warning =)` handlers: wrapper bodies run in `.hoopR_with_warnings()`, and every `error =` handler reports `conditionMessage(e)`
- [ ] A wrapper that makes its own request checks the HTTP status before parsing (`.stop_for_http_status(res)`, `check_status(res)`, or an explicit `httr2::resp_status(res)` branch), unless a shared helper such as `request_with_proxy()` already does
- [ ] `devtools::check()` passes with no errors or warnings
- [ ] NEWS.md updated (if user-facing change)
- [ ] Commit messages use conventional commit format (`type: description`)

## Testing

<!-- How was this tested? Which game IDs / parameters? -->

Describe how you verified these changes work correctly:

- What tests did you run?
- Current production code execution time:
- Proposed new code execution time:

## Screenshots / Output

<!-- If applicable, paste sample output or screenshots -->

---

## Reviewer Checklist

**Reviewers: Do not approve until all items are verified**

- [ ] Summary clearly explains what this PR does
- [ ] Background & Context section provides enough information for someone unfamiliar with the project
- [ ] All changed files are documented with descriptions
- [ ] Testing approach is documented and sufficient
- [ ] Documentation has been updated or marked N/A with justification
- [ ] Are all items in the PR template completed properly?

---

## Additional Notes
<!-- Any other information reviewers should know -->
