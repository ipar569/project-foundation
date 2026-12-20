<#
.SYNOPSIS
  Creates a new project repo from project-foundation's common templates.

.EXAMPLE
  .\scripts\new-project.ps1 -Name nz-food -Stack node -Description "NZ restaurant rankings"

.NOTES
  This sets up the repo scaffolding only (docs, CI, templates). Scaffold the
  app itself afterwards with the official generator named in the stack playbook.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9._-]*$')] [string] $Name,
    [Parameter(Mandatory)] [ValidateSet('dotnet', 'node', 'python', 'go', 'java', 'flutter', 'none')] [string] $Stack,
    [string] $Path = (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)),
    [string] $Description = 'TODO: one-line description.',
    [string] $StackLabel = $Stack
)

$ErrorActionPreference = 'Stop'
$foundation = Split-Path -Parent $PSScriptRoot
$target = Join-Path $Path $Name

if ((Test-Path $target) -and (Get-ChildItem -Force $target | Select-Object -First 1)) {
    throw "Target '$target' already exists and is not empty."
}
New-Item -ItemType Directory -Force -Path $target | Out-Null

# Common files, including dotfiles and .github/
Copy-Item -Path (Join-Path $foundation 'templates\common\*') -Destination $target -Recurse -Force
Get-ChildItem -Force -Path (Join-Path $foundation 'templates\common') -Filter '.*' |
    ForEach-Object { Copy-Item -Path $_.FullName -Destination $target -Recurse -Force }

# Stack CI
if ($Stack -ne 'none') {
    Copy-Item (Join-Path $foundation "templates\ci\$Stack.yml") (Join-Path $target '.github\workflows\ci.yml')
}

# Fill placeholders
$today = Get-Date -Format 'yyyy-MM-dd'
foreach ($file in Get-ChildItem -Path $target -Recurse -File -Force -Include *.md) {
    $text = Get-Content -Raw $file.FullName
    $text = $text.Replace('{{PROJECT_NAME}}', $Name).Replace('{{ONE_LINE_DESCRIPTION}}', $Description).Replace('{{STACK}}', $StackLabel)
    [IO.File]::WriteAllText($file.FullName, $text)   # UTF-8 without BOM
}

# First ADR: the stack choice
$adr = @"
# 0001. Stack choice

- Status: proposed
- Date: $today

## Context

$Description

Classification (see project-foundation docs/start-here.md):
purpose = ?, shape = ?, users = ?, data = ?, SEO = ?, rigour = ?

## Options considered

1. ...

## Decision

Stack: $StackLabel. Hosting: ... (check docs/free-tier-catalogue.md in project-foundation).

## Consequences

...
"@
[IO.File]::WriteAllText((Join-Path $target 'docs\adr\0001-stack.md'), $adr)

git -C $target init -b main | Out-Null

Write-Host "Created $target" -ForegroundColor Green
Write-Host "Next:"
Write-Host "  1. Scaffold the app with the generator in docs/stacks/ (project-foundation)."
Write-Host "  2. Add the stack's ignores to .gitignore and fill in AGENTS.md and README.md."
Write-Host "  3. Complete docs/adr/0001-stack.md, uncomment Dependabot ecosystems, commit, push, protect main."
