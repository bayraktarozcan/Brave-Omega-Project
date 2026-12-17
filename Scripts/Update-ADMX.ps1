#Requires -Version 5.1

<#
.SYNOPSIS
    Probes and refreshes the vendored Brave ADMX/ADML snapshot from Brave's
    official policy_templates.zip release asset.
.DESCRIPTION
    Brave publishes policy_templates.zip with a .sha256 checksum as an asset on
    brave-browser GitHub releases. This script resolves the newest release that
    carries the asset, downloads it, verifies the checksum, converts the vendor
    files to the repository's UTF-8 (no BOM) / LF form, and re-applies the
    documented policy removals.

    The embedded vendor stamp (<!--brave version: <chromium>.<brave>-->) is the
    single version source; no second copy is kept.

    Without -Apply the repository is not touched: the current stamp, the
    upstream stamp, and whether they differ are reported. With -Apply the
    ADMX/Brave.admx and ADMX/Brave.adml files are rewritten and verified.

    In GitHub Actions the values are also written to $env:GITHUB_OUTPUT
    (current, upstream, changed).
.PARAMETER Apply
    Write the refreshed files into ADMX/.
.PARAMETER ReleaseTag
    Pin a specific brave-browser release tag instead of resolving the newest
    release that publishes the asset.
.PARAMETER WorkDir
    Download and extraction directory. Defaults to Agent-Scratch/admx-refresh
    under the repository root.
.EXAMPLE
    ./Scripts/Update-ADMX.ps1
.EXAMPLE
    ./Scripts/Update-ADMX.ps1 -Apply
#>
param(
    [switch]$Apply,
    [string]$ReleaseTag,
    [string]$WorkDir
)

$ErrorActionPreference = 'Stop'

$script:AdmxRepo = 'brave/brave-browser'
$script:TemplateAsset = 'policy_templates.zip'
# Policies removed from the vendored copy on purpose; rationale in
# Wiki/Rejected-Policies.md. Re-verify upstream behavior before restoring.
$script:RemovedPolicies = @('BraveLocalAIEnabled', 'PsstEnabled', 'SafeBrowsingExtendedReportingEnabled')

function Get-OmegaAdmxStamp {
    <#
    .SYNOPSIS
        Reads the vendor version stamp from an ADMX text.
    #>
    param([Parameter(Mandatory = $true)][string]$Xml)
    $match = [regex]::Match($Xml, '<!--\s*brave version:\s*(?<version>[0-9]+(?:\.[0-9]+)+)\s*-->')
    if (-not $match.Success) { throw 'brave version stamp not found' }
    return $match.Groups['version'].Value
}

function Convert-OmegaVendorText {
    <#
    .SYNOPSIS
        Normalizes vendor line endings to LF without touching anything else.
    #>
    param([Parameter(Mandatory = $true)][string]$Text)
    return (($Text -replace "`r`n", "`n") -replace "`r", "`n")
}

function Remove-OmegaAdmxPolicies {
    <#
    .SYNOPSIS
        Removes the documented policy elements from an ADMX text.
    .DESCRIPTION
        Returns the rewritten text plus which names were removed and which were
        absent upstream. An ambiguous match (more than one element for a name)
        is refused rather than guessed.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Xml,
        [string[]]$PolicyNames = $script:RemovedPolicies
    )
    $result = $Xml
    $removed = @()
    $missing = @()
    foreach ($name in $PolicyNames) {
        $pattern = '(?s)\n[ \t]*<policy\b[^>]*\bname="' + [regex]::Escape($name) + '"[^>]*>.*?</policy>'
        $count = [regex]::Matches($result, $pattern).Count
        if ($count -gt 1) { throw "policy '$name' matched $count times; refusing an ambiguous removal" }
        if ($count -eq 0) { $missing += $name; continue }
        $result = [regex]::Replace($result, $pattern, '')
        $removed += $name
    }
    return [pscustomobject]@{ Xml = $result; Removed = $removed; Missing = $missing }
}

function Set-OmegaAdmxHeaderComment {
    <#
    .SYNOPSIS
        Records the removal rationale next to the vendor stamp.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Xml,
        [Parameter(Mandatory = $true)][string]$Stamp
    )
    $stampLine = [regex]::Match(
        $Xml,
        '(?m)^[ \t]*<!--brave version:\s*' + [regex]::Escape($Stamp) + '\s*-->[ \t]*$'
    ).Value
    if (-not $stampLine) { throw "stamp line for $Stamp not found" }
    $comment = @"
$stampLine
  <!--Brave Omega: BraveLocalAIEnabled, PsstEnabled, and
  SafeBrowsingExtendedReportingEnabled are removed from this copy of the
  upstream $Stamp template. The first two are inactive in Brave; the
  third was removed from Chromium in M145, so Brave ignores it. Shipping
  them produced unknown-policy entries in brave://policy/.
  Rationale: Wiki/Rejected-Policies.md. Re-verify before restoring.-->
"@
    return $Xml.Replace($stampLine, $comment.TrimEnd())
}

function Test-OmegaSha256 {
    <#
    .SYNOPSIS
        Compares a published SHA-256 digest with the measured one.
    .DESCRIPTION
        An empty or malformed expected digest is refused: an unverified
        download is never treated as verified.
    #>
    param([string]$Expected, [string]$Actual)
    if (-not $Expected) { throw 'checksum file is empty; refusing an unverified download' }
    if ($Expected -notmatch '^[0-9a-fA-F]{64}$') { throw "checksum is not a SHA-256 hex digest: $Expected" }
    if (-not $Actual) { throw 'computed checksum is empty' }
    return ($Expected.ToLowerInvariant() -eq $Actual.ToLowerInvariant())
}

