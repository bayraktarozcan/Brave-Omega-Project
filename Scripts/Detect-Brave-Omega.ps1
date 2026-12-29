#Requires -Version 5.1
<#
.SYNOPSIS
    Brave Omega - Intune Win32 Detection Script

.DESCRIPTION
    Detects whether a Brave Omega policy level is deployed under
    HKLM:\SOFTWARE\Policies\BraveSoftware\Brave (Brave) or
    HKLM:\SOFTWARE\Policies\Google\Chrome (Chrome, -Browser Chrome).

    Fully self-contained: the expected per-level policy names are embedded in this
    file, so it can be uploaded as a standalone Intune "Run script" detection rule.
    The Brave-origin roster below mirrors the data-layer `origin` tags; a
    dedicated test pins the two together.

    Exit codes (Intune semantics):
        0  - Target level is present (detected / installed).
        1  - Target level is not present, or the base key is missing.

.PARAMETER Level
    Policy level to detect (BraveOnly, Essential, Balanced, Advanced, Strict).
    Default: Balanced.

.PARAMETER Browser
    Browser target: Brave or Chrome. Selects the default registry path and,
    for Chrome, excludes Brave-origin policies from the expected set.
    Default: Brave.

.PARAMETER RegistryPath
    Registry base path to check. Default: the selected browser's policy key
    (Brave: HKLM:\SOFTWARE\Policies\BraveSoftware\Brave,
    Chrome: HKLM:\SOFTWARE\Policies\Google\Chrome). An explicitly passed
    path always wins.

.INPUTS
    None. You cannot pipe objects to this script.

.OUTPUTS
    None. Communication happens via the process exit code.

.EXAMPLE
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File Detect-Brave-Omega.ps1 -Level Strict

    Returns exit code 0 when the Strict level is fully present, 1 otherwise.

.NOTES
    - Presence is evaluated per policy NAME (value name or sub-key name under the base
      key). MultiString policies (e.g. ExtensionInstallForcelist) are stored as sub-keys.
    - The policy name sets below mirror the per-tier catalog in Enterprise\levels.json and are
      kept in sync by Tests\DeploymentScripts.Tests.ps1. Do not edit by hand.
#>

param(
    [ValidateSet("BraveOnly", "Essential", "Balanced", "Advanced", "Strict")]
    [string]$Level = "Balanced",

    [Alias("Tarayici")]
    [ValidateSet("Brave", "Chrome")]
    [string]$Browser = "Brave",

    [string]$RegistryPath = ""
)

if (-not $RegistryPath) {
    if ($Browser -eq "Chrome") {
        $RegistryPath = "HKLM:\SOFTWARE\Policies\Google\Chrome"
    } else {
        $RegistryPath = "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave"
    }
}

$ErrorActionPreference = "Stop"

# ---------------------------------------------------------------------------
# Functions
# ---------------------------------------------------------------------------

function Get-OmegaLevelOrder {
    return @("BraveOnly", "Essential", "Balanced", "Advanced", "Strict")
}

# Brave-origin policy names. Mirrors the data-layer `origin` tags; the
# generic Chromium target never expects these, so Chrome detection filters
# them out. Tests/DeploymentScripts.Tests.ps1 pins this roster against the
# profiles - edit both together, never one alone.
function Get-OmegaBraveOriginNames {
    return @(
        "BraveAIChatEnabled", "BraveDeAmpEnabled", "BraveDebouncingEnabled",
        "BraveGlobalPrivacyControlEnabled", "BraveLocalAIEnabled", "BraveNewsDisabled",
        "BraveP3AEnabled", "BravePlaylistEnabled",
        "BraveReduceLanguageEnabled", "BraveRewardsDisabled",
        "BraveShieldsDisabledForUrls", "BraveShieldsEnabledForUrls",
        "BraveSpeedreaderEnabled", "BraveStatsPingEnabled", "BraveSyncUrl",
        "BraveTalkDisabled", "BraveTrackingQueryParametersFilteringEnabled",
        "BraveVPNDisabled", "BraveWalletDisabled",
        "BraveWaybackMachineEnabled", "BraveWebDiscoveryEnabled",
        "DefaultBraveAdblockSetting", "DefaultBraveFingerprintingV2Setting",
        "DefaultBraveHttpsUpgradeSetting", "DefaultBraveReferrersSetting",
        "DefaultBraveRemember1PStorageSetting", "EmailAliasesEnabled",
        "PsstEnabled", "TorDisabled"
    )
}

