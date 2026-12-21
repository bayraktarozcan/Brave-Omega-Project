<#
.SYNOPSIS
    Brave Omega Release Automation Script
.DESCRIPTION
    Automates the release process:
    1. Validates version and files
    2. Creates git tag if needed
    3. Syncs Wiki to GitHub Wiki
    4. Deprecates the previous latest release on GitHub and GitLab
    5. Builds the runnable release packages under Agent-Scratch/
    6. Creates GitHub release and uploads the package
    7. Creates GitLab release and uploads the package
.PARAMETER Version
    Version string (e.g., "v2.3.2.0")
.PARAMETER Title
    Release title. Omit to derive the canonical title from CHANGELOG.md
    (tag once, descriptive Title Case, no [DEPRECATED] on the current tag).
.PARAMETER NotesFile
    Path to release notes markdown file. Omit to generate bilingual notes
    from CHANGELOG.md via Scripts/Build-ReleaseNotes.ps1.
.PARAMETER SkipWiki
    Skip Wiki sync step
.PARAMETER SkipDeprecate
    Skip deprecation of previous release
.PARAMETER DryRun
    Show what would be done without making changes
.PARAMETER SkipPackage
    Skip building and uploading the Windows and Linux release packages
.EXAMPLE
    .\Scripts\Release.ps1 -Version "v2.4.1.0" -Title "Brave 1.93.100 Compatibility" -NotesFile ".\RELEASE-NOTES.md"
.EXAMPLE
    .\Scripts\Release.ps1 -Version "v2.4.1.0" -Title "Brave 1.93.100" -DryRun
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$Version,

    [Parameter(Mandatory=$false)]
    [string]$Title,

    [Parameter(Mandatory=$false)]
    [string]$NotesFile,

    [Parameter(Mandatory=$false)]
    [switch]$SkipWiki,

    [Parameter(Mandatory=$false)]
    [switch]$SkipDeprecate,

    [Parameter(Mandatory=$false)]
    [switch]$DryRun,

    [Parameter(Mandatory=$false)]
    [switch]$SkipPackage
)

$ErrorActionPreference = "Continue"
$repo = "bayraktarozcan/Brave-Omega-Project"
$scriptDir = Split-Path -Parent $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Get-Location }

# --- Helpers ---
function Write-Step {
    param([string]$Step, [string]$Message)
    Write-Host "[$Step] $Message" -ForegroundColor Yellow
}

function Write-OK {
    param([string]$Message)
    Write-Host "  OK: $Message" -ForegroundColor Green
}

function Write-Warn {
    param([string]$Message)
    Write-Host "  WARNING: $Message" -ForegroundColor Red
}

