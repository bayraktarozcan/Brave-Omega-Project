<div align="center">

<br>

# Brave Omega — Policy Catalog

> **Language / Dil** &nbsp;
> [EN English](#-english-catalog) &nbsp;·&nbsp; [TR Türkçe](#-türkçe-katalog)

<br>

</div>

---

<a id="-english-catalog"></a>

# Brave Omega — Policy Catalog

> **Source:** `BraveOmega.ps1` v3.3.0.0 (bilingual EN/TR)\
> **Date:** 2026-12-17\
> **Total unique policies:** 177 (178 declarations; one intentional Strict override)\
> **Type distribution:** 136 DWord · 13 String · 27 MultiString · 1 ExpandString\
> **Validated on:** runtime version detection (no pinned target); Brave Stable, Beta, and Nightly supported; policy definitions reviewed against the Brave Stable ADMX package

---

## Legend

| Column | Meaning |
|--------|---------|
| **#** | Sequential catalog ID |
| **Policy Name** | Chromium/Brave enterprise policy registry name |
| **Type** | Registry data type |
| **Default** | Value applied by Brave Omega |
| **Tier** | First hardening tier that includes this policy |
| **Source** | Platform(s) where this policy is applied |
| **Risk** | Privacy/Security impact if not applied |

---

## All Policies

| # | Policy Name | Type | Default | Tier | Source | Risk |
|---|-------------|------|---------|------|--------|------|
| 1 | `BraveRewardsDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Brave Rewards data collection |
| 2 | `BraveWalletDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Crypto wallet exposes addresses |
| 3 | `BraveVPNDisabled` | DWord | `1` | BraveOnly | Windows·Linux | VPN service metadata leaks |
| 4 | `BraveAIChatEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Leo AI sends prompts to Brave servers |
| 5 | `BraveTalkDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Video conferencing metadata |
| 6 | `BraveNewsDisabled` | DWord | `1` | BraveOnly | Windows·Linux | News feed network requests |
| 7 | `BravePlaylistEnabled` | DWord | `1` | BraveOnly | Windows·Linux | Playlist enabled; user cannot disable |
| 8 | `BraveSpeedreaderEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Reader mode page analysis |
| 9 | `BraveWaybackMachineEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Internet Archive queries |
| 10 | `BraveP3AEnabled` | DWord | `0` | BraveOnly | Windows·Linux | P3A telemetry data |
| 11 | `BraveStatsPingEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Authentication / status ping |
| 12 | `BraveWebDiscoveryEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Search index contribution |
| 13 | `TorDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Tor integration code path |
| 14 | `BraveDeAmpEnabled` | DWord | `1` | BraveOnly | Windows·Linux | AMP circumvention |
| 15 | `BraveDebouncingEnabled` | DWord | `1` | BraveOnly | Windows·Linux | Bounce tracking |
| 16 | `BraveReduceLanguageEnabled` | DWord | `1` | BraveOnly | Windows·Linux | Language fingerprint |
| 17 | `BraveTrackingQueryParametersFilteringEnabled` | DWord | `1` | BraveOnly | Windows·Linux | URL tracking params |
| 18 | `DefaultBraveAdblockSetting` | DWord | `2` | BraveOnly | Windows·Linux | Shields ad block level |
| 19 | `DefaultBraveFingerprintingV2Setting` | DWord | `3` | BraveOnly | Windows·Linux | Shields fingerprinting level |
| 20 | `BraveShieldsDisabledForUrls` | MultiString | `@()` | BraveOnly | Windows·Linux | Shields bypass list |
| 21 | `BraveShieldsEnabledForUrls` | MultiString | `@()` | BraveOnly | Windows·Linux | Shields force list |
| 22 | `EmailAliasesEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Anonymous email aliases |
| 23 | `SafeBrowsingProtectionLevel` | DWord | `2` | BraveOnly | Windows·Linux | Safe Browsing protection level |
| 24 | `PasswordProtectionWarningTrigger` | DWord | `3` | BraveOnly | Windows·Linux | Password leak warning trigger |
| 25 | `NotificationsAllowedForUrls` | MultiString | `@("https://web.whatsapp.com")` | BraveOnly | Windows·Linux | Allows WhatsApp Web notifications while every other origin stays blocked; Strict clears this list |
| 26 | `MetricsReportingEnabled` | DWord | `0` | Essential | Windows·Linux | Chromium usage/crash metrics |
| 27 | `UrlKeyedAnonymizedDataCollectionEnabled` | DWord | `0` | Essential | Windows·Linux | Visited URLs to Google |
| 28 | `SearchSuggestEnabled` | DWord | `0` | Essential | Windows·Linux | Keystroke data leak |
| 29 | `NetworkPredictionOptions` | DWord | `2` | Essential | Windows·Linux | DNS prefetch / pre-connect |
| 30 | `SpellcheckEnabled` | DWord | `1` | Essential | Windows·Linux | Spellcheck (local engine) |
| 31 | `AlternateErrorPagesEnabled` | DWord | `0` | Essential | Windows·Linux | DNS failure network requests |
| 32 | `BrowserNetworkTimeQueriesEnabled` | DWord | `0` | Essential | Windows·Linux | Time sync to Google |
| 33 | `DomainReliabilityAllowed` | DWord | `0` | Essential | Windows·Linux | Diagnostic data to Google |
| 34 | `BackgroundModeEnabled` | DWord | `0` | Essential | Windows·Linux | Background process tracking |
| 35 | `SafeBrowsingSurveysEnabled` | DWord | `0` | Essential | Windows·Linux | Post-browsing surveys |
| 36 | `WebRtcEventLogCollectionAllowed` | DWord | `0` | Essential | Windows·Linux | WebRTC event logs to Google |
| 37 | `WebRtcTextLogCollectionAllowed` | DWord | `0` | Essential | Windows·Linux | WebRTC text logs to Google |
| 38 | `AudioCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Microphone access |
| 39 | `VideoCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Camera access |
| 40 | `BraveGlobalPrivacyControlEnabled` | DWord | `1` | Essential | Windows·Linux | GPC header |
| 41 | `DefaultWebUsbGuardSetting` | DWord | `2` | Essential | Windows·Linux | USB device access |
| 42 | `DefaultWebBluetoothGuardSetting` | DWord | `2` | Essential | Windows·Linux | Bluetooth device access |
| 43 | `DefaultWebHidGuardSetting` | DWord | `2` | Essential | Windows·Linux | HID device access |
| 44 | `EncryptedClientHelloEnabled` | DWord | `1` | Essential | Windows·Linux | TLS ClientHello encryption |
| 45 | `PaymentMethodQueryEnabled` | DWord | `0` | Essential | Windows·Linux | Payment method fingerprint |
| 46 | `SuppressDifferentOriginSubframeDialogs` | DWord | `1` | Essential | Windows·Linux | Cross-origin dialog abuse |
| 47 | `EnableOnlineRevocationChecks` | DWord | `1` | Essential | Windows·Linux | Certificate revocation checks |
| 48 | `ProxySettings` | String | `{"ProxyMode":"system"}` | Essential | Windows·Linux | Proxy configuration |
| 49 | `ExtensionInstallSources` | MultiString | `@()` | Essential | Windows·Linux | Extension install sources |
| 50 | `ScreenCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Screen capture API |
| 51 | `DownloadRestrictions` | DWord | `4` | Essential | Windows·Linux | Dangerous download warnings suppressed |
| 52 | `AutofillGenAiSettings` | DWord | `2` | Essential | Windows·Linux | AI autofill sends form structure to a model server |
| 53 | `GeminiActOnWebAllowedForURLs` | MultiString | `@()` | Essential | Windows·Linux | An allowlist can re-enable Gemini acting on sites |
| 54 | `GeminiActOnWebBlockedForURLs` | MultiString | `@("*")` | Essential | Windows·Linux | Gemini integrations act on page content |
| 55 | `GeminiChromeFileUploadSettings` | DWord | `1` | Essential | Windows·Linux | File uploads hand documents to Gemini |
| 56 | `ThirdPartyAiChatSettings` | DWord | `1` | Essential | Windows·Linux | Third-party AI chat receives page context |
| 57 | `TryOnYouSettings` | DWord | `2` | Essential | Windows·Linux | Try-on AI sends images to a model server |
| 58 | `VoiceTypingSettings` | DWord | `2` | Essential | Windows·Linux | AI voice typing sends audio to a model server |
| 59 | `AlternativeBrowserParameters` | MultiString | `@()` | Essential | Windows·Linux | Extra parameters reach an external browser |
| 60 | `AlternativeBrowserPath` | String | `(empty)` | Essential | Windows·Linux | Launching an external browser widens the attack surface |
| 61 | `BrowserSwitcherChromeParameters` | MultiString | `@()` | Essential | Windows·Linux | External-browser parameters reach Brave |
| 62 | `BrowserSwitcherChromePath` | String | `(empty)` | Essential | Windows·Linux | A configured path can redirect the switch |
| 63 | `BrowserSwitcherDelay` | DWord | `0` | Essential | Windows·Linux | Only varies the switch timing |
| 64 | `BrowserSwitcherEnabled` | DWord | `0` | Essential | Windows·Linux | Switching hands URLs to a legacy browser |
| 65 | `BrowserSwitcherExternalGreylistUrl` | String | `(empty)` | Essential | Windows·Linux | A remote list rewrites switch rules |
| 66 | `BrowserSwitcherExternalSitelistUrl` | String | `(empty)` | Essential | Windows·Linux | A remote list redirects traffic to another browser |
| 67 | `BrowserSwitcherKeepLastChromeTab` | DWord | `1` | Essential | Windows·Linux | Keeps Brave alive after a switch |
| 68 | `BrowserSwitcherParsingMode` | DWord | `0` | Essential | Windows·Linux | Parsing mode changes which rules match |
| 69 | `BrowserSwitcherUrlGreylist` | MultiString | `@()` | Essential | Windows·Linux | Greylist rules can leave URLs in the wrong browser |
| 70 | `BrowserSwitcherUrlList` | MultiString | `@()` | Essential | Windows·Linux | Listed sites open outside Brave's protections |
| 71 | `BrowserSwitcherUseIeSitelist` | DWord | `0` | Essential | Windows·Linux | Reads IE's site list from the registry |
| 72 | `WebRtcDiagnosticLogCollectionAllowedForOrigins` | MultiString | `@()` | Essential | Windows·Linux | Diagnostic logs expose network details |
| 73 | `WebRtcIPHandling` | String | `disable_non_proxied_udp` | Balanced | Windows·Linux | WebRTC IP exposure |
| 74 | `WebRtcLocalIpsAllowedUrls` | MultiString | `@()` | Balanced | Windows·Linux | Local IP via ICE |
| 75 | `HttpsOnlyMode` | String | `force_enabled` | Balanced | Windows·Linux | HTTPS enforcement |
| 76 | `DnsOverHttpsMode` | String | `automatic` | Balanced | Windows·Linux | Encrypted DNS |
| 77 | `BlockThirdPartyCookies` | DWord | `1` | Balanced | Windows·Linux | Cross-site tracking |
| 78 | `PasswordManagerEnabled` | DWord | `0` | Balanced | Windows·Linux | Built-in password storage |
| 79 | `PasswordManagerPasskeysEnabled` | DWord | `0` | Balanced | Windows·Linux | Passkey storage |
| 80 | `AutofillSettings` | String | `[{"url_pattern":"*","blocked_types":["all"]}]` | Balanced | Windows·Linux | Blocks all autofill data types |
| 81 | `ShowFullUrlsInAddressBar` | DWord | `1` | Balanced | Windows·Linux | Anti-phishing URL display |
| 82 | `QuicAllowed` | DWord | `0` | Balanced | Windows·Linux | QUIC protocol |
| 83 | `ChromeVariations` | DWord | `1` | Balanced | Windows·Linux | Critical field trials only |
| 84 | `NetworkServiceSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | Network sandbox |
| 85 | `AudioSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | Audio sandbox |
| 86 | `DefaultGeolocationSetting` | DWord | `2` | Balanced | Windows·Linux | Device location access |
| 87 | `DefaultNotificationsSetting` | DWord | `2` | Balanced | Windows·Linux | Notification prompts |
| 88 | `DefaultPopupsSetting` | DWord | `2` | Balanced | Windows·Linux | Pop-up windows |
| 89 | `DefaultBraveHttpsUpgradeSetting` | DWord | `2` | Balanced | Windows·Linux | Brave HTTPS upgrade |
| 90 | `DefaultBraveReferrersSetting` | DWord | `2` | Balanced | Windows·Linux | Brave referrer cap |
| 91 | `BraveSyncUrl` | String | `https://sync-v2.brave.com/v2` | Balanced | Windows·Linux | Sync server URL |
| 92 | `DefaultWindowManagementSetting` | DWord | `2` | Balanced | Windows·Linux | Window management permission |
| 93 | `SitePerProcess` | DWord | `1` | Balanced | Windows·Linux | Site isolation |
| 94 | `IntensiveWakeUpThrottlingEnabled` | DWord | `1` | Balanced | Windows·Linux | Background timer throttling |
| 95 | `UserFeedbackAllowed` | DWord | `0` | Balanced | Windows·Linux | User feedback prompts |
| 96 | `ExtensionInstallForcelist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | Balanced | Windows·Linux | Force-installed extension |
| 97 | `DownloadDirectory` | ExpandString | `%USERPROFILE%\Downloads\` | Balanced | Windows·Linux | Download path |
| 98 | `PromptForDownloadLocation` | DWord | `0` | Balanced | Windows·Linux | Download location prompt |
| 99 | `RelaunchNotification` | DWord | `2` | Balanced | Windows·Linux | Browser relaunch notification |
| 100 | `RelaunchNotificationPeriod` | DWord | `3600000` | Balanced | Windows·Linux | Relaunch timer (1 hour) |
| 101 | `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | DWord | `0` | Balanced | Windows·Linux | Local network permission default |
| 102 | `GenAILocalFoundationalModelSettings` | DWord | `1` | Balanced | Windows·Linux | On-device AI model |
| 103 | `DisableSafeBrowsingProceedAnyway` | DWord | `1` | Balanced | Windows·Linux | Malware warning bypass |
| 104 | `WebRtcPostQuantumKeyAgreement` | DWord | `1` | Balanced | Windows·Linux | Without PQ key agreement, WebRTC keys are quantum-exposed |
| 105 | `AccessCodeCastDeviceDuration` | DWord | `0` | Balanced | Windows·Linux | A long-lived entry keeps a cast device visible |
| 106 | `AccessCodeCastEnabled` | DWord | `0` | Balanced | Windows·Linux | Access-code casting reaches unknown devices |
| 107 | `EnableMediaRouter` | DWord | `0` | Balanced | Windows·Linux | Google Cast opens an unmanaged media channel |
| 108 | `MediaRouterCastAllowAllIPs` | DWord | `0` | Balanced | Windows·Linux | Cast can reach devices outside private ranges |
| 109 | `ShowCastIconInToolbar` | DWord | `0` | Balanced | Windows·Linux | A permanent cast entry point invites use |
| 110 | `ShowCastSessionsStartedByOtherDevices` | DWord | `0` | Balanced | Windows·Linux | Other devices' sessions get media controls |
| 111 | `DefaultSensorsSetting` | DWord | `2` | Advanced | Windows·Linux | Device motion/light sensors |
| 112 | `DefaultLocalFontsSetting` | DWord | `2` | Advanced | Windows·Linux | Font fingerprinting |
| 113 | `DefaultSerialGuardSetting` | DWord | `2` | Advanced | Windows·Linux | Serial API access |
| 114 | `DefaultIdleDetectionSetting` | DWord | `2` | Advanced | Windows·Linux | Idle state detection |
| 115 | `BrowserGuestModeEnabled` | DWord | `0` | Advanced | Windows·Linux | Guest profile |
| 116 | `BrowserAddPersonEnabled` | DWord | `0` | Advanced | Windows·Linux | New profile creation |
| 117 | `ImportAutofillFormData` | DWord | `0` | Advanced | Windows·Linux | Cross-browser autofill |
| 118 | `ImportHistory` | DWord | `0` | Advanced | Windows·Linux | Cross-browser history |
| 119 | `ImportSavedPasswords` | DWord | `0` | Advanced | Windows·Linux | Cross-browser passwords |
| 120 | `ImportSearchEngine` | DWord | `0` | Advanced | Windows·Linux | Cross-browser search engine |
| 121 | `ImportHomepage` | DWord | `0` | Advanced | Windows·Linux | Cross-browser homepage |
| 122 | `ExtensionInstallBlocklist` | MultiString | `*` | Advanced | Windows·Linux | Extension blocklist |
| 123 | `ExtensionInstallAllowlist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | Advanced | Windows·Linux | Extension allowlist |
| 124 | `ExtensionAllowedTypes` | MultiString | `extension` | Advanced | Windows·Linux | Allowed extension types |
| 125 | `BlockExternalExtensions` | DWord | `1` | Advanced | Windows·Linux | External extension install |
| 126 | `ExtensionSettings` | String | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | Advanced | Windows·Linux | Extension policy matrix |
| 127 | `NativeMessagingAllowlist` | MultiString | `com.microsoft.outlook.smime.chromenativeapp` | Advanced | Windows·Linux | Native messaging host allowlist |
| 128 | `NativeMessagingUserLevelHosts` | DWord | `1` | Advanced | Windows·Linux | User-level native messaging hosts |
| 129 | `BuiltInDnsClientEnabled` | DWord | `0` | Advanced | Windows·Linux | Built-in DNS client |
| 130 | `ShowHomeButton` | DWord | `0` | Advanced | Windows·Linux | Home button visibility |
| 131 | `HideWebStoreIcon` | DWord | `1` | Advanced | Windows·Linux | Web Store icon |
| 132 | `DefaultJavaScriptSetting` | DWord | `0` | Advanced | Windows·Linux | JavaScript execution |
| 133 | `GeminiSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini AI suggestions |
| 134 | `AIModeSettings` | DWord | `1` | Advanced | Windows·Linux | AI Mode in Search |
| 135 | `ChromeSuggestionsSettings` | DWord | `1` | Advanced | Windows·Linux | Chrome suggestions |
| 136 | `CreateThemesSettings` | DWord | `2` | Advanced | Windows·Linux | Theme creation |
| 137 | `DevToolsGenAiSettings` | DWord | `2` | Advanced | Windows·Linux | DevTools AI assistant |
| 138 | `HelpMeWriteSettings` | DWord | `2` | Advanced | Windows·Linux | Help Me Write |
| 139 | `SearchContentSharingSettings` | DWord | `1` | Advanced | Windows·Linux | Search content sharing |
| 140 | `SmartTabSharingSettings` | DWord | `1` | Advanced | Windows·Linux | Smart tab sharing |
| 141 | `TabCompareSettings` | DWord | `2` | Advanced | Windows·Linux | Tab comparison |
| 142 | `GeminiActOnWebSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini web actions |
| 143 | `GeminiSparkSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini page spark |
| 144 | `RendererAppContainerEnabled` | DWord | `1` | Advanced | Windows·Linux | Renderer sandbox |
| 145 | `LocalNetworkAccessAllowedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | Local network allowlist |
| 146 | `LocalNetworkAccessBlockedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | Local network blocklist |
| 147 | `LocalNetworkAccessIpAddressSpaceOverrides` | MultiString | `@()` | Advanced | Windows·Linux | Local network IP overrides |
| 148 | `LocalNetworkAccessRestrictionsTemporaryOptOut` | DWord | `0` | Advanced | Windows·Linux | Local network opt-out |
| 149 | `WebRtcIPHandlingUrl` | String | `[{"url":"*","handling":"disable_non_proxied_udp"}]` | Advanced | Windows·Linux | Per-URL handling can override the strict global value |
| 150 | `TranslateEnabled` | DWord | `0` | Strict | Windows·Linux | Text to Google for translation |
| 151 | `DefaultClipboardSetting` | DWord | `2` | Strict | Windows·Linux | Clipboard read/write |
| 152 | `DefaultFileSystemReadGuardSetting` | DWord | `2` | Strict | Windows·Linux | File system read |
| 153 | `DefaultFileSystemWriteGuardSetting` | DWord | `2` | Strict | Windows·Linux | File system write |
| 154 | `DefaultInsecureContentSetting` | DWord | `2` | Strict | Windows·Linux | Mixed content |
| 155 | `DefaultJavaScriptJitSetting` | DWord | `2` | Strict | Windows·Linux | JIT compilation |
| 156 | `DefaultCookiesSetting` | DWord | `2` | Strict | Windows·Linux | All cookies |
| 157 | `ImportBookmarks` | DWord | `0` | Strict | Windows·Linux | Cross-browser bookmarks |
| 158 | `DefaultBraveRemember1PStorageSetting` | DWord | `2` | Strict | Windows·Linux | First-party storage |
| 159 | `IncognitoModeAvailability` | DWord | `1` | Strict | Windows·Linux | Incognito mode |
| 160 | `TaskManagerEndProcessEnabled` | DWord | `0` | Strict | Windows·Linux | Task Manager |
| 161 | `PrintingEnabled` | DWord | `0` | Strict | Windows·Linux | Print function |
| 162 | `DisablePrintPreview` | DWord | `1` | Strict | Windows·Linux | Print preview |
| 163 | `SafeBrowsingDeepScanningEnabled` | DWord | `1` | Strict | Windows·Linux | Server-side download scan |
| 164 | `DeveloperToolsAvailability` | DWord | `2` | Strict | Windows·Linux | Developer Tools |
| 165 | `BrowsingDataLifetime` | String | `{"data_types"=@(…);"time_to_live…"=24}` | Strict | Windows·Linux | Auto-clear browsing data |
| 166 | `AlwaysOpenPdfExternally` | DWord | `1` | Strict | Windows·Linux | Built-in PDF viewer |
| 167 | `CertificateTransparencyEnforcementDisabledForUrls` | MultiString | `@()` | Strict | Windows·Linux | Certificate Transparency |
| 168 | `PasswordLeakDetectionEnabled` | DWord | `1` | Strict | Windows·Linux | Password leak detection |
| 169 | `SpellCheckServiceEnabled` | DWord | `0` | Strict | Windows·Linux | Spell check network service |
| 170 | `BrowserSignin` | DWord | `0` | Strict | Windows·Linux | Chrome sign-in prompt |
| 171 | `SyncDisabled` | DWord | `1` | Strict | Windows·Linux | Brave Sync |
| 172 | `ScreenCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Screen capture allowlist |
| 173 | `SameOriginTabCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Same-origin tab capture |
| 174 | `TabCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Tab capture allowlist |
| 175 | `WindowCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Window capture allowlist |
| 176 | `LocalNetworkAllowedForUrls` | MultiString | `@()` | Strict | Windows·Linux | Local network capture allowlist |
| 177 | `LocalNetworkBlockedForUrls` | MultiString | `@()` | Strict | Windows·Linux | Local network capture blocklist |
| 178 | `BraveRewardsDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Brave Rewards data collection |
| 179 | `BraveWalletDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Crypto wallet exposes addresses |
| 180 | `BraveVPNDisabled` | DWord | `1` | BraveOnly | Windows·Linux | VPN service metadata leaks |
| 181 | `BraveAIChatEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Leo AI sends prompts to Brave servers |
| 182 | `BraveTalkDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Video conferencing metadata |
| 183 | `BraveNewsDisabled` | DWord | `1` | BraveOnly | Windows·Linux | News feed network requests |
| 184 | `BravePlaylistEnabled` | DWord | `1` | BraveOnly | Windows·Linux | Playlist enabled; user cannot disable |
| 185 | `BraveSpeedreaderEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Reader mode page analysis |
| 186 | `BraveWaybackMachineEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Internet Archive queries |
| 187 | `BraveP3AEnabled` | DWord | `0` | BraveOnly | Windows·Linux | P3A telemetry data |
| 188 | `BraveStatsPingEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Authentication / status ping |
| 189 | `BraveWebDiscoveryEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Search index contribution |
| 190 | `TorDisabled` | DWord | `1` | BraveOnly | Windows·Linux | Tor integration code path |
| 191 | `BraveDeAmpEnabled` | DWord | `1` | BraveOnly | Windows·Linux | AMP circumvention |
| 192 | `BraveDebouncingEnabled` | DWord | `1` | BraveOnly | Windows·Linux | Bounce tracking |
| 193 | `BraveReduceLanguageEnabled` | DWord | `1` | BraveOnly | Windows·Linux | Language fingerprint |
| 194 | `BraveTrackingQueryParametersFilteringEnabled` | DWord | `1` | BraveOnly | Windows·Linux | URL tracking params |
| 195 | `DefaultBraveAdblockSetting` | DWord | `2` | BraveOnly | Windows·Linux | Shields ad block level |
| 196 | `DefaultBraveFingerprintingV2Setting` | DWord | `3` | BraveOnly | Windows·Linux | Shields fingerprinting level |
| 197 | `BraveShieldsDisabledForUrls` | MultiString | `@()` | BraveOnly | Windows·Linux | Shields bypass list |
| 198 | `BraveShieldsEnabledForUrls` | MultiString | `@()` | BraveOnly | Windows·Linux | Shields force list |
| 199 | `EmailAliasesEnabled` | DWord | `0` | BraveOnly | Windows·Linux | Anonymous email aliases |
| 200 | `SafeBrowsingProtectionLevel` | DWord | `2` | BraveOnly | Windows·Linux | Safe Browsing protection level |
| 201 | `PasswordProtectionWarningTrigger` | DWord | `3` | BraveOnly | Windows·Linux | Password leak warning trigger |
| 202 | `NotificationsAllowedForUrls` | MultiString | `@("https://web.whatsapp.com")` | BraveOnly | Windows·Linux | Allows WhatsApp Web notifications while every other origin stays blocked; Strict clears this list |
| 203 | `MetricsReportingEnabled` | DWord | `0` | Essential | Windows·Linux | Chromium usage/crash metrics |
| 204 | `UrlKeyedAnonymizedDataCollectionEnabled` | DWord | `0` | Essential | Windows·Linux | Visited URLs to Google |
| 205 | `SearchSuggestEnabled` | DWord | `0` | Essential | Windows·Linux | Keystroke data leak |
| 206 | `NetworkPredictionOptions` | DWord | `2` | Essential | Windows·Linux | DNS prefetch / pre-connect |
| 207 | `SpellcheckEnabled` | DWord | `1` | Essential | Windows·Linux | Spellcheck (local engine) |
| 208 | `AlternateErrorPagesEnabled` | DWord | `0` | Essential | Windows·Linux | DNS failure network requests |
| 209 | `BrowserNetworkTimeQueriesEnabled` | DWord | `0` | Essential | Windows·Linux | Time sync to Google |
| 210 | `DomainReliabilityAllowed` | DWord | `0` | Essential | Windows·Linux | Diagnostic data to Google |
| 211 | `BackgroundModeEnabled` | DWord | `0` | Essential | Windows·Linux | Background process tracking |
| 212 | `SafeBrowsingSurveysEnabled` | DWord | `0` | Essential | Windows·Linux | Post-browsing surveys |
| 213 | `WebRtcEventLogCollectionAllowed` | DWord | `0` | Essential | Windows·Linux | WebRTC event logs to Google |
| 214 | `WebRtcTextLogCollectionAllowed` | DWord | `0` | Essential | Windows·Linux | WebRTC text logs to Google |
| 215 | `AudioCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Microphone access |
| 216 | `VideoCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Camera access |
| 217 | `BraveGlobalPrivacyControlEnabled` | DWord | `1` | Essential | Windows·Linux | GPC header |
| 218 | `DefaultWebUsbGuardSetting` | DWord | `2` | Essential | Windows·Linux | USB device access |
| 219 | `DefaultWebBluetoothGuardSetting` | DWord | `2` | Essential | Windows·Linux | Bluetooth device access |
| 220 | `DefaultWebHidGuardSetting` | DWord | `2` | Essential | Windows·Linux | HID device access |
| 221 | `EncryptedClientHelloEnabled` | DWord | `1` | Essential | Windows·Linux | TLS ClientHello encryption |
| 222 | `PaymentMethodQueryEnabled` | DWord | `0` | Essential | Windows·Linux | Payment method fingerprint |
| 223 | `SuppressDifferentOriginSubframeDialogs` | DWord | `1` | Essential | Windows·Linux | Cross-origin dialog abuse |
| 224 | `EnableOnlineRevocationChecks` | DWord | `1` | Essential | Windows·Linux | Certificate revocation checks |
| 225 | `ProxySettings` | String | `{"ProxyMode":"system"}` | Essential | Windows·Linux | Proxy configuration |
| 226 | `ExtensionInstallSources` | MultiString | `@()` | Essential | Windows·Linux | Extension install sources |
| 227 | `ScreenCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Screen capture API |
| 228 | `DownloadRestrictions` | DWord | `4` | Essential | Windows·Linux | Dangerous download warnings suppressed |
| 229 | `WebRtcIPHandling` | String | `disable_non_proxied_udp` | Balanced | Windows·Linux | WebRTC IP exposure |
| 230 | `WebRtcLocalIpsAllowedUrls` | MultiString | `@()` | Balanced | Windows·Linux | Local IP via ICE |
| 231 | `HttpsOnlyMode` | String | `force_enabled` | Balanced | Windows·Linux | HTTPS enforcement |
| 232 | `DnsOverHttpsMode` | String | `automatic` | Balanced | Windows·Linux | Encrypted DNS |
| 233 | `BlockThirdPartyCookies` | DWord | `1` | Balanced | Windows·Linux | Cross-site tracking |
| 234 | `PasswordManagerEnabled` | DWord | `0` | Balanced | Windows·Linux | Built-in password storage |
| 235 | `PasswordManagerPasskeysEnabled` | DWord | `0` | Balanced | Windows·Linux | Passkey storage |
| 236 | `AutofillSettings` | String | `[{"url_pattern":"*","blocked_types":["all"]}]` | Balanced | Windows·Linux | Blocks all autofill data types |
| 237 | `ShowFullUrlsInAddressBar` | DWord | `1` | Balanced | Windows·Linux | Anti-phishing URL display |
| 238 | `QuicAllowed` | DWord | `0` | Balanced | Windows·Linux | QUIC protocol |
| 239 | `ChromeVariations` | DWord | `1` | Balanced | Windows·Linux | Critical field trials only |
| 240 | `NetworkServiceSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | Network sandbox |
| 241 | `AudioSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | Audio sandbox |
| 242 | `DefaultGeolocationSetting` | DWord | `2` | Balanced | Windows·Linux | Device location access |
| 243 | `DefaultNotificationsSetting` | DWord | `2` | Balanced | Windows·Linux | Notification prompts |
| 244 | `DefaultPopupsSetting` | DWord | `2` | Balanced | Windows·Linux | Pop-up windows |
| 245 | `DefaultBraveHttpsUpgradeSetting` | DWord | `2` | Balanced | Windows·Linux | Brave HTTPS upgrade |
| 246 | `DefaultBraveReferrersSetting` | DWord | `2` | Balanced | Windows·Linux | Brave referrer cap |
| 247 | `BraveSyncUrl` | String | `https://sync-v2.brave.com/v2` | Balanced | Windows·Linux | Sync server URL |
| 248 | `DefaultWindowManagementSetting` | DWord | `2` | Balanced | Windows·Linux | Window management permission |
| 249 | `SitePerProcess` | DWord | `1` | Balanced | Windows·Linux | Site isolation |
| 250 | `IntensiveWakeUpThrottlingEnabled` | DWord | `1` | Balanced | Windows·Linux | Background timer throttling |
| 251 | `UserFeedbackAllowed` | DWord | `0` | Balanced | Windows·Linux | User feedback prompts |
| 252 | `ExtensionInstallForcelist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | Balanced | Windows·Linux | Force-installed extension |
| 253 | `DownloadDirectory` | ExpandString | `%USERPROFILE%\Downloads\` | Balanced | Windows·Linux | Download path |
| 254 | `PromptForDownloadLocation` | DWord | `0` | Balanced | Windows·Linux | Download location prompt |
| 255 | `RelaunchNotification` | DWord | `2` | Balanced | Windows·Linux | Browser relaunch notification |
| 256 | `RelaunchNotificationPeriod` | DWord | `3600000` | Balanced | Windows·Linux | Relaunch timer (1 hour) |
| 257 | `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | DWord | `0` | Balanced | Windows·Linux | Local network permission default |
| 258 | `GenAILocalFoundationalModelSettings` | DWord | `1` | Balanced | Windows·Linux | On-device AI model |
| 259 | `DisableSafeBrowsingProceedAnyway` | DWord | `1` | Balanced | Windows·Linux | Malware warning bypass |
| 260 | `DefaultSensorsSetting` | DWord | `2` | Advanced | Windows·Linux | Device motion/light sensors |
| 261 | `DefaultLocalFontsSetting` | DWord | `2` | Advanced | Windows·Linux | Font fingerprinting |
| 262 | `DefaultSerialGuardSetting` | DWord | `2` | Advanced | Windows·Linux | Serial API access |
| 263 | `DefaultIdleDetectionSetting` | DWord | `2` | Advanced | Windows·Linux | Idle state detection |
| 264 | `BrowserGuestModeEnabled` | DWord | `0` | Advanced | Windows·Linux | Guest profile |
| 265 | `BrowserAddPersonEnabled` | DWord | `0` | Advanced | Windows·Linux | New profile creation |
| 266 | `ImportAutofillFormData` | DWord | `0` | Advanced | Windows·Linux | Cross-browser autofill |
| 267 | `ImportHistory` | DWord | `0` | Advanced | Windows·Linux | Cross-browser history |
| 268 | `ImportSavedPasswords` | DWord | `0` | Advanced | Windows·Linux | Cross-browser passwords |
| 269 | `ImportSearchEngine` | DWord | `0` | Advanced | Windows·Linux | Cross-browser search engine |
| 270 | `ImportHomepage` | DWord | `0` | Advanced | Windows·Linux | Cross-browser homepage |
| 271 | `ExtensionInstallBlocklist` | MultiString | `*` | Advanced | Windows·Linux | Extension blocklist |
| 272 | `ExtensionInstallAllowlist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | Advanced | Windows·Linux | Extension allowlist |
| 273 | `ExtensionAllowedTypes` | MultiString | `extension` | Advanced | Windows·Linux | Allowed extension types |
| 274 | `BlockExternalExtensions` | DWord | `1` | Advanced | Windows·Linux | External extension install |
| 275 | `ExtensionSettings` | String | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | Advanced | Windows·Linux | Extension policy matrix |
| 276 | `NativeMessagingAllowlist` | MultiString | `com.microsoft.outlook.smime.chromenativeapp` | Advanced | Windows·Linux | Native messaging host allowlist |
| 277 | `NativeMessagingUserLevelHosts` | DWord | `1` | Advanced | Windows·Linux | User-level native messaging hosts |
| 278 | `BuiltInDnsClientEnabled` | DWord | `0` | Advanced | Windows·Linux | Built-in DNS client |
| 279 | `ShowHomeButton` | DWord | `0` | Advanced | Windows·Linux | Home button visibility |
| 280 | `HideWebStoreIcon` | DWord | `1` | Advanced | Windows·Linux | Web Store icon |
| 281 | `DefaultJavaScriptSetting` | DWord | `0` | Advanced | Windows·Linux | JavaScript execution |
| 282 | `GeminiSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini AI suggestions |
| 283 | `AIModeSettings` | DWord | `1` | Advanced | Windows·Linux | AI Mode in Search |
| 284 | `ChromeSuggestionsSettings` | DWord | `1` | Advanced | Windows·Linux | Chrome suggestions |
| 285 | `CreateThemesSettings` | DWord | `2` | Advanced | Windows·Linux | Theme creation |
| 286 | `DevToolsGenAiSettings` | DWord | `2` | Advanced | Windows·Linux | DevTools AI assistant |
| 287 | `HelpMeWriteSettings` | DWord | `2` | Advanced | Windows·Linux | Help Me Write |
| 288 | `SearchContentSharingSettings` | DWord | `1` | Advanced | Windows·Linux | Search content sharing |
| 289 | `SmartTabSharingSettings` | DWord | `1` | Advanced | Windows·Linux | Smart tab sharing |
| 290 | `TabCompareSettings` | DWord | `2` | Advanced | Windows·Linux | Tab comparison |
| 291 | `GeminiActOnWebSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini web actions |
| 292 | `GeminiSparkSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini page spark |
| 293 | `RendererAppContainerEnabled` | DWord | `1` | Advanced | Windows·Linux | Renderer sandbox |
| 294 | `LocalNetworkAccessAllowedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | Local network allowlist |
| 295 | `LocalNetworkAccessBlockedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | Local network blocklist |
| 296 | `LocalNetworkAccessIpAddressSpaceOverrides` | MultiString | `@()` | Advanced | Windows·Linux | Local network IP overrides |
| 297 | `LocalNetworkAccessRestrictionsTemporaryOptOut` | DWord | `0` | Advanced | Windows·Linux | Local network opt-out |
| 298 | `TranslateEnabled` | DWord | `0` | Strict | Windows·Linux | Text to Google for translation |
| 299 | `DefaultClipboardSetting` | DWord | `2` | Strict | Windows·Linux | Clipboard read/write |
| 300 | `DefaultFileSystemReadGuardSetting` | DWord | `2` | Strict | Windows·Linux | File system read |
| 301 | `DefaultFileSystemWriteGuardSetting` | DWord | `2` | Strict | Windows·Linux | File system write |
| 302 | `DefaultInsecureContentSetting` | DWord | `2` | Strict | Windows·Linux | Mixed content |
| 303 | `DefaultJavaScriptJitSetting` | DWord | `2` | Strict | Windows·Linux | JIT compilation |
| 304 | `DefaultCookiesSetting` | DWord | `2` | Strict | Windows·Linux | All cookies |
| 305 | `ImportBookmarks` | DWord | `0` | Strict | Windows·Linux | Cross-browser bookmarks |
| 306 | `DefaultBraveRemember1PStorageSetting` | DWord | `2` | Strict | Windows·Linux | First-party storage |
| 307 | `IncognitoModeAvailability` | DWord | `1` | Strict | Windows·Linux | Incognito mode |
| 308 | `TaskManagerEndProcessEnabled` | DWord | `0` | Strict | Windows·Linux | Task Manager |
| 309 | `PrintingEnabled` | DWord | `0` | Strict | Windows·Linux | Print function |
| 310 | `DisablePrintPreview` | DWord | `1` | Strict | Windows·Linux | Print preview |
| 311 | `SafeBrowsingDeepScanningEnabled` | DWord | `1` | Strict | Windows·Linux | Server-side download scan |
| 312 | `DeveloperToolsAvailability` | DWord | `2` | Strict | Windows·Linux | Developer Tools |
| 313 | `BrowsingDataLifetime` | String | `{"data_types"=@(…);"time_to_live…"=24}` | Strict | Windows·Linux | Auto-clear browsing data |
| 314 | `AlwaysOpenPdfExternally` | DWord | `1` | Strict | Windows·Linux | Built-in PDF viewer |
| 315 | `CertificateTransparencyEnforcementDisabledForUrls` | MultiString | `@()` | Strict | Windows·Linux | Certificate Transparency |
| 316 | `PasswordLeakDetectionEnabled` | DWord | `1` | Strict | Windows·Linux | Password leak detection |
| 317 | `SpellCheckServiceEnabled` | DWord | `0` | Strict | Windows·Linux | Spell check network service |
| 318 | `BrowserSignin` | DWord | `0` | Strict | Windows·Linux | Chrome sign-in prompt |
| 319 | `SyncDisabled` | DWord | `1` | Strict | Windows·Linux | Brave Sync |
| 320 | `ScreenCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Screen capture allowlist |
| 321 | `SameOriginTabCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Same-origin tab capture |
| 322 | `TabCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Tab capture allowlist |
| 323 | `WindowCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Window capture allowlist |
| 324 | `LocalNetworkAllowedForUrls` | MultiString | `@()` | Strict | Windows·Linux | Local network capture allowlist |
| 325 | `LocalNetworkBlockedForUrls` | MultiString | `@()` | Strict | Windows·Linux | Local network capture blocklist |

---

## Tier Breakdown

### BraveOnly — 25 policies
All Brave-specific features disabled or restricted. Zero usability impact for power users.

### Essential — 47 policies (+47 = 72 cumulative)
Data leak prevention. No usability impact. Stops all Chromium/Brave telemetry, background networking, and media capture. Blocks USB/Bluetooth/HID device access. Disables generative AI features, Legacy Browser Support and WebRTC diagnostic logs.

### Balanced — 38 policies (+38 = 110 cumulative)
Security & convenience balance. WebRTC hardening, encrypted DNS, cookie blocking, password/autofill disable, permission defaults, site isolation, download controls, Dark Reader extension. Adds WebRTC post-quantum key agreement.

### Advanced — 39 policies (+39 = 149 cumulative)
Extended hardening. Disables sensors, fonts, serial, idle detection, guest mode, cross-browser imports, extension restrictions, JavaScript default off, AI features disabled. Google Cast is disabled end to end and per-URL WebRTC handling is pinned to the strict value.

### Strict — 29 policies (+29 = 177 cumulative)
Maximum privacy. Disables translation, clipboard, file system, JIT, cookies, printing, downloads, developer tools, cloud reporting. Auto-clears browsing data every 24 hours.

---

## Type Distribution

| Type | Count | Percentage |
|------|-------|------------|
| DWord | 136 | 76.8% |
| String | 13 | 7.3% |
| MultiString | 27 | 15.3% |
| ExpandString | 1 | 0.6% |
| **Total (unique)** | **177** | **100%** |

---

## Excluded Policies

| Policy Name | Reason |
|-------------|--------|
| `CloudPrintProxyEnabled` | Deprecated by Chromium; not assigned to any tier and not in the data-layer-derived reset list |

---

## Cross-Platform Availability

| Platform | Script | Notes |
|----------|--------|-------|
| Windows | `BraveOmega.ps1` | Primary target: HKLM registry + Omaha GUID |
| macOS | _(planned)_ | Brave-only tier via `defaults write` |
| Linux | `Install-OmegaLinux.sh` | Brave-only tier via Chromium policy JSON |

All 25 BraveOnly policies are also applied on Linux through the managed JSON installer; macOS support is planned. Windows seals policies in HKLM and anchors them to the Omaha GUID.

---

<!-- ============================================================ -->
<!-- TÜRKÇE / TURKISH                                           -->
<!-- ============================================================ -->

<a id="-türkçe-katalog"></a>

# Brave Omega — Politika Kataloğu

> **Kaynak:** `BraveOmega.ps1` v3.3.0.0 (iki dilli EN/TR)\
> **Tarih:** 2026-12-17\
> **Toplam benzersiz politika:** 177 (178 tanım; bir kasıtlı Katı geçersiz kılma)\
> **Tür dağılımı:** 136 DWord · 13 String · 27 MultiString · 1 ExpandString\
> **Doğrulandı:** çalışma anında sürüm algılama (sabit hedef yok); Brave Stable, Beta ve Nightly desteklenir; politika tanımları Brave Stable ADMX paketine göre gözden geçirilir

---

## Gösterge

| Sütun | Anlamı |
|-------|--------|
| **#** | Sıralı katalog kimliği |
| **Politika Adı** | Chromium/Brave kurumsal politika kayıt defteri adı |
| **Tür** | Kayıt defteri veri türü |
| **Varsayılan** | Brave Omega tarafından uygulanan değer |
| **Katman** | Bu politikayı içeren ilk sıkılaştırma katmanı |
| **Kaynak** | Politikanın uygulandığı platform(lar) |
| **Risk** | Uygulanmadığı takdirde gizlilik/güvenlik etkisi |

---

## Tür Dağılımı

| Tür | Adet | Yüzde |
|-----|------|-------|
| DWord | 136 | %76,8 |
| String | 13 | %7,3 |
| MultiString | 27 | %15,3 |
| ExpandString | 1 | %0,6 |
| **Toplam (benzersiz)** | **177** | **%100** |

---

## Tüm Politikalar

| # | Politika Adı | Tür | Varsayılan | Katman | Kaynak | Risk |
|---|-------------|-----|-----------|--------|--------|------|
| 1 | `BraveRewardsDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Brave Rewards veri toplama |
| 2 | `BraveWalletDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Kripto cüzdan adres ifşası |
| 3 | `BraveVPNDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | VPN hizmeti meta veri sızıntısı |
| 4 | `BraveAIChatEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Leo AI, Brave sunucularına prompt gönderir |
| 5 | `BraveTalkDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Video konferans meta verileri |
| 6 | `BraveNewsDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Haber akışı ağ istekleri |
| 7 | `BravePlaylistEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Playlist etkin; kullanıcı devre dışı bırakamaz |
| 8 | `BraveSpeedreaderEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Okuma modu sayfa analizi |
| 9 | `BraveWaybackMachineEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | İnternet Arşivi sorguları |
| 10 | `BraveP3AEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | P3A telemetri verileri |
| 11 | `BraveStatsPingEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Kimlik doğrulama / durum pingi |
| 12 | `BraveWebDiscoveryEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Arama dizini katkısı |
| 13 | `TorDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Tor entegrasyon kod yolu |
| 14 | `BraveDeAmpEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | AMP atlatma |
| 15 | `BraveDebouncingEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Sıçrama izleme |
| 16 | `BraveReduceLanguageEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Dil parmak izi |
| 17 | `BraveTrackingQueryParametersFilteringEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | URL izleme parametreleri |
| 18 | `DefaultBraveAdblockSetting` | DWord | `2` | Brave Yalnız | Windows·Linux | Kalkan reklam engelleme düzeyi |
| 19 | `DefaultBraveFingerprintingV2Setting` | DWord | `3` | Brave Yalnız | Windows·Linux | Kalkan parmak izi düzeyi |
| 20 | `BraveShieldsDisabledForUrls` | MultiString | `@()` | Brave Yalnız | Windows·Linux | Kalkan atlama listesi |
| 21 | `BraveShieldsEnabledForUrls` | MultiString | `@()` | Brave Yalnız | Windows·Linux | Kalkan zorlama listesi |
| 22 | `EmailAliasesEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Anonim e-posta takma adları |
| 23 | `SafeBrowsingProtectionLevel` | DWord | `2` | Brave Yalnız | Windows·Linux | Safe Browsing koruma düzeyi |
| 24 | `PasswordProtectionWarningTrigger` | DWord | `3` | Brave Yalnız | Windows·Linux | Parola sızıntısı uyarı tetikleyici |
| 25 | `NotificationsAllowedForUrls` | MultiString | `@("https://web.whatsapp.com")` | Brave Yalnız | Windows·Linux | WhatsApp Web bildirimlerine izin verir, diğer tüm kaynaklar engelli kalır; Katı bu listeyi boşaltır |
| 26 | `MetricsReportingEnabled` | DWord | `0` | Temel | Windows·Linux | Chromium kullanım/çökme metrikleri |
| 27 | `UrlKeyedAnonymizedDataCollectionEnabled` | DWord | `0` | Temel | Windows·Linux | Ziyaret edilen URL'ler Google'a |
| 28 | `SearchSuggestEnabled` | DWord | `0` | Temel | Windows·Linux | Tuş vuruşu veri sızıntısı |
| 29 | `NetworkPredictionOptions` | DWord | `2` | Temel | Windows·Linux | DNS ön getirme / ön bağlantı |
| 30 | `SpellcheckEnabled` | DWord | `1` | Temel | Windows·Linux | Yazım denetimi (yerel motor) |
| 31 | `AlternateErrorPagesEnabled` | DWord | `0` | Temel | Windows·Linux | DNS hatasında ağ istekleri |
| 32 | `BrowserNetworkTimeQueriesEnabled` | DWord | `0` | Temel | Windows·Linux | Google'a zaman senkronizasyonu |
| 33 | `DomainReliabilityAllowed` | DWord | `0` | Temel | Windows·Linux | Google'a tanı verisi |
| 34 | `BackgroundModeEnabled` | DWord | `0` | Temel | Windows·Linux | Arka plan işlem izleme |
| 35 | `SafeBrowsingSurveysEnabled` | DWord | `0` | Temel | Windows·Linux | Gezinti sonrası anketler |
| 36 | `WebRtcEventLogCollectionAllowed` | DWord | `0` | Temel | Windows·Linux | WebRTC olay günlükleri Google'a |
| 37 | `WebRtcTextLogCollectionAllowed` | DWord | `0` | Temel | Windows·Linux | WebRTC metin günlükleri Google'a |
| 38 | `AudioCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Mikrofon erişimi |
| 39 | `VideoCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Kamera erişimi |
| 40 | `BraveGlobalPrivacyControlEnabled` | DWord | `1` | Temel | Windows·Linux | GPC başlığı |
| 41 | `DefaultWebUsbGuardSetting` | DWord | `2` | Temel | Windows·Linux | USB cihaz erişimi |
| 42 | `DefaultWebBluetoothGuardSetting` | DWord | `2` | Temel | Windows·Linux | Bluetooth cihaz erişimi |
| 43 | `DefaultWebHidGuardSetting` | DWord | `2` | Temel | Windows·Linux | HID cihaz erişimi |
| 44 | `EncryptedClientHelloEnabled` | DWord | `1` | Temel | Windows·Linux | TLS ClientHello şifreleme |
| 45 | `PaymentMethodQueryEnabled` | DWord | `0` | Temel | Windows·Linux | Ödeme yöntemi parmak izi |
| 46 | `SuppressDifferentOriginSubframeDialogs` | DWord | `1` | Temel | Windows·Linux | Farklı köken alt çerçeve diyalogları |
| 47 | `EnableOnlineRevocationChecks` | DWord | `1` | Temel | Windows·Linux | Sertifika iptal kontrolleri |
| 48 | `ProxySettings` | String | `{"ProxyMode":"system"}` | Temel | Windows·Linux | Vekil sunucu yapılandırması |
| 49 | `ExtensionInstallSources` | MultiString | `@()` | Temel | Windows·Linux | Eklenti yükleme kaynakları |
| 50 | `ScreenCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Ekran yakalama API'si |
| 51 | `DownloadRestrictions` | DWord | `4` | Temel | Windows·Linux | Tehlikeli indirme uyarıları bastırılır |
| 52 | `AutofillGenAiSettings` | DWord | `2` | Temel | Windows·Linux | Otomatik doldurmadaki yapay zeka, form yapısını model sunucusuna gönderir |
| 53 | `GeminiActOnWebAllowedForURLs` | MultiString | `@()` | Temel | Windows·Linux | İzin listesi, Gemini'nin sitelerde eyleme geçmesini yeniden açabilir |
| 54 | `GeminiActOnWebBlockedForURLs` | MultiString | `@("*")` | Temel | Windows·Linux | Gemini entegrasyonları sayfa içeriği üzerinde eylem yapar |
| 55 | `GeminiChromeFileUploadSettings` | DWord | `1` | Temel | Windows·Linux | Dosya yükleme, belgeleri Gemini'ye verir |
| 56 | `ThirdPartyAiChatSettings` | DWord | `1` | Temel | Windows·Linux | Üçüncü taraf yapay zeka sohbeti sayfa bağlamını alır |
| 57 | `TryOnYouSettings` | DWord | `2` | Temel | Windows·Linux | Deneme yapay zekası görselleri model sunucusuna gönderir |
| 58 | `VoiceTypingSettings` | DWord | `2` | Temel | Windows·Linux | Yapay zeka sesle yazma, sesi model sunucusuna gönderir |
| 59 | `AlternativeBrowserParameters` | MultiString | `@()` | Temel | Windows·Linux | Ek parametreler harici tarayıcıya ulaşır |
| 60 | `AlternativeBrowserPath` | String | `(empty)` | Temel | Windows·Linux | Harici tarayıcı başlatmak saldırı yüzeyini genişletir |
| 61 | `BrowserSwitcherChromeParameters` | MultiString | `@()` | Temel | Windows·Linux | Harici tarayıcı parametreleri Brave'e ulaşır |
| 62 | `BrowserSwitcherChromePath` | String | `(empty)` | Temel | Windows·Linux | Yapılandırılmış bir yol geçişi saptırabilir |
| 63 | `BrowserSwitcherDelay` | DWord | `0` | Temel | Windows·Linux | Yalnızca geçiş zamanlamasını değiştirir |
| 64 | `BrowserSwitcherEnabled` | DWord | `0` | Temel | Windows·Linux | Geçiş, URL'leri eski tarayıcıya devreder |
| 65 | `BrowserSwitcherExternalGreylistUrl` | String | `(empty)` | Temel | Windows·Linux | Uzak liste geçiş kurallarını yeniden yazar |
| 66 | `BrowserSwitcherExternalSitelistUrl` | String | `(empty)` | Temel | Windows·Linux | Uzak liste trafiği başka bir tarayıcıya yönlendirir |
| 67 | `BrowserSwitcherKeepLastChromeTab` | DWord | `1` | Temel | Windows·Linux | Geçişten sonra Brave'i açık tutar |
| 68 | `BrowserSwitcherParsingMode` | DWord | `0` | Temel | Windows·Linux | Ayrıştırma modu hangi kuralların eşleştiğini değiştirir |
| 69 | `BrowserSwitcherUrlGreylist` | MultiString | `@()` | Temel | Windows·Linux | Gri liste kuralları URL'leri yanlış tarayıcıda bırakabilir |
| 70 | `BrowserSwitcherUrlList` | MultiString | `@()` | Temel | Windows·Linux | Listedeki siteler Brave korumalarının dışında açılır |
| 71 | `BrowserSwitcherUseIeSitelist` | DWord | `0` | Temel | Windows·Linux | IE'nin site listesini kayıt defterinden okur |
| 72 | `WebRtcDiagnosticLogCollectionAllowedForOrigins` | MultiString | `@()` | Temel | Windows·Linux | Tanılama günlükleri ağ ayrıntılarını ifşa eder |
| 73 | `WebRtcIPHandling` | String | `disable_non_proxied_udp` | Dengeli | Windows·Linux | WebRTC IP ifşası |
| 74 | `WebRtcLocalIpsAllowedUrls` | MultiString | `@()` | Dengeli | Windows·Linux | ICE yoluyla yerel IP |
| 75 | `HttpsOnlyMode` | String | `force_enabled` | Dengeli | Windows·Linux | HTTPS zorlaması |
| 76 | `DnsOverHttpsMode` | String | `automatic` | Dengeli | Windows·Linux | Şifreli DNS |
| 77 | `BlockThirdPartyCookies` | DWord | `1` | Dengeli | Windows·Linux | Siteler arası izleme |
| 78 | `PasswordManagerEnabled` | DWord | `0` | Dengeli | Windows·Linux | Yerleşik parola depolama |
| 79 | `PasswordManagerPasskeysEnabled` | DWord | `0` | Dengeli | Windows·Linux | Passkey depolama |
| 80 | `AutofillSettings` | String | `[{"url_pattern":"*","blocked_types":["all"]}]` | Dengeli | Windows·Linux | Tüm otomatik doldurma veri türlerini engeller |
| 81 | `ShowFullUrlsInAddressBar` | DWord | `1` | Dengeli | Windows·Linux | Oltalama önleme URL gösterimi |
| 82 | `QuicAllowed` | DWord | `0` | Dengeli | Windows·Linux | QUIC protokolü |
| 83 | `ChromeVariations` | DWord | `1` | Dengeli | Windows·Linux | Yalnızca kritik alan denemeleri |
| 84 | `NetworkServiceSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Ağ kum havuzu |
| 85 | `AudioSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Ses kum havuzu |
| 86 | `DefaultGeolocationSetting` | DWord | `2` | Dengeli | Windows·Linux | Cihaz konumu erişimi |
| 87 | `DefaultNotificationsSetting` | DWord | `2` | Dengeli | Windows·Linux | Bildirim istemleri |
| 88 | `DefaultPopupsSetting` | DWord | `2` | Dengeli | Windows·Linux | Açılır pencereler |
| 89 | `DefaultBraveHttpsUpgradeSetting` | DWord | `2` | Dengeli | Windows·Linux | Brave HTTPS yükseltme |
| 90 | `DefaultBraveReferrersSetting` | DWord | `2` | Dengeli | Windows·Linux | Brave yönlendiren sınırı |
| 91 | `BraveSyncUrl` | String | `https://sync-v2.brave.com/v2` | Dengeli | Windows·Linux | Senkronizasyon sunucu URL'si |
| 92 | `DefaultWindowManagementSetting` | DWord | `2` | Dengeli | Windows·Linux | Pencere yönetimi izni |
| 93 | `SitePerProcess` | DWord | `1` | Dengeli | Windows·Linux | Site izolasyonu |
| 94 | `IntensiveWakeUpThrottlingEnabled` | DWord | `1` | Dengeli | Windows·Linux | Arka plan zamanlayıcı kısıtlaması |
| 95 | `UserFeedbackAllowed` | DWord | `0` | Dengeli | Windows·Linux | Kullanıcı geri bildirim istemleri |
| 96 | `ExtensionInstallForcelist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | Dengeli | Windows·Linux | Zorunlu eklenti |
| 97 | `DownloadDirectory` | ExpandString | `%USERPROFILE%\Downloads\` | Dengeli | Windows·Linux | İndirme yolu |
| 98 | `PromptForDownloadLocation` | DWord | `0` | Dengeli | Windows·Linux | İndirme konumu istemi |
| 99 | `RelaunchNotification` | DWord | `2` | Dengeli | Windows·Linux | Tarayıcı yeniden başlatma bildirimi |
| 100 | `RelaunchNotificationPeriod` | DWord | `3600000` | Dengeli | Windows·Linux | Yeniden başlatma zamanlayıcı (1 saat) |
| 101 | `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | DWord | `0` | Dengeli | Windows·Linux | Yerel ağ izin varsayılanı |
| 102 | `GenAILocalFoundationalModelSettings` | DWord | `1` | Dengeli | Windows·Linux | Cihaz içi yapay zeka modeli |
| 103 | `DisableSafeBrowsingProceedAnyway` | DWord | `1` | Dengeli | Windows·Linux | Kötü amaçlı yazılım uyarı atlama |
| 104 | `WebRtcPostQuantumKeyAgreement` | DWord | `1` | Dengeli | Windows·Linux | PQ anahtar anlaşması olmadan WebRTC anahtarları kuantuma açık |
| 105 | `AccessCodeCastDeviceDuration` | DWord | `0` | Dengeli | Windows·Linux | Uzun ömürlü kayıt yayın cihazını görünür tutar |
| 106 | `AccessCodeCastEnabled` | DWord | `0` | Dengeli | Windows·Linux | Erişim kodlu yayın bilinmeyen cihazlara ulaşır |
| 107 | `EnableMediaRouter` | DWord | `0` | Dengeli | Windows·Linux | Google Cast yönetilmeyen bir medya kanalı açar |
| 108 | `MediaRouterCastAllowAllIPs` | DWord | `0` | Dengeli | Windows·Linux | Cast özel aralık dışındaki cihazlara ulaşabilir |
| 109 | `ShowCastIconInToolbar` | DWord | `0` | Dengeli | Windows·Linux | Kalıcı yayın girişi kullanımı davet eder |
| 110 | `ShowCastSessionsStartedByOtherDevices` | DWord | `0` | Dengeli | Windows·Linux | Diğer cihazların oturumları medya denetimi alır |
| 111 | `DefaultSensorsSetting` | DWord | `2` | İleri | Windows·Linux | Hareket/ışık sensörleri |
| 112 | `DefaultLocalFontsSetting` | DWord | `2` | İleri | Windows·Linux | Yazı tipi parmak izi |
| 113 | `DefaultSerialGuardSetting` | DWord | `2` | İleri | Windows·Linux | Serial API erişimi |
| 114 | `DefaultIdleDetectionSetting` | DWord | `2` | İleri | Windows·Linux | Boşta algılama |
| 115 | `BrowserGuestModeEnabled` | DWord | `0` | İleri | Windows·Linux | Misafir profili |
| 116 | `BrowserAddPersonEnabled` | DWord | `0` | İleri | Windows·Linux | Yeni profil oluşturma |
| 117 | `ImportAutofillFormData` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası otomatik doldurma |
| 118 | `ImportHistory` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası geçmiş |
| 119 | `ImportSavedPasswords` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası parolalar |
| 120 | `ImportSearchEngine` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası arama motoru |
| 121 | `ImportHomepage` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası ana sayfa |
| 122 | `ExtensionInstallBlocklist` | MultiString | `*` | İleri | Windows·Linux | Eklenti engelleme listesi |
| 123 | `ExtensionInstallAllowlist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | İleri | Windows·Linux | Eklenti izin listesi |
| 124 | `ExtensionAllowedTypes` | MultiString | `extension` | İleri | Windows·Linux | İzin verilen eklenti türleri |
| 125 | `BlockExternalExtensions` | DWord | `1` | İleri | Windows·Linux | Harici eklenti yükleme |
| 126 | `ExtensionSettings` | String | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | İleri | Windows·Linux | Eklenti politika matrisi |
| 127 | `NativeMessagingAllowlist` | MultiString | `com.microsoft.outlook.smime.chromenativeapp` | İleri | Windows·Linux | S/MIME yerel mesajlaşma ana bilgisayarı |
| 128 | `NativeMessagingUserLevelHosts` | DWord | `1` | İleri | Windows·Linux | Kullanıcı düzeyi yerel mesajlaşma ana bilgisayarları |
| 129 | `BuiltInDnsClientEnabled` | DWord | `0` | İleri | Windows·Linux | Yerleşik DNS istemcisi |
| 130 | `ShowHomeButton` | DWord | `0` | İleri | Windows·Linux | Ana sayfa düğmesi görünürlüğü |
| 131 | `HideWebStoreIcon` | DWord | `1` | İleri | Windows·Linux | Web Mağazası simgesi |
| 132 | `DefaultJavaScriptSetting` | DWord | `0` | İleri | Windows·Linux | JavaScript çalıştırma |
| 133 | `GeminiSettings` | DWord | `1` | İleri | Windows·Linux | Gemini AI önerileri |
| 134 | `AIModeSettings` | DWord | `1` | İleri | Windows·Linux | Arama'da AI Modu |
| 135 | `ChromeSuggestionsSettings` | DWord | `1` | İleri | Windows·Linux | Chrome önerileri |
| 136 | `CreateThemesSettings` | DWord | `2` | İleri | Windows·Linux | Tema oluşturma |
| 137 | `DevToolsGenAiSettings` | DWord | `2` | İleri | Windows·Linux | Geliştirici araçları AI asistanı |
| 138 | `HelpMeWriteSettings` | DWord | `2` | İleri | Windows·Linux | Yazmaya Yardım Et |
| 139 | `SearchContentSharingSettings` | DWord | `1` | İleri | Windows·Linux | Arama içeriği paylaşma |
| 140 | `SmartTabSharingSettings` | DWord | `1` | İleri | Windows·Linux | Akıllı sekme paylaşma |
| 141 | `TabCompareSettings` | DWord | `2` | İleri | Windows·Linux | Sekme karşılaştırma |
| 142 | `GeminiActOnWebSettings` | DWord | `1` | İleri | Windows·Linux | Gemini web işlemleri |
| 143 | `GeminiSparkSettings` | DWord | `1` | İleri | Windows·Linux | Gemini sayfa kıvılcımı |
| 144 | `RendererAppContainerEnabled` | DWord | `1` | İleri | Windows·Linux | İşleyici kum havuzu |
| 145 | `LocalNetworkAccessAllowedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ izin listesi |
| 146 | `LocalNetworkAccessBlockedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ engelleme listesi |
| 147 | `LocalNetworkAccessIpAddressSpaceOverrides` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ IP overrides |
| 148 | `LocalNetworkAccessRestrictionsTemporaryOptOut` | DWord | `0` | İleri | Windows·Linux | Yerel ağ çıkış seçeneği |
| 149 | `WebRtcIPHandlingUrl` | String | `[{"url":"*","handling":"disable_non_proxied_udp"}]` | İleri | Windows·Linux | URL bazlı işleme sıkı genel değeri geçersiz kılabilir |
| 150 | `TranslateEnabled` | DWord | `0` | Katı | Windows·Linux | Google'a çeviri için metin |
| 151 | `DefaultClipboardSetting` | DWord | `2` | Katı | Windows·Linux | Pano okuma/yazma |
| 152 | `DefaultFileSystemReadGuardSetting` | DWord | `2` | Katı | Windows·Linux | Dosya sistemi okuma |
| 153 | `DefaultFileSystemWriteGuardSetting` | DWord | `2` | Katı | Windows·Linux | Dosya sistemi yazma |
| 154 | `DefaultInsecureContentSetting` | DWord | `2` | Katı | Windows·Linux | Karma içerik |
| 155 | `DefaultJavaScriptJitSetting` | DWord | `2` | Katı | Windows·Linux | JIT derleme |
| 156 | `DefaultCookiesSetting` | DWord | `2` | Katı | Windows·Linux | Tüm çerezler |
| 157 | `ImportBookmarks` | DWord | `0` | Katı | Windows·Linux | Tarayıcılar arası yer imleri |
| 158 | `DefaultBraveRemember1PStorageSetting` | DWord | `2` | Katı | Windows·Linux | Birinci taraf depolama |
| 159 | `IncognitoModeAvailability` | DWord | `1` | Katı | Windows·Linux | Gizli mod |
| 160 | `TaskManagerEndProcessEnabled` | DWord | `0` | Katı | Windows·Linux | Görev Yöneticisi |
| 161 | `PrintingEnabled` | DWord | `0` | Katı | Windows·Linux | Yazdırma işlevi |
| 162 | `DisablePrintPreview` | DWord | `1` | Katı | Windows·Linux | Yazdırma önizleme |
| 163 | `SafeBrowsingDeepScanningEnabled` | DWord | `1` | Katı | Windows·Linux | Sunucu tarafı indirme taraması |
| 164 | `DeveloperToolsAvailability` | DWord | `2` | Katı | Windows·Linux | Geliştirici araçları |
| 165 | `BrowsingDataLifetime` | String | `{"data_types"=@(…);"time_to_live…"=24}` | Katı | Windows·Linux | Otomatik gezinti verisi temizleme |
| 166 | `AlwaysOpenPdfExternally` | DWord | `1` | Katı | Windows·Linux | Yerleşik PDF görüntüleyici |
| 167 | `CertificateTransparencyEnforcementDisabledForUrls` | MultiString | `@()` | Katı | Windows·Linux | Sertifika Saydamlığı |
| 168 | `PasswordLeakDetectionEnabled` | DWord | `1` | Katı | Windows·Linux | Parola sızıntısı algılama |
| 169 | `SpellCheckServiceEnabled` | DWord | `0` | Katı | Windows·Linux | Yazım denetimi ağ hizmeti |
| 170 | `BrowserSignin` | DWord | `0` | Katı | Windows·Linux | Chrome giriş istemi |
| 171 | `SyncDisabled` | DWord | `1` | Katı | Windows·Linux | Brave Sync |
| 172 | `ScreenCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Ekran yakalama izin listesi |
| 173 | `SameOriginTabCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Aynı köken sekme yakalama |
| 174 | `TabCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Sekme yakalama izin listesi |
| 175 | `WindowCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Pencere yakalama izin listesi |
| 176 | `LocalNetworkAllowedForUrls` | MultiString | `@()` | Katı | Windows·Linux | Yerel ağ yakalama izin listesi |
| 177 | `LocalNetworkBlockedForUrls` | MultiString | `@()` | Katı | Windows·Linux | Yerel ağ yakalama engelleme listesi |
| 178 | `BraveRewardsDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Brave Rewards veri toplama |
| 179 | `BraveWalletDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Kripto cüzdan adres ifşası |
| 180 | `BraveVPNDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | VPN hizmeti meta veri sızıntısı |
| 181 | `BraveAIChatEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Leo AI, Brave sunucularına prompt gönderir |
| 182 | `BraveTalkDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Video konferans meta verileri |
| 183 | `BraveNewsDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Haber akışı ağ istekleri |
| 184 | `BravePlaylistEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Playlist etkin; kullanıcı devre dışı bırakamaz |
| 185 | `BraveSpeedreaderEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Okuma modu sayfa analizi |
| 186 | `BraveWaybackMachineEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | İnternet Arşivi sorguları |
| 187 | `BraveP3AEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | P3A telemetri verileri |
| 188 | `BraveStatsPingEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Kimlik doğrulama / durum pingi |
| 189 | `BraveWebDiscoveryEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Arama dizini katkısı |
| 190 | `TorDisabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Tor entegrasyon kod yolu |
| 191 | `BraveDeAmpEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | AMP atlatma |
| 192 | `BraveDebouncingEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Sıçrama izleme |
| 193 | `BraveReduceLanguageEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | Dil parmak izi |
| 194 | `BraveTrackingQueryParametersFilteringEnabled` | DWord | `1` | Brave Yalnız | Windows·Linux | URL izleme parametreleri |
| 195 | `DefaultBraveAdblockSetting` | DWord | `2` | Brave Yalnız | Windows·Linux | Kalkan reklam engelleme düzeyi |
| 196 | `DefaultBraveFingerprintingV2Setting` | DWord | `3` | Brave Yalnız | Windows·Linux | Kalkan parmak izi düzeyi |
| 197 | `BraveShieldsDisabledForUrls` | MultiString | `@()` | Brave Yalnız | Windows·Linux | Kalkan atlama listesi |
| 198 | `BraveShieldsEnabledForUrls` | MultiString | `@()` | Brave Yalnız | Windows·Linux | Kalkan zorlama listesi |
| 199 | `EmailAliasesEnabled` | DWord | `0` | Brave Yalnız | Windows·Linux | Anonim e-posta takma adları |
| 200 | `SafeBrowsingProtectionLevel` | DWord | `2` | Brave Yalnız | Windows·Linux | Safe Browsing koruma düzeyi |
| 201 | `PasswordProtectionWarningTrigger` | DWord | `3` | Brave Yalnız | Windows·Linux | Parola sızıntısı uyarı tetikleyici |
| 202 | `NotificationsAllowedForUrls` | MultiString | `@("https://web.whatsapp.com")` | Brave Yalnız | Windows·Linux | WhatsApp Web bildirimlerine izin verir, diğer tüm kaynaklar engelli kalır; Katı bu listeyi boşaltır |
| 203 | `MetricsReportingEnabled` | DWord | `0` | Temel | Windows·Linux | Chromium kullanım/çökme metrikleri |
| 204 | `UrlKeyedAnonymizedDataCollectionEnabled` | DWord | `0` | Temel | Windows·Linux | Ziyaret edilen URL'ler Google'a |
| 205 | `SearchSuggestEnabled` | DWord | `0` | Temel | Windows·Linux | Tuş vuruşu veri sızıntısı |
| 206 | `NetworkPredictionOptions` | DWord | `2` | Temel | Windows·Linux | DNS ön getirme / ön bağlantı |
| 207 | `SpellcheckEnabled` | DWord | `1` | Temel | Windows·Linux | Yazım denetimi (yerel motor) |
| 208 | `AlternateErrorPagesEnabled` | DWord | `0` | Temel | Windows·Linux | DNS hatasında ağ istekleri |
| 209 | `BrowserNetworkTimeQueriesEnabled` | DWord | `0` | Temel | Windows·Linux | Google'a zaman senkronizasyonu |
| 210 | `DomainReliabilityAllowed` | DWord | `0` | Temel | Windows·Linux | Google'a tanı verisi |
| 211 | `BackgroundModeEnabled` | DWord | `0` | Temel | Windows·Linux | Arka plan işlem izleme |
| 212 | `SafeBrowsingSurveysEnabled` | DWord | `0` | Temel | Windows·Linux | Gezinti sonrası anketler |
| 213 | `WebRtcEventLogCollectionAllowed` | DWord | `0` | Temel | Windows·Linux | WebRTC olay günlükleri Google'a |
| 214 | `WebRtcTextLogCollectionAllowed` | DWord | `0` | Temel | Windows·Linux | WebRTC metin günlükleri Google'a |
| 215 | `AudioCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Mikrofon erişimi |
| 216 | `VideoCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Kamera erişimi |
| 217 | `BraveGlobalPrivacyControlEnabled` | DWord | `1` | Temel | Windows·Linux | GPC başlığı |
| 218 | `DefaultWebUsbGuardSetting` | DWord | `2` | Temel | Windows·Linux | USB cihaz erişimi |
| 219 | `DefaultWebBluetoothGuardSetting` | DWord | `2` | Temel | Windows·Linux | Bluetooth cihaz erişimi |
| 220 | `DefaultWebHidGuardSetting` | DWord | `2` | Temel | Windows·Linux | HID cihaz erişimi |
| 221 | `EncryptedClientHelloEnabled` | DWord | `1` | Temel | Windows·Linux | TLS ClientHello şifreleme |
| 222 | `PaymentMethodQueryEnabled` | DWord | `0` | Temel | Windows·Linux | Ödeme yöntemi parmak izi |
| 223 | `SuppressDifferentOriginSubframeDialogs` | DWord | `1` | Temel | Windows·Linux | Farklı köken alt çerçeve diyalogları |
| 224 | `EnableOnlineRevocationChecks` | DWord | `1` | Temel | Windows·Linux | Sertifika iptal kontrolleri |
| 225 | `ProxySettings` | String | `{"ProxyMode":"system"}` | Temel | Windows·Linux | Vekil sunucu yapılandırması |
| 226 | `ExtensionInstallSources` | MultiString | `@()` | Temel | Windows·Linux | Eklenti yükleme kaynakları |
| 227 | `ScreenCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Ekran yakalama API'si |
| 228 | `DownloadRestrictions` | DWord | `4` | Temel | Windows·Linux | Tehlikeli indirme uyarıları bastırılır |
| 229 | `WebRtcIPHandling` | String | `disable_non_proxied_udp` | Dengeli | Windows·Linux | WebRTC IP ifşası |
| 230 | `WebRtcLocalIpsAllowedUrls` | MultiString | `@()` | Dengeli | Windows·Linux | ICE yoluyla yerel IP |
| 231 | `HttpsOnlyMode` | String | `force_enabled` | Dengeli | Windows·Linux | HTTPS zorlaması |
| 232 | `DnsOverHttpsMode` | String | `automatic` | Dengeli | Windows·Linux | Şifreli DNS |
| 233 | `BlockThirdPartyCookies` | DWord | `1` | Dengeli | Windows·Linux | Siteler arası izleme |
| 234 | `PasswordManagerEnabled` | DWord | `0` | Dengeli | Windows·Linux | Yerleşik parola depolama |
| 235 | `PasswordManagerPasskeysEnabled` | DWord | `0` | Dengeli | Windows·Linux | Passkey depolama |
| 236 | `AutofillSettings` | String | `[{"url_pattern":"*","blocked_types":["all"]}]` | Dengeli | Windows·Linux | Tüm otomatik doldurma veri türlerini engeller |
| 237 | `ShowFullUrlsInAddressBar` | DWord | `1` | Dengeli | Windows·Linux | Oltalama önleme URL gösterimi |
| 238 | `QuicAllowed` | DWord | `0` | Dengeli | Windows·Linux | QUIC protokolü |
| 239 | `ChromeVariations` | DWord | `1` | Dengeli | Windows·Linux | Yalnızca kritik alan denemeleri |
| 240 | `NetworkServiceSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Ağ kum havuzu |
| 241 | `AudioSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Ses kum havuzu |
| 242 | `DefaultGeolocationSetting` | DWord | `2` | Dengeli | Windows·Linux | Cihaz konumu erişimi |
| 243 | `DefaultNotificationsSetting` | DWord | `2` | Dengeli | Windows·Linux | Bildirim istemleri |
| 244 | `DefaultPopupsSetting` | DWord | `2` | Dengeli | Windows·Linux | Açılır pencereler |
| 245 | `DefaultBraveHttpsUpgradeSetting` | DWord | `2` | Dengeli | Windows·Linux | Brave HTTPS yükseltme |
| 246 | `DefaultBraveReferrersSetting` | DWord | `2` | Dengeli | Windows·Linux | Brave yönlendiren sınırı |
| 247 | `BraveSyncUrl` | String | `https://sync-v2.brave.com/v2` | Dengeli | Windows·Linux | Senkronizasyon sunucu URL'si |
| 248 | `DefaultWindowManagementSetting` | DWord | `2` | Dengeli | Windows·Linux | Pencere yönetimi izni |
| 249 | `SitePerProcess` | DWord | `1` | Dengeli | Windows·Linux | Site izolasyonu |
| 250 | `IntensiveWakeUpThrottlingEnabled` | DWord | `1` | Dengeli | Windows·Linux | Arka plan zamanlayıcı kısıtlaması |
| 251 | `UserFeedbackAllowed` | DWord | `0` | Dengeli | Windows·Linux | Kullanıcı geri bildirim istemleri |
| 252 | `ExtensionInstallForcelist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | Dengeli | Windows·Linux | Zorunlu eklenti |
| 253 | `DownloadDirectory` | ExpandString | `%USERPROFILE%\Downloads\` | Dengeli | Windows·Linux | İndirme yolu |
| 254 | `PromptForDownloadLocation` | DWord | `0` | Dengeli | Windows·Linux | İndirme konumu istemi |
| 255 | `RelaunchNotification` | DWord | `2` | Dengeli | Windows·Linux | Tarayıcı yeniden başlatma bildirimi |
| 256 | `RelaunchNotificationPeriod` | DWord | `3600000` | Dengeli | Windows·Linux | Yeniden başlatma zamanlayıcı (1 saat) |
| 257 | `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | DWord | `0` | Dengeli | Windows·Linux | Yerel ağ izin varsayılanı |
| 258 | `GenAILocalFoundationalModelSettings` | DWord | `1` | Dengeli | Windows·Linux | Cihaz içi yapay zeka modeli |
| 259 | `DisableSafeBrowsingProceedAnyway` | DWord | `1` | Dengeli | Windows·Linux | Kötü amaçlı yazılım uyarı atlama |
| 260 | `DefaultSensorsSetting` | DWord | `2` | İleri | Windows·Linux | Hareket/ışık sensörleri |
| 261 | `DefaultLocalFontsSetting` | DWord | `2` | İleri | Windows·Linux | Yazı tipi parmak izi |
| 262 | `DefaultSerialGuardSetting` | DWord | `2` | İleri | Windows·Linux | Serial API erişimi |
| 263 | `DefaultIdleDetectionSetting` | DWord | `2` | İleri | Windows·Linux | Boşta algılama |
| 264 | `BrowserGuestModeEnabled` | DWord | `0` | İleri | Windows·Linux | Misafir profili |
| 265 | `BrowserAddPersonEnabled` | DWord | `0` | İleri | Windows·Linux | Yeni profil oluşturma |
| 266 | `ImportAutofillFormData` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası otomatik doldurma |
| 267 | `ImportHistory` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası geçmiş |
| 268 | `ImportSavedPasswords` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası parolalar |
| 269 | `ImportSearchEngine` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası arama motoru |
| 270 | `ImportHomepage` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası ana sayfa |
| 271 | `ExtensionInstallBlocklist` | MultiString | `*` | İleri | Windows·Linux | Eklenti engelleme listesi |
| 272 | `ExtensionInstallAllowlist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | İleri | Windows·Linux | Eklenti izin listesi |
| 273 | `ExtensionAllowedTypes` | MultiString | `extension` | İleri | Windows·Linux | İzin verilen eklenti türleri |
| 274 | `BlockExternalExtensions` | DWord | `1` | İleri | Windows·Linux | Harici eklenti yükleme |
| 275 | `ExtensionSettings` | String | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | İleri | Windows·Linux | Eklenti politika matrisi |
| 276 | `NativeMessagingAllowlist` | MultiString | `com.microsoft.outlook.smime.chromenativeapp` | İleri | Windows·Linux | S/MIME yerel mesajlaşma ana bilgisayarı |
| 277 | `NativeMessagingUserLevelHosts` | DWord | `1` | İleri | Windows·Linux | Kullanıcı düzeyi yerel mesajlaşma ana bilgisayarları |
| 278 | `BuiltInDnsClientEnabled` | DWord | `0` | İleri | Windows·Linux | Yerleşik DNS istemcisi |
| 279 | `ShowHomeButton` | DWord | `0` | İleri | Windows·Linux | Ana sayfa düğmesi görünürlüğü |
| 280 | `HideWebStoreIcon` | DWord | `1` | İleri | Windows·Linux | Web Mağazası simgesi |
| 281 | `DefaultJavaScriptSetting` | DWord | `0` | İleri | Windows·Linux | JavaScript çalıştırma |
| 282 | `GeminiSettings` | DWord | `1` | İleri | Windows·Linux | Gemini AI önerileri |
| 283 | `AIModeSettings` | DWord | `1` | İleri | Windows·Linux | Arama'da AI Modu |
| 284 | `ChromeSuggestionsSettings` | DWord | `1` | İleri | Windows·Linux | Chrome önerileri |
| 285 | `CreateThemesSettings` | DWord | `2` | İleri | Windows·Linux | Tema oluşturma |
| 286 | `DevToolsGenAiSettings` | DWord | `2` | İleri | Windows·Linux | Geliştirici araçları AI asistanı |
| 287 | `HelpMeWriteSettings` | DWord | `2` | İleri | Windows·Linux | Yazmaya Yardım Et |
| 288 | `SearchContentSharingSettings` | DWord | `1` | İleri | Windows·Linux | Arama içeriği paylaşma |
| 289 | `SmartTabSharingSettings` | DWord | `1` | İleri | Windows·Linux | Akıllı sekme paylaşma |
| 290 | `TabCompareSettings` | DWord | `2` | İleri | Windows·Linux | Sekme karşılaştırma |
| 291 | `GeminiActOnWebSettings` | DWord | `1` | İleri | Windows·Linux | Gemini web işlemleri |
| 292 | `GeminiSparkSettings` | DWord | `1` | İleri | Windows·Linux | Gemini sayfa kıvılcımı |
| 293 | `RendererAppContainerEnabled` | DWord | `1` | İleri | Windows·Linux | İşleyici kum havuzu |
| 294 | `LocalNetworkAccessAllowedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ izin listesi |
| 295 | `LocalNetworkAccessBlockedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ engelleme listesi |
| 296 | `LocalNetworkAccessIpAddressSpaceOverrides` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ IP overrides |
| 297 | `LocalNetworkAccessRestrictionsTemporaryOptOut` | DWord | `0` | İleri | Windows·Linux | Yerel ağ çıkış seçeneği |
| 298 | `TranslateEnabled` | DWord | `0` | Katı | Windows·Linux | Google'a çeviri için metin |
| 299 | `DefaultClipboardSetting` | DWord | `2` | Katı | Windows·Linux | Pano okuma/yazma |
| 300 | `DefaultFileSystemReadGuardSetting` | DWord | `2` | Katı | Windows·Linux | Dosya sistemi okuma |
| 301 | `DefaultFileSystemWriteGuardSetting` | DWord | `2` | Katı | Windows·Linux | Dosya sistemi yazma |
| 302 | `DefaultInsecureContentSetting` | DWord | `2` | Katı | Windows·Linux | Karma içerik |
| 303 | `DefaultJavaScriptJitSetting` | DWord | `2` | Katı | Windows·Linux | JIT derleme |
| 304 | `DefaultCookiesSetting` | DWord | `2` | Katı | Windows·Linux | Tüm çerezler |
| 305 | `ImportBookmarks` | DWord | `0` | Katı | Windows·Linux | Tarayıcılar arası yer imleri |
| 306 | `DefaultBraveRemember1PStorageSetting` | DWord | `2` | Katı | Windows·Linux | Birinci taraf depolama |
| 307 | `IncognitoModeAvailability` | DWord | `1` | Katı | Windows·Linux | Gizli mod |
| 308 | `TaskManagerEndProcessEnabled` | DWord | `0` | Katı | Windows·Linux | Görev Yöneticisi |
| 309 | `PrintingEnabled` | DWord | `0` | Katı | Windows·Linux | Yazdırma işlevi |
| 310 | `DisablePrintPreview` | DWord | `1` | Katı | Windows·Linux | Yazdırma önizleme |
| 311 | `SafeBrowsingDeepScanningEnabled` | DWord | `1` | Katı | Windows·Linux | Sunucu tarafı indirme taraması |
| 312 | `DeveloperToolsAvailability` | DWord | `2` | Katı | Windows·Linux | Geliştirici araçları |
| 313 | `BrowsingDataLifetime` | String | `{"data_types"=@(…);"time_to_live…"=24}` | Katı | Windows·Linux | Otomatik gezinti verisi temizleme |
| 314 | `AlwaysOpenPdfExternally` | DWord | `1` | Katı | Windows·Linux | Yerleşik PDF görüntüleyici |
| 315 | `CertificateTransparencyEnforcementDisabledForUrls` | MultiString | `@()` | Katı | Windows·Linux | Sertifika Saydamlığı |
| 316 | `PasswordLeakDetectionEnabled` | DWord | `1` | Katı | Windows·Linux | Parola sızıntısı algılama |
| 317 | `SpellCheckServiceEnabled` | DWord | `0` | Katı | Windows·Linux | Yazım denetimi ağ hizmeti |
| 318 | `BrowserSignin` | DWord | `0` | Katı | Windows·Linux | Chrome giriş istemi |
| 319 | `SyncDisabled` | DWord | `1` | Katı | Windows·Linux | Brave Sync |
| 320 | `ScreenCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Ekran yakalama izin listesi |
| 321 | `SameOriginTabCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Aynı köken sekme yakalama |
| 322 | `TabCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Sekme yakalama izin listesi |
| 323 | `WindowCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Pencere yakalama izin listesi |
| 324 | `LocalNetworkAllowedForUrls` | MultiString | `@()` | Katı | Windows·Linux | Yerel ağ yakalama izin listesi |
| 325 | `LocalNetworkBlockedForUrls` | MultiString | `@()` | Katı | Windows·Linux | Yerel ağ yakalama engelleme listesi |

---

## Katman Bazında Dağılım

### Brave Yalnız — 25 politika
Tüm Brave'e özgü özellikler devre dışı bırakıldı veya kısıtlandı. Güç kullanıcıları için sıfır kullanılabilirlik etkisi.

### Temel — 47 politika (+47 = 72 kümülatif)
Veri sızıntısı önleme. Kullanılabilirlik etkisi yok. Tüm Chromium/Brave telemetrisini, arka plan ağ iletişimini ve medya yakalamayı durdurur. USB/Bluetooth/HID cihaz erişimini engeller. Üretken yapay zeka özelliklerini, Legacy Browser Support'u ve WebRTC tanılama günlüklerini kapatır.

### Dengeli — 38 politika (+38 = 110 kümülatif)
Güvenlik ve kullanım dengesi. WebRTC sıkılaştırması, şifreli DNS, çerez engelleme, parola/otomatik doldurma devre dışı bırakma, izin varsayılanları, site izolasyonu, indirme kontrolleri, Dark Reader eklentisi. WebRTC kuantum sonrası anahtar anlaşmasını ekler.

### İleri — 39 politika (+39 = 149 kümülatif)
Genişletilmiş sıkılaştırma. Sensörler, yazı tipleri, seri bağlantı noktası, boşta algılama, misafir modu, tarayıcılar arası içe aktarmalar, eklenti kısıtlamaları, JavaScript varsayılanı kapalı, yapay zeka özellikleri devre dışı. Google Cast uçtan uca kapatılır ve URL bazlı WebRTC işlemesi sıkı değere sabitlenir.

### Katı — 29 politika (+29 = 177 kümülatif)
Azami gizlilik. Çeviri, pano, dosya sistemi, JIT, çerezler, yazdırma, indirmeler, geliştirici araçları, bulut raporlama devre dışı. Gezinti verilerini her 24 saatte bir otomatik temizler.

---

## Tür Dağılımı

| Tür | Adet | Yüzde |
|-----|------|-------|
| DWord | 136 | %76,8 |
| String | 13 | %7,3 |
| MultiString | 27 | %15,3 |
| ExpandString | 1 | %0,6 |
| **Toplam (benzersiz)** | **177** | **%100** |

---

## Hariç Tutulan Politikalar

| Politika Adı | Gerekçe |
|-------------|---------|
| `CloudPrintProxyEnabled` | Chromium tarafından kullanımdan kaldırıldı; hiçbir katmana atanmamıştır ve veri katmanından türetilen sıfırlama listesinde de yoktur |

---

## Platformlar Arası Kullanılabilirlik

| Platform | Betik | Notlar |
|----------|-------|--------|
| Windows | `BraveOmega.ps1` | Birincil hedef: HKLM kayıt defteri + Omaha GUID |
| macOS | _(planlandı)_ | Yalnızca Brave Yalnız katmanı, `defaults write` ile |
| Linux | `Install-OmegaLinux.sh` | Yalnızca Brave Yalnız katmanı, Chromium politika JSON'u ile |

25 Brave Yalnız politikasının tamamı yönetilen JSON kurucusu aracılığıyla Linux'ta da uygulanır; macOS desteği planlanmaktadır. Windows, politikaları HKLM'de mühürler ve Omaha GUID'ine bağlar.
