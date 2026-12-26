#!/usr/bin/env bash
# Run R CMD check the way CRAN does, on the committed tree, in about half the time.
#
#   tools/cran_check.sh [package-dir] [git-ref] [output-dir]
#
# Builds the tarball from `git archive`, so nothing uncommitted gets in, then runs two
# checks of that same tarball side by side: one without the tests, one without the
# examples. Together they cover everything one full check does except the PDF manual,
# which needs LaTeX (the script leaves it out unless pdflatex is on the PATH).
# Works for any R package; what to do with the result is in tools/CRAN-CHECKLIST.md.
set -euo pipefail

pkg_dir=$(cd "${1:-.}" && pwd)
ref=${2:-HEAD}
out=${3:-$(mktemp -d)}
mkdir -p "$out"
if [ -n "$(ls -A "$out")" ]; then
  echo "output directory is not empty: $out" >&2
  exit 2
fi
out=$(cd "$out" && pwd)

# What CRAN has: no user settings, no API keys, live tests off, UTF-8, URLs checked.
export R_ENVIRON_USER=/dev/null R_PROFILE_USER=/dev/null LC_ALL=C.UTF-8
export _R_CHECK_CRAN_INCOMING_REMOTE_=true _R_CHECK_FORCE_SUGGESTS_=true
unset NOT_CRAN CI
for v in $(compgen -e | grep -E '(_TESTS|_API_KEY|_USER|_PW|_PAT|_TOKEN)$' || true); do
  case $v in R_ENVIRON_USER | R_PROFILE_USER) ;; *) unset "$v" ;; esac
done

sha=$(git -C "$pkg_dir" rev-parse "$ref")
mkdir "$out/src" "$out/no-tests" "$out/no-examples"
git -C "$pkg_dir" archive "$sha" | tar -x -C "$out/src"
(cd "$out" && R CMD build --no-manual src >build.log 2>&1) || { cat "$out/build.log" >&2; exit 1; }
tarball=$(ls "$out"/*.tar.gz)

manual=
command -v pdflatex >/dev/null || manual=--no-manual

check() { # <output subdirectory> <what to leave out> <manual option>
  # shellcheck disable=SC2086
  R CMD check --as-cran --timings $2 $3 -o "$out/$1" "$tarball" >"$out/$1.log" 2>&1
}
check no-tests --no-tests "$manual" & a=$!
check no-examples --no-examples --no-manual & b=$!
status=0
wait "$a" || status=1
wait "$b" || status=1

echo "commit   $sha"
echo "tarball  $(wc -c <"$tarball") bytes  $tarball"
for half in no-tests no-examples; do
  echo
  echo "== $half =="
  grep -E '^Status:' "$out/$half.log" || { echo "did not finish; see $out/$half.log"; status=1; }
  grep -E '^\*.*(NOTE|WARNING|ERROR)$' "$out/$half.log" || true
done
echo
echo "== tests =="
cat "$out"/no-examples/*.Rcheck/tests/*.Rout* 2>/dev/null | grep -E '^\[ FAIL' | tail -1 || true
echo
echo "== examples over 5 s (user, system, elapsed) =="
for f in "$out"/no-tests/*.Rcheck/*-Ex.timings; do
  [ -e "$f" ] || continue # a package without examples has no timings
  awk -F'\t' 'NR > 1 && ($2 + $3 > 5 || $4 > 5) { print "  " $1, $2 + 0, $3 + 0, $4 + 0 }' "$f"
done
echo
echo "logs in $out"
exit "$status"
