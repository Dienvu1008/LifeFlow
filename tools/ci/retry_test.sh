#!/usr/bin/env bash
# The rules of tools/ci/retry.sh, checked in fitness-static: bash tools/ci/retry_test.sh
set -u
export RETRY_SLEEP=0
here="$(cd "$(dirname "$0")" && pwd)"
count="$(mktemp)"
fails=0
check() { # <name> <expected exit> <expected warnings> <expected runs> -- <retry.sh args...>
  local name="$1" want="$2" warns="$3" runs="$4"; shift 4; [ "$1" = "--" ] && shift
  echo 0 > "$count"
  out="$(bash "$here/retry.sh" "$@" 2>&1)"; got=$?
  w="$(printf '%s\n' "$out" | grep -c '^::warning')"
  r="$(cat "$count")"
  if [ "$got" -eq "$want" ] && [ "$w" -eq "$warns" ] && [ "$r" -eq "$runs" ]; then echo "ok   $name"
  else echo "FAIL $name: exit $got (want $want), warnings $w (want $warns), runs $r (want $runs)"; fails=1; fi
}
# A command that fails with code $1 on its first $2 runs, then succeeds.
flaky() { echo "n=\$(cat '$count'); echo \$((n+1)) > '$count'; [ \$n -ge $2 ] || exit $1"; }
check "succeeds at once"              0 0 1 -- 3 69 -- bash -c "$(flaky 69 0)"
check "69 once, then succeeds"        0 1 2 -- 3 69 -- bash -c "$(flaky 69 1)"
check "69 every time: 3 tries, fails" 69 2 3 -- 3 69 -- bash -c "$(flaky 69 9)"
check "65 is not retried"             65 0 1 -- 3 69 -- bash -c "$(flaky 65 9)"
check "a list of codes"               0 1 2 -- 3 1,69 -- bash -c "$(flaky 1 1)"
check "any: retried, then succeeds"   0 1 2 -- 2 any -- bash -c "$(flaky 3 1)"
check "any: 2 tries, fails"           3 1 2 -- 2 any -- bash -c "$(flaky 3 9)"
echo 0 > "$count"
out="$(RETRY_CLEANUP="echo cleaned" bash "$here/retry.sh" 2 any -- bash -c "$(flaky 1 1)" 2>&1)"
if printf '%s\n' "$out" | grep -q '^cleaned$'; then echo "ok   the cleanup runs before a retry"; else echo "FAIL the cleanup did not run"; fails=1; fi
[ "$fails" -eq 0 ] && echo "retry.sh self-test OK"
exit $fails
