BeforeAll {
    . $PSScriptRoot\TestHelper.ps1
    $funcBlock = New-FunctionScriptBlock -ScriptPath $ScriptMain
    . $funcBlock
    # Detection reads the machine root first. Non-Windows runners leave
    # ProgramFiles unset, so supply one and let each test's mocks answer for
    # the filesystem; the original value is restored when the file finishes.
    $script:SavedProgramFiles = $env:ProgramFiles
    $env:ProgramFiles = '/mock/ProgramFiles'
}

AfterAll {
    $env:ProgramFiles = $script:SavedProgramFiles
}

Describe 'Brave release channel support' -Tag 'Unit' {

    It 'should name the three release channels from their vendor directories' {
        Get-BraveChannelName -Vendor 'BraveSoftware\Brave-Browser' | Should -BeExactly 'Stable'
        Get-BraveChannelName -Vendor 'BraveSoftware\Brave-Browser-Beta' | Should -BeExactly 'Beta'
        Get-BraveChannelName -Vendor 'BraveSoftware\Brave-Browser-Nightly' | Should -BeExactly 'Nightly'
    }

    It 'should detect every installed Brave channel, not only stable' {
        Mock Get-OmegaUserProfileList { return @() }
        Mock Test-Path { return $true }
        Mock Get-ChildItem { return @() }
        Mock Get-Item { return @{ VersionInfo = @{ ProductVersion = '154.1.96.59' } } }
        $channels = @(Get-BraveChannelList)
        @($channels | ForEach-Object { $_.Channel }) | Should -Be @('Stable', 'Beta', 'Nightly')
    }

    It 'should prefer stable when more than one channel is installed' {
        Mock Get-OmegaUserProfileList { return @() }
        Mock Test-Path { return $true }
        Mock Get-ChildItem { return @() }
        Mock Get-Item { return @{ VersionInfo = @{ ProductVersion = '154.1.96.59' } } }
        $version = Get-BraveVersion
        $version.Channel | Should -BeExactly 'Stable'
    }

    It 'should report Nightly when it is the only channel installed' {
        Mock Get-OmegaUserProfileList { return @() }
        Mock Test-Path {
            $candidate = if ($LiteralPath) { $LiteralPath } else { $Path }
            return ($candidate -like '*Brave-Browser-Nightly*')
        }
        Mock Get-ChildItem { return @() }
        Mock Get-Item { return @{ VersionInfo = @{ ProductVersion = '156.1.99.7' } } }
        $version = Get-BraveVersion
        $version.Channel | Should -BeExactly 'Nightly'
        $version.BraveVersion | Should -Be '1.99.7'
    }

    It 'should target the user-data root of every installed channel' {
        Mock Get-OmegaUserProfileList { return @() }
        Mock Test-Path { return $true }
        Mock Get-ChildItem { return @() }
        Mock Get-Item { return @{ VersionInfo = @{ ProductVersion = '154.1.96.59' } } }
        $targets = @(Get-BraveChannelHkcuTarget)
        $targets | Should -Be @(
            'HKCU:\Software\BraveSoftware\Brave-Browser',
            'HKCU:\Software\BraveSoftware\Brave-Browser-Beta',
            'HKCU:\Software\BraveSoftware\Brave-Browser-Nightly'
        )
    }

    It 'should build one hive target per profile and channel' {
        Mock Get-OmegaUserProfileList {
            return @([pscustomobject]@{ SID = 'S-1-5-21-9'; LocalPath = '/home/t'; Special = $false })
        }
        $hives = @(Get-OmegaLocalUserHive `
                -HkcuTarget 'HKCU:\Software\BraveSoftware\Brave-Browser' `
                -HkcuRoot 'HKCU:\Software\BraveSoftware' `
                -HkcuTargets @(
                    'HKCU:\Software\BraveSoftware\Brave-Browser',
                    'HKCU:\Software\BraveSoftware\Brave-Browser-Nightly'
                ))
        $hives.Count | Should -BeExactly 2
        $hives[1].HkcuTarget | Should -BeExactly 'Registry::HKEY_USERS\S-1-5-21-9\Software\BraveSoftware\Brave-Browser-Nightly'
        $hives[1].Label | Should -BeExactly 't (Nightly)'
    }

    It 'should route Brave HKCU writes through every detected channel' {
        $content = Get-Content -Path $ScriptMain -Raw
        $content -match 'Get-BraveChannelHkcuTarget -Installations \$OmegaInstalledChannels' | Should -Be $true
        $content -match 'Get-OmegaLocalUserHive -HkcuTarget \$HKCU_Target -HkcuRoot \$BrowserHkcuRoot -HkcuTargets \$HKCU_Targets' | Should -Be $true
    }
}
