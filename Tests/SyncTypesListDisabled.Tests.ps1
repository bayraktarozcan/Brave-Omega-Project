# Invariant: SyncTypesListDisabled names only sync types Chromium's sync policy
# handler accepts, and it disables every selectable type except bookmarks.
#
# The policy's value is a list of type-name strings checked by
# SyncPolicyHandler::CheckPolicySettings through GetUserSelectableTypeFromString
# (components/sync/service/sync_policy_handler.cc and
# components/sync/base/user_selectable_type.cc in chromium/chromium, read
# 2026-12-20). kTypeMap holds 13 names: apps, autofill, bookmarks, cookies,
# extensions, preferences, passwords, productComparison, readingList,
# savedTabGroups, tabs, themes, typedUrls. "payments" is an enum value that
# follows autofill in DisableSyncType and is not a kTypeMap key;
# "wifiConfigurations" is mapped only under BUILDFLAG(IS_CHROMEOS) in the OS
# type map, so it is invalid on the windows/linux profile this policy ships to.
# Disabling "tabs" also disables "savedTabGroups", so listing tabs covers both.
#
# What this check cannot see:
#   - Whether Chromium renamed or added a selectable type after that reading.
#     The accepted set is a hand-verified snapshot of upstream source; a new
#     upstream type passes until the snapshot is reviewed again.
#   - Whether Brave's build carries the same kTypeMap. The check proves
#     conformance with upstream Chromium, not with a running Brave binary.
BeforeAll {
    . $PSScriptRoot\TestHelper.ps1

    $script:AcceptedSyncTypeNames = @(
        'apps', 'autofill', 'bookmarks', 'cookies', 'extensions', 'preferences',
        'passwords', 'productComparison', 'readingList', 'savedTabGroups',
        'tabs', 'themes', 'typedUrls'
    )

    # A type the handler disables together with the listed name it maps to.
    $script:ImpliedBy = @{
        savedTabGroups = 'tabs'
    }

    $script:Declarations = @()
    foreach ($tier in (Get-OmegaLevelOrder -ScriptPath $ScriptMain)) {
        foreach ($policy in @(Get-OmegaTierPolicies -Level $tier -ScriptPath $ScriptMain)) {
            if ($policy.name -ceq 'SyncTypesListDisabled') {
                $script:Declarations += [pscustomobject]@{ Tier = $tier; Policy = $policy }
            }
        }
    }

    function Get-SyncTypesListDisabledValues {
        if ($script:Declarations.Count -eq 0) { return @() }
        return @($script:Declarations[0].Policy.value)
    }
}

Describe 'SyncTypesListDisabled values' -Tag 'Unit' {

    It 'is declared once as a non-empty MultiString list' {
        $script:Declarations.Count | Should -Be 1 -Because 'a second declaration in another tier would ship different sync type lists under one policy name'
        $policy = $script:Declarations[0].Policy
        $policy.type | Should -BeExactly 'MultiString' -Because 'Brave stores a list only for a MultiString policy; another type would be rejected before the values are read'
        $values = @(Get-SyncTypesListDisabledValues)
        $values.Count | Should -BeGreaterThan 0 -Because 'an empty list disables nothing while still looking configured'
        $bad = @($values | Where-Object { $_ -isnot [string] -or [string]::IsNullOrWhiteSpace($_) })
        ($bad -join ', ') | Should -BeNullOrEmpty -Because 'a non-string or blank entry is rejected as a type error and contributes no type to disable'
    }

    It 'lists only names the upstream sync policy handler accepts' {
        $values = @(Get-SyncTypesListDisabledValues)
        $invalid = @($values | Where-Object { $script:AcceptedSyncTypeNames -cnotcontains $_ } | Sort-Object -Unique)
        ($invalid -join ', ') | Should -BeNullOrEmpty -Because 'a name outside kTypeMap only logs an invalid-selection warning and leaves that type syncing'
        $duplicates = @($values | Group-Object -CaseSensitive | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Name })
        ($duplicates -join ', ') | Should -BeNullOrEmpty -Because 'a repeated name adds noise without changing what is disabled'
    }

    It 'disables every selectable sync type except bookmarks' {
        $values = @(Get-SyncTypesListDisabledValues)
        $missing = @(foreach ($name in $script:AcceptedSyncTypeNames) {
            if ($name -ceq 'bookmarks') { continue }
            if ($values -ccontains $name) { continue }
            if ($script:ImpliedBy.ContainsKey($name) -and $values -ccontains $script:ImpliedBy[$name]) { continue }
            $name
        })
        ($missing -join ', ') | Should -BeNullOrEmpty -Because 'a selectable type left out of the list keeps syncing while the policy claims every type but bookmarks stays off'
    }

    It 'keeps bookmark sync enabled by leaving bookmarks out' {
        $values = @(Get-SyncTypesListDisabledValues)
        ($values -ccontains 'bookmarks') | Should -BeFalse -Because 'the policy exists to keep bookmarks syncing while every other type stays off'
    }
}
