# Invariant: the facts renderer never invents a fact and never silently skips a
# surface. Every value it renders is computed from the tree, every declared
# surface names a real file, and the version it reports is the one the shipped
# script declares - not a copy typed here.
#
# What this check cannot see:
#   - Whether a rendered sentence still reads correctly in context. It compares
#     tokens, not meaning; the release gate and a human read cover that.
#   - Whether a surface the table does not name has drifted. That is what the
#     VersionParity and DocCounts guards are for.
BeforeAll {
    . $PSScriptRoot\TestHelper.ps1
    . (Join-Path $ProjectRoot 'Scripts\Sync-ProjectFacts.ps1')
    $script:Facts = Get-ProjectFacts -Root $ProjectRoot
}

Describe "Project facts" -Tag "Unit" {

    It "normalizes a three-part version to four parts" {
        Get-OmegaFourPartVersion 'v2.1.6' | Should -BeExactly 'v2.1.6.0'
        Get-OmegaFourPartVersion 'v3.4.0.0' | Should -BeExactly 'v3.4.0.0'
        Get-OmegaFourPartVersion 'not-a-version' | Should -BeNullOrEmpty
    }

    It "computes the version from the script and the date from the changelog" {
        $declared = [regex]::Match(
            (Get-Content -LiteralPath $ScriptMain -Raw),
            '\$ScriptVersion\s*=\s*"(v\d+\.\d+\.\d+\.\d+)"'
        ).Groups[1].Value
        $script:Facts.Version | Should -BeExactly $declared
        $script:Facts.ReleaseDate | Should -Match '^\d{4}-\d{2}-\d{2}$'
    }

    It "agrees with the checked-in enterprise catalog" {
        $catalog = Get-Content -LiteralPath (Join-Path $ProjectRoot 'Enterprise\levels.json') -Raw | ConvertFrom-Json
        $catalog.scriptVersion | Should -BeExactly $script:Facts.Version
        $script:Facts.PolicyTotal | Should -BeExactly $catalog.cumulativeTotals.Strict
        $script:Facts.Chain.Count | Should -BeExactly 5
        $script:Facts.Chain[-1] | Should -BeExactly $script:Facts.PolicyTotal
        $admxDocument = [xml](Get-Content -LiteralPath (Join-Path $ProjectRoot 'ADMX\Brave.admx') -Raw)
        $script:Facts.AdmxEntries | Should -BeExactly @($admxDocument.policyDefinitions.policies.policy).Count
    }

    It "expands every declared placeholder" {
        $rendered = Expand-OmegaSurfaceTemplate -Template '{VERSION} {DATE} {OLD} {CHAIN_ARROW} {PESTER_TOTAL}' -Facts $script:Facts -Old 'v0.0.0.1'
        $rendered | Should -BeExactly ('{0} {1} v0.0.0.1 {2} {3}' -f $script:Facts.Version, $script:Facts.ReleaseDate, $script:Facts.ChainArrow, $script:Facts.PesterTotal)
        $rendered | Should -Not -Match '\{'
    }

    It "declares no surface for a file that does not exist" {
        foreach ($surface in (Get-OmegaFactsSurfaces)) {
            Test-Path -LiteralPath (Join-Path $ProjectRoot $surface.File) |
                Should -BeTrue -Because "$($surface.File) is declared as a surface and a stale declaration would hide the drift it was meant to catch"
        }
    }
}
