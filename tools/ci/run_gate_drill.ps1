# CI gate regression drill (docs/adr/0165-ci-performance-plan.md, phase B0).
# For each deliberate defect of tools/ci/gate_defects.dart: a scratch branch
# `drill/<name>` is made from -Base with the defect committed, pushed so that CI
# runs on it, and read back: the job and step the catalog names must have
# failed. Then the scratch branches are deleted (they are never merged).
# The result is written to docs/testing/results/ci-gate-drill-<Label>.md.
#
#   tools/ci/run_gate_drill.ps1 -Label b0-baseline                  every defect
#   tools/ci/run_gate_drill.ps1 -Label b1 -Defects ff01,ff04,rls    some
#   tools/ci/run_gate_drill.ps1 -Label x -Local                     only the static gates, on this PC
#
# Needs: git with push rights to origin, dart, and the internet. It reads the
# public GitHub API without a token, so the hourly limit (60 requests) applies;
# the script polls once a minute for all runs together.
param(
  [Parameter(Mandatory = $true)][string]$Label,
  [string[]]$Defects = @(),
  [string]$Base = 'HEAD',
  [int]$Wave = 7,
  [int]$TimeoutMinutes = 60,
  [switch]$Local,
  [switch]$KeepBranches
)
# git writes warnings (line endings, "remote:") to stderr; they are not errors, so exit codes are checked by hand.
$ErrorActionPreference = 'Continue'
# The defects are committed byte for byte (no CRLF conversion of this PC): a line-ending defect must stay one.
function Need($what) { if ($LASTEXITCODE -ne 0) { throw "$what failed (exit $LASTEXITCODE)" } }
$root = (git rev-parse --show-toplevel).Trim()
Set-Location $root
$repo = 'Dienvu1008/LifeFlow'
$headers = @{ 'User-Agent' = 'lifeflow-gate-drill' }

$catalog = @(dart run tools/ci/gate_defects.dart list | ForEach-Object {
    $p = $_ -split "`t"
    [pscustomobject]@{ Name = $p[0]; Job = $p[1]; Step = $p[2]; Annotation = $(if ($p.Count -gt 3) { $p[3] } else { '' }); Expect = $(if ($p.Count -gt 4) { $p[4].Trim() } else { '' }) }
  })
# powershell -File hands over "a,b" as one string: split it.
$Defects = @($Defects | ForEach-Object { $_ -split ',' } | Where-Object { $_ })
if ($Defects.Count -eq 0) { $Defects = $catalog.Name }
$unknown = $Defects | Where-Object { $catalog.Name -notcontains $_ }
if ($unknown) { throw "unknown defect(s): $($unknown -join ', ')" }

# A job is named like the catalog says, or, in a matrix, "<name> (...)" (the shards).
function Is-Job($j, $name) { $j.name -eq $name -or $j.name -like "$name (*" }

function Api($url) {
  for ($i = 0; $i -lt 6; $i++) {
    try { return Invoke-RestMethod $url -Headers $headers } catch {
      if ($_.Exception.Message -match '403|429|rate limit') { Write-Host "  (API limit; waiting 5 min)"; Start-Sleep 300 } else { throw }
    }
  }
  throw "the GitHub API did not answer: $url"
}

# --- local mode: the static gates, on this PC ----------------------------------
if ($Local) {
  $gates = @{
    'ff01' = 'dart run tools/fitness/ff_arch_01_pure_domain.dart'
    'ff04' = 'dart run tools/fitness/ff_arch_04_ui_isolation.dart'
    'ff07' = 'dart run tools/fitness/ff_arch_07_licenses.dart'
    'ff10' = 'dart run tools/fitness/ff_arch_10_ui_strings.dart'
  }
  foreach ($name in ($Defects | Where-Object { $gates.ContainsKey($_) })) {
    cmd /c "$($gates[$name]) > nul 2>&1"; $clean = $LASTEXITCODE
    dart run tools/ci/gate_defects.dart apply $name | Out-Null
    cmd /c "$($gates[$name]) > nul 2>&1"; $bad = $LASTEXITCODE
    dart run tools/ci/gate_defects.dart restore $name | Out-Null
    $verdict = if ([int]$clean -eq 0 -and [int]$bad -ne 0) { 'CAUGHT' } else { 'NOT CAUGHT' }
    '{0,-8} clean={1} defect={2}  {3}' -f $name, $clean, $bad, $verdict
  }
  return
}

# --- remote mode ----------------------------------------------------------------
$baseSha = (git rev-parse $Base).Trim()
git cat-file -e "$baseSha`:tools/ci/gate_defects.dart" 2>$null
if ($LASTEXITCODE -ne 0) { throw "$Base does not contain tools/ci/gate_defects.dart; commit it first" }
$remoteHas = (git branch -r --contains $baseSha 2>$null | Measure-Object).Count
if ($remoteHas -eq 0) { throw "$Base ($baseSha) is not on the remote; push it first" }

