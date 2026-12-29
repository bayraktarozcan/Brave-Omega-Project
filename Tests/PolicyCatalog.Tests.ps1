BeforeAll {
    . $PSScriptRoot\TestHelper.ps1
    . (Join-Path $ProjectRoot 'Scripts\Export-PolicyCatalog.ps1')

    $script:Definitions = Get-OmegaPolicyDefinitions -ScriptPath $ScriptMain
    $script:Cumulative   = Get-OmegaCumulativePolicySets -Definitions $script:Definitions
    $script:Order        = Get-OmegaLevelOrder
}

Describe "Policy Definitions Loading" -Tag "Unit" {
    It "extracts definitions for all 5 tiers from unified script" {
        $script:Definitions.Keys.Count | Should -BeExactly 5
    }

    It "has the expected incremental policy counts" {
        $expected = @{
            'BraveOnly' = 22
            'Essential' = 68
            'Balanced'  = 54
            'Advanced'  = 76
            'Strict'    = 41
        }
        foreach ($tier in $script:Order) {
            @($script:Definitions[$tier]).Count | Should -BeExactly $expected[$tier]
        }
    }

    It "only uses supported policy types" {
        foreach ($tier in $script:Order) {
            foreach ($policy in $script:Definitions[$tier]) {
                $policy['Type'] | Should -BeIn @('DWord', 'String', 'MultiString', 'ExpandString')
            }
        }
    }
}

Describe "Cumulative Merge" -Tag "Unit" {
    It "grows cumulative totals to 247 unique policies and documents the tier chain" {
        $expected = @{
            'BraveOnly' = 22
            'Essential' = 90
            'Balanced'  = 144
            'Advanced'  = 215
            'Strict'    = 247
        }
        foreach ($tier in $script:Order) {
            $script:Cumulative[$tier].Count | Should -BeExactly $expected[$tier]
        }

        $network = @($script:Definitions['Essential']) | Where-Object { $_.Name -eq 'NetworkPredictionOptions' }
        @($network).Count | Should -BeExactly 0
        foreach ($tier in @('Balanced', 'Advanced', 'Strict')) {
            $entry = $script:Cumulative[$tier]['NetworkPredictionOptions']
            $entry | Should -Not -BeNullOrEmpty
            [int]$entry.Value | Should -BeExactly 2
        }

        $catalogPath = Join-Path (Split-Path -Parent $ScriptMain) 'Docs\Policy-Catalog.md'
        $pattern = '^### .+ — (\d+) (?:policies|politika)(?: \(\+(\d+) = (\d+) (?:cumulative|kümülatif)\))?$'
        $headings = @(
            Get-Content -LiteralPath $catalogPath -Encoding UTF8 | Where-Object { $_ -match $pattern }
        )
        $headings.Count | Should -BeExactly (2 * $script:Order.Count)

        for ($half = 0; $half -lt 2; $half++) {
            for ($index = 0; $index -lt $script:Order.Count; $index++) {
                $tier = $script:Order[$index]
                $heading = [regex]::Match($headings[$half * $script:Order.Count + $index], $pattern)
                $heading.Success | Should -Be $true
                [int]$heading.Groups[1].Value | Should -BeExactly @($script:Definitions[$tier]).Count
                if ($tier -eq 'BraveOnly') {
                    $heading.Groups[3].Success | Should -Be $false
                    continue
                }
                $heading.Groups[2].Success | Should -Be $true
                $heading.Groups[3].Success | Should -Be $true
                [int]$heading.Groups[2].Value | Should -BeExactly @($script:Definitions[$tier]).Count
                [int]$heading.Groups[3].Value | Should -BeExactly $script:Cumulative[$tier].Count
            }
        }

        # The catalog lists each policy at its first declaring tier. Later
        # cumulative overrides must not replace that row's source value.
        $catalogText = Get-Content -LiteralPath $catalogPath -Raw -Encoding UTF8
        $dwordRows = [regex]::Matches(
            $catalogText,
            '(?m)^\|\s*\d+\s*\|\s*`([^`]+)`\s*\|\s*DWord\s*\|\s*`(\d+)`\s*\|'
        )
        @($dwordRows).Count | Should -BeGreaterThan 0
        foreach ($row in $dwordRows) {
            $policyName = $row.Groups[1].Value
            $sourceEntry = $null
            foreach ($tier in $script:Order) {
                $sourceEntry = @($script:Definitions[$tier] |
                    Where-Object { $_.Name -ceq $policyName } | Select-Object -First 1)
                if ($sourceEntry.Count -gt 0) { break }
            }
            $sourceEntry | Should -Not -BeNullOrEmpty
            [int]$row.Groups[2].Value | Should -BeExactly ([int]$sourceEntry.Value)
        }

        $expectedAllowed = @(
            'https://mail.google.com',
            'https://outlook.live.com',
            'https://outlook.office.com',
            'https://mail.proton.me',
            'https://mail.yahoo.com',
            'https://www.icloud.com',
            'https://app.fastmail.com',
            'https://mail.zoho.com',
            'https://web.whatsapp.com'
        )
        foreach ($tier in @('Essential', 'Balanced')) {
            $entry = $script:Cumulative[$tier]['NotificationsAllowedForUrls']
            $entry | Should -Not -BeNullOrEmpty
            @($entry.Value) | Should -BeExactly $expectedAllowed
        }
        @($script:Cumulative['Advanced']['NotificationsAllowedForUrls'].Value) | Should -BeExactly @(
            'https://web.whatsapp.com',
            'https://outlook.live.com',
            'https://outlook.office.com'
        )
        @($script:Cumulative['Strict']['NotificationsAllowedForUrls'].Value) |
            Should -BeExactly @('https://web.whatsapp.com')

        foreach ($name in @('AudioCaptureAllowedUrls', 'VideoCaptureAllowedUrls', 'ScreenCaptureAllowedByOrigins')) {
            @($script:Cumulative['Advanced'][$name].Value).Count | Should -BeExactly 0
            @($script:Cumulative['Strict'][$name].Value) | Should -BeExactly @('https://web.whatsapp.com')
        }
    }

    It "each tier is a superset of the previous tier" {
        for ($i = 1; $i -lt $script:Order.Count; $i++) {
            foreach ($name in $script:Cumulative[$script:Order[$i - 1]].Keys) {
                $script:Cumulative[$script:Order[$i]].ContainsKey($name) | Should -Be $true
            }
        }
    }

    It "later tiers override earlier values for shared names" {
        $defs = @{
            'BraveOnly' = @(@{Name='Shared'; Value=1; Type='DWord'})
            'Essential' = @(@{Name='Shared'; Value=0; Type='DWord'})
        }
        $cum = Get-OmegaCumulativePolicySets -Definitions $defs
        $cum['Essential']['Shared'].Value | Should -BeExactly 0
    }
}

