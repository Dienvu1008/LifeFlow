# CI performance plan (docs/adr/0165-ci-performance-plan.md): do two ways of
# running the same tests run exactly the same tests? Reads the JSON files that
# `dart test` or `flutter test` write with `--file-reporter json:<file>` and
# compares, as multisets, the list "<test file> :: <test name> :: <result>" of
# the runs before with that of the runs after (a test missing, a test twice, a
# test that changed result or file all show). Exit 1 when they differ.
#
#   tools/ci/compare_test_runs.ps1 -Before full.json -After excluded.json,tag06.json,tag08.json,tag09.json
#
# Used for: B2 (tags run once), B4 (files split), B5 (shards). The path of a
# test file is compared by its name under `test/` so that a moved file shows,
# unless -IgnoreFile is given (B4 moves tests between files on purpose).
param(
  [Parameter(Mandatory = $true)][string[]]$Before,
  [Parameter(Mandatory = $true)][string[]]$After,
  [switch]$IgnoreFile,
  [int]$Show = 15
)
$Before = @($Before | ForEach-Object { $_ -split ',' } | Where-Object { $_ })
$After = @($After | ForEach-Object { $_ -split ',' } | Where-Object { $_ })

function Lines([string[]]$files) {
  foreach ($f in $files) {
    $suites = @{}; $tests = @{}
    foreach ($line in [IO.File]::ReadLines($f)) {
      if (-not $line.StartsWith('{')) { continue }
      $e = $line | ConvertFrom-Json
      if ($e.type -eq 'suite') { $suites[[string]$e.suite.id] = $e.suite.path }
      elseif ($e.type -eq 'testStart') { $tests[[string]$e.test.id] = @{ name = $e.test.name; suite = [string]$e.test.suiteID } }
      elseif ($e.type -eq 'testDone') {
        $t = $tests[[string]$e.testID]
        if ($null -eq $t -or $t.name -like 'loading *' -or $e.hidden -eq $true) { continue }
        $res = if ($e.skipped -eq $true) { 'skipped' } else { $e.result }
        $path = ($suites[$t.suite] -replace '\\', '/')
        $file = if ($path -match '/test/(.+)$') { $Matches[1] } elseif ($path -match '^test/(.+)$') { $Matches[1] } else { $path }
        if ($IgnoreFile) { "$($t.name) :: $res" } else { "$file :: $($t.name) :: $res" }
      }
    }
  }
}
function Count([string[]]$lines) { $h = @{}; foreach ($l in $lines) { $h[$l] = 1 + [int]$h[$l] }; $h }

$b = @(Lines $Before); $a = @(Lines $After)
$cb = Count $b; $ca = Count $a
"before: $($b.Count) tests in $($Before.Count) file(s); after: $($a.Count) tests in $($After.Count) file(s)"
$gone = @($cb.Keys | Where-Object { $ca[$_] -lt $cb[$_] } | Sort-Object)
$new = @($ca.Keys | Where-Object { $cb[$_] -lt $ca[$_] } | Sort-Object)
$dup = @($ca.Keys | Where-Object { $ca[$_] -gt 1 -and $cb[$_] -le 1 })
"missing after: $($gone.Count); new or repeated after: $($new.Count); a test listed twice only after: $($dup.Count)"
$gone | Select-Object -First $Show | ForEach-Object { "  MISSING  $_" }
$new | Select-Object -First $Show | ForEach-Object { "  NEW      $_" }
if ($gone.Count -eq 0 -and $new.Count -eq 0 -and $b.Count -eq $a.Count) { 'IDENTICAL (same tests, same results)'; exit 0 }
'DIFFERENT'; exit 1
