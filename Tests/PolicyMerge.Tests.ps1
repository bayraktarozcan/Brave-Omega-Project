BeforeAll {
    . $PSScriptRoot\TestHelper.ps1
}

Describe "Policy Merge" -Tag "Unit" {
    It "should merge policies cumulatively across levels" {
        $LevelOrder = @("BraveOnly","Essential","Balanced","Advanced","Strict")
        $PolicyDefinitions = @{
            "BraveOnly" = @(@{Name="PolicyA";Value=1;Type="DWord"})
            "Essential" = @(@{Name="PolicyB";Value=0;Type="DWord"})
            "Balanced"  = @(@{Name="PolicyC";Value=2;Type="DWord"})
            "Advanced"  = @(@{Name="PolicyD";Value=2;Type="DWord"})
            "Strict"    = @(@{Name="PolicyE";Value=2;Type="DWord"})
        }
        $MergedPolicies = @{}
        foreach ($level in $LevelOrder[0..2]) {
            foreach ($p in $PolicyDefinitions[$level]) {
                $MergedPolicies[$p.Name] = $p
            }
        }
        $MergedPolicies.Count | Should -Be 3
        $MergedPolicies.ContainsKey("PolicyA") | Should -Be $true
        $MergedPolicies.ContainsKey("PolicyB") | Should -Be $true
        $MergedPolicies.ContainsKey("PolicyC") | Should -Be $true
    }

    It "later level should override earlier policy with same name" {
        $LevelOrder = @("BraveOnly","Essential")
        $PolicyDefinitions = @{
            "BraveOnly" = @(@{Name="SharedPolicy";Value=1;Type="DWord"})
            "Essential" = @(@{Name="SharedPolicy";Value=0;Type="DWord"})
        }
        $MergedPolicies = @{}
        foreach ($level in $LevelOrder[0..1]) {
            foreach ($p in $PolicyDefinitions[$level]) {
                $MergedPolicies[$p.Name] = $p
            }
        }
        $MergedPolicies["SharedPolicy"].Value | Should -Be 0
    }

    It "Strict level should contain all policies" {
        $LevelOrder = @("BraveOnly","Essential","Balanced","Advanced","Strict")
        $PolicyDefinitions = @{
            "BraveOnly" = @(@{Name="A";Value=1;Type="DWord"})
            "Essential" = @(@{Name="B";Value=0;Type="DWord"})
            "Balanced"  = @(@{Name="C";Value=2;Type="DWord"})
            "Advanced"  = @(@{Name="D";Value=2;Type="DWord"})
            "Strict"    = @(@{Name="E";Value=2;Type="DWord"})
        }
        $MergedPolicies = @{}
        foreach ($level in $LevelOrder) {
            foreach ($p in $PolicyDefinitions[$level]) {
                $MergedPolicies[$p.Name] = $p
            }
        }
        $MergedPolicies.Count | Should -Be 5
    }

    It "should produce 246 unique policies after cumulative merge from data layer" {
        $LevelOrder = Get-OmegaLevelOrder -ScriptPath $ScriptMain
        $MergedPolicies = @{}
        foreach ($tier in $LevelOrder) {
            foreach ($p in (Get-OmegaTierPolicies -Level $tier -ScriptPath $ScriptMain)) {
                $MergedPolicies[$p.name] = $tier
            }
        }
        $MergedPolicies.Count | Should -BeExactly 246
    }

    It "DownloadRestrictions should use the requested Essential and Strict values" {
        $essential = Get-OmegaTierPolicies -Level "Essential" -ScriptPath $ScriptMain
        $balanced  = Get-OmegaTierPolicies -Level "Balanced" -ScriptPath $ScriptMain
        $advanced  = Get-OmegaTierPolicies -Level "Advanced" -ScriptPath $ScriptMain
        $strict    = Get-OmegaTierPolicies -Level "Strict" -ScriptPath $ScriptMain
        $dl = $essential | Where-Object { $_.name -eq "DownloadRestrictions" }
        $dl -ne $null | Should -Be $true
        [int]$dl.value | Should -Be 4
        [int]($strict | Where-Object { $_.name -eq "DownloadRestrictions" }).value | Should -Be 1

        $balanced.name -contains "DownloadRestrictions" | Should -Be $false
        $advanced.name -contains "DownloadRestrictions" | Should -Be $false

        $balanced.name -contains "DisableSafeBrowsingProceedAnyway" | Should -Be $true
        $strict.name   -contains "DisableSafeBrowsingProceedAnyway" | Should -Be $false
    }

    It "should keep JavaScript, download scanning, DNS, and protected-content declarations exact across tier inheritance" {
        $braveOnly = Get-OmegaTierPolicies -Level "BraveOnly" -ScriptPath $ScriptMain
        $essential = Get-OmegaTierPolicies -Level "Essential" -ScriptPath $ScriptMain
        $balanced  = Get-OmegaTierPolicies -Level "Balanced" -ScriptPath $ScriptMain
        $advanced  = Get-OmegaTierPolicies -Level "Advanced" -ScriptPath $ScriptMain
        $strict    = Get-OmegaTierPolicies -Level "Strict" -ScriptPath $ScriptMain
        $profileByTier = @{ Balanced = $balanced; Advanced = $advanced; Strict = $strict }

        $effectiveByTier = @{}
        $effectivePolicies = @{}
        foreach ($policy in $braveOnly) {
            $effectivePolicies[[string]$policy.name] = $policy
        }
        foreach ($tier in @('Essential', 'Balanced', 'Advanced', 'Strict')) {
            foreach ($policy in (Get-OmegaTierPolicies -Level $tier -ScriptPath $ScriptMain)) {
                $effectivePolicies[[string]$policy.name] = $policy
            }
            $effectiveByTier[$tier] = @{} + $effectivePolicies
            $revocationPolicy = $effectiveByTier[$tier]['EnableOnlineRevocationChecks']
            $revocationPolicy | Should -Not -BeNullOrEmpty -Because "$tier inherits the Essential revocation policy"
            [int]$revocationPolicy.value | Should -BeExactly 0
        }

        [int]($essential | Where-Object { $_.name -eq "ProtectedContentIdentifiersAllowed" }).value | Should -Be 1
        [int]($strict    | Where-Object { $_.name -eq "ProtectedContentIdentifiersAllowed" }).value | Should -Be 0

        @($braveOnly | Where-Object { $_.name -eq 'IncognitoModeAvailability' }).Count | Should -BeExactly 0
        [int]($essential | Where-Object { $_.name -eq 'IncognitoModeAvailability' }).value | Should -Be 0
        foreach ($tier in @('Balanced', 'Advanced')) {
            @((Get-OmegaTierPolicies -Level $tier -ScriptPath $ScriptMain) |
                Where-Object { $_.name -eq 'IncognitoModeAvailability' }).Count | Should -BeExactly 0
            [int]$effectiveByTier[$tier]['IncognitoModeAvailability'].value | Should -Be 0
        }
        [int]($strict | Where-Object { $_.name -eq 'IncognitoModeAvailability' }).value | Should -Be 1
        [int]$effectiveByTier['Strict']['IncognitoModeAvailability'].value | Should -Be 1

        [int]($essential | Where-Object { $_.name -eq 'DefaultClipboardSetting' }).value | Should -Be 2
        @($strict | Where-Object { $_.name -eq 'DefaultClipboardSetting' }).Count | Should -BeExactly 0
        foreach ($tier in @('Essential', 'Balanced', 'Advanced', 'Strict')) {
            [int]$effectiveByTier[$tier]['DefaultClipboardSetting'].value | Should -Be 2
        }
        foreach ($tier in @('Essential', 'Balanced', 'Advanced')) {
            [int]$effectiveByTier[$tier]['DownloadRestrictions'].value | Should -Be 4
        }
        [int]$effectiveByTier['Strict']['DownloadRestrictions'].value | Should -Be 1

        @($braveOnly | Where-Object { $_.name -in @(
            'SafeBrowsingProtectionLevel', 'PasswordProtectionWarningTrigger', 'NotificationsAllowedForUrls'
        ) }).Count | Should -BeExactly 0
        [int]($essential | Where-Object { $_.name -eq 'SafeBrowsingProtectionLevel' }).value | Should -Be 1
        [int]($essential | Where-Object { $_.name -eq 'PasswordProtectionWarningTrigger' }).value | Should -Be 1
        @($essential | Where-Object { $_.name -eq 'NotificationsAllowedForUrls' }).Count | Should -BeExactly 1
        [int]$effectiveByTier['Strict']['SafeBrowsingProtectionLevel'].value | Should -Be 1
        [int]$effectiveByTier['Strict']['PasswordProtectionWarningTrigger'].value | Should -Be 1
        @($effectiveByTier['Essential']['NotificationsAllowedForUrls'].value) | Should -BeExactly @(
            'https://web.whatsapp.com', 'https://outlook.live.com', 'https://outlook.office.com'
        )
        @($effectiveByTier['Strict']['NotificationsAllowedForUrls'].value).Count | Should -BeExactly 0

        @($braveOnly | Where-Object { $_.name -eq "SafeBrowsingDeepScanningEnabled" }).Count | Should -BeExactly 0
        [int]($essential | Where-Object { $_.name -eq "SafeBrowsingDeepScanningEnabled" }).value | Should -Be 0
        foreach ($tier in 'Balanced', 'Advanced', 'Strict') {
            $profile = $profileByTier[$tier]
            @($profile | Where-Object { $_.name -eq "SafeBrowsingDeepScanningEnabled" }).Count | Should -BeExactly 0
            [int]$effectiveByTier[$tier]['SafeBrowsingDeepScanningEnabled'].value | Should -Be 0
        }

        [int]($advanced | Where-Object { $_.name -eq "DefaultJavaScriptSetting" }).value | Should -Be 1
        @($strict | Where-Object { $_.name -eq "DefaultJavaScriptSetting" }).Count | Should -BeExactly 0
        [int]$effectiveByTier['Advanced']['DefaultJavaScriptSetting'].value | Should -Be 1
        [int]$effectiveByTier['Strict']['DefaultJavaScriptSetting'].value | Should -Be 1

        @($braveOnly | Where-Object { $_.name -eq "BuiltInDnsClientEnabled" }).Count | Should -BeExactly 0
        @($essential | Where-Object { $_.name -eq "BuiltInDnsClientEnabled" }).Count | Should -BeExactly 0
        ($balanced | Where-Object { $_.name -eq "DnsOverHttpsMode" }).value | Should -BeExactly "automatic"
        [int]($balanced | Where-Object { $_.name -eq "BuiltInDnsClientEnabled" }).value | Should -Be 1
        [int]($balanced | Where-Object { $_.name -eq "QuicAllowed" }).value | Should -Be 1

        ($advanced | Where-Object { $_.name -eq "DnsOverHttpsMode" }).value | Should -BeExactly "off"
        @($advanced | Where-Object { $_.name -eq "BuiltInDnsClientEnabled" }).Count | Should -BeExactly 0
        [int]$effectiveByTier['Advanced']['BuiltInDnsClientEnabled'].value | Should -Be 1

        ($strict | Where-Object { $_.name -eq "DnsOverHttpsMode" }).value | Should -BeExactly "secure"
        @($strict | Where-Object { $_.name -eq "BuiltInDnsClientEnabled" }).Count | Should -BeExactly 0
        $strictBuiltInDns = $effectiveByTier['Strict']['BuiltInDnsClientEnabled']
        $strictBuiltInDns | Should -Not -BeNullOrEmpty -Because 'Strict inherits the Balanced DNS client policy'
        [int]$strictBuiltInDns.value | Should -Be 1
        ($strict | Where-Object { $_.name -eq "DnsOverHttpsTemplates" }).value | Should -BeExactly "https://one.one.one.one/dns-query https://dns.quad9.net/dns-query"
    }
}
