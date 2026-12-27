#Requires -Version 5.1

<#
.SYNOPSIS
    Renders the volatile project facts into every declared documentation surface.
.DESCRIPTION
    The facts have one computed origin each and are never typed by hand here:
      Version        the $ScriptVersion assignment in BraveOmega.ps1
      ReleaseDate    the version's heading in CHANGELOG.md
      PolicyTotal    unique policy names across the tier profiles
      Chain          cumulative unique count per tier
      ChromeTotal    unique chromium-origin policy names
      AdmxEntries    policy entries in ADMX/Brave.admx
      PesterTotal    It statements in Tests/*.Tests.ps1
      TestFiles      number of *.Tests.ps1 files
      WorkflowCount  files in .github/workflows
      Title          the canonical release title from Build-ReleaseNotes.ps1

    The values are declared in PROJECT-FACTS.json at the repository root.
    Derived values are verified against the tree on every run, so a stale
    declaration fails instead of being rendered; -Refresh rewrites the
    declaration from the tree after an intended change.

    Without -Apply nothing is written: every surface is matched and its
    replacement is reported. With -Apply each surface is rewritten and the
    expected match count is asserted first, so a surface that moved fails
    loudly instead of being silently skipped. Current-release rows are demoted
    to the previous-release row exactly once.

    Historical records (old changelog entries, superseded matrix rows, release
    record tables) are deliberately not surfaces: they describe the repository
    as it stood at that version.
.PARAMETER Apply
    Write the changes instead of only reporting them.
.PARAMETER Library
    Define the functions without running anything. Used by the Pester suite.
.EXAMPLE
    ./Scripts/Sync-ProjectFacts.ps1
.EXAMPLE
    ./Scripts/Sync-ProjectFacts.ps1 -Apply
#>
param(
    [switch]$Apply,
    [switch]$Refresh,
    [switch]$Library
)

$ErrorActionPreference = 'Stop'

function Get-OmegaFourPartVersion {
    param([string]$Version)
    if (-not $Version) { return $null }
    $bare = $Version.TrimStart('v')
    if ($bare -match '^\d+\.\d+\.\d+$') { return "v$bare.0" }
    if ($bare -match '^\d+\.\d+\.\d+\.\d+$') { return "v$bare" }
    return $null
}

function Get-OmegaCanonicalTitle {
    <#
    .SYNOPSIS
        The canonical release title for a version, from Build-ReleaseNotes.ps1.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Root,
        [Parameter(Mandatory = $true)][string]$Version
    )
    $titleFile = Join-Path $Root ("Agent-Scratch/admx-facts-title-{0}.md" -f [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path (Split-Path $titleFile) -Force | Out-Null
    try {
        $title = (& (Join-Path $Root 'Scripts/Build-ReleaseNotes.ps1') $Version.TrimStart('v') $titleFile -Current | Select-Object -First 1)
    } finally {
        Remove-Item -LiteralPath $titleFile -Force -ErrorAction SilentlyContinue
    }
    return ([string]$title -replace '^v[\d.]+\s*[—–-]\s*', '')
}

function Get-DeclaredFacts {
    <#
    .SYNOPSIS
        Reads the declared facts from PROJECT-FACTS.json at the repository root.
    #>
    param([Parameter(Mandatory = $true)][string]$Root)
    $path = Join-Path $Root 'PROJECT-FACTS.json'
    if (-not (Test-Path -LiteralPath $path)) { throw "declared facts not found: $path" }
    $declared = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
    return [pscustomobject]@{
        Version       = [string]$declared.version
        ReleaseDate   = [string]$declared.releaseDate
        PolicyTotal   = [int]$declared.policyTotal
        Chain         = @($declared.chain | ForEach-Object { [int]$_ })
        ChromeTotal   = [int]$declared.chromeTotal
        AdmxEntries   = [int]$declared.admxEntries
        PesterTotal   = [int]$declared.pesterTotal
        TestFiles     = [int]$declared.testFiles
        WorkflowCount = [int]$declared.workflowCount
    }
}

function Set-DeclaredFacts {
    <#
    .SYNOPSIS
        Rewrites PROJECT-FACTS.json from the facts computed out of the tree.
    #>
    param([Parameter(Mandatory = $true)][string]$Root, $Facts)
    $path = Join-Path $Root 'PROJECT-FACTS.json'
    $body = [ordered]@{
        version       = $Facts.Version
        releaseDate   = $Facts.ReleaseDate
        policyTotal   = $Facts.PolicyTotal
        chain         = @($Facts.Chain)
        chromeTotal   = $Facts.ChromeTotal
        admxEntries   = $Facts.AdmxEntries
        pesterTotal   = $Facts.PesterTotal
        testFiles     = $Facts.TestFiles
        workflowCount = $Facts.WorkflowCount
    }
    $json = ($body | ConvertTo-Json -Depth 4) -replace "`r`n", "`n"
    [System.IO.File]::WriteAllText((Resolve-Path $path), $json + "`n", [System.Text.UTF8Encoding]::new($false))
}

function Get-ProjectFacts {
    <#
    .SYNOPSIS
        Computes every volatile fact from the tree.
    #>
    param([Parameter(Mandatory = $true)][string]$Root)

    $scriptPath = Join-Path $Root 'Brave-Omega/BraveOmega.ps1'
    $version = [regex]::Match(
        (Get-Content -LiteralPath $scriptPath -Raw),
        '\$ScriptVersion\s*=\s*"(v\d+\.\d+\.\d+\.\d+)"'
    ).Groups[1].Value
    if (-not $version) { throw 'ScriptVersion not found in BraveOmega.ps1' }

    $log = Get-Content -LiteralPath (Join-Path $Root 'CHANGELOG.md') -Raw
    $dateMap = @{}
    foreach ($m in [regex]::Matches($log, '(?m)^##\s*\[(v\d+(?:\.\d+){2,3})\]\s*[^\d\n]*(\d{4}-\d{2}-\d{2})')) {
        $key = Get-OmegaFourPartVersion $m.Groups[1].Value
        if ($key -and -not $dateMap.ContainsKey($key)) { $dateMap[$key] = $m.Groups[2].Value }
    }
    if (-not $dateMap.ContainsKey($version)) { throw "no changelog heading with a date for $version" }

    $tiers = @('BraveOnly', 'Essential', 'Balanced', 'Advanced', 'Strict')
    $definitions = @{}
    foreach ($tier in $tiers) {
        $definitions[$tier] = @((Get-Content -LiteralPath (Join-Path $Root "Brave-Omega/Profiles/$tier.json") -Raw | ConvertFrom-Json).policies)
    }
    $cumulative = @{}
    $seen = @{}
    $chain = @()
    foreach ($tier in $tiers) {
        foreach ($p in $definitions[$tier]) { if (-not $seen.ContainsKey($p.name)) { $seen[$p.name] = $p } }
        $cumulative[$tier] = $seen.Count
        $chain += $seen.Count
    }
    $chromeTotal = @($seen.Values | Where-Object { $_.origin -eq 'chromium' }).Count

    $admxDocument = [xml](Get-Content -LiteralPath (Join-Path $Root 'ADMX/Brave.admx') -Raw)
    $admxEntries = @($admxDocument.policyDefinitions.policies.policy).Count

    $pesterTotal = 0
    $testFiles = @(Get-ChildItem -Path (Join-Path $Root 'Tests') -Filter '*.Tests.ps1')
    foreach ($file in $testFiles) {
        $tokens = $null; $errors = $null
        $ast = [System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$tokens, [ref]$errors)
        $pesterTotal += @($ast.FindAll({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $true) |
            Where-Object { $_.CommandElements.Count -gt 0 -and $_.CommandElements[0].Extent.Text -ceq 'It' }).Count
    }

    $workflowCount = @(Get-ChildItem -Path (Join-Path $Root '.github/workflows') -File -Filter '*.yml').Count

    $title = Get-OmegaCanonicalTitle -Root $Root -Version $version

    $declarations = 0
    foreach ($tier in $tiers) { $declarations += @($definitions[$tier]).Count }
    $overrides = $declarations - $seen.Count
    $typeCount = @{}
    foreach ($p in $seen.Values) { $typeCount[[string]$p.type] = 1 + [int]$typeCount[[string]$p.type] }
    $tokens = @{
        DECLARATIONS = [string]$declarations
        OVERRIDES    = [string]$overrides
        DWORD        = [string]$typeCount['DWord']
        STRING       = [string]$typeCount['String']
        MULTISTRING  = [string]$typeCount['MultiString']
        EXPANDSTRING = [string]$typeCount['ExpandString']
    }
    foreach ($tier in @('Essential', 'Balanced', 'Advanced', 'Strict')) {
        $tokens[('{0}_COUNT' -f $tier.ToUpperInvariant())] = [string]@($definitions[$tier]).Count
        $tokens[('{0}_CUM' -f $tier.ToUpperInvariant())] = [string]$cumulative[$tier]
    }
    foreach ($type in @('DWord', 'String', 'MultiString', 'ExpandString')) {
        $share = [string]::Format([System.Globalization.CultureInfo]::InvariantCulture, '{0:N1}', (100.0 * [int]$typeCount[$type] / $seen.Count))
        $tokens[('{0}_EN_PCT' -f $type.ToUpperInvariant())] = $share
        $tokens[('{0}_TR_PCT' -f $type.ToUpperInvariant())] = $share.Replace('.', ',')
    }

    return [pscustomobject]@{
        Version       = $version
        VersionBare   = $version.TrimStart('v')
        ReleaseDate   = $dateMap[$version]
        DateMap       = $dateMap
        PolicyTotal   = $seen.Count
        Chain         = $chain
        ChainArrow    = ($chain -join ' → ')
        ChainSlash    = ($chain -join ' / ')
        ChainCompact  = ($chain -join '→')
        ChromeTotal   = $chromeTotal
        AdmxEntries   = $admxEntries
        PesterTotal   = $pesterTotal
        TestFiles     = $testFiles.Count
        WorkflowCount = $workflowCount
        Title         = $title
        Tokens        = $tokens
    }
}

function Expand-OmegaSurfaceTemplate {
    param([string]$Template, $Facts, [string]$Old)
    $map = @{
        '{VERSION}'      = $Facts.Version
        '{VERSION_BARE}' = $Facts.VersionBare
        '{DATE}'         = $Facts.ReleaseDate
        '{OLD}'          = $Old
        '{OLDDATE}'      = if ($Old -and $Facts.DateMap.ContainsKey($Old)) { $Facts.DateMap[$Old] } else { '' }
        '{TITLE}'        = $Facts.Title
        '{POLICY_TOTAL}' = [string]$Facts.PolicyTotal
        '{CHAIN_ARROW}'  = $Facts.ChainArrow
        '{CHAIN_SLASH}'  = $Facts.ChainSlash
        '{CHAIN_COMPACT}' = $Facts.ChainCompact
        '{CHROME_TOTAL}' = [string]$Facts.ChromeTotal
        '{ADMX_ENTRIES}' = [string]$Facts.AdmxEntries
        '{PESTER_TOTAL}' = [string]$Facts.PesterTotal
        '{TEST_FILES}'   = [string]$Facts.TestFiles
        '{WORKFLOW_COUNT}' = [string]$Facts.WorkflowCount
    }
    $result = $Template
    foreach ($key in $map.Keys) { $result = $result.Replace($key, [string]$map[$key]) }
    if ($Facts.Tokens) {
        foreach ($key in $Facts.Tokens.Keys) { $result = $result.Replace('{' + $key + '}', [string]$Facts.Tokens[$key]) }
    }
    return $result
}

function Get-OmegaFactsSurfaces {
    <#
    .SYNOPSIS
        The declared documentation surfaces. Kind Set replaces the match with
        Template; Kind Demote rewrites a current-release row and, once, adds the
        previous-release row for the version it replaced.
    #>
    return @(
        # The runtime constant follows the declared version
        @{ File = 'Brave-Omega/BraveOmega.ps1'; Kind = 'Set'; Count = 1
           Pattern = '\$ScriptVersion\s*=\s*"v[\d.]+"'; Template = '$ScriptVersion   = "{VERSION}"' }
        # README compatibility matrix
        @{ File = 'README.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* \*\(current\)\* \| all \| all \| 11 26H2 \| ✅ Active \|$'
           Template = '| **{VERSION}** *(current)* | all | all | 11 26H2 | ✅ Active |'
           Previous = '| **{OLD}** | all | all | 11 26H2 | 📦 Previous |' }
        @{ File = 'README.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* \*\(güncel\)\* \| tümü \| tümü \| 11 26H2 \| ✅ Etkin \|$'
           Template = '| **{VERSION}** *(güncel)* | tümü | tümü | 11 26H2 | ✅ Etkin |'
           Previous = '| **{OLD}** | tümü | tümü | 11 26H2 | 📦 Önceki |' }
        # Wiki overview
        @{ File = 'Wiki/Overview.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* \*\(current\)\* \| all \| all \| 11 26H2 \| ✅ Current \|$'
           Template = '| **{VERSION}** *(current)* | all | all | 11 26H2 | ✅ Current |'
           Previous = '| **{OLD}** | all | all | 11 26H2 | 📦 Previous |' }
        @{ File = 'Wiki/Overview.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* \*\(güncel\)\* \| tümü \| tümü \| 11 26H2 \| ✅ Etkin \|$'
           Template = '| **{VERSION}** *(güncel)* | tümü | tümü | 11 26H2 | ✅ Etkin |'
           Previous = '| **{OLD}** | tümü | tümü | 11 26H2 | 📦 Önceki |' }
        @{ File = 'Wiki/Overview.md'; Kind = 'Set'; Count = 1
           Pattern = '(?m)^> \*\*Latest Release:\*\* \[v[\d.]+ - [^\]]+\]\(https://github\.com/bayraktarozcan/Brave-Omega-Project/releases/latest\)$'
           Template = '> **Latest Release:** [{VERSION} - {TITLE}](https://github.com/bayraktarozcan/Brave-Omega-Project/releases/latest)' }
        @{ File = 'Wiki/Overview.md'; Kind = 'Set'; Count = 1
           Pattern = '(?m)^> \*\*Son Sürüm:\*\* \[v[\d.]+ - [^\]]+\]\(https://github\.com/bayraktarozcan/Brave-Omega-Project/releases/latest\)$'
           Template = '> **Son Sürüm:** [{VERSION} - {TITLE}](https://github.com/bayraktarozcan/Brave-Omega-Project/releases/latest)' }
        # Wiki home
        @{ File = 'Wiki/Home.md'; Kind = 'Set'; Count = 1
           Pattern = '(?m)^> \*\*Latest Release:\*\* \[v[\d.]+ - [^\]]+\]\(https://github\.com/bayraktarozcan/Brave-Omega-Project/releases/latest\)$'
           Template = '> **Latest Release:** [{VERSION} - {TITLE}](https://github.com/bayraktarozcan/Brave-Omega-Project/releases/latest)' }
        @{ File = 'Wiki/Home.md'; Kind = 'Set'; Count = 1
           Pattern = '(?m)^> \*\*Son Sürüm:\*\* \[v[\d.]+ - [^\]]+\]\(https://github\.com/bayraktarozcan/Brave-Omega-Project/releases/latest\)$'
           Template = '> **Son Sürüm:** [{VERSION} - {TITLE}](https://github.com/bayraktarozcan/Brave-Omega-Project/releases/latest)' }
        # Wiki compatibility matrix
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* ✅ \| all \| all \| Windows 11 26H2 \| ✅ Active \| \d{4}-\d{2}-\d{2} \|$'
           Template = '| **{VERSION}** ✅ | all | all | Windows 11 26H2 | ✅ Active | {DATE} |'
           Previous = '| **{OLD}** 📦 | all | all | Windows 11 26H2 | 📦 Previous | {OLDDATE} |' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* ✅ \| tümü \| tümü \| Windows 11 26H2 \| ✅ Etkin \| \d{4}-\d{2}-\d{2} \|$'
           Template = '| **{VERSION}** ✅ | tümü | tümü | Windows 11 26H2 | ✅ Etkin | {DATE} |'
           Previous = '| **{OLD}** 📦 | tümü | tümü | Windows 11 26H2 | 📦 Önceki | {OLDDATE} |' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '### Use Current \(V[\d.]+\) If'; Template = '### Use Current (V{VERSION_BARE}) If' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '### Güncel \(V[\d.]+\) Kullan Eğer'; Template = '### Güncel (V{VERSION_BARE}) Kullan Eğer' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '- Cannot update to v[\d.]+ immediately'; Template = '- Cannot update to {VERSION} immediately' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '- Hemen v[\d.]+''a güncelleyemiyorsanız'; Template = '- Hemen {VERSION}''a güncelleyemiyorsanız' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '\| Any Brave release \(V3\) \| Use v[\d.]+ — runtime detection'; Template = '| Any Brave release (V3) | Use {VERSION} — runtime detection' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '\| Staying on an older release \| Update to v[\d.]+ for the latest policy set \|'; Template = '| Staying on an older release | Update to {VERSION} for the latest policy set |' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '\| Herhangi bir Brave sürümü \(V3\) \| v[\d.]+ kullanın — çalışma anında algılama'; Template = '| Herhangi bir Brave sürümü (V3) | {VERSION} kullanın — çalışma anında algılama' }
        @{ File = 'Wiki/Version-Compatibility-Matrix.md'; Kind = 'Set'; Count = 1
           Pattern = '\| Eski bir sürümde kalınıyorsa \| En güncel politika seti için v[\d.]+''a geçin \|'; Template = '| Eski bir sürümde kalınıyorsa | En güncel politika seti için {VERSION}''a geçin |' }
        # Wiki changelog projection
        @{ File = 'Wiki/Changelog.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* \*\(current\)\* \| all \| all \| 11 26H2 \| ✅ Active \|$'
           Template = '| **{VERSION}** *(current)* | all | all | 11 26H2 | ✅ Active |'
           Previous = '| **{OLD}** | all | all | 11 26H2 | 📦 Previous |' }
        @{ File = 'Wiki/Changelog.md'; Kind = 'Demote'; Count = 1
           Pattern = '(?m)^\| \*\*(?<v>v\d+\.\d+\.\d+\.\d+)\*\* \*\(güncel\)\* \| tümü \| tümü \| 11 26H2 \| ✅ Etkin \|$'
           Template = '| **{VERSION}** *(güncel)* | tümü | tümü | 11 26H2 | ✅ Etkin |'
           Previous = '| **{OLD}** | tümü | tümü | 11 26H2 | 📦 Önceki |' }
        # Wiki pages that name the current release
        @{ File = 'Wiki/Installation.md'; Kind = 'Set'; Count = 4
           Pattern = 'Brave Omega v\d+\.\d+\.\d+\.\d+'; Template = 'Brave Omega {VERSION}' }
        @{ File = 'Wiki/Policy-Reference.md'; Kind = 'Set'; Count = 2
           Pattern = 'Brave Omega v\d+\.\d+\.\d+\.\d+'; Template = 'Brave Omega {VERSION}' }
        @{ File = 'Wiki/Rejected-Policies.md'; Kind = 'Set'; Count = 1
           Pattern = 'Last updated: v[\d.]+ \(\d{4}-\d{2}-\d{2}\)'; Template = 'Last updated: {VERSION} ({DATE})' }
        @{ File = 'Wiki/Rejected-Policies.md'; Kind = 'Set'; Count = 1
           Pattern = 'Son güncelleme: v[\d.]+ \(\d{4}-\d{2}-\d{2}\)'; Template = 'Son güncelleme: {VERSION} ({DATE})' }
        @{ File = 'Wiki/Rejected-Policies.md'; Kind = 'Set'; Count = 1
           Pattern = 'Current active policies: \d+ \(v[\d.]+\)'; Template = 'Current active policies: {POLICY_TOTAL} ({VERSION})' }
        @{ File = 'Wiki/Rejected-Policies.md'; Kind = 'Set'; Count = 1
           Pattern = 'Mevcut aktif politikalar: \d+ \(v[\d.]+\)'; Template = 'Mevcut aktif politikalar: {POLICY_TOTAL} ({VERSION})' }
        # Landing page
        @{ File = 'index.html'; Kind = 'Set'; Count = 1
           Pattern = '<span class="badge badge-green">v[\d.]+</span>'; Template = '<span class="badge badge-green">{VERSION}</span>' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 3
           Pattern = 'Brave Omega v[\d.]+ -'; Template = 'Brave Omega {VERSION} -' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 1
           Pattern = 'Brave Omega v[\d.]+ başlat'; Template = 'Brave Omega {VERSION} başlat' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 1
           Pattern = 'Brave Omega v[\d.]+ ba\\u015flat'; Template = 'Brave Omega {VERSION} ba\u015flat' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 1
           Pattern = 'Brave Omega v[\d.]+ starting'; Template = 'Brave Omega {VERSION} starting' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 2
           Pattern = 'v[\d.]+ ile birlikte 5 seviyede'; Template = '{VERSION} ile birlikte 5 seviyede' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 1
           Pattern = 'with v[\d.]+ \\u2014 unified bilingual'; Template = 'with {VERSION} \u2014 unified bilingual' }
        @{ File = 'index.html'; Kind = 'Set'; Count = 1
           Pattern = 'font-bold text-\[#22c55e\]">v[\d.]+ <span class="text-\[10px\] font-normal text-gray-500" data-i18n="compat_current">';
           Template = 'font-bold text-[#22c55e]">{VERSION} <span class="text-[10px] font-normal text-gray-500" data-i18n="compat_current">' }
        # Governance documents
        @{ File = 'SECURITY.md'; Kind = 'Set'; Count = 1
           Pattern = '\(currently v[\d.]+\)'; Template = '(currently {VERSION})' }
        @{ File = 'SECURITY.md'; Kind = 'Set'; Count = 1
           Pattern = '\(şu an v[\d.]+\)'; Template = '(şu an {VERSION})' }
        @{ File = 'AGENTS.md'; Kind = 'Set'; Count = 1
           Pattern = '\| Script \| `v[\d.]+` \|'; Template = '| Script | `{VERSION}` |' }
        @{ File = 'AGENTS.md'; Kind = 'Set'; Count = 1
           Pattern = 'Policy totals: \d+ across 5 tiers; cumulative chain `[\d →]+` \(Brave; Chrome keeps the \d+ chromium-origin policies\)\.'
           Template = 'Policy totals: {POLICY_TOTAL} across 5 tiers; cumulative chain `{CHAIN_ARROW}` (Brave; Chrome keeps the {CHROME_TOTAL} chromium-origin policies).' }
        @{ File = 'AGENTS.md'; Kind = 'Set'; Count = 1
           Pattern = 'currently \d+ tests'; Template = 'currently {PESTER_TOTAL} tests' }
        @{ File = 'AGENTS.md'; Kind = 'Set'; Count = 1
           Pattern = '# expected: PASS - \d+/\d+'; Template = '# expected: PASS - {POLICY_TOTAL}/{POLICY_TOTAL}' }
        @{ File = 'AGENTS.md'; Kind = 'Set'; Count = 2
           Pattern = 'expected: \d+/\d+ passing'; Template = 'expected: {PESTER_TOTAL}/{PESTER_TOTAL} passing' }
        @{ File = 'README.md'; Kind = 'Set'; Count = 1
           Pattern = '\d+ Pester tests \(\d+ test files \+ 2 helpers\)'; Template = '{PESTER_TOTAL} Pester tests ({TEST_FILES} test files + 2 helpers)' }
        @{ File = 'README.md'; Kind = 'Set'; Count = 1
           Pattern = 'latest release; \d+ test files \+ 2 helpers'; Template = 'latest release; {TEST_FILES} test files + 2 helpers' }
        @{ File = 'README.md'; Kind = 'Set'; Count = 1
           Pattern = '\d+ test dosyası \+ 2 yardımcı'; Template = '{TEST_FILES} test dosyası + 2 yardımcı' }
        @{ File = 'README.md'; Kind = 'Set'; Count = 1
           Pattern = '\d+ birim \+ entegrasyon test dosyası, \d+ test'; Template = '{TEST_FILES} birim + entegrasyon test dosyası, {PESTER_TOTAL} test' }
        # Policy catalog source line
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '`BraveOmega\.ps1` v[\d.]+ \(bilingual EN/TR\)'; Template = '`BraveOmega.ps1` {VERSION} (bilingual EN/TR)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '`BraveOmega\.ps1` v[\d.]+ \(iki dilli EN/TR\)'; Template = '`BraveOmega.ps1` {VERSION} (iki dilli EN/TR)' }
        # Policy catalog counts
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Essential — \d+ policies \(\+\d+ = \d+ cumulative\)'; Template = '### Essential — {ESSENTIAL_COUNT} policies (+{ESSENTIAL_COUNT} = {ESSENTIAL_CUM} cumulative)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Balanced — \d+ policies \(\+\d+ = \d+ cumulative\)'; Template = '### Balanced — {BALANCED_COUNT} policies (+{BALANCED_COUNT} = {BALANCED_CUM} cumulative)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Advanced — \d+ policies \(\+\d+ = \d+ cumulative\)'; Template = '### Advanced — {ADVANCED_COUNT} policies (+{ADVANCED_COUNT} = {ADVANCED_CUM} cumulative)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Strict — \d+ policies \(\+\d+ = \d+ cumulative\)'; Template = '### Strict — {STRICT_COUNT} policies (+{STRICT_COUNT} = {STRICT_CUM} cumulative)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Temel — \d+ politika \(\+\d+ = \d+ kümülatif\)'; Template = '### Temel — {ESSENTIAL_COUNT} politika (+{ESSENTIAL_COUNT} = {ESSENTIAL_CUM} kümülatif)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Dengeli — \d+ politika \(\+\d+ = \d+ kümülatif\)'; Template = '### Dengeli — {BALANCED_COUNT} politika (+{BALANCED_COUNT} = {BALANCED_CUM} kümülatif)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### İleri — \d+ politika \(\+\d+ = \d+ kümülatif\)'; Template = '### İleri — {ADVANCED_COUNT} politika (+{ADVANCED_COUNT} = {ADVANCED_CUM} kümülatif)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '### Katı — \d+ politika \(\+\d+ = \d+ kümülatif\)'; Template = '### Katı — {STRICT_COUNT} politika (+{STRICT_COUNT} = {STRICT_CUM} kümülatif)' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '> \*\*Total unique policies:\*\* \d+ \(\d+ declarations; \d+ intentional overrides\)\\'; Template = '> **Total unique policies:** {POLICY_TOTAL} ({DECLARATIONS} declarations; {OVERRIDES} intentional overrides)\' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '> \*\*Toplam benzersiz politika:\*\* \d+ \(\d+ tanım; \d+ kasıtlı geçersiz kılma\)\\'; Template = '> **Toplam benzersiz politika:** {POLICY_TOTAL} ({DECLARATIONS} tanım; {OVERRIDES} kasıtlı geçersiz kılma)\' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '> \*\*Type distribution:\*\* \d+ DWord · \d+ String · \d+ MultiString · \d+ ExpandString\\'; Template = '> **Type distribution:** {DWORD} DWord · {STRING} String · {MULTISTRING} MultiString · {EXPANDSTRING} ExpandString\' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '> \*\*Tür dağılımı:\*\* \d+ DWord · \d+ String · \d+ MultiString · \d+ ExpandString\\'; Template = '> **Tür dağılımı:** {DWORD} DWord · {STRING} String · {MULTISTRING} MultiString · {EXPANDSTRING} ExpandString\' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| DWord \| \d+ \| [\d.]+% \|'; Template = '| DWord | {DWORD} | {DWORD_EN_PCT}% |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| String \| \d+ \| [\d.]+% \|'; Template = '| String | {STRING} | {STRING_EN_PCT}% |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| MultiString \| \d+ \| [\d.]+% \|'; Template = '| MultiString | {MULTISTRING} | {MULTISTRING_EN_PCT}% |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| ExpandString \| \d+ \| [\d.]+% \|'; Template = '| ExpandString | {EXPANDSTRING} | {EXPANDSTRING_EN_PCT}% |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| \*\*Total \(unique\)\*\* \| \*\*\d+\*\* \| \*\*100%\*\* \|'; Template = '| **Total (unique)** | **{POLICY_TOTAL}** | **100%** |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| DWord \| \d+ \| %[\d,]+ \|'; Template = '| DWord | {DWORD} | %{DWORD_TR_PCT} |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| String \| \d+ \| %[\d,]+ \|'; Template = '| String | {STRING} | %{STRING_TR_PCT} |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| MultiString \| \d+ \| %[\d,]+ \|'; Template = '| MultiString | {MULTISTRING} | %{MULTISTRING_TR_PCT} |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| ExpandString \| \d+ \| %[\d,]+ \|'; Template = '| ExpandString | {EXPANDSTRING} | %{EXPANDSTRING_TR_PCT} |' }
        @{ File = 'Brave-Omega/Docs/Policy-Catalog.md'; Kind = 'Set'; Count = 1
           Pattern = '\| \*\*Toplam \(benzersiz\)\*\* \| \*\*\d+\*\* \| \*\*%100\*\* \|'; Template = '| **Toplam (benzersiz)** | **{POLICY_TOTAL}** | **%100** |' }
    )
}

function Invoke-ProjectFactsSync {
    <#
    .SYNOPSIS
        Verifies PROJECT-FACTS.json against the tree and applies the surface table.
    .DESCRIPTION
        The derived facts (counts, chain, totals) are the tree's to decide: a
        declared value that no longer matches fails here instead of being
        rendered into the documents. -Refresh writes the computed values back
        first. The version and the date are the declared facts: they render the
        documents and, with -Apply, the script constant.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Root,
        [switch]$Apply,
        [switch]$Refresh
    )
    if ($Refresh) {
        Set-DeclaredFacts -Root $Root -Facts (Get-ProjectFacts -Root $Root)
    }
    $declared = Get-DeclaredFacts -Root $Root
    $computed = Get-ProjectFacts -Root $Root

    $drift = @()
    foreach ($name in 'PolicyTotal', 'ChromeTotal', 'AdmxEntries', 'PesterTotal', 'TestFiles', 'WorkflowCount') {
        if ($declared.$name -ne $computed.$name) {
            $drift += "$name declared=$($declared.$name) tree=$($computed.$name)"
        }
    }
    if (($declared.Chain -join ',') -ne ($computed.Chain -join ',')) {
        $drift += "chain declared=$($declared.Chain -join '/') tree=$($computed.Chain -join '/')"
    }
    if ($drift.Count -gt 0) {
        throw "PROJECT-FACTS.json is stale: $($drift -join '; '). After an intended tree change re-run with -Refresh."
    }
    if ($computed.DateMap.ContainsKey($declared.Version) -and $computed.DateMap[$declared.Version] -ne $declared.ReleaseDate) {
        throw "PROJECT-FACTS.json releaseDate $($declared.ReleaseDate) disagrees with the changelog heading $($computed.DateMap[$declared.Version])"
    }

    $facts = $computed
    $facts.Version = $declared.Version
    $facts.ReleaseDate = $declared.ReleaseDate
    if ($declared.Version -ne $computed.Version) {
        $facts.Title = Get-OmegaCanonicalTitle -Root $Root -Version $declared.Version
    }
    $report = @()
    $byFile = @{}
    foreach ($surface in (Get-OmegaFactsSurfaces)) {
        if (-not $byFile.ContainsKey($surface.File)) {
            $path = Join-Path $Root $surface.File
            $bytes = [System.IO.File]::ReadAllBytes($path)
            $hasBom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
            $byFile[$surface.File] = @{
                Path   = $path
                Text   = [System.Text.Encoding]::UTF8.GetString($bytes).TrimStart([char]0xFEFF)
                HasBom = $hasBom
            }
        }
        $entry = $byFile[$surface.File]
        $matches = [regex]::Matches($entry.Text, $surface.Pattern)
        if ($matches.Count -ne $surface.Count) {
            throw "$($surface.File): '$($surface.Pattern)' expected $($surface.Count) match(es), found $($matches.Count)"
        }
        $old = $matches[0].Groups['v'].Value
        $rendered = Expand-OmegaSurfaceTemplate -Template $surface.Template -Facts $facts -Old $old
        if ($surface.Kind -eq 'Demote' -and $old -ne $facts.Version) {
            $previous = Expand-OmegaSurfaceTemplate -Template $surface.Previous -Facts $facts -Old $old
            if (-not $entry.Text.Contains($previous)) { $rendered = $rendered + "`n" + $previous }
        }
        $entry.Text = [regex]::Replace($entry.Text, $surface.Pattern, { param($m) $rendered }, $surface.Count)
        $report += [pscustomobject]@{ File = $surface.File; Kind = $surface.Kind; Count = $surface.Count; Old = $old; New = $facts.Version }
    }
    foreach ($file in ($byFile.Keys | Sort-Object)) {
        $entry = $byFile[$file]
        if ($Apply) {
            [System.IO.File]::WriteAllText($entry.Path, $entry.Text, [System.Text.UTF8Encoding]::new($entry.HasBom))
        }
        "{0,-45} {1}" -f $file, $(if ($Apply) { 'yazildi' } else { 'rapor (degisiklik yok)' })
    }
    "Surum: $($facts.Version) | Tarih: $($facts.ReleaseDate) | Baslik: $($facts.Title)"
    "Politika: $($facts.PolicyTotal) | Zincir: $($facts.ChainArrow) | Chrome: $($facts.ChromeTotal) | ADMX: $($facts.AdmxEntries) | Pester: $($facts.PesterTotal) ($($facts.TestFiles) dosya) | Workflow: $($facts.WorkflowCount)"
    return $report
}

#
# MAIN (runs only when the script is executed, not when dot-sourced)
#
if (-not $Library -and $MyInvocation.InvocationName -ne '.') {
    $repoRoot = Split-Path -Parent $PSScriptRoot
    Invoke-ProjectFactsSync -Root $repoRoot -Apply:$Apply -Refresh:$Refresh | Select-Object -Last 12
    if (-not $Apply) {
        Write-Host ''
        Write-Host 'Nothing written. Re-run with -Apply to update the surfaces.' -ForegroundColor Yellow
    }
}
