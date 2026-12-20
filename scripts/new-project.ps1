<#
.SYNOPSIS
  Adds project-foundation's repo files (docs, CI, templates) to a project folder.

.DESCRIPTION
  Run the framework's own generator FIRST (see the stack playbook), then run this
  script on the folder it created. Existing files are never overwritten:
  AGENTS.md and .gitignore get the foundation's rules appended, CLAUDE.md gets an
  @AGENTS.md import, other existing files are left alone.

.EXAMPLE
  pnpm create vite my-app --template react-ts
  .\scripts\new-project.ps1 -Path ..\my-app -Stack node -StackLabel "React + Vite" -Description "Booking dashboard"

.EXAMPLE
  .\scripts\new-project.ps1 -Path D:\Projects\notes -Stack none    # docs-only repo, folder may not exist yet
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Path,
    [Parameter(Mandatory)] [ValidateSet('dotnet', 'node', 'python', 'flutter', 'none')] [string] $Stack,
    [string] $Description = 'TODO: one-line description.',
    # Human-readable stack name written into AGENTS.md and ADR 0001, e.g. "Next.js + Supabase".
    [string] $StackLabel = $Stack
)

$ErrorActionPreference = 'Stop'
$foundation = Split-Path -Parent $PSScriptRoot
$common = Join-Path $foundation 'templates\common'
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Write-Text([string] $file, [string] $text) {
    $dir = Split-Path -Parent $file
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    [IO.File]::WriteAllText($file, $text, $utf8)
}
function Read-Text([string] $file) { [IO.File]::ReadAllText($file, $utf8) }

if (-not (Test-Path $Path)) {
    if ($Stack -ne 'none') {
        throw "'$Path' does not exist. Run the framework generator first (see docs/stacks/), then run this script on its folder."
    }
    New-Item -ItemType Directory -Path $Path | Out-Null
}
$target = (Resolve-Path $Path).Path
$name = Split-Path -Leaf $target

# Where this project came from, so later template changes can be diffed.
# (Windows PowerShell 5.1 turns native stderr into a terminating error, so avoid commands that write to it.)
$sha = (git -C $foundation rev-parse --short HEAD)
$remote = if ((git -C $foundation remote) -contains 'origin') { git -C $foundation remote get-url origin } else { $null }
$source = if ($remote) { $remote } else { $foundation }
$foundationRef = "$source@$sha"

function Expand([string] $text) {
    $text.Replace('{{PROJECT_NAME}}', $name).Replace('{{ONE_LINE_DESCRIPTION}}', $Description).
        Replace('{{STACK}}', $StackLabel).Replace('{{FOUNDATION_REF}}', $foundationRef)
}

$added = @(); $merged = @(); $skipped = @()

# 1. Copy common files that don't exist yet; merge the few that generators also create.
foreach ($src in Get-ChildItem -Path $common -Recurse -File -Force) {
    $rel = $src.FullName.Substring($common.Length + 1)
    $dest = Join-Path $target $rel
    $text = Read-Text $src.FullName
    if ($src.Extension -eq '.md') { $text = Expand $text }

    if (-not (Test-Path $dest)) {
        Write-Text $dest $text; $added += $rel; continue
    }
    $existing = Read-Text $dest
    switch ($rel) {
        'AGENTS.md' {
            if ($existing -notmatch 'project-foundation') {
                Write-Text $dest ($existing.TrimEnd() + "`n`n---`n`n" + $text); $merged += $rel
            } else { $skipped += $rel }
        }
        'CLAUDE.md' {
            if ($existing -notmatch '@AGENTS\.md') {
                Write-Text $dest ("@AGENTS.md`n`n" + $existing); $merged += $rel
            } else { $skipped += $rel }
        }
        '.gitignore' {
            if ($existing -notmatch '!\.env\.example') {
                Write-Text $dest ($existing.TrimEnd() + "`n`n# --- project-foundation ---`n" + $text); $merged += $rel
            } else { $skipped += $rel }
        }
        default { $skipped += $rel }
    }
}

# 2. Stack CI and Dependabot ecosystem
if ($Stack -ne 'none') {
    $ci = Join-Path $target '.github\workflows\ci.yml'
    if (-not (Test-Path $ci)) {
        Copy-Item (Join-Path $foundation "templates\ci\$Stack.yml") $ci; $added += '.github\workflows\ci.yml'
    }
    $ecosystem = @{ dotnet = 'nuget'; node = 'npm'; python = 'uv'; flutter = 'pub' }[$Stack]
    $dependabot = Join-Path $target '.github\dependabot.yml'
    $dep = Read-Text $dependabot
    if ($dep -notmatch "package-ecosystem: $ecosystem") {
        Write-Text $dependabot ($dep.TrimEnd() + "`n`n  - package-ecosystem: $ecosystem`n    directory: /`n    schedule: { interval: weekly }`n    groups: { minor-and-patch: { update-types: [minor, patch] } }`n")
    }
}