function New-OmegaReleasePackage {
    param([string]$Version, [string]$RepoRoot)
    $workDir = Join-Path $RepoRoot "Agent-Scratch"
    if (-not (Test-Path -LiteralPath $workDir)) {
        New-Item -ItemType Directory -Path $workDir | Out-Null
    }
    $stageDir = Join-Path $workDir "pkg-stage"
    if (Test-Path -LiteralPath $stageDir) {
        Remove-Item -LiteralPath $stageDir -Recurse -Force
    }
    New-Item -ItemType Directory -Path (Join-Path $stageDir "Brave-Omega/Profiles") | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $stageDir "Brave-Omega/Docs") | Out-Null
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/BraveOmega.ps1") (Join-Path $stageDir "Brave-Omega/")
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/BraveOmega.bat") (Join-Path $stageDir "Brave-Omega/")
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/config.json") (Join-Path $stageDir "Brave-Omega/")
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/Profiles/*.json") (Join-Path $stageDir "Brave-Omega/Profiles/")
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/Docs/Policy-Catalog.md") (Join-Path $stageDir "Brave-Omega/Docs/")
    Copy-Item (Join-Path $RepoRoot "index.html"), (Join-Path $RepoRoot "README.md"), (Join-Path $RepoRoot "LICENSE"), (Join-Path $RepoRoot "NOTICE"), (Join-Path $RepoRoot "CHANGELOG.md") $stageDir
    $zipName = "Brave-Omega-$Version.zip"
    $zipPath = Join-Path $workDir $zipName
    if (Test-Path -LiteralPath $zipPath) {
        Remove-Item -LiteralPath $zipPath -Force
    }
    Compress-Archive -Path (Join-Path $stageDir "*") -DestinationPath $zipPath
    return @{ Name = $zipName; Path = $zipPath }
}

function New-OmegaLinuxPackage {
    param([string]$Version, [string]$RepoRoot)
    # tar.exe resolves a relative archive path against the staging directory
    # it runs in, so the root is pinned to an absolute path first. Without
    # this a relative RepoRoot builds the tarball into pkg-stage-linux
    # instead of Agent-Scratch and the upload that follows ships nothing.
    $RepoRoot = (Resolve-Path -LiteralPath $RepoRoot).Path
    $workDir = Join-Path $RepoRoot "Agent-Scratch"
    if (-not (Test-Path -LiteralPath $workDir)) {
        New-Item -ItemType Directory -Path $workDir | Out-Null
    }
    $stageDir = Join-Path $workDir "pkg-stage-linux"
    if (Test-Path -LiteralPath $stageDir) {
        Remove-Item -LiteralPath $stageDir -Recurse -Force
    }
    $pkgRoot = Join-Path $stageDir "Brave-Omega-$Version-linux"
    New-Item -ItemType Directory -Path (Join-Path $pkgRoot "Scripts") | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $pkgRoot "Brave-Omega/Browsers") | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $pkgRoot "Brave-Omega/Profiles") | Out-Null
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/Install-OmegaLinux.sh") (Join-Path $pkgRoot "Brave-Omega/")
    Copy-Item (Join-Path $RepoRoot "Scripts/Render-PolicyJSON.py") (Join-Path $pkgRoot "Scripts/")
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/Browsers/*.json") (Join-Path $pkgRoot "Brave-Omega/Browsers/")
    Copy-Item (Join-Path $RepoRoot "Brave-Omega/Profiles/*.json") (Join-Path $pkgRoot "Brave-Omega/Profiles/")
    Copy-Item (Join-Path $RepoRoot "README.md"), (Join-Path $RepoRoot "LICENSE"), (Join-Path $RepoRoot "CHANGELOG.md") $pkgRoot
    $tarName = "Brave-Omega-$Version-linux.tar.gz"
    $tarPath = Join-Path $workDir $tarName
    if (Test-Path -LiteralPath $tarPath) {
        Remove-Item -LiteralPath $tarPath -Force
    }
    Push-Location $stageDir
    try {
        & tar.exe -czf $tarPath "Brave-Omega-$Version-linux" 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "tar.exe failed with exit code $LASTEXITCODE" }
    } finally {
        Pop-Location
    }
    return @{ Name = $tarName; Path = $tarPath }
}

# --- Banner ---
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Brave Omega Release Automation" -ForegroundColor Cyan
Write-Host "  Version: $Version" -ForegroundColor Cyan
if ($DryRun) { Write-Host "  MODE: DRY-RUN" -ForegroundColor DarkYellow }
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Canonical metadata is derived from CHANGELOG.md by a PowerShell helper, so a
# new release cannot drift from the title/body rules in AGENTS.md §12 and no
# extra runtime is needed.
function Get-ReleaseNotes {
    param([string]$Ver, [switch]$Current)
    $bare = $Ver.TrimStart('v')
    $out = Join-Path $scriptDir "Agent-Scratch\release-notes-$Ver.md"
    $outDir = Split-Path $out
    if (-not (Test-Path -LiteralPath $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }
    $helper = Join-Path $scriptDir 'Scripts\Build-ReleaseNotes.ps1'
    try {
        if ($Current) { $generated = & $helper $bare $out -Current -StrictUnreleased 2>&1 }
        else { $generated = & $helper $bare $out 2>&1 }
    } catch { throw "Failed to build canonical release notes: $_" }
    return @{ Title = ($generated | Select-Object -First 1); Path = $out }
}

# Only read the changelog when a value was omitted. An explicit -Title and
# -NotesFile must still work for a tag whose changelog entry is written later.
if (-not $Title -or -not $NotesFile) {
    $canonical = Get-ReleaseNotes -Ver $Version -Current
    if (-not $Title) { $Title = $canonical.Title }
    if (-not $NotesFile) { $NotesFile = $canonical.Path }
}
$notesPath = if ($NotesFile -and (Test-Path -LiteralPath $NotesFile)) { (Resolve-Path -LiteralPath $NotesFile).Path } else { $NotesFile }

# ----------------------------------------
# Step 1: Validate
# ----------------------------------------
Write-Step "1/7" "Validating..."

# Check Version Format
if ($Version -notmatch "^v\d+\.\d+\.\d+\.\d+$") {
    throw "Invalid version format: $Version (expected: vX.Y.Z.W)"
}

# Check if Version Exists in Script
$scriptPath = Join-Path $scriptDir "Brave-Omega\BraveOmega.ps1"
if (Test-Path $scriptPath) {
    $scriptContent = Get-Content $scriptPath -Raw
    if ($scriptContent -notmatch "\`$ScriptVersion\s*=\s*`"$([regex]::Escape($Version))`"") {
        Write-Warn "Version $Version not found in script's `$ScriptVersion"
        if (-not $DryRun) {
            $continue = Read-Host "  Continue anyway? (y/n)"
            if ($continue -ne "y") { exit 1 }
        }
    }
} else {
    Write-Warn "Script file not found at $scriptPath"
}

Write-OK "Validation passed"

# ----------------------------------------
# Step 2: Create Tag (if needed)
# ----------------------------------------
Write-Step "2/7" "Checking git tag..."

$existingTag = git tag -l $Version 2>$null
if ($existingTag) {
    Write-OK "Tag $Version already exists"
    # A release tag is a signed object; an existing tag that cannot be
    # verified is reported, never rewritten behind the person's back.
    git tag -v $Version 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Warn "Existing tag $Version has no verifiable GPG signature. Re-create it with: git tag -f -m <title> $Version"
    }
} else {
    Write-Host "  Creating tag $Version..." -ForegroundColor White
    if (-not $DryRun) {
        git tag -m $Title $Version
        if ($LASTEXITCODE -ne 0) { throw "Failed to create tag $Version" }
        # The tag is signed locally by tag.gpgSign; the private key never goes
        # into a CI secret, and no workflow creates release tags. Verify before
        # publishing, because an unsigned or broken tag is worse than none.
        git tag -v $Version 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Tag $Version is not a valid signed tag; check tag.gpgSign and your GPG key" }
        $tagObject = git rev-parse $Version
        git push origin $Version 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Failed to push tag $Version" }
        # The signed object itself must be what the remote received.
        $remoteTag = @(git ls-remote origin "refs/tags/$Version" | ForEach-Object { ($_ -split "`t")[0] })[0]
        if ($remoteTag -ne $tagObject) { throw "Remote tag $Version ($remoteTag) is not the signed local tag ($tagObject)" }
    }
    Write-OK "Tag $Version created and pushed"
}

# ----------------------------------------
# Step 3: Sync Wiki
# ----------------------------------------
if ($SkipWiki) {
    Write-Step "3/7" "Wiki sync skipped"
} else {
    Write-Step "3/7" "Syncing Wiki..."

    $wikiTemp = Join-Path $env:TEMP "wiki-sync-$([guid]::NewGuid().ToString('N').Substring(0,8))"
    $originalLocation = Get-Location

    try {
        # Clone Wiki
        $wikiUrl = "https://github.com/$repo.wiki.git"
        Write-Host "  Cloning $wikiUrl..." -ForegroundColor White
        $cloneOutput = git clone $wikiUrl $wikiTemp 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Failed to clone wiki: $cloneOutput" }

        # Set bot identity to avoid GH007 email privacy rejection
        git -C $wikiTemp config user.name "github-actions[bot]"
        git -C $wikiTemp config user.email "41898282+github-actions[bot]@users.noreply.github.com"

        # Copy Files
        $wikiSource = Join-Path $scriptDir "Wiki\*"
        Copy-Item $wikiSource "$wikiTemp\" -Force

        # Check for Changes
        Set-Location $wikiTemp
        git add -A | Out-Null
        $wikiStatus = git status --porcelain

        if ($wikiStatus) {
            if (-not $DryRun) {
                git commit -m "sync: update Wiki for $Version" 2>&1 | Out-Null
                $pushOutput = git push origin master 2>&1
                if ($LASTEXITCODE -ne 0) { throw "Failed to push wiki: $pushOutput" }
            }
            Write-OK "Wiki synced"
        } else {
            Write-OK "Wiki already up to date"
        }
    } finally {
        Set-Location $originalLocation
        if (Test-Path $wikiTemp) {
            Remove-Item $wikiTemp -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

# ----------------------------------------
# Step 4: Deprecate Previous Release
# ----------------------------------------
if ($SkipDeprecate) {
    Write-Step "4/7" "Deprecation skipped"
} else {
    Write-Step "4/7" "Deprecating previous release..."

    # Find Current Latest Release
    $latestJson = gh release list --repo $repo --limit 10 --json tagName,name,isLatest,isDraft 2>&1
    if ($LASTEXITCODE -eq 0) {
        $releases = $latestJson | ConvertFrom-Json
        $currentLatest = $releases | Where-Object { $_.isLatest -eq $true } | Select-Object -First 1

        if (-not $currentLatest) {
            # Fallback: first non-draft release
            $currentLatest = $releases | Where-Object { $_.isDraft -ne $true } | Select-Object -First 1
        }

        if ($currentLatest -and $currentLatest.tagName -ne $Version) {
            if ($currentLatest.name -notmatch "^\[DEPRECATED\]") {
                $deprecatedName = "[DEPRECATED] $($currentLatest.name)"
                try {
                    $prevCanonical = Get-ReleaseNotes -Ver $currentLatest.tagName
                    $deprecatedName = $prevCanonical.Title
                } catch { Write-Warn "Canonical title unavailable for $($currentLatest.tagName); using prefix on the existing title" }

                if (-not $DryRun) {
                    # Update Title
                    gh release edit $currentLatest.tagName --repo $repo --title "$deprecatedName" 2>&1 | Out-Null

                    # Set make_latest to false
                    $releaseId = gh release view $currentLatest.tagName --repo $repo --json databaseId -q '.databaseId' 2>&1
                    if ($releaseId) {
                        @{ make_latest = "false" } | ConvertTo-Json | gh api -X PATCH "repos/$repo/releases/$releaseId" --input - 2>&1 | Out-Null
                    }
                }
                Write-OK "Deprecated $($currentLatest.tagName)"
            } else {
                Write-OK "Already deprecated: $($currentLatest.tagName)"
            }
        } else {
            Write-OK "No previous release to deprecate"
        }
    } else {
        Write-Warn "Could not list GitHub releases for deprecation"
    }

    $gitlabProject = [uri]::EscapeDataString($repo)
    $gitlabJson = glab api "projects/$gitlabProject/releases?per_page=10" 2>&1
    if ($LASTEXITCODE -eq 0) {
        $gitlabReleases = $gitlabJson | ConvertFrom-Json
        $gitlabPrevious = $gitlabReleases | Where-Object { $_.tag_name -ne $Version } | Select-Object -First 1

        if ($gitlabPrevious) {
            $gitlabName = if ($gitlabPrevious.name) { $gitlabPrevious.name } else { $gitlabPrevious.tag_name }
            if ($gitlabName -notmatch "^\[DEPRECATED\]") {
                $gitlabDeprecatedName = "[DEPRECATED] $gitlabName"
                try {
                    $gitlabPrevCanonical = Get-ReleaseNotes -Ver $gitlabPrevious.tag_name
                    $gitlabDeprecatedName = $gitlabPrevCanonical.Title
                } catch { Write-Warn "Canonical title unavailable for $($gitlabPrevious.tag_name); using prefix on the existing title" }
                $gitlabDeprecated = $true

                if (-not $DryRun) {
                    $gitlabTag = [uri]::EscapeDataString($gitlabPrevious.tag_name)
                    glab api --method PUT "projects/$gitlabProject/releases/$gitlabTag" --raw-field "name=$gitlabDeprecatedName" 2>&1 | Out-Null
                    $gitlabDeprecated = ($LASTEXITCODE -eq 0)
                }

                if ($gitlabDeprecated) {
                    Write-OK "Deprecated GitLab $($gitlabPrevious.tag_name)"
                } else {
                    Write-Warn "Failed to deprecate GitLab release $($gitlabPrevious.tag_name)"
                }
            } else {
                Write-OK "Already deprecated on GitLab: $($gitlabPrevious.tag_name)"
            }
        } else {
            Write-OK "No previous GitLab release to deprecate"
        }
    } else {
        Write-Warn "Could not list GitLab releases for deprecation"
    }
}

# ----------------------------------------
# Step 5: Build Release Package
# ----------------------------------------
$package = $null
$linuxPackage = $null
if ($SkipPackage) {
    Write-Step "5/7" "Package build skipped"
} else {
    Write-Step "5/7" "Building release packages..."
    if (-not $DryRun) {
        $package = New-OmegaReleasePackage -Version $Version -RepoRoot $scriptDir
        $pkgSize = (Get-Item -LiteralPath $package.Path).Length
        Write-OK "Package built: $($package.Name) ($pkgSize bytes)"
        $linuxPackage = New-OmegaLinuxPackage -Version $Version -RepoRoot $scriptDir
        $linuxSize = (Get-Item -LiteralPath $linuxPackage.Path).Length
        Write-OK "Linux package built: $($linuxPackage.Name) ($linuxSize bytes)"
    } else {
        Write-Host "  DRY-RUN: Build Brave-Omega-$Version.zip + Brave-Omega-$Version-linux.tar.gz under Agent-Scratch/" -ForegroundColor DarkYellow
    }
}

# ----------------------------------------
# Step 6: Create GitHub Release
# ----------------------------------------
Write-Step "6/7" "Creating GitHub release..."

$ghArgs = @("release", "create", $Version, "--repo", $repo, "--title", $Title, "--latest")
if ($notesPath -and (Test-Path -LiteralPath $notesPath)) {
    $ghArgs += "--notes-file"
    $ghArgs += $notesPath
} else {
    $ghArgs += "--notes"
    $ghArgs += "Release $Version - see [CHANGELOG](https://github.com/$repo/blob/main/CHANGELOG.md) for details."
}

if (-not $DryRun) {
    $createOutput = & gh @ghArgs 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Failed to create GitHub release: $createOutput" }
    if ($package) {
        $uploadOutput = & gh release upload $Version $package.Path --repo $repo --clobber 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Failed to upload package to GitHub release: $uploadOutput" }
        Write-OK "Package uploaded to GitHub release: $($package.Name)"
    }
    if ($linuxPackage) {
        $linuxUploadOutput = & gh release upload $Version $linuxPackage.Path --repo $repo --clobber 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Failed to upload Linux package to GitHub release: $linuxUploadOutput" }
        Write-OK "Linux package uploaded to GitHub release: $($linuxPackage.Name)"
    }
}
Write-OK "GitHub release created: https://github.com/$repo/releases/tag/$Version"

# ----------------------------------------
# Step 7: Create GitLab Release
# ----------------------------------------
Write-Step "7/7" "Creating GitLab release..."

$glabArgs = @("release", "create", $Version, "--repo", $repo, "--name", $Title)
if ($notesPath -and (Test-Path -LiteralPath $notesPath)) {
    $glabArgs += "--notes-file"
    $glabArgs += $notesPath
}

if (-not $DryRun) {
    $glabOutput = & glab @glabArgs 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Failed to create GitLab release: $glabOutput" }
    if ($package) {
        $assetSpec = "$($package.Path)#$($package.Name)#package"
        $glUploadOutput = & glab release upload $Version $assetSpec --repo $repo 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Failed to upload package to GitLab release: $glUploadOutput" }
        Write-OK "Package uploaded to GitLab release: $($package.Name)"
    }
    if ($linuxPackage) {
        $linuxAssetSpec = "$($linuxPackage.Path)#$($linuxPackage.Name)#package"
        $glLinuxUploadOutput = & glab release upload $Version $linuxAssetSpec --repo $repo 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Failed to upload Linux package to GitLab release: $glLinuxUploadOutput" }
        Write-OK "Linux package uploaded to GitLab release: $($linuxPackage.Name)"
    }
}
Write-OK "GitLab release created: https://gitlab.com/$repo/-/releases/$Version"

# ----------------------------------------
# Summary
# ----------------------------------------
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
if ($DryRun) {
    Write-Host "  DRY-RUN Complete - no changes made" -ForegroundColor DarkYellow
} else {
    Write-Host "  Release $Version published!" -ForegroundColor Green
}
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "GitHub: https://github.com/$repo/releases/tag/$Version" -ForegroundColor Cyan
Write-Host "GitLab: https://gitlab.com/$repo/-/releases/$Version" -ForegroundColor Cyan