Describe "Value Serialization" -Tag "Unit" {
    It "converts DWord to its decimal string" {
        $value = Convert-OmegaPolicyToOneLineStreamValue -Policy @{Name='X'; Value=1; Type='DWord'}
        $value | Should -BeExactly '1'
    }

    It "keeps scalar String values unchanged" {
        $value = Convert-OmegaPolicyToOneLineStreamValue -Policy @{Name='X'; Value='automatic'; Type='String'}
        $value | Should -BeExactly 'automatic'
    }

    It "serializes array String values as compressed JSON" {
        $value = Convert-OmegaPolicyToOneLineStreamValue -Policy @{Name='X'; Value=@('a', 'b'); Type='String'}
        $value | Should -BeExactly '["a","b"]'
    }

    It "escapes backslashes and double quotes for reg files" {
        ConvertTo-OmegaRegEscapedValue -Text 'a\b "c"' | Should -BeExactly 'a\\b \"c\"'
    }
}

Describe "Reg Content" -Tag "Unit" {
    BeforeAll {
        $script:StrictReg = ConvertTo-OmegaRegContent -PolicySet $script:Cumulative['Strict']
    }

    It "starts with the version header and uses CRLF line endings" {
        $script:StrictReg -match '^Windows Registry Editor Version 5\.00\r\n\r\n' | Should -Be $true
    }

    It "uses no bare LF line endings" {
        $script:StrictReg -match "(?<!\r)\n" | Should -Be $false
    }

    It "contains the Brave base registry key" {
        $script:StrictReg -match '\[HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\BraveSoftware\\Brave\]' | Should -Be $true
    }

    It "writes every DWord as an 8-digit lowercase hex dword value" {
        $dwordCount = @($script:Cumulative['Strict'].Values | Where-Object { $_['Type'] -eq 'DWord' }).Count
        $dwordMatches = [regex]::Matches($script:StrictReg, '=dword:[0-9a-f]{8}')
        $dwordMatches.Count | Should -BeExactly $dwordCount
    }

    It "writes every populated MultiString as a subkey with numbered values" {
        $multiPolicies = @($script:Cumulative['Strict'].Values | Where-Object {
            $_['Type'] -eq 'MultiString' -and @($_['Value']).Count -gt 0
        })
        foreach ($policy in $multiPolicies) {
            $name = $policy['Name']
            $subkey = '\[HKEY_LOCAL_MACHINE\\SOFTWARE\\Policies\\BraveSoftware\\Brave\\' +
                      [regex]::Escape($name) + '\]'
            $script:StrictReg -match $subkey | Should -Be $true

            $start = $script:StrictReg.IndexOf("[$('HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave\' + $name)]")
            $deleteStart = $script:StrictReg.IndexOf("[-$('HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave\' + $name)]")
            $deleteStart | Should -BeGreaterOrEqual 0
            $deleteStart | Should -BeLessThan $start
            $next = $script:StrictReg.IndexOf('[HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave]', $start + 1)
            $end = [regex]::Match($script:StrictReg.Substring($start + 1), '\r?\n\[HKEY_LOCAL_MACHINE')
            $section = if ($end.Success) {
                $script:StrictReg.Substring($start, $end.Index + 1)
            } else {
                $script:StrictReg.Substring($start)
            }
            ([regex]::Matches($section, '^"\d+"="', [System.Text.RegularExpressions.RegexOptions]::Multiline)).Count |
                Should -BeExactly @($policy['Value']).Count
        }
    }

    It "writes an empty MultiString as an empty subkey" {
        $name = 'SameOriginTabCaptureAllowedByOrigins'
        $start = $script:StrictReg.IndexOf("[$('HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave\' + $name)]")
        $start | Should -BeGreaterOrEqual 0
        $deleteStart = $script:StrictReg.IndexOf("[-$('HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave\' + $name)]")
        $deleteStart | Should -BeGreaterOrEqual 0
        $deleteStart | Should -BeLessThan $start
        $section = $script:StrictReg.Substring($start + 1)
        $end = [regex]::Match($section, '^\[', [System.Text.RegularExpressions.RegexOptions]::Multiline)
        $body = if ($end.Success) { $section.Substring(0, $end.Index) } else { $section }
        $body -match '"1"=' | Should -Be $false
    }

    It "keeps all generated text ASCII-safe" {
        $script:StrictReg -cmatch '[^\x00-\x7F]' | Should -Be $false
    }
}

