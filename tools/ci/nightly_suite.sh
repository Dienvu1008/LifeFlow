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
  (cd "$dir" && bash "$root/tools/ci/retry.sh" 3 69 -- $tool pub get --enforce-lockfile) || { echo "::error::$dir: pub get --enforce-lockfile failed"; status=1; continue; }
  first=""
  pass=0
  for seed in "$SEED1" "$SEED2"; do
    pass=$((pass + 1))
    json="$OUT/$name-pass$pass.json"
    echo "== $dir, pass $pass, seed $seed"
    log="$OUT/$name-pass$pass.log"
    # The expanded reporter names each test as it starts, so a hang shows where it is; the
    # failed tests' names and messages come from the JSON (test_summary.dart). A pass that
    # takes longer than PASS_MINUTES is stopped and counted as failed.
    code=0
    (cd "$dir" && timeout --kill-after=60 "${PASS_MINUTES:-30}m" $tool test --test-randomize-ordering-seed="$seed" -r expanded --file-reporter "json:$json") > "$log" 2>&1 || code=$?
    cat "$log"
    if [ "$code" -ne 0 ]; then
      status=1
      [ "$code" -ne 124 ] && [ "$code" -ne 137 ] || echo "::error title=$name pass $pass::stopped after ${PASS_MINUTES:-30} min (seed $seed)"
      # The end of the output as an annotation: a run's log needs a sign-in to read, an annotation does not.
      tail_text="$(tail -n 40 "$log" | sed -e 's/\x1b\[[0-9;]*[A-Za-z]//g' -e 's/%/%25/g' -e 's/\r/%0D/g' | awk '{printf "%s%%0A", $0}')"
      echo "::error title=$name pass $pass (seed $seed)::$tail_text"
    fi
    line="$(cd "$root" && dart run tools/ci/test_summary.dart "$name-pass$pass" "$json" $first)" || status=1
    echo "$line"
    total="$(echo "$line" | sed -n 's/.*TEST-COUNT .* total=\([0-9]*\).*/\1/p' | head -n 1)"
    if [ -z "$first" ]; then first="$total"; fi
  done
done
exit $status
