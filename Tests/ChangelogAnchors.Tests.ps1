# Invariant: CHANGELOG.md is internally navigable. Every in-page link points
# at an explicit anchor the same file defines, no anchor id is declared twice,
# each release heading sits directly below its own anchor in its own language
# half, and each numbered release entry in a table of contents links to its
# own version's anchor.
#
# The bilingual table of contents links each release through an explicit
# `<a id="en-v3600"></a>` / `<a id="tr-v3600"></a>` placed above the heading.
# A copied anchor id from the previous release still parses as an anchor, so
# the link resolves to the wrong release (or nowhere) while every other check
# stays green. Links, definitions and heading placement are compared ordinally
# against the file itself; no second list exists to drift beside it.
#
# What this check cannot see:
#   - Whether subsection anchors (en-v3600-added and the like) sit above the
#     heading they are named for. Only release headings are placement-checked;
#     every other anchor is checked for existence and uniqueness alone.
#   - Whether a table-of-contents line naming a section (Summary, Added, ...)
#     points at that section's anchor. Those lines carry no version token, so
#     only resolution is checked; a link to a sibling section resolves too.
#   - Whether the rendered page jumps where a browser expects. The contract is
#     the file's own anchor ids, not a rendered HTML parse.
BeforeAll {
    . $PSScriptRoot\TestHelper.ps1

    $script:ChangelogPath = Join-Path $ProjectRoot 'CHANGELOG.md'

    function Get-ChangelogAnchorReport {
        $anchors = @()
        $links = @()
        $headings = @()
        $releaseToc = @()
        $previousNonBlank = ''
        $trStart = [int]::MaxValue
        $lineNo = 0
        $inFence = $false
        foreach ($line in (Get-Content -LiteralPath $script:ChangelogPath -Encoding UTF8)) {
            $lineNo++
            if ($line -match '^\s*```') { $inFence = -not $inFence; continue }
            if ($inFence) { continue }
            if ($line -match '^## TR ') {
                if ($lineNo -lt $trStart) { $trStart = $lineNo }
            }
            foreach ($m in [regex]::Matches($line, '<a\s+id="([^"]+)"')) {
                $anchors += [pscustomobject]@{ Id = $m.Groups[1].Value; Line = $lineNo }
            }
            $prose = [regex]::Replace($line, '`[^`]*`', '')
            foreach ($m in [regex]::Matches($prose, '\]\(#([^)]+)\)')) {
                $links += [pscustomobject]@{ Id = $m.Groups[1].Value; Line = $lineNo }
            }
            if ($line -match '^\d+\.\s+\[(v\d+\.\d+\.\d+\.\d+)') {
                $target = [regex]::Match($line, '\]\(#([^)]+)\)')
                $releaseToc += [pscustomobject]@{
                    Version = $Matches[1]
                    Line    = $lineNo
                    Target  = $(if ($target.Success) { $target.Groups[1].Value } else { '' })
                }
            }
            if ($line -match '^## \[(v\d+\.\d+\.\d+\.\d+)\]') {
                $headings += [pscustomobject]@{
                    Version     = $Matches[1]
                    Line        = $lineNo
                    PrecededBy  = $previousNonBlank
                }
            }
            if (-not [string]::IsNullOrWhiteSpace($line)) { $previousNonBlank = $line.Trim() }
        }
        return @{
            Anchors    = $anchors
            Links      = $links
            Headings   = $headings
            ReleaseToc = $releaseToc
            TrStart    = $trStart
        }
    }

    $script:Report = Get-ChangelogAnchorReport
}

Describe 'CHANGELOG in-page anchors' -Tag 'Unit' {

    It 'declares every explicit anchor id at most once' {
        $duplicates = @($script:Report.Anchors | Group-Object -Property Id -CaseSensitive |
            Where-Object { $_.Count -gt 1 } |
            ForEach-Object { "$($_.Name) x$($_.Count)" })
        ($duplicates -join [Environment]::NewLine) | Should -BeNullOrEmpty -Because 'a second element carrying the same id hides which section a link opens while the link still looks valid'
    }

    It 'resolves every in-page link to an explicit anchor in the file' {
        $ids = @($script:Report.Anchors | ForEach-Object { $_.Id })
        $unresolved = @($script:Report.Links | Where-Object { $ids -cnotcontains $_.Id } |
            ForEach-Object { "CHANGELOG.md:$($_.Line) -> #$($_.Id)" })
        ($unresolved -join [Environment]::NewLine) | Should -BeNullOrEmpty -Because 'a table-of-contents link with no matching anchor drops the reader at the top of the page instead of the release entry it promises'
    }

    It 'places each release heading directly below its own anchor in its own language half' {
        $mismatched = @(foreach ($heading in $script:Report.Headings) {
            $half = if ($heading.Line -lt $script:Report.TrStart) { 'en' } else { 'tr' }
            $digits = $heading.Version.TrimStart('v').Replace('.', '')
            $expected = '<a id="{0}-v{1}"></a>' -f $half, $digits
            if ($heading.PrecededBy -cne $expected) {
                "CHANGELOG.md:$($heading.Line) $($heading.Version): found '$($heading.PrecededBy)', expected '$expected'"
            }
        })
        ($mismatched -join [Environment]::NewLine) | Should -BeNullOrEmpty -Because 'a release heading whose own anchor is missing or borrowed from another release leaves the table-of-contents link pointing at the wrong section'
    }

    It 'points each numbered release entry at its own version anchor' {
        $mismatched = @(foreach ($entry in $script:Report.ReleaseToc) {
            $half = if ($entry.Line -lt $script:Report.TrStart) { 'en' } else { 'tr' }
            $digits = $entry.Version.TrimStart('v').Replace('.', '')
            $expected = '{0}-v{1}' -f $half, $digits
            if ($entry.Target -cne $expected) {
                "CHANGELOG.md:$($entry.Line) $($entry.Version): points at #$($entry.Target), expected #$expected"
            }
        })
        ($mismatched -join [Environment]::NewLine) | Should -BeNullOrEmpty -Because 'a release entry in the table of contents that links to another verified anchor still resolves while sending the reader to a different release'

        @($script:Report.Headings).Count | Should -Be @($script:Report.ReleaseToc).Count -Because 'every release heading in either language half has exactly one numbered entry in that half table of contents'
    }
}
