$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Write-Host "Conductor for Models`nChoose platforms to install:`n  1) Codex`n  2) Claude Code`n  3) Antigravity`n  4) OpenCode`n  5) All`n  0) Cancel"
$selection = Read-Host 'Enter numbers separated by spaces (e.g. 1 3)'
$chosen = @()
foreach ($choice in ($selection -split '\s+' | Where-Object { $_ })) {
  switch ($choice) {
    '0' { Write-Host 'Cancelled.'; exit 0 }
    '1' { $chosen += 'codex' }
    '2' { $chosen += 'claude' }
    '3' { $chosen += 'antigravity' }
    '4' { $chosen += 'opencode' }
    '5' { $chosen += @('codex','claude','antigravity','opencode') }
    default { throw "Invalid selection: $choice" }
  }
}
if ($chosen.Count -eq 0) { throw 'No platform selected.' }
$target = Read-Host "Target project directory [$((Get-Location).Path)]"
if ([string]::IsNullOrWhiteSpace($target)) { $target = (Get-Location).Path }
if (-not (Test-Path -LiteralPath $target -PathType Container)) { throw "Project directory does not exist: $target" }
$target = (Resolve-Path -LiteralPath $target).Path
function Copy-Tree([string]$source, [string]$destination) {
  New-Item -ItemType Directory -Path $destination -Force | Out-Null
  Get-ChildItem -LiteralPath $source -Force | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $destination -Recurse -Force }
}
$templateRoot = Join-Path $root 'conductor-core/templates'
Get-ChildItem -LiteralPath $templateRoot -Recurse -File -Force | Where-Object { $_.Name -ne '.DS_Store' } | ForEach-Object {
  $relative = $_.FullName.Substring($templateRoot.Length).TrimStart([char[]]@('/', '\'))
  $destination = Join-Path (Join-Path $target 'conductor/templates') $relative
  New-Item -ItemType Directory -Path (Split-Path $destination) -Force | Out-Null
  Copy-Item -LiteralPath $_.FullName -Destination $destination -Force
}
New-Item -ItemType Directory -Path (Join-Path $target 'conductor/reference') -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $root 'conductor-core/context/file-resolution.md') -Destination (Join-Path $target 'conductor/reference/file-resolution.md') -Force
$ops = @('setup','status','implement','newTrack','review','revert')
if ($chosen -contains 'codex' -or $chosen -contains 'antigravity') {
  foreach ($op in $ops) {
    $skill = if ($op -eq 'newTrack') { 'conductor-newtrack' } else { "conductor-$op" }
    $destination = Join-Path $target ".agents/skills/$skill"
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $root "conductor-core/lifecycle/conductor-$op.md") -Destination (Join-Path $destination 'SKILL.md') -Force
  }
}
if ($chosen -contains 'codex') {
  $destination = Join-Path $target '.agents/skills/update-conductor'
  New-Item -ItemType Directory -Path $destination -Force | Out-Null
  Copy-Item -LiteralPath (Join-Path $root 'conductor-core/lifecycle/update-conductor.md') -Destination (Join-Path $destination 'SKILL.md') -Force
}
if ($chosen -contains 'opencode') {
  $destination = Join-Path $target '.opencode/commands'
  New-Item -ItemType Directory -Path $destination -Force | Out-Null
  foreach ($op in $ops) {
    $command = if ($op -eq 'newTrack') { 'conductor-newtrack' } else { "conductor-$op" }
    $content = Get-Content -LiteralPath (Join-Path $root "conductor-core/lifecycle/conductor-$op.md") -Raw
    [System.IO.File]::WriteAllText((Join-Path $destination "$command.md"), $content + "`n## Command arguments`n`n" + '$ARGUMENTS' + "`n", (New-Object System.Text.UTF8Encoding $false))
  }
  Copy-Tree (Join-Path $root 'adapters/opencode/.opencode/agents') (Join-Path $target '.opencode/agents')
}
if ($chosen -contains 'codex' -or $chosen -contains 'opencode') {
  $guidance = Join-Path $target 'AGENTS.md'
  if (-not (Test-Path -LiteralPath $guidance)) { Copy-Item -LiteralPath (Join-Path $root 'conductor-core/context/project-guidance.md') -Destination $guidance }
  else { Write-Host 'Preserved existing AGENTS.md; add Conductor guidance if needed.' }
}
if ($chosen -contains 'claude') {
  foreach ($op in $ops) {
    $skill = if ($op -eq 'newTrack') { 'conductor-newtrack' } else { "conductor-$op" }
    $destination = Join-Path $target ".claude/skills/$skill"
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $root "conductor-core/lifecycle/conductor-$op.md") -Destination (Join-Path $destination 'SKILL.md') -Force
  }
  $guidance = Join-Path $target 'CLAUDE.md'
  if (-not (Test-Path -LiteralPath $guidance)) { Copy-Item -LiteralPath (Join-Path $root 'conductor-core/context/project-guidance.md') -Destination $guidance }
  else { Write-Host 'Preserved existing CLAUDE.md; add Conductor guidance if needed.' }
}
if ($chosen -contains 'antigravity') {
  New-Item -ItemType Directory -Path (Join-Path $target '.agents/rules') -Force | Out-Null
  $rule = Join-Path $target '.agents/rules/conductor.md'
  if (-not (Test-Path -LiteralPath $rule)) {
    $ruleHeader = "---`ntrigger: always_on`ndescription: Conductor project context and lifecycle rules`n---`n`n"
    $guidanceContent = Get-Content -LiteralPath (Join-Path $root 'conductor-core/context/project-guidance.md') -Raw
    [System.IO.File]::WriteAllText($rule, $ruleHeader + $guidanceContent, (New-Object System.Text.UTF8Encoding $false))
  } else { Write-Host 'Preserved existing Antigravity rule; add Conductor guidance if needed.' }
}
Write-Host "Conductor installation complete: $target"
