# Installs the Tintero skills into the folder an agent reads skills from (Windows).
#
#   .\install.ps1 claude                 ~\.claude\skills (every project)
#   .\install.ps1 claude -Project .      .\.claude\skills (this project only)
#   .\install.ps1 codex                  ~\.codex\skills
#   .\install.ps1 cursor -Project .      .\.cursor\skills
#   .\install.ps1 -Dir PATH              any folder
#
# Switches: -Experimental (also experimental\), -Uninstall (remove them from that folder).
# For Claude Code the plugin is simpler (see README.md).
param(
  [ValidateSet('claude', 'codex', 'cursor')][string]$Agent,
  [string]$Project,
  [string]$Dir,
  [switch]$Experimental,
  [switch]$Uninstall
)
$ErrorActionPreference = 'Stop'

if (-not $Dir) {
  if (-not $Agent) { throw 'Say which agent (claude, codex, cursor) or give -Dir.' }
  $base = ".$Agent"
  if ($Project) { $Dir = Join-Path (Join-Path $Project $base) 'skills' }
  else { $Dir = Join-Path (Join-Path $HOME $base) 'skills' }
}

$sources = @(Join-Path $PSScriptRoot 'skills')
if ($Experimental) { $sources += Join-Path $PSScriptRoot 'experimental' }

New-Item -ItemType Directory -Force -Path $Dir | Out-Null
$count = 0
foreach ($source in $sources) {
  foreach ($skill in Get-ChildItem -Directory $source) {
    if (-not (Test-Path (Join-Path $skill.FullName 'SKILL.md'))) { continue }
    $destination = Join-Path $Dir $skill.Name
    if (Test-Path $destination) { Remove-Item -Recurse -Force $destination }
    $count++
    if (-not $Uninstall) { Copy-Item -Recurse $skill.FullName $destination }
  }
}

if ($Uninstall) { Write-Output "Removed $count skills from $Dir" }
else {
  Write-Output "Installed $count skills in $Dir"
  Write-Output 'Restart the agent so it picks them up. Tintero must be open with its MCP server on (Settings > Advanced > MCP).'
}
