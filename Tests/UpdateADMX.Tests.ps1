# Invariant: the ADMX refresh trusts nothing it has not verified. The vendor
# stamp is the single version source, a download counts only after its SHA-256
# matches a well-formed published digest, and the documented policy removals are
# re-applied deterministically - an ambiguous match is refused, never guessed.
#
# What this check cannot see:
#   - Whether Brave's published template actually contains what the stamp says.
#     That needs the real download; here the network is out of scope.
#   - Whether a policy removal is still justified in the current Brave build.
#     That is a human re-verification against Wiki/Rejected-Policies.md.
BeforeAll {
    . $PSScriptRoot\TestHelper.ps1
    . (Join-Path $ProjectRoot 'Scripts\Update-ADMX.ps1')

    $script:Fixture = @"
<policyDefinitions>
  <policies>
    <policy class="Both" name="KeepMe"><parentCategory ref="BraveSoftware"/></policy>
    <policy class="Both" name="BraveLocalAIEnabled">
      <enabledValue><decimal value="1"/></enabledValue>
    </policy>
    <policy class="Both" name="PsstEnabled"><enabledValue><decimal value="1"/></enabledValue></policy>
    <policy class="Both" name="SafeBrowsingExtendedReportingEnabled"><enabledValue><decimal value="1"/></enabledValue></policy>
  </policies>
</policyDefinitions>
"@
}

Describe "ADMX refresh helpers" -Tag "Unit" {

    It "reads the vendor stamp from the ADMX comment and keeps it out of prose" {
        Get-OmegaAdmxStamp -Xml '<!--brave version: 160.1.104.1-->' | Should -BeExactly '160.1.104.1'

        # The stamp has exactly one owner: the vendored ADMX files. Current-state
        # prose points at ADMX/Brave.admx instead of repeating a value that goes
        # stale on the next refresh, because the refresh updates the files and
        # not the sentences around them. Historical changelog entries are exempt.
        foreach ($relative in 'ADMX/ADMX-Validate.ps1', 'Scripts/Update-ADMX.ps1') {
            $text = Get-Content -LiteralPath (Join-Path $ProjectRoot $relative) -Raw
            foreach ($pattern in '\bstamp\s+\d+\.\d+\.\d+\.\d+', 'brave version:\s*\d+\.\d+\.\d+\.\d+') {
                $text | Should -Not -Match $pattern -Because "$relative must not carry a second copy of the vendor stamp"
            }
        }
    }

    It "refuses an ADMX without a vendor stamp" {
        { Get-OmegaAdmxStamp -Xml '<policyDefinitions></policyDefinitions>' } | Should -Throw
    }

    It "normalizes vendor CRLF to LF and nothing else" {
        $text = "a`r`nb`rc`nd"
        Convert-OmegaVendorText -Text $text | Should -BeExactly "a`nb`nc`nd"
    }

    It "removes exactly the documented policies and keeps the rest" {
        $result = Remove-OmegaAdmxPolicies -Xml $script:Fixture
        @($result.Removed | Sort-Object) | Should -BeExactly @('SafeBrowsingExtendedReportingEnabled')
        @($result.Missing).Count | Should -BeExactly 0
        $result.Xml -match 'name="KeepMe"' | Should -Be $true
        foreach ($kept in 'PsstEnabled', 'BraveLocalAIEnabled') {
            $result.Xml -match ('name="' + $kept + '"') | Should -Be $true -Because "Brave honors it and it is applied at Essential, so the refresh must keep it"
        }
        foreach ($name in $result.Removed) {
            $result.Xml -match ('name="' + $name + '"') | Should -Be $false
        }
    }

    It "refuses an ambiguous duplicate instead of guessing" {
        $dup = $script:Fixture.Replace(
            '<policy class="Both" name="SafeBrowsingExtendedReportingEnabled">',
            '<policy class="Both" name="SafeBrowsingExtendedReportingEnabled"></policy>
    <policy class="Both" name="SafeBrowsingExtendedReportingEnabled">'
        )
        { Remove-OmegaAdmxPolicies -Xml $dup } | Should -Throw
    }

    It "reports a documented removal that upstream no longer ships" {
        $result = Remove-OmegaAdmxPolicies -Xml $script:Fixture -PolicyNames @('PsstEnabled', 'NotThereAnymore')
        $result.Missing | Should -BeExactly 'NotThereAnymore'
        $result.Removed | Should -BeExactly 'PsstEnabled'
    }

    It "records the rationale next to the new stamp" {
        $xml = "<policyDefinitions>`n  <!--brave version: 160.1.104.1-->`n  <resources/>`n</policyDefinitions>"
        $updated = Set-OmegaAdmxHeaderComment -Xml $xml -Stamp '160.1.104.1'
        $updated | Should -Match 'upstream 160\.1\.104\.1 template'
        $updated | Should -Match 'Wiki/Rejected-Policies\.md'
        $updated | Should -Match '<!--brave version: 160\.1\.104\.1-->'
    }

    It "refuses an empty published checksum" {
        { Test-OmegaSha256 -Expected '' -Actual ('a' * 64) } | Should -Throw
    }

    It "compares SHA-256 digests case-insensitively and rejects a mismatch" {
        $digest = '4dde516985a72a515534c8d4f1a1cf4dc17b78d68093e5557a2d2aa16ecc5bae'
        Test-OmegaSha256 -Expected $digest.ToUpperInvariant() -Actual $digest | Should -Be $true
        Test-OmegaSha256 -Expected $digest -Actual ('0' * 64) | Should -Be $false
    }
}
