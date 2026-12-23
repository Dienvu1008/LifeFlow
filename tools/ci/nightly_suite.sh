#!/usr/bin/env bash
# Phase C3 (docs/adr/0165-ci-performance-plan.md): one suite of the nightly Deep
# Validation, run twice in a random order (seeds SEED1 and SEED2). Each pass is
# counted by tools/ci/test_summary.dart; the second pass must run as many tests
# as the first. Both passes always run; the script fails if either failed.
#   SUITE=pure|infrastructure|ui|app OUT=<results dir> SEED1=<n> SEED2=<n> bash tools/ci/nightly_suite.sh
set -u
: "${SUITE:?}" "${OUT:?}" "${SEED1:?}" "${SEED2:?}"
command -v cygpath >/dev/null 2>&1 && OUT="$(cygpath -m "$OUT")"
mkdir -p "$OUT"
root="$(pwd)"
status=0

case "$SUITE" in
  pure) packages="packages/foundation packages/time_kernel packages/domain packages/application"; tool=dart ;;
  infrastructure) packages="packages/infrastructure"; tool=dart ;;
  ui) packages="packages/ui"; tool=flutter ;;
  app) packages="apps/lifeflow_app"; tool=flutter ;;
  *) echo "::error::unknown suite $SUITE"; exit 64 ;;
esac

for dir in $packages; do
  name="$(basename "$dir")"
  (cd "$dir" && $tool pub get --enforce-lockfile) || { echo "::error::$dir: pub get --enforce-lockfile failed"; status=1; continue; }
  first=""
  pass=0
  for seed in "$SEED1" "$SEED2"; do
    pass=$((pass + 1))
    json="$OUT/$name-pass$pass.json"
    echo "== $dir, pass $pass, seed $seed"
    (cd "$dir" && $tool test --test-randomize-ordering-seed="$seed" -r github --file-reporter "json:$json") \
      || { echo "::error title=$name pass $pass::tests failed in the order of seed $seed"; status=1; }
    line="$(cd "$root" && dart run tools/ci/test_summary.dart "$name-pass$pass" "$json" $first)" || status=1
    echo "$line"
    total="$(echo "$line" | sed -n 's/.*TEST-COUNT .* total=\([0-9]*\).*/\1/p' | head -n 1)"
    if [ -z "$first" ]; then first="$total"; fi
  done
done
exit $status
