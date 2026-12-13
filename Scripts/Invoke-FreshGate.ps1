<#
.SYNOPSIS
    Runs the full local gate in a fresh, reachable-only clone.
.DESCRIPTION
    A green gate in this working tree is not proof that a fresh checkout is
    green: this object store may still hold objects no ref reaches (after a
    history rewrite or a tag move), and a check that resolves such an object
    passes here and fails on every runner. This script clones the source
    through the transport (git clone --no-local, so only objects reachable
    from the remote refs transfer even for a local source), runs the clone's
    Scripts/Invoke-CI.ps1, and deletes the clone in a finally block. The
    clone lives briefly under this repository's .git directory; nothing is
    committed or pushed by this script.

.PARAMETER Source
    Clone source URL or path. Defaults to the origin remote's fetch URL.

.PARAMETER KeepClone
    Leave the clone in place for inspection and print its path. By default
    the clone is removed in all cases.

.PARAMETER Library
    Define the functions without running a command. Used by the Pester suite.

.EXAMPLE
    & Scripts/Invoke-FreshGate.ps1

.EXAMPLE
    & Scripts/Invoke-FreshGate.ps1 -Source .
#>
[CmdletBinding()]
param(
    [string]$Source,
    [switch]$KeepClone,
    [switch]$Library
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$script:RepoRoot = Split-Path -Parent $PSScriptRoot

function Get-FreshGateSource {
    param([string]$ExplicitSource)
    if ($ExplicitSource) { return $ExplicitSource }
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $url = (& git -C $script:RepoRoot remote get-url origin 2>&1 | Out-String).Trim()
    } catch {
        $url = ''
    } finally {
        $ErrorActionPreference = $previous
    }
    if ($LASTEXITCODE -ne 0 -or -not $url) {
        throw "no origin remote URL to clone from; pass -Source explicitly"
    }
    return $url
}

function Get-FreshGateClonePath {
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $gitDir = (& git -C $script:RepoRoot rev-parse --git-dir 2>&1 | Out-String).Trim()
    } catch {
        $gitDir = ''
    } finally {
        $ErrorActionPreference = $previous
    }
    if (-not $gitDir) { throw "could not resolve the git directory" }
    if (-not [System.IO.Path]::IsPathRooted($gitDir)) {
        $gitDir = Join-Path $script:RepoRoot $gitDir
    }
    return (Join-Path $gitDir ('fresh-gate-' + [System.Guid]::NewGuid().ToString('N')))
}

function Invoke-GateInClone {
    param([string]$ClonePath)
    $gate = Join-Path $ClonePath 'Scripts/Invoke-CI.ps1'
    if (-not (Test-Path -LiteralPath $gate)) { throw "clone has no gate script: $gate" }
    $pwsh = Get-Command 'pwsh' -ErrorAction SilentlyContinue
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        if ($pwsh) {
            & $pwsh.Source -NoProfile -File $gate
        } else {
            & powershell -NoProfile -ExecutionPolicy Bypass -File $gate
        }
        return $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }
}

function Invoke-FreshGate {
    param([string]$Source, [switch]$KeepClone)
    $clonePath = Get-FreshGateClonePath
    Write-Host "Fresh gate: cloning $Source" -ForegroundColor Cyan
    try {
        $previous = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        try {
            $cloneOutput = & git clone --no-local --quiet $Source $clonePath 2>&1 | Out-String
        } finally {
            $ErrorActionPreference = $previous
        }
        if ($LASTEXITCODE -ne 0) { throw "git clone failed: $cloneOutput" }
        return (Invoke-GateInClone -ClonePath $clonePath)
    } finally {
        if ($KeepClone) {
            Write-Host "Fresh gate clone kept at $clonePath" -ForegroundColor Yellow
        } elseif (Test-Path -LiteralPath $clonePath) {
            Remove-Item -Recurse -Force -LiteralPath $clonePath
        }
    }
}

if ($Library) { return }

$resolvedSource = Get-FreshGateSource -ExplicitSource $Source
exit (Invoke-FreshGate -Source $resolvedSource -KeepClone:$KeepClone)
