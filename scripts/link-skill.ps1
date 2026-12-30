<#
.SYNOPSIS
  Shared skills library helper: link every skill into the skills directory of
  each local AI Agent (Claude Code, Codex, Gemini, Cursor, etc.) using NTFS junctions.

.DESCRIPTION
  One folder is the single source of truth for your skills (default: the folder
  this script lives in). Each Agent reads its own skills directory; instead of
  copying files around, this script creates a junction (directory symlink that
  needs no admin rights on Windows) from each Agent directory to the library.

.PARAMETER Lib
  Path of the shared skills library. Default: the parent folder of this script.

.PARAMETER Name
  Only process this skill folder (e.g. cross-machine-sync). Omit = all skills.

.PARAMETER Status
  Report only. Show for each skill whether each Agent directory is LINKED,
  a real folder, or missing. Changes nothing.

.PARAMETER Force
  If a real (non-junction) directory already exists at the target path,
  replace it. Without -Force the real directory is skipped and reported.

.PARAMETER AgentDirs
  Override the list of Agent skills directories to link into.

.EXAMPLE
  .\link-skill.ps1 -Status
  .\link-skill.ps1 -Name cross-machine-sync
  .\link-skill.ps1 -Lib <data-disk>\SharedSkills -Status
#>
param(
  [string]$Lib = "",
  [string]$Name = "",
  [switch]$Status,
  [switch]$Force,
  [string[]]$AgentDirs = @()
)

$ErrorActionPreference = "Stop"

if (-not $Lib) { $Lib = Split-Path -Parent $PSScriptRoot }
if (-not (Test-Path -LiteralPath $Lib)) { throw "Library folder not found: $Lib" }
$Lib = (Resolve-Path -LiteralPath $Lib).Path

if ($AgentDirs.Count -eq 0) {
  $agentNames = @(".agents", ".claude", ".codex", ".gemini", ".cursor")
  $AgentDirs = @()
  foreach ($a in $agentNames) { $AgentDirs += (Join-Path $env:USERPROFILE ($a + "\skills")) }
}

$skills = @()
if ($Name) {
  $skills = @($Name)
} else {
  $skills = Get-ChildItem -LiteralPath $Lib -Directory -Force |
    Where-Object { $_.Name -notmatch '^_' -and (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md')) } |
    Select-Object -ExpandProperty Name
}

if ($Status) {
  foreach ($s in $skills) {
    Write-Output "== $s =="
    foreach ($d in $AgentDirs) {
      $p = Join-Path $d $s
      if (Test-Path -LiteralPath $p) {
        $it = Get-Item -LiteralPath $p -Force
        $type = if ($it.LinkType) { "$($it.LinkType) -> $($it.Target)" } else { "REAL DIR (not linked)" }
        "  $d : $type"
      } else { "  $d : (missing)" }
    }
  }
  return
}

foreach ($s in $skills) {
  $src = Join-Path $Lib $s
  if (-not (Test-Path -LiteralPath (Join-Path $src 'SKILL.md'))) {
    Write-Warning "skip $s : no SKILL.md in library"
    continue
  }
  foreach ($d in $AgentDirs) {
    if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null }
    $link = Join-Path $d $s
    if (Test-Path -LiteralPath $link) {
      $it = Get-Item -LiteralPath $link -Force
      if ($it.LinkType) { "OK(linked)   $link" ; continue }
      if (-not $Force) { "SKIP(real dir, use -Force to replace): $link" ; continue }
      Remove-Item -LiteralPath $link -Recurse -Force
    }
    New-Item -ItemType Junction -Path $link -Target $src | Out-Null
    "LINKED        $link -> $src"
  }
}
