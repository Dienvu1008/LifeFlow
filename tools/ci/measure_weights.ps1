# CI performance plan B5 (docs/adr/0165-ci-performance-plan.md): writes the weights that
# tools/ci/shard_files.dart deals the test files by, from a measured run.
#
#   tools/ci/measure_weights.ps1 -Package ui -Json ui.json -Root "C:\...\packages\ui\"
#
# `-Json` is what `flutter test` / `dart test` write with `--file-reporter json:<file>`;
# `-Root` is the package folder (with or without the trailing slash), so that paths come out
# relative to it. A file's weight is its seconds to load (compile) plus its seconds
# to run, which is what a shard pays for it. The lines of that package in
# tools/ci/test_weights.txt are replaced; the other packages' lines stay.
# A weight is only a way to deal evenly: a missing or old one never drops a file.
param(
  [Parameter(Mandatory = $true)][string]$Package,
  [Parameter(Mandatory = $true)][string]$Json,
  [Parameter(Mandatory = $true)][string]$Root,
  [string]$Out = ''
)
if (-not $Out) { $Out = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'test_weights.txt' }
# A trailing backslash before the closing quote of a command line eats the quote: take the folder with or without one.
$rootNorm = (($Root -replace '\\', '/') -replace '"', '').TrimEnd('/') + '/'
$suites = @{}; $tests = @{}; $acc = @{}
foreach ($line in [IO.File]::ReadLines($Json)) {
  if (-not $line.StartsWith('{')) { continue }
  $e = $line | ConvertFrom-Json
  if ($e.type -eq 'suite') { $suites[[string]$e.suite.id] = ($e.suite.path -replace '\\', '/') }
  elseif ($e.type -eq 'testStart') { $tests[[string]$e.test.id] = @{ suite = [string]$e.test.suiteID; t = $e.time; name = $e.test.name } }
  elseif ($e.type -eq 'testDone') {
    $t = $tests[[string]$e.testID]
    if ($null -eq $t) { continue }
    $p = $suites[$t.suite]
    if (-not $p) { continue }
    if (-not $acc.ContainsKey($p)) { $acc[$p] = 0.0 }
    if ($t.name -like 'loading *' -or $e.hidden -ne $true) { $acc[$p] += ($e.time - $t.t) / 1000.0 }
  }
}
$new = foreach ($p in ($acc.Keys | Sort-Object)) {
  $rel = if ($p.StartsWith($rootNorm, [StringComparison]::OrdinalIgnoreCase)) { $p.Substring($rootNorm.Length) } else { $p }
  if ($rel -notmatch '_test\.dart$') { continue }
  '{0}:{1} {2:N1}' -f $Package, $rel, $acc[$p]
}
$keep = @()
if (Test-Path $Out) { $keep = @(Get-Content $Out | Where-Object { $_ -and -not $_.StartsWith('#') -and -not $_.StartsWith("${Package}:") }) }
$header = @(
  '# Seconds each test file costs a shard (load + run), measured; see tools/ci/measure_weights.ps1.',
  '# `<package>:<path under the package> <seconds>`. Used only to deal the files evenly among shards',
  '# (tools/ci/shard_files.dart): a file not listed gets the median, none is ever left out.'
)
$lines = $header + (($keep + $new) | Sort-Object)
Set-Content -Path $Out -Value $lines -Encoding utf8
"{0}: {1} files weighed, {2:N0} s in all; written to {3}" -f $Package, @($new).Count, (($new | ForEach-Object { [double]($_ -split ' ')[-1] }) | Measure-Object -Sum).Sum, $Out