Describe "Levels Json" -Tag "Unit" {
    BeforeAll {
        $script:Json = New-OmegaLevelsJson `
            -Definitions $script:Definitions `
            -Cumulative $script:Cumulative `
            -SourceScript $ScriptMain `
            -ScriptVersion (Get-OmegaScriptVersion -ScriptPath $ScriptMain) `
            -GeneratedAtUtc (Get-Date)
        $script:JsonText = ($script:Json | ConvertTo-Json -Depth 10)
    }

    It "exposes catalog metadata" {
        $script:Json.generatedBy        | Should -BeExactly 'Scripts/Export-PolicyCatalog.ps1'
        $script:Json.sourceScript       | Should -BeExactly 'Brave-Omega\BraveOmega.ps1'
        [System.IO.Path]::IsPathRooted($script:Json.sourceScript) | Should -Be $false
        $script:Json.scriptVersion      | Should -Match '^v\d+\.\d+\.\d+\.\d+$'
        $script:Json.registryTargetHklm | Should -BeExactly 'HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave'
        $script:Json.registryTargetPs   | Should -BeExactly 'HKLM:\SOFTWARE\Policies\BraveSoftware\Brave'
    }

    It "lists levels in canonical order" {
        @($script:Json.levelOrder) | Should -BeExactly @('BraveOnly', 'Essential', 'Balanced', 'Advanced', 'Strict')
    }

    It "reports matching incremental and cumulative totals" {
        $incremental = @{ 'BraveOnly'=22; 'Essential'=68; 'Balanced'=54; 'Advanced'=76; 'Strict'=41 }
        $cumulative  = @{ 'BraveOnly'=22; 'Essential'=90; 'Balanced'=144; 'Advanced'=215; 'Strict'=247 }
        foreach ($tier in $script:Order) {
            $script:Json.perLevelIncremental.$tier | Should -BeExactly $incremental[$tier]
            $script:Json.cumulativeTotals.$tier    | Should -BeExactly $cumulative[$tier]
        }
    }

    It "each tier lists policies sorted by name and dedicated to the tier" {
        foreach ($tier in $script:Order) {
            $level = $script:Json.levels.$tier
            $names = @($level.policies | ForEach-Object { $_.name })
            $names.Count | Should -BeExactly $level.policyCount
            $level.policyCount | Should -BeExactly $level.cumulativeCount
            $sorted = @($names | Sort-Object)
            ($names -join '|') | Should -BeExactly ($sorted -join '|')
            @($names | Sort-Object -Unique).Count | Should -BeExactly $names.Count
        }
    }

    It "serializes MultiString values as arrays, never null" {
        foreach ($tier in $script:Order) {
            foreach ($policy in $script:Json.levels.$tier.policies) {
                if ($policy.type -eq 'MultiString') {
                    $policy.value -is [System.Array] | Should -Be $true
                    $null -eq $policy.value | Should -Be $false
                }
            }
        }
    }

    It "serializes strict origin exceptions as explicit WhatsApp-only arrays" {
        $screenCapture = $script:Json.levels.Strict.policies |
            Where-Object { $_.name -eq 'ScreenCaptureAllowedByOrigins' }
        @($screenCapture.value) | Should -BeExactly @('https://web.whatsapp.com')
    }

    It "contains no empty-object or null value stubs" {
        $script:JsonText -match '"value":\s*\{\}' | Should -Be $false
        $script:JsonText -match '"value":\s*null' | Should -Be $false
    }
}

Describe "Full Export" -Tag "Integration" {
    BeforeAll {
        $script:OutDir = Join-Path ([System.IO.Path]::GetTempPath()) ('OmegaCatalog_' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $script:OutDir -Force | Out-Null
        $script:Summary = Export-OmegaPolicyCatalog -ScriptPath $ScriptMain -OutputDir $script:OutDir
    }

    AfterAll {
        Remove-Item -Path $script:OutDir -Recurse -Force -ErrorAction SilentlyContinue
    }

    It "writes levels.json and one reg file per tier" {
        $script:Summary.Files.Count | Should -BeExactly 6
        Join-Path $script:OutDir 'levels.json' | Should -Exist
        foreach ($tier in $script:Order) {
            Join-Path $script:OutDir "$tier.reg" | Should -Exist
        }
    }

    It "writes UTF-8 without BOM and keeps the repo untouched" {
        foreach ($filePath in $script:Summary.Files) {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $emptyBom = ($bytes.Length -ge 3) -and
                        ($bytes[0] -eq 0xEF) -and ($bytes[1] -eq 0xBB) -and ($bytes[2] -eq 0xBF)
            $emptyBom | Should -Be $false
            ($bytes | Where-Object { $_ -gt 0x7F }).Count | Should -BeExactly 0
        }

        $jsonPath = Join-Path $script:OutDir 'levels.json'
        $jsonText = [System.Text.Encoding]::UTF8.GetString([System.IO.File]::ReadAllBytes($jsonPath))
        $jsonText.Contains("`r") | Should -BeFalse -Because '.gitattributes declares LF for JSON files'
        $jsonText.EndsWith("`n") | Should -BeTrue
    }

    It "produces a parseable, consistent levels.json" {
        $catalog = Get-Content -Path (Join-Path $script:OutDir 'levels.json') -Raw | ConvertFrom-Json
        $catalog.generatedBy  | Should -BeExactly 'Scripts/Export-PolicyCatalog.ps1'
        $catalog.scriptVersion | Should -Match '^v\d+\.\d+\.\d+\.\d+$'
        $catalog.cumulativeTotals.Strict | Should -BeExactly 247
        @($catalog.levels.Strict.policies).Count | Should -BeExactly 247
    }

    It "fails loudly when expected counts are out of date" {
        { Export-OmegaPolicyCatalog -ScriptPath $ScriptMain -OutputDir $script:OutDir `
            -ExpectedCounts @{ 'Strict' = 999 } } | Should -Throw
    }
}

Describe "Checked-In Artifact Cross-Check" -Tag "Integration" {

    BeforeAll {

        function ConvertFrom-OmegaRegFile {
        [CmdletBinding()]
        [OutputType([hashtable])]
        param(
            [Parameter(Mandatory)]
            [string]$Path
        )

        $baseRegKey = 'HKEY_LOCAL_MACHINE\SOFTWARE\Policies\BraveSoftware\Brave'
        $content = Get-Content -LiteralPath $Path -Raw
        $map = @{}
        $deletions = @{}
        $section = $null

        foreach ($line in ($content -split "\r?\n")) {
            if ($line -match '^\[-(?<key>.*)\]$') {
                $key = $matches['key']
                if ($key -clike ($baseRegKey + '\*')) {
                    $deletions[$key.Substring($baseRegKey.Length + 1)] = $true
                }
                $section = $null
                continue
            }

            if ($line -match '^\[(?<key>.*)\]$') {
                $key = $matches['key']
                if ($key -ceq $baseRegKey) {
                    $section = ''
                }
                elseif ($key -clike ($baseRegKey + '\*')) {
                    $section = $key.Substring($baseRegKey.Length + 1)
                    if (-not $map.ContainsKey($section)) {
                        $map[$section] = [pscustomobject]@{
                            Kind       = 'MultiString'
                            Hex        = $null
                            Text       = $null
                            Items      = @()
                            WasDeleted = $deletions.ContainsKey($section)
                        }
                    }
                }
                else {
                    $section = $null
                }
                continue
            }

            if ($null -eq $section) { continue }

            if ($line -match '^\s*"(?<name>[^"]+)"\s*=\s*dword:(?<hex>[0-9a-fA-F]{8})\s*$') {
                $map[$matches['name']] = [pscustomobject]@{
                    Kind       = 'DWord'
                    Hex        = $matches['hex'].ToLowerInvariant()
                    Text       = $null
                    Items      = @()
                    WasDeleted = $false
                }
            }
            elseif ($line -match '^\s*"(?<name>[^"]+)"\s*=\s*hex\(2\):(?<hex>[0-9a-fA-F,]+)\s*$') {
                $hexBytes = $matches['hex'] -split ',' | ForEach-Object { [Convert]::ToByte($_, 16) }
                $textValue = ''
                if ($hexBytes.Count -ge 2 -and $hexBytes[$hexBytes.Count - 1] -eq 0 -and $hexBytes[$hexBytes.Count - 2] -eq 0) {
                    $textValue = [System.Text.Encoding]::Unicode.GetString($hexBytes, 0, $hexBytes.Count - 2)
                }
                $map[$matches['name']] = [pscustomobject]@{
                    Kind       = 'ExpandString'
                    Hex        = $matches['hex'].ToLowerInvariant()
                    Text       = $textValue
                    Items      = @()
                    WasDeleted = $false
                }
            }
            elseif ($section -ceq '' -and $line -match '^\s*"(?<name>[^"]+)"\s*=\s*"(?<val>.*)"\s*$') {
                $map[$matches['name']] = [pscustomobject]@{
                    Kind       = 'String'
                    Hex        = $null
                    Text       = $matches['val']
                    Items      = @()
                    WasDeleted = $false
                }
            }
            elseif ($section -and $line -match '^\s*"(?<name>\d+)"\s*=\s*"(?<val>.*)"\s*$') {
                $map[$section].Items += $matches['val']
            }
        }

        return $map
        }

        $script:EnterpriseDir    = Join-Path $ProjectRoot 'Enterprise'
        $script:EnterpriseJson   = Join-Path $script:EnterpriseDir 'levels.json'
        $script:CheckedInJson    = Get-Content -LiteralPath $script:EnterpriseJson -Raw | ConvertFrom-Json
        $script:CheckedInReg     = @{}
        $script:RegDriftDir      = Join-Path ([System.IO.Path]::GetTempPath()) ('OmegaRegDrift_' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $script:RegDriftDir -Force | Out-Null
        $script:DriftReg         = @{}

        foreach ($tier in $script:Order) {
            $script:CheckedInReg[$tier] = ConvertFrom-OmegaRegFile (Join-Path $script:EnterpriseDir "$tier.reg")
        }

        Export-OmegaPolicyCatalog -ScriptPath $ScriptMain -OutputDir $script:RegDriftDir | Out-Null

        foreach ($tier in $script:Order) {
            $script:DriftReg[$tier] = ConvertFrom-OmegaRegFile (Join-Path $script:RegDriftDir "$tier.reg")
        }
    }

    AfterAll {
        Remove-Item -Path $script:RegDriftDir -Recurse -Force -ErrorAction SilentlyContinue
    }

    It "checked-in reg name sets match the catalog cumulative names" {
        foreach ($tier in $script:Order) {
            $expected = @($script:CheckedInJson.levels.$tier.policies | ForEach-Object { $_.name } | Sort-Object)
            $actual   = @($script:CheckedInReg[$tier].Keys | Sort-Object)
            $actual | Should -BeExactly $expected
        }
    }

    It "checked-in reg values match the catalog values" {
        $securityRows = @(Get-Content -LiteralPath (Join-Path $ProjectRoot 'SECURITY.md') -Encoding UTF8 |
            Where-Object { $_ -match '^\| \*\*(Essential ⭐|Temel ⭐)\*\* \|' })
        $securityRows.Count | Should -BeExactly 2
        @($securityRows | Where-Object { $_ -match '\| Low \|' -and $_ -match 'trusted copy and paste remain available' }).Count |
            Should -BeExactly 1
        @($securityRows | Where-Object { $_ -match '\| Düşük \|' -and $_ -match 'güvenilir kopyalama ve yapıştırma kullanılabilir' }).Count |
            Should -BeExactly 1

        $allowlist = @($script:CheckedInJson.levels.Essential.policies |
            Where-Object { $_.name -ceq 'NotificationsAllowedForUrls' }).value
        @($allowlist) | Should -BeExactly @(
            'https://mail.google.com',
            'https://outlook.live.com',
            'https://outlook.office.com',
            'https://mail.proton.me',
            'https://mail.yahoo.com',
            'https://www.icloud.com',
            'https://app.fastmail.com',
            'https://mail.zoho.com',
            'https://web.whatsapp.com'
        )

        # Bilingual documents carry one row per language half for the Essential
        # base list and for each tier override; the landing page carries the
        # single Turkish base row in plain text (override rows use HTML entities).
        # Pin the exact row count and uniqueness per shape so deleting one
        # language half cannot hide behind the other, then require the exact
        # rendered allowlist so an extra origin cannot slip in beside valid ones.
        $baseDocuments = [ordered]@{
            'README.md'                          = 2
            'Wiki/Policy-Reference.md'           = 2
            'Brave-Omega/Docs/Policy-Catalog.md' = 2
            'index.html'                         = 1
        }
        $overrideDocuments = [ordered]@{
            'README.md'                = 2
            'Wiki/Policy-Reference.md' = 2
        }
        $expectedList = '@("' + ($allowlist -join '", "') + '")'
        $expectedAdvancedList = '@("https://web.whatsapp.com", "https://outlook.live.com", "https://outlook.office.com")'
        $expectedStrictList = '@("https://web.whatsapp.com")'
        foreach ($document in $baseDocuments.Keys) {
            $expectedRows = $baseDocuments[$document]
            $rows = @(Get-Content -LiteralPath (Join-Path $ProjectRoot $document) -Encoding UTF8 |
                Where-Object { $_ -match 'NotificationsAllowedForUrls' -and $_ -match 'mail\.google\.com' })
            @($rows).Count | Should -BeExactly $expectedRows -Because "$document must keep one Essential notification row per documented language"
            @($rows | Sort-Object -Unique).Count | Should -BeExactly $expectedRows -Because "$document must not repeat one language half in place of the other"
            foreach ($row in $rows) {
                $row.Contains($expectedList) | Should -BeTrue -Because "$document must show the exact Essential notification allowlist"
            }
        }
        foreach ($document in $overrideDocuments.Keys) {
            $expectedRows = $overrideDocuments[$document]
            $advancedRows = @(Get-Content -LiteralPath (Join-Path $ProjectRoot $document) -Encoding UTF8 |
                Where-Object { $_ -match 'NotificationsAllowedForUrls' -and $_ -match 'outlook\.live\.com' -and $_ -notmatch 'mail\.google\.com' })
            @($advancedRows).Count | Should -BeExactly $expectedRows -Because "$document must keep one Advanced notification override per documented language"
            @($advancedRows | Sort-Object -Unique).Count | Should -BeExactly $expectedRows -Because "$document must not repeat one language half in place of the other"
            foreach ($row in $advancedRows) {
                $row.Contains($expectedAdvancedList) | Should -BeTrue -Because "$document must show the exact Advanced notification allowlist"
            }
            $strictRows = @(Get-Content -LiteralPath (Join-Path $ProjectRoot $document) -Encoding UTF8 |
                Where-Object { $_ -match 'NotificationsAllowedForUrls' -and $_ -match 'web\.whatsapp\.com' -and $_ -notmatch 'outlook\.' -and $_ -notmatch 'mail\.google\.com' })
            @($strictRows).Count | Should -BeExactly $expectedRows -Because "$document must keep one Strict notification override per documented language"
            @($strictRows | Sort-Object -Unique).Count | Should -BeExactly $expectedRows -Because "$document must not repeat one language half in place of the other"
            foreach ($row in $strictRows) {
                $row.Contains($expectedStrictList) | Should -BeTrue -Because "$document must show the exact Strict notification allowlist"
            }
        }

        foreach ($tier in $script:Order) {
            foreach ($policy in $script:CheckedInJson.levels.$tier.policies) {
                $name  = [string]$policy.name
                $entry = $script:CheckedInReg[$tier][$name]
                $entry | Should -Not -BeNullOrEmpty

                switch ($policy.type) {
                    'DWord' {
                        $entry.Kind | Should -BeExactly 'DWord'
                        $entry.Hex | Should -BeExactly ('{0:x8}' -f ([int64]$policy.value))
                    }
                    'String' {
                        $entry.Kind | Should -BeExactly 'String'
                        $entry.Text | Should -BeExactly (ConvertTo-OmegaRegEscapedValue $policy.value)
                    }
                    'ExpandString' {
                        $entry.Kind | Should -BeExactly 'ExpandString'
                        $entry.Text | Should -BeExactly ([string]$policy.value)
                    }
                    'MultiString' {
                        $entry.Kind | Should -BeExactly 'MultiString'
                        $entry.WasDeleted | Should -Be $true
                        $rawItems = @([object[]]$policy.value)
                        @($entry.Items).Count | Should -BeExactly $rawItems.Count
                        for ($i = 0; $i -lt $rawItems.Count; $i++) {
                            $entry.Items[$i] | Should -BeExactly (ConvertTo-OmegaRegEscapedValue $rawItems[$i])
                        }
                    }
                }
            }
        }
    }

    It "regenerated reg files stay in sync with the checked-in reg files" {
        foreach ($tier in $script:Order) {
            $expected = $script:CheckedInReg[$tier]
            $actual   = $script:DriftReg[$tier]

            @($expected.Keys | Sort-Object) | Should -BeExactly @($actual.Keys | Sort-Object)

            foreach ($name in $expected.Keys) {
                foreach ($field in 'Kind', 'Hex', 'Text', 'WasDeleted') {
                    $actual[$name].$field | Should -BeExactly $expected[$name].$field
                }
                @($actual[$name].Items) | Should -BeExactly @($expected[$name].Items)
            }
        }
    }
}
