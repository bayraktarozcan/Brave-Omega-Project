# Invariant: release metadata is derived from the canonical changelog, so a new
# tag cannot drift from the title and body rules in AGENTS.md §12.
BeforeAll {
    $script:RepoRoot = Split-Path -Parent $PSScriptRoot
    $script:Helper = Join-Path $script:RepoRoot 'Scripts\Build-ReleaseNotes.ps1'
    $script:Output = Join-Path $script:RepoRoot 'Agent-Scratch\release-notes-test.md'

    function Get-ReleaseMetadata {
        param([string]$Version, [switch]$Current)
        $bare = $Version.TrimStart('v')
        if ($Current) { $title = (& $script:Helper $bare $script:Output -Current 2>&1 | Select-Object -First 1) }
        else { $title = (& $script:Helper $bare $script:Output 2>&1 | Select-Object -First 1) }
        $body = if (Test-Path -LiteralPath $script:Output) { Get-Content -LiteralPath $script:Output -Raw } else { '' }
        return @{ Title = $title; Body = $body }
    }

    $script:Version = [regex]::Match(
        (Get-Content -LiteralPath (Join-Path $script:RepoRoot 'Brave-Omega\BraveOmega.ps1') -Raw),
        '\$ScriptVersion\s*=\s*"(v\d+\.\d+\.\d+\.\d+)"'
    ).Groups[1].Value
    $script:Current = Get-ReleaseMetadata -Version $script:Version -Current
    $script:Older = Get-ReleaseMetadata -Version 'v3.1.0.5'
}

Describe 'Release notes invariants' -Tag 'Unit' {
    It 'derives a canonical current title without a DEPRECATED prefix' {
        $script:Current.Title | Should -Match ('^' + [regex]::Escape($script:Version) + ' — \S')
        $script:Current.Title | Should -Not -Match '\[DEPRECATED\]'
        ([regex]::Matches($script:Current.Title, [regex]::Escape($script:Version))).Count | Should -Be 1
    }

    It 'prefixes older release titles at the start' {
        $script:Older.Title | Should -Match '^\[DEPRECATED\] v3\.1\.0\.5 — \S'
        $script:Older.Title | Should -Not -Match 'v3\.1\.0\.5.*\[DEPRECATED\]'
    }

    It 'emits a clean bilingual body with no bare issue links or embedded TOC' {
        $script:Current.Body | Should -Match ('(?m)^## ' + [regex]::Escape($script:Version) + ' — ')
        $script:Current.Body | Should -Match '(?m)^### Summary\s*$'
        $script:Current.Body | Should -Match '(?m)^### Özet\s*$'
        $script:Current.Body | Should -Match '(?m)^### Documentation\s*$'
        $script:Current.Body | Should -Match '(?m)^### Belgelendirme\s*$'
        # Only real TOC headings and entries are garbage. A prose bullet that
        # happens to mention the changelog tables of contents is legitimate
        # content and must survive; filtering on the bare phrase silently
        # dropped such a bullet from the Turkish half.
        $script:Current.Body | Should -Not -Match '(?m)^#{1,6}\s*(Table of Contents|İçindekiler)\s*$'
        $script:Current.Body | Should -Not -Match '(?m)^\s*(\d+\.|\*)\s*\[[^\]]+\]\(#'
        $halves = $script:Current.Body -split '(?m)^## v3\.3\.0\.0 — ', 3
        $enBullets = ([regex]::Matches($halves[1], '(?m)^- ')).Count
        $trBullets = ([regex]::Matches($halves[2], '(?m)^- ')).Count
        $trBullets | Should -Be $enBullets -Because 'AGENTS.md §12 requires both language halves at equal scope, so a bullet dropped from one half is a defect'
    }

    It 'removes bare issue links and the empty table skeleton from an old release' {
        # v1.1 genuinely carried "| #5 |" rows; a guard only exercised on a
        # release without them can never fail and proves nothing.
        $old = Get-ReleaseMetadata -Version 'v1.1'
        $old.Body | Should -Not -Match '(?m)^\|\s*#\d+'
        $old.Body | Should -Not -Match '^\| Change # \|'
    }

    It 'keeps dotted version numbers intact in a generated title' {
        $compat = Get-ReleaseMetadata -Version 'v2.8.1.0'
        $compat.Title | Should -Match '1\.96\.59'
    }
}
