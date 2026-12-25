# Invariant: the double-click launcher stays a thin, honest shim. It finds the
# unified script beside itself (so a folder moved anywhere still works), quotes
# every path it builds (the repository lives under a path with spaces), prefers
# PowerShell 7, passes the execution policy as a launch flag only, elevates a
# real run but never a -WhatIf preview, forwards every argument untouched, and
# hands the script's own exit code back to the caller.
#
# What this file cannot see:
#   - The UAC consent itself. The elevation branch asks the shell to run this
#     same file as administrator; a test cannot answer the consent prompt, so
#     the branch is held statically here and verified by hand.
#   - Whether the elevated child's argument re-quoting survives every possible
#     argument. The runtime test below covers the ordinary flag/level case.
BeforeAll {
    . $PSScriptRoot\TestHelper.ps1
    $script:LauncherPath = Join-Path $ProjectRoot 'Brave-Omega\BraveOmega.bat'
    $script:LauncherText = [System.IO.File]::ReadAllText($script:LauncherPath)
    $script:LauncherBytes = [System.IO.File]::ReadAllBytes($script:LauncherPath)
}

Describe 'Launcher - file format' -Tag 'Unit' {
    It 'exists at the repository root' {
        $script:LauncherPath | Should -Exist
    }

    It 'is plain ASCII, so cmd.exe shows it correctly in an OEM console' {
        $nonAscii = @($script:LauncherBytes | Where-Object { $_ -gt 127 })
        $nonAscii | Should -BeNullOrEmpty -Because 'a batch file with non-ASCII text renders as mojibake under the console codepage, and the bilingual UI lives in the script, not here'
    }

    It 'uses CRLF everywhere, the line ending cmd.exe parses' {
        $text = $script:LauncherText
        ([regex]::Matches($text, '(?<!\r)\n')).Count | Should -Be 0 -Because 'a lone LF inside a batch file breaks labels and goto in cmd.exe'
        ([regex]::Matches($text, '\r(?!\n)')).Count | Should -Be 0 -Because 'a lone CR would split a line without ending it'
        $text | Should -Match '\r\n$' -Because '.gitattributes declares *.bat as eol=crlf, and a final line without a terminator is a line cmd.exe may not read'
    }
}

Describe 'Launcher - invocation contract' -Tag 'Unit' {
    It 'targets the unified script beside itself, which exists in this tree' {
        $script:LauncherText | Should -Match '%~dp0'
        $script:LauncherText | Should -Match ([regex]::Escape('BraveOmega.ps1'))
        (Join-Path $ProjectRoot 'Brave-Omega\BraveOmega.ps1') | Should -Exist
    }

    It 'quotes the interpreter and the script path' {
        $script:LauncherText | Should -Match ([regex]::Escape('"%OMEGA_PS%"'))
        $script:LauncherText | Should -Match ([regex]::Escape('"%OMEGA_SCRIPT%"')) -Because 'this repository lives under a path with spaces, so an unquoted path splits into two arguments'
    }

    It 'prefers PowerShell 7 and falls back to Windows PowerShell' {
        $script:LauncherText | Should -Match 'where pwsh'
        $script:LauncherText | Should -Match ([regex]::Escape('set "OMEGA_PS=powershell"'))
    }

    It 'passes the execution policy as a launch flag, never as a machine setting' {
        $script:LauncherText | Should -Match ([regex]::Escape('-NoProfile -ExecutionPolicy Bypass -File'))
        $script:LauncherText | Should -Not -Match 'Set-ExecutionPolicy' -Because 'a launcher must not change a persistent machine or user setting to run once'
    }

    It 'forwards every argument to the script' {
        $script:LauncherText | Should -Match ([regex]::Escape('"%OMEGA_SCRIPT%" %OMEGA_ARGS%'))
    }

    It 'returns the script exit code to the caller' {
        $script:LauncherText | Should -Match ([regex]::Escape('exit /b %OMEGA_RC%'))
        $script:LauncherText | Should -Match ([regex]::Escape('set "OMEGA_RC=%errorlevel%"'))
    }

    It 'elevates a write run and leaves a -WhatIf preview unelevated' {
        $script:LauncherText | Should -Match ([regex]::Escape('-Verb RunAs'))
        $script:LauncherText | Should -Match ([regex]::Escape('if defined OMEGA_PREVIEW goto :run')) -Because 'the script documents -WhatIf as a preview that needs no elevation'
        $script:LauncherText | Should -Match ([regex]::Escape('if /i "%~1"=="-whatif" set "OMEGA_PREVIEW=1"'))
    }

    It 'keeps the window open only when a double-click ran it' {
        $script:LauncherText | Should -Match ([regex]::Escape('if not defined OMEGA_ARGS pause')) -Because 'a pause in an argued run would hang the console that called it, including this suite'
    }
}

Describe 'Launcher - runtime' -Tag 'Integration' {
    # Windows PowerShell 5.1 has no $IsWindows automatic variable and ships
    # only on Windows; its Desktop edition therefore identifies a Windows host
    # just as $IsWindows does for PowerShell Core.
    It 'forwards arguments and returns the script exit code from a path with spaces' -Skip:(-not ($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows)) {
        $tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('Omega Launcher ' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $tmp -Force | Out-Null
        try {
            Copy-Item -LiteralPath $script:LauncherPath -Destination $tmp
            $stub = @'
param([switch]$WhatIf, [string]$Level, [string]$Language)
Write-Output ("WhatIf={0};Level={1};Language={2}" -f $WhatIf, $Level, $Language)
exit 7
'@
            Set-Content -LiteralPath (Join-Path $tmp 'BraveOmega.ps1') -Value $stub -Encoding ascii

            Push-Location $tmp
            try {
                # Relative name on purpose: cmd.exe resolves it in the current
                # directory, so the outer call needs no quoting while %~dp0
                # inside the launcher still expands to the spaced path.
                $output = & cmd.exe /c 'BraveOmega.bat -WhatIf -Level Strict -Language EN' 2>&1
                $rc = $LASTEXITCODE
            } finally {
                Pop-Location
            }

            $rc | Should -Be 7 -Because 'the launcher must hand the script exit code back, or a failing run looks successful to a caller'
            ($output -join "`n") | Should -Match 'WhatIf=True;Level=Strict;Language=EN'
        } finally {
            Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It 'fails loudly when the script is missing' -Skip:(-not ($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows)) {
        $tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('Omega Launcher ' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $tmp -Force | Out-Null
        try {
            Copy-Item -LiteralPath $script:LauncherPath -Destination $tmp

            Push-Location $tmp
            try {
                $output = & cmd.exe /c 'BraveOmega.bat -Language EN' 2>&1
                $rc = $LASTEXITCODE
            } finally {
                Pop-Location
            }

            $rc | Should -Be 1
            ($output -join "`n") | Should -Match 'BraveOmega\.ps1 not found'
        } finally {
            Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