# 3. Stack-specific files the CI templates rely on
$warnings = @()
switch ($Stack) {
    'node' {
        $nvmrc = Join-Path $target '.nvmrc'
        if (-not (Test-Path $nvmrc)) {
            if (Get-Command node -ErrorAction SilentlyContinue) {
                $major = (node -v).TrimStart('v').Split('.')[0]
                Write-Text $nvmrc "$major`n"; $added += '.nvmrc'
            } else { $warnings += 'Node not found: create .nvmrc with the Node major version.' }
        }
        $pkg = Join-Path $target 'package.json'
        if ((Test-Path $pkg) -and ((Read-Text $pkg) -notmatch '"packageManager"')) {
            if (Get-Command pnpm -ErrorAction SilentlyContinue) {
                $ver = (pnpm -v).Trim()
                # Insert as the first property; avoids reformatting the whole file.
                $json = ([regex]'\{').Replace((Read-Text $pkg), "{`n  `"packageManager`": `"pnpm@$ver`",", 1)
                Write-Text $pkg $json
                $merged += 'package.json (packageManager)'
            } else { $warnings += 'pnpm not found: add "packageManager": "pnpm@<version>" to package.json.' }
        }
    }
    'dotnet' {
        if (-not (Test-Path (Join-Path $target 'global.json'))) {
            if (Get-Command dotnet -ErrorAction SilentlyContinue) {
                Push-Location $target
                try { dotnet new globaljson --sdk-version (dotnet --version).Trim() --roll-forward latestFeature | Out-Null } finally { Pop-Location }
                $added += 'global.json'
            } else { $warnings += '.NET SDK not found: run `dotnet new globaljson --sdk-version <ver> --roll-forward latestFeature`.' }
        }
    }
    'python' {
        $tests = Join-Path $target 'tests'
        if (-not (Test-Path $tests)) {
            Write-Text (Join-Path $tests 'test_smoke.py') "def test_smoke() -> None:`n    assert True`n"
            $added += 'tests\test_smoke.py'
        }
    }
    'flutter' {
        $pubspec = Join-Path $target 'pubspec.yaml'
        if ((Test-Path $pubspec) -and ((Read-Text $pubspec) -notmatch '(?m)^\s+flutter:\s*[''"]?\d')) {
            if (Get-Command flutter -ErrorAction SilentlyContinue) {
                $ver = ((flutter --version --machine | Out-String) | ConvertFrom-Json).frameworkVersion
                $text = [regex]::Replace((Read-Text $pubspec), '(?m)^(environment:\s*\r?\n\s+sdk:[^\r\n]*)', "`$1`n  flutter: $ver")
                Write-Text $pubspec $text; $merged += 'pubspec.yaml (flutter version)'
            } else { $warnings += 'Flutter not found: add an exact "flutter: x.y.z" under environment: in pubspec.yaml.' }
        }
    }
}

# 4. First ADR: the stack choice
$adrPath = Join-Path $target 'docs\adr\0001-stack.md'
if (-not (Test-Path $adrPath)) {
    $today = Get-Date -Format 'yyyy-MM-dd'
    Write-Text $adrPath @"
# 0001. Stack choice

- Status: proposed
- Date: $today

## Context

$Description

Classification (project-foundation docs/start-here.md):
purpose = ?, shape = ?, users = ?, data = ?, SEO = ?, rigour = ?

## Options considered

1. ...

## Decision

Stack: $StackLabel. Hosting: ... (see the free-tier catalogue in project-foundation).

## Consequences

...
"@
    $added += 'docs\adr\0001-stack.md'
}

if (-not (Test-Path (Join-Path $target '.git'))) { git -C $target init -b main | Out-Null }

Write-Host "Project foundation applied to $target (from $foundationRef)" -ForegroundColor Green
if ($added)   { Write-Host "  Added:   $($added -join ', ')" }
if ($merged)  { Write-Host "  Merged:  $($merged -join ', ')" }
if ($skipped) { Write-Host "  Kept existing: $($skipped -join ', ')" }
foreach ($w in $warnings) { Write-Host "  WARNING: $w" -ForegroundColor Yellow }
Write-Host 'Next: fill in AGENTS.md commands and docs/adr/0001-stack.md, add the package scripts the CI expects (see the stack playbook), commit, push, then protect main with templates\github\ruleset-main.json (docs/standards/branching.md).'
