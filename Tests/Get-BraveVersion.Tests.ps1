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

Describe "Get-BraveVersion" -Tag "Unit" {
    It "should detect Brave from ProgramFiles path" {
        Mock Test-Path { return $true }
        Mock Get-Item { return @{VersionInfo = @{ProductVersion = "150.1.70.99"}} }
        $version = Get-BraveVersion
        $version | Should -Not -BeNullOrEmpty
        $version.BraveVersion | Should -Be "1.70.99"
    }

    It "should return null when Brave is not installed" {
        Mock Test-Path { return $false }
        $version = Get-BraveVersion
        $version | Should -BeNullOrEmpty
    }

    It "should match expected version format" {
        Mock Test-Path { return $true }
        Mock Get-Item { return @{VersionInfo = @{ProductVersion = "154.1.96.59"}} }
        $version = Get-BraveVersion
        $version.BraveVersion | Should -Be "1.96.59"
    }
}