$results = @()
# @(...) around the loop: with a single wave the pipeline would unwrap it and each defect would become a wave.
$waves = @(for ($i = 0; $i -lt $Defects.Count; $i += $Wave) { , @($Defects[$i..([Math]::Min($i + $Wave, $Defects.Count) - 1)]) })
foreach ($names in $waves) {
  Write-Host "== wave: $($names -join ', ')"
  $pushed = @{}
  foreach ($name in $names) {
    $dir = Join-Path $env:TEMP "drill_wt_$name"
    if (Test-Path $dir) { git worktree remove --force $dir 2>$null }
    git -c core.autocrlf=false worktree add -q -b "drill/$name" $dir $baseSha 2>&1 | Out-Null; Need 'git worktree add'
    try {
      Push-Location $dir
      dart run tools/ci/gate_defects.dart apply $name | Out-Null; Need 'applying the defect'
      git -c core.autocrlf=false add -A 2>&1 | Out-Null; Need 'git add'
      git -c core.autocrlf=false commit -q -m "drill: $name (a deliberate defect for the CI gate drill; never merged)" 2>&1 | Out-Null; Need 'git commit'
      $sha = (git rev-parse HEAD).Trim()
      git push -q origin "drill/$name" 2>&1 | Out-Null; Need 'git push'
      $pushed[$name] = $sha
    } finally { Pop-Location; git worktree remove --force $dir 2>$null; git branch -q -D "drill/$name" 2>$null }
  }
  # Wait for every run of the wave to finish.
  $deadline = (Get-Date).AddMinutes($TimeoutMinutes)
  $runs = @{}
  while ((Get-Date) -lt $deadline) {
    Start-Sleep 90
    $list = (Api "https://api.github.com/repos/$repo/actions/runs?per_page=100&event=push").workflow_runs
    foreach ($name in $pushed.Keys) { $r = $list | Where-Object { $_.head_sha -eq $pushed[$name] } | Select-Object -First 1; if ($r) { $runs[$name] = $r } }
    $open = $pushed.Keys | Where-Object { -not $runs[$_] -or $runs[$_].status -ne 'completed' }
    Write-Host ("  {0}: {1} of {2} runs complete" -f (Get-Date -Format HH:mm), ($pushed.Count - @($open).Count), $pushed.Count)
    if (@($open).Count -eq 0) { break }
  }
  foreach ($name in $names) {
    $def = $catalog | Where-Object Name -eq $name
    $run = $runs[$name]
    if (-not $run -or $run.status -ne 'completed') { $results += [pscustomobject]@{ Defect = $name; Expected = "$($def.Job) / $($def.Step)"; Observed = 'no finished run'; Verdict = 'NO RESULT'; Also = ''; Run = '' }; continue }
    $jobs = (Api "https://api.github.com/repos/$repo/actions/runs/$($run.id)/jobs?per_page=50").jobs
    if ($def.Expect) {
      # A scenario: every job named like $def.Job must have the conclusion the catalog says.
      $named = @($jobs | Where-Object { Is-Job $_ $def.Job })
      $wrong = @($named | Where-Object { $_.conclusion -ne $def.Expect })
      $others = ($jobs | Where-Object { $_.conclusion -eq 'failure' -and -not (Is-Job $_ $def.Job) } | ForEach-Object { $_.name }) -join ', '
      $obs = ($named | ForEach-Object { "$($_.name): $($_.conclusion)" }) -join '; '
      $verdict = if ($named.Count -gt 0 -and $wrong.Count -eq 0) { 'AS EXPECTED' } else { 'NOT AS EXPECTED' }
      $results += [pscustomobject]@{ Defect = $name; Expected = "$($def.Job): $($def.Expect)"; Observed = $obs; Verdict = $verdict; Also = $others; Run = $run.id }
      continue
    }
    $mine = @($jobs | Where-Object { Is-Job $_ $def.Job })
    $job = ($mine | Where-Object { $_.conclusion -eq 'failure' } | Select-Object -First 1); if (-not $job) { $job = $mine | Select-Object -First 1 }
    $failedStep = if ($job) { $job.steps | Where-Object { $_.conclusion -eq 'failure' -and $_.name -like "*$($def.Step)*" } | Select-Object -First 1 } else { $null }
    $others = ($jobs | Where-Object { $_.conclusion -eq 'failure' -and -not (Is-Job $_ $def.Job) } | ForEach-Object { $_.name }) -join ', '
    $annotationOk = $true
    if ($def.Annotation -and $job) {
      $ann = Api "https://api.github.com/repos/$repo/check-runs/$($job.id)/annotations"
      $annotationOk = [bool]($ann | Where-Object { $_.message -like "*$($def.Annotation)*" })
    }
    $observed = if ($failedStep) { "step failed: $($failedStep.name)" } elseif ($job) { "job $($job.conclusion); that step did not fail" } else { 'job not found' }
    if ($failedStep -and -not $annotationOk) { $observed += "; the failed test's name is missing from the annotations" }
    $verdict = if ($failedStep -and $annotationOk) { 'CAUGHT' } else { 'NOT CAUGHT' }
    $results += [pscustomobject]@{ Defect = $name; Expected = "$($def.Job) / $($def.Step)"; Observed = $observed; Verdict = $verdict; Also = $others; Run = $run.id }
  }
  if (-not $KeepBranches) { foreach ($name in $names) { git push -q origin --delete "drill/$name" 2>&1 | Out-Null } }
}

$caught = @($results | Where-Object { $_.Verdict -in 'CAUGHT', 'AS EXPECTED' }).Count
$tick = [char]96
$md = @("# CI gate drill: $Label", '', ("Base commit {0}{1}{0}. Date {2}. {3} of {4} defects caught or as expected." -f $tick, $baseSha, (Get-Date -Format 'yyyy-MM-dd HH:mm'), $caught, $results.Count), '',
  '| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |', '|---|---|---|---|---|---|')
foreach ($r in $results) { $md += "| $($r.Defect) | $($r.Expected) | $($r.Observed) | $($r.Also) | $($r.Run) | **$($r.Verdict)** |" }
$out = Join-Path $root "docs/testing/results/ci-gate-drill-$Label.md"
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
Set-Content $out $md -Encoding utf8
$results | Format-Table Defect, Verdict, Observed, Also -AutoSize | Out-String -Width 220
"written: $out"