function Resolve-OmegaAdmxRelease {
    <#
    .SYNOPSIS
        Finds a brave-browser release that publishes the template asset.
    #>
    param([string]$Tag)
    if ($Tag) {
        $assets = @(gh release view $Tag --repo $script:AdmxRepo --json assets --jq '.assets[].name')
        if ($assets -notcontains $script:TemplateAsset) { throw "release $Tag does not publish $script:TemplateAsset" }
        return $Tag
    }
    $releases = @(gh release list --repo $script:AdmxRepo --limit 40 --json tagName | ConvertFrom-Json)
    foreach ($release in $releases) {
        $assets = @(gh release view $release.tagName --repo $script:AdmxRepo --json assets --jq '.assets[].name')
        if ($assets -contains $script:TemplateAsset) { return $release.tagName }
    }
    throw "no recent brave-browser release publishes $script:TemplateAsset"
}

function Get-OmegaAdmxTemplate {
    <#
    .SYNOPSIS
        Downloads, verifies, and extracts the vendor policy templates.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Tag,
        [Parameter(Mandatory = $true)][string]$Directory
    )
    New-Item -ItemType Directory -Path $Directory -Force | Out-Null
    gh release download $Tag --repo $script:AdmxRepo --pattern "$($script:TemplateAsset)*" --dir $Directory --clobber
    $zipPath = Join-Path $Directory $script:TemplateAsset
    $shaPath = Join-Path $Directory ($script:TemplateAsset + '.sha256')
    $expected = ((Get-Content -LiteralPath $shaPath -Raw) -split '\s+')[0]
    $actual = (Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash
    if (-not (Test-OmegaSha256 -Expected $expected -Actual $actual)) {
        throw "checksum mismatch for $($script:TemplateAsset): expected $expected, measured $actual"
    }
    $extractDir = Join-Path $Directory 'extracted'
    if (Test-Path -LiteralPath $extractDir) { Remove-Item -LiteralPath $extractDir -Recurse -Force }
    Expand-Archive -LiteralPath $zipPath -DestinationPath $extractDir -Force
    return [pscustomobject]@{
        Admx   = Join-Path $extractDir 'windows/admx/brave.admx'
        Adml   = Join-Path $extractDir 'windows/admx/en-US/brave.adml'
        Sha256 = $actual
    }
}

#
# MAIN (runs only when the script is executed, not when dot-sourced)
#
if ($MyInvocation.InvocationName -ne '.') {
    $repoRoot = Split-Path -Parent $PSScriptRoot
    $admxPath = Join-Path $repoRoot 'ADMX/Brave.admx'
    $admlPath = Join-Path $repoRoot 'ADMX/Brave.adml'

    $currentStamp = Get-OmegaAdmxStamp -Xml (Get-Content -LiteralPath $admxPath -Raw)
    $tag = Resolve-OmegaAdmxRelease -Tag $ReleaseTag
    $work = if ($WorkDir) { $WorkDir } else { Join-Path $repoRoot 'Agent-Scratch/admx-refresh' }
    $template = Get-OmegaAdmxTemplate -Tag $tag -Directory $work

    $vendorAdmx = Convert-OmegaVendorText -Text ([System.IO.File]::ReadAllText($template.Admx))
    $upstreamStamp = Get-OmegaAdmxStamp -Xml $vendorAdmx
    $changed = ($upstreamStamp -ne $currentStamp)

    Write-Host ''
    Write-Host 'ADMX snapshot' -ForegroundColor Cyan
    Write-Host ('  source  : ' + $tag) -ForegroundColor DarkGray
    Write-Host ('  current : ' + $currentStamp) -ForegroundColor DarkGray
    Write-Host ('  upstream: ' + $upstreamStamp) -ForegroundColor DarkGray
    Write-Host ('  changed : ' + $changed) -ForegroundColor DarkGray

    if ($env:GITHUB_OUTPUT) {
        $lines = @("current=$currentStamp", "upstream=$upstreamStamp", "changed=$($changed.ToString().ToLowerInvariant())")
        Add-Content -LiteralPath $env:GITHUB_OUTPUT -Value $lines
    }

    if ($changed -and $Apply) {
        $removal = Remove-OmegaAdmxPolicies -Xml $vendorAdmx
        foreach ($name in $removal.Missing) {
            Write-Warning "policy '$name' is no longer in the vendor template; nothing to remove"
        }
        $finalAdmx = Set-OmegaAdmxHeaderComment -Xml $removal.Xml -Stamp $upstreamStamp
        [xml]$parsed = $finalAdmx
        if (@($parsed.policyDefinitions.policies.policy).Count -lt 1) { throw 'refreshed ADMX parses to an empty policy set' }

        [System.IO.File]::WriteAllText($admxPath, $finalAdmx, [System.Text.UTF8Encoding]::new($false))
        $vendorAdml = Convert-OmegaVendorText -Text ([System.IO.File]::ReadAllText($template.Adml))
        [System.IO.File]::WriteAllText($admlPath, $vendorAdml, [System.Text.UTF8Encoding]::new($false))

        # Verify what was written, not what was intended.
        $written = Get-Content -LiteralPath $admxPath -Raw
        if ((Get-OmegaAdmxStamp -Xml $written) -ne $upstreamStamp) { throw 'written ADMX does not carry the upstream stamp' }
        foreach ($name in $removal.Removed) {
            if ($written -match ('\bname="' + [regex]::Escape($name) + '"')) { throw "policy '$name' survived the rewrite" }
        }
        Write-Host ('  applied : ' + ($removal.Removed -join ', ')) -ForegroundColor Green
    }
}
