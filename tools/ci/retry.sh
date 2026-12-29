#!/usr/bin/env bash
# CI: run a network step again when it fails for a reason outside the code
# (docs/adr/0165-ci-performance-plan.md, "network retry").
#   bash tools/ci/retry.sh <attempts> <exit codes|any> -- <command...>
# Only the listed exit codes are retried (`any` for a command whose codes say
# nothing, like `supabase start`); any other code fails at once. Each retry is a
# warning annotation, so a flaky step stays visible on the run's page. With
# RETRY_CLEANUP set, that command runs before each new attempt.
# `pub get` exits 69 (unavailable) when pub.dev cannot be reached; a lock file
# or a version that does not resolve exits otherwise and is not retried.
set -u
attempts="$1"; codes="$2"; shift 2
[ "${1:-}" = "--" ] && shift
[ "$#" -gt 0 ] || { echo "usage: retry.sh <attempts> <codes|any> -- <command...>" >&2; exit 64; }
n=1
while :; do
  "$@"
  code=$?
  [ "$code" -eq 0 ] && exit 0
  retryable=0
  if [ "$codes" = "any" ]; then retryable=1; else
    for c in ${codes//,/ }; do [ "$code" -eq "$c" ] && retryable=1; done
  fi
  if [ "$retryable" -eq 0 ] || [ "$n" -ge "$attempts" ]; then exit "$code"; fi
  echo "::warning title=retried::'$*' failed with exit code $code (attempt $n of $attempts); trying again"
  [ -n "${RETRY_CLEANUP:-}" ] && bash -c "$RETRY_CLEANUP"
  sleep $((n * ${RETRY_SLEEP:-15}))
  n=$((n + 1))
done