function Get-OmegaTierPolicyNames {
    return @{
        "BraveOnly" = @(
            "BraveAIChatEnabled"
            "BraveDeAmpEnabled"
            "BraveDebouncingEnabled"
            "BraveNewsDisabled"
            "BraveP3AEnabled"
            "BravePlaylistEnabled"
            "BraveReduceLanguageEnabled"
            "BraveRewardsDisabled"
            "BraveShieldsDisabledForUrls"
            "BraveShieldsEnabledForUrls"
            "BraveSpeedreaderEnabled"
            "BraveStatsPingEnabled"
            "BraveTalkDisabled"
            "BraveTrackingQueryParametersFilteringEnabled"
            "BraveVPNDisabled"
            "BraveWalletDisabled"
            "BraveWaybackMachineEnabled"
            "BraveWebDiscoveryEnabled"
            "DefaultBraveAdblockSetting"
            "DefaultBraveFingerprintingV2Setting"
            "EmailAliasesEnabled"
            "TorDisabled"
        )
        "Essential" = @(
            "AdsSettingForIntrusiveAdsSites"
            "AlternateErrorPagesEnabled"
            "AlternativeBrowserParameters"
            "AlternativeBrowserPath"
            "AudioCaptureAllowed"
            "AudioCaptureAllowedUrls"
            "AutofillGenAiSettings"
            "AutomatedPasswordChangeSettings"
            "BackgroundModeEnabled"
            "BraveGlobalPrivacyControlEnabled"
            "BraveLocalAIEnabled"
            "BrowserLegacyExtensionPointsBlocked"
            "BrowserNetworkTimeQueriesEnabled"
            "BrowserSwitcherChromeParameters"
            "BrowserSwitcherChromePath"
            "BrowserSwitcherDelay"
            "BrowserSwitcherEnabled"
            "BrowserSwitcherExternalGreylistUrl"
            "BrowserSwitcherExternalSitelistUrl"
            "BrowserSwitcherKeepLastChromeTab"
            "BrowserSwitcherParsingMode"
            "BrowserSwitcherUrlGreylist"
            "BrowserSwitcherUrlList"
            "BrowserSwitcherUseIeSitelist"
            "BuiltInAIAPIsEnabled"
            "ComponentUpdatesEnabled"
            "DefaultClipboardSetting"
            "IncognitoModeAvailability"
            "DefaultWebBluetoothGuardSetting"
            "DefaultWebHidGuardSetting"
            "DefaultWebUsbGuardSetting"
            "DomainReliabilityAllowed"
            "DownloadRestrictions"
            "EnableExperimentalPolicies"
            "EnableOnlineRevocationChecks"
            "EncryptedClientHelloEnabled"
            "ExtensionInstallSources"
            "ExtensionInstallTypeBlocklist"
            "FeedbackSurveysEnabled"
            "GeminiActOnWebAllowedForURLs"
            "GeminiActOnWebBlockedForURLs"
            "GeminiChromeFileUploadSettings"
            "GoogleSearchSidePanelEnabled"
            "MetricsReportingEnabled"
            "PaymentMethodQueryEnabled"
            "PrefetchWithServiceWorkerEnabled"
            "ProtectedContentIdentifiersAllowed"
            "ProxySettings"
            "PsstEnabled"
            "NotificationsAllowedForUrls"
            "PasswordProtectionWarningTrigger"
            "SafeBrowsingProtectionLevel"
            "SafeBrowsingDeepScanningEnabled"
            "SafeBrowsingSurveysEnabled"
            "ScreenCaptureAllowed"
            "ScreenCaptureAllowedByOrigins"
            "SearchSuggestEnabled"
            "SpellcheckEnabled"
            "SuppressDifferentOriginSubframeDialogs"
            "ThirdPartyAiChatSettings"
            "TryOnYouSettings"
            "UrlKeyedAnonymizedDataCollectionEnabled"
            "VideoCaptureAllowed"
            "VideoCaptureAllowedUrls"
            "VoiceTypingSettings"
            "WebRtcDiagnosticLogCollectionAllowedForOrigins"
            "WebRtcEventLogCollectionAllowed"
            "WebRtcTextLogCollectionAllowed"
        )
        "Balanced" = @(
            "AccessCodeCastDeviceDuration"
            "AccessCodeCastEnabled"
            "ApplicationBoundEncryptionEnabled"
            "AudioSandboxEnabled"
            "AutofillSettings"
            "BlockThirdPartyCookies"
            "BraveSyncUrl"
            "BuiltInDnsClientEnabled"
            "ChromeVariations"
            "DefaultBraveHttpsUpgradeSetting"
            "DefaultBraveReferrersSetting"
            "DefaultGeolocationSetting"
            "DefaultNotificationsSetting"
            "DefaultPopupsSetting"
            "DefaultWindowManagementSetting"
            "DeletingUndecryptablePasswordsEnabled"
            "DisableSafeBrowsingProceedAnyway"
            "DnsOverHttpsMode"
            "DownloadDirectory"
            "EnableMediaRouter"
            "ExtensionForceInstallWithSearchOrNewTabOverridesEnabled"
            "ExtensionInstallForcelist"
            "GenAILocalFoundationalModelSettings"
            "HttpsOnlyMode"
            "IntensiveWakeUpThrottlingEnabled"
            "LocalNetworkAccessPermissionsPolicyDefaultEnabled"
            "MediaRecommendationsEnabled"
            "MediaRouterCastAllowAllIPs"
            "NetworkPredictionOptions"
            "NetworkServiceSandboxEnabled"
            "NTPCardsVisible"
            "NTPCustomBackgroundEnabled"
            "NTPOutlookCardVisible"
            "NTPSharepointCardVisible"
            "PasswordDismissCompromisedAlertEnabled"
            "PasswordManagerEnabled"
            "PasswordManagerPasskeysEnabled"
            "PrintHeaderFooter"
            "PrintingLPACSandboxEnabled"
            "PromotionsEnabled"
            "PromptForDownloadLocation"
            "QuicAllowed"
            "RelaunchNotification"
            "RelaunchNotificationPeriod"
            "SharedArrayBufferUnrestrictedAccessAllowed"
            "ShoppingListEnabled"
            "ShowCastIconInToolbar"
            "ShowCastSessionsStartedByOtherDevices"
            "ShowFullUrlsInAddressBar"
            "SitePerProcess"
            "UserFeedbackAllowed"
            "WebRtcIPHandling"
            "WebRtcLocalIpsAllowedUrls"
            "WebRtcPostQuantumKeyAgreement"
        )
        "Advanced" = @(
            "AIModeSettings"
            "AllHttpAuthSchemesAllowedForOrigins"
            "AllowBackForwardCacheForCacheControlNoStorePageEnabled"
            "AllowCrossOriginAuthPrompt"
            "AudioCaptureAllowedUrls"
            "AuthNegotiateDelegateAllowlist"
            "BlockExternalExtensions"
            "BrowserAddPersonEnabled"
            "BrowserGuestModeEnabled"
            "ChromeSuggestionsSettings"
            "CreateThemesSettings"
            "DefaultIdleDetectionSetting"
            "DefaultJavaScriptSetting"
            "DefaultLocalFontsSetting"
            "DefaultSensorsSetting"
            "DefaultSerialGuardSetting"
            "DevToolsGenAiSettings"
            "DisableAuthNegotiateCnameLookup"
            "DnsOverHttpsMode"
            "EnableAuthNegotiatePort"
            "EnableUnsafeSwiftShader"
            "ExtensionAllowedTypes"
            "ExtensionInstallAllowlist"
            "ExtensionInstallBlocklist"
            "ExtensionSettings"
            "ExternalProtocolDialogShowAlwaysOpenCheckbox"
            "GeminiActOnWebSettings"
            "GeminiSettings"
            "GeminiSparkSettings"
            "HelpMeWriteSettings"
            "HideWebStoreIcon"
            "ImportAutofillFormData"
            "ImportHistory"
            "ImportHomepage"
            "ImportSavedPasswords"
            "ImportSearchEngine"
            "LocalNetworkAccessAllowedForUrls"
            "LocalNetworkAccessBlockedForUrls"
            "LocalNetworkAccessIpAddressSpaceOverrides"
            "LocalNetworkAccessRestrictionsTemporaryOptOut"
            "LoopbackNetworkAllowedForUrls"
            "LoopbackNetworkBlockedForUrls"
            "NativeMessagingAllowlist"
            "NativeMessagingUserLevelHosts"
            "PasswordManagerBlocklist"
            "PasswordSharingEnabled"
            "PrinterTypeDenyList"
            "PrintingAllowedBackgroundGraphicsModes"
            "PrintingBackgroundGraphicsDefault"
            "PrintPreviewUseSystemDefaultPrinter"
            "RemoteAccessHostAllowClientPairing"
            "RemoteAccessHostAllowFileTransfer"
            "RemoteAccessHostAllowPinAuthentication"
            "RemoteAccessHostAllowRelayedConnection"
            "RemoteAccessHostAllowRemoteAccessConnections"
            "RemoteAccessHostAllowRemoteSupportConnections"
            "RemoteAccessHostAllowUiAccessForRemoteAssistance"
            "RemoteAccessHostAllowUrlForwarding"
            "RemoteAccessHostClientDomainList"
            "RemoteAccessHostClipboardSizeBytes"
            "RemoteAccessHostDomainList"
            "RemoteAccessHostFirewallTraversal"
            "RemoteAccessHostMaximumSessionDurationMinutes"
            "RemoteAccessHostRequireCurtain"
            "RemoteAccessHostUdpPortRange"
            "RendererAppContainerEnabled"
            "RestrictCoreSharingOnRenderer"
            "SearchContentSharingSettings"
            "ShowHomeButton"
            "SmartTabSharingSettings"
            "SyncTypesListDisabled"
            "ScreenCaptureAllowedByOrigins"
            "NotificationsAllowedForUrls"
            "TabCompareSettings"
            "VideoCaptureAllowedUrls"
            "WebRtcIPHandlingUrl"
        )
        "Strict" = @(
            "AlwaysOpenPdfExternally"
            "BrowserSignin"
            "BrowsingDataLifetime"
            "CACertificateManagementAllowed"
            "CACertificates"
            "CACertificatesWithConstraints"
            "CADistrustedCertificates"
            "CAHintCertificates"
            "CAPlatformIntegrationEnabled"
            "CertificateTransparencyEnforcementDisabledForUrls"
            "DefaultBraveRemember1PStorageSetting"
            "DefaultCookiesSetting"
            "DefaultFileSystemReadGuardSetting"
            "DefaultFileSystemWriteGuardSetting"
            "DefaultInsecureContentSetting"
            "DefaultJavaScriptJitSetting"
            "DeveloperToolsAvailability"
            "DisablePrintPreview"
            "DisableScreenshots"
            "DnsOverHttpsMode"
            "DnsOverHttpsTemplates"
            "DownloadRestrictions"
            "ImportBookmarks"
            "IncognitoModeAvailability"
            "LocalNetworkAllowedForUrls"
            "LocalNetworkBlockedForUrls"
            "NotificationsAllowedForUrls"
            "PasswordLeakDetectionEnabled"
            "PrinterTypeDenyList"
            "PrintingEnabled"
            "ProtectedContentIdentifiersAllowed"
            "SameOriginTabCaptureAllowedByOrigins"
            "ScreenCaptureAllowedByOrigins"
            "SpellCheckServiceEnabled"
            "SyncDisabled"
            "TabCaptureAllowedByOrigins"
            "TaskManagerEndProcessEnabled"
            "TranslateEnabled"
            "AudioCaptureAllowedUrls"
            "VideoCaptureAllowedUrls"
            "WindowCaptureAllowedByOrigins"
        )
    }
}

