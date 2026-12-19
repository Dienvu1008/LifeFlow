# S5-5b (ADR-0163): measures what a sketch costs on an Android device, with a
# build installed beside the real app (package app.lifeflow.lifeflow_app.perf,
# its own data), and removes that build afterwards. The real app and its data
# are never touched: the APK's package name is checked before it is installed.
#
#   tools/perf/run_sketch_perf.ps1 -Device 192.168.1.95:33997 -Run 3
#
# Results: docs/testing/results/s5-5b-sketch-perf-<label>-run<Run>.jsonl
param(
  [Parameter(Mandatory = $true)][string]$Device,
  [int]$Run = 1,
  [string]$Label = 'note10plus',
  [switch]$SkipBuild
)
$ErrorActionPreference = 'Stop'
$root = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$app = Join-Path $root 'apps\lifeflow_app'
$apk = Join-Path $app 'build\app\outputs\flutter-apk\app-profile.apk'
$perf = 'app.lifeflow.lifeflow_app.perf'
$sdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk'
$adb = Join-Path $sdk 'platform-tools\adb.exe'
$aapt = Get-ChildItem (Join-Path $sdk 'build-tools') -Recurse -Filter aapt2.exe | Select-Object -First 1 -ExpandProperty FullName

if (-not $SkipBuild) {
  Push-Location $app
  try {
    $env:LIFEFLOW_ANDROID_ID_SUFFIX = '.perf'
    flutter build apk --profile -t integration_test/sketch_perf_test.dart
    if ($LASTEXITCODE -ne 0) { throw 'the build failed' }
  } finally {
    # Never left set: a later normal build would get the measuring package.
    [Environment]::SetEnvironmentVariable('LIFEFLOW_ANDROID_ID_SUFFIX', $null, 'Process')
    Pop-Location
  }
}

$package = (& $aapt dump badging $apk 2>$null | Select-String -Pattern "^package: name='([^']+)'").Matches[0].Groups[1].Value
if ($package -ne $perf) { throw "the APK is '$package', not '$perf': not installed" }

& $adb connect $Device | Out-Null
& $adb -s $Device install $apk
if ($LASTEXITCODE -ne 0) { throw 'install failed' }
try {
  & $adb -s $Device logcat -c
  & $adb -s $Device shell am start -n "$perf/app.lifeflow.lifeflow_app.MainActivity" | Out-Null
  $done = $false
  for ($i = 0; $i -lt 120 -and -not $done; $i++) {
    Start-Sleep 5
    $log = & $adb -s $Device logcat -d -s flutter:I
    $done = [bool]($log -match 'All tests passed|Some tests failed')
  }
  $out = Join-Path $root "docs\testing\results\s5-5b-sketch-perf-$Label-run$Run.jsonl"
  New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
  & $adb -s $Device logcat -d -s flutter:I | Select-String -Pattern 'LFPERF ' |
    ForEach-Object { $_.Line.Substring($_.Line.IndexOf('LFPERF ') + 7) } | Set-Content -Encoding utf8 $out
  & $adb -s $Device logcat -d -s flutter:I | Select-String -Pattern 'tests passed|tests failed' | ForEach-Object Line
  "results: $out"
} finally {
  & $adb -s $Device uninstall $perf | Out-Null
}