function Get-OmegaLevelNames {
    param([string]$Level, [string]$Browser = "Brave")

    $tiers = Get-OmegaTierPolicyNames
    $cumulative = New-Object System.Collections.Generic.HashSet[string] ([System.StringComparer]::Ordinal)
    $order = Get-OmegaLevelOrder
    $tierIndex = [array]::IndexOf($order, $Level)
    if ($tierIndex -lt 0) { return @() }

    $excluded = @()
    if ($Browser -eq "Chrome") { $excluded = @(Get-OmegaBraveOriginNames) }

    for ($i = 0; $i -le $tierIndex; $i++) {
        foreach ($name in @($tiers[$order[$i]])) {
            if ($excluded -contains $name) { continue }
            [void]$cumulative.Add([string]$name)
        }
    }

    return @($cumulative | Sort-Object)
}

function Get-OmegaPolicyRegistryView {
    param([string]$RegistryPath)

    $exists = Test-Path -LiteralPath $RegistryPath
    $valueNames = @()
    $subKeyNames = @()

    if ($exists) {
        $item = Get-Item -LiteralPath $RegistryPath -ErrorAction SilentlyContinue
        if ($null -ne $item -and $null -ne $item.Property) {
            $valueNames = @($item.Property)
        }
        $children = @(Get-ChildItem -LiteralPath $RegistryPath -ErrorAction SilentlyContinue)
        foreach ($child in $children) {
            if ($null -ne $child.PSChildName) {
                $subKeyNames += [string]$child.PSChildName
            }
        }
    }

    return [pscustomobject]@{
        Exists      = $exists
        ValueNames  = $valueNames
        SubKeyNames = $subKeyNames
    }
}

function Test-OmegaLevelDeployed {
    param([string]$Level, [string]$RegistryPath, [string]$Browser = "Brave")

    $expectedNames = Get-OmegaLevelNames -Level $Level -Browser $Browser
    if (@($expectedNames).Count -eq 0) { return $false }

    $view = Get-OmegaPolicyRegistryView -RegistryPath $RegistryPath
    if (-not $view.Exists) { return $false }

    $available = New-Object System.Collections.Generic.HashSet[string] ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($name in @($view.ValueNames)) { [void]$available.Add([string]$name) }
    foreach ($name in @($view.SubKeyNames)) { [void]$available.Add([string]$name) }

    foreach ($expected in @($expectedNames)) {
        if (-not $available.Contains($expected)) { return $false }
    }

    return $true
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

if ($MyInvocation.InvocationName -ne ".") {
    try {
        if (Test-OmegaLevelDeployed -Level $Level -RegistryPath $RegistryPath -Browser $Browser) {
            exit 0
        }
        exit 1
    } catch {
        exit 1
    }
}
