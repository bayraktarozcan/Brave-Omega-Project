> **Language / Dil** &nbsp;
> [EN English](#-english) &nbsp;·&nbsp; [TR Türkçe](#-türkçe)

<a id="-english"></a>

# 📋 Policy Reference — Complete Registry Table

Complete policy reference for Brave Omega v3.6.0.0 — **247 enterprise policies** across 5 progressive restriction levels, plus 2 documented legacy HKCU user-preference keys.

---

## Level Overview

| Level | Additional Policies | HKCU | HKLM | Cumulative Total |
| ------- | ---------- | ------ | ------ | ------------ |
| **1. Brave Only** | 22 | — | 22 | Base |
| **2. Essential** ⭐ | 68 | UsageStatsInSample | 90 | Includes Level 1 |
| **3. Balanced** | 54 | UsageStatsInSample | 144 | Includes Levels 1-2 |
| **4. Advanced** | 76 (5 overrides) | UsageStatsInSample | 215 | Includes Levels 1-3 |
| **5. Strict** | 41 (9 overrides) | UsageStatsInSample | 247 | Includes Levels 1-4 |

**Essential is the recommended daily-use tier (performance + basic privacy).** Conscious tradeoff: Essential leaves `NetworkPredictionOptions` unset, so DNS prefetching, pre-connection, and prerendering stay available and user-changeable; Balanced and every higher tier enforce `NetworkPredictionOptions=2` (no network prediction).

## Policy Reference by Level

> All 247 enterprise policies are listed below (plus 2 legacy HKCU keys marked as such) — no need to consult the script. Policies are organized by registry hive and hardening level.

### HKCU — User-Level Preferences (All Levels)

| Registry Key | Hive | Value | Type | Effect |
| -------------- | ------ | ------- | ------ | -------- |
| `UsageStatsInSample` | HKCU | `0` | DWord | Disables browser-level usage statistics sampling |
| `ChromeVariations` | HKCU | `1` | DWord | Restricts Chromium to critical field trials only |
| `usagestats` *(per GUID)* | HKCU | `0` | DWord | Disables Omaha updater telemetry per application GUID |

### Brave Only Level — Brave-Specific Policies (22)

| Registry Key | Value | Type | Effect |
| -------------- | ------- | ------ | -------- |
| `BraveRewardsDisabled` | `1` | DWord | Brave Rewards data collection |
| `BraveWalletDisabled` | `1` | DWord | Crypto wallet exposes addresses |
| `BraveVPNDisabled` | `1` | DWord | VPN service metadata leaks |
| `BraveAIChatEnabled` | `0` | DWord | Leo AI sends prompts to Brave servers |
| `BraveTalkDisabled` | `1` | DWord | Video conferencing metadata |
| `BraveNewsDisabled` | `1` | DWord | News feed network requests |
| `BravePlaylistEnabled` | `1` | DWord | Playlist enabled; user cannot disable |
| `BraveSpeedreaderEnabled` | `0` | DWord | Reader mode page analysis |
| `BraveWaybackMachineEnabled` | `0` | DWord | Internet Archive queries |
| `BraveP3AEnabled` | `0` | DWord | P3A telemetry data |
| `BraveStatsPingEnabled` | `0` | DWord | Authentication / status ping |
| `BraveWebDiscoveryEnabled` | `0` | DWord | Search index contribution |
| `TorDisabled` | `1` | DWord | Tor integration code path |
| `BraveDeAmpEnabled` | `1` | DWord | AMP circumvention |
| `BraveDebouncingEnabled` | `1` | DWord | Bounce tracking |
| `BraveReduceLanguageEnabled` | `1` | DWord | Language fingerprint |
| `BraveTrackingQueryParametersFilteringEnabled` | `1` | DWord | URL tracking params |
| `DefaultBraveAdblockSetting` | `2` | DWord | Shields ad block level |
| `DefaultBraveFingerprintingV2Setting` | `3` | DWord | Shields fingerprinting level |
| `BraveShieldsDisabledForUrls` | `@()` | MultiString | Shields bypass list |
| `BraveShieldsEnabledForUrls` | `@()` | MultiString | Shields force list |
| `EmailAliasesEnabled` | `0` | DWord | Anonymous email aliases |

### Essential Level — Recommended Daily Use: Performance and Basic Privacy (68 Additional)

| Registry Key | Value | Type | Effect |
| -------------- | ------- | ------ | -------- |
| `DefaultClipboardSetting` | `2` | DWord | Blocks clipboard site permission; trusted copy and paste remain available |
| `IncognitoModeAvailability` | `0` | DWord | Incognito mode is enabled; Strict disables it |
| `MetricsReportingEnabled` | `0` | DWord | Chromium usage/crash metrics |
| `UrlKeyedAnonymizedDataCollectionEnabled` | `0` | DWord | Visited URLs to Google |
| `SearchSuggestEnabled` | `0` | DWord | Keystroke data leak |
| `SpellcheckEnabled` | `1` | DWord | Spellcheck (local engine) |
| `AlternateErrorPagesEnabled` | `0` | DWord | DNS failure network requests |
| `BrowserNetworkTimeQueriesEnabled` | `0` | DWord | Time sync to Google |
| `DomainReliabilityAllowed` | `0` | DWord | Diagnostic data to Google |
| `BackgroundModeEnabled` | `0` | DWord | Background process tracking |
| `SafeBrowsingSurveysEnabled` | `0` | DWord | Post-browsing surveys |
| `SafeBrowsingDeepScanningEnabled` | `0` | DWord | Prevents suspicious downloads from being sent to Google for deep scanning |
| `SafeBrowsingProtectionLevel` | `1` | DWord | Standard Safe Browsing protection |
| `PasswordProtectionWarningTrigger` | `1` | DWord | Warns when a protected password is reused on a non-allowed site |
| `NotificationsAllowedForUrls` | `@("https://mail.google.com", "https://outlook.live.com", "https://outlook.office.com", "https://mail.proton.me", "https://mail.yahoo.com", "https://www.icloud.com", "https://app.fastmail.com", "https://mail.zoho.com", "https://web.whatsapp.com")` | MultiString | Allows notifications for listed mail, chat, and meeting origins while every other origin stays blocked; Strict narrows this list to WhatsApp Web |
| `WebRtcEventLogCollectionAllowed` | `0` | DWord | WebRTC event logs to Google |
| `WebRtcTextLogCollectionAllowed` | `0` | DWord | WebRTC text logs to Google |
| `AudioCaptureAllowed` | `0` | DWord | Microphone access |
| `VideoCaptureAllowed` | `0` | DWord | Camera access |
| `AudioCaptureAllowedUrls` | `@("https://chatgpt.com", "https://claude.ai", "https://gemini.google.com", "https://chat.mistral.ai", "https://duck.ai", "https://lumo.proton.me", "https://www.perplexity.ai", "https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Allows microphone access for listed AI assistant and meeting origins while every other origin stays blocked |
| `VideoCaptureAllowedUrls` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Allows camera access for listed meeting origins while every other origin stays blocked |
| `ScreenCaptureAllowedByOrigins` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Allows screen capture for listed meeting origins while every other origin stays blocked |
| `BraveGlobalPrivacyControlEnabled` | `1` | DWord | GPC header |
| `DefaultWebUsbGuardSetting` | `2` | DWord | USB device access |
| `DefaultWebBluetoothGuardSetting` | `2` | DWord | Bluetooth device access |
| `DefaultWebHidGuardSetting` | `2` | DWord | HID device access |
| `EncryptedClientHelloEnabled` | `1` | DWord | TLS ClientHello encryption |
| `PaymentMethodQueryEnabled` | `0` | DWord | Payment method fingerprint |
| `SuppressDifferentOriginSubframeDialogs` | `1` | DWord | Cross-origin dialog abuse |
| `EnableOnlineRevocationChecks` | `0` | DWord | Certificate revocation checks |
| `ProxySettings` | `{"ProxyMode":"system"}` | String | Proxy configuration |
| `ExtensionInstallSources` | `@()` | MultiString | Extension install sources |
| `ScreenCaptureAllowed` | `0` | DWord | Screen capture API |
| `DownloadRestrictions` | `4` | DWord | Blocks downloads confirmed malicious by Safe Browsing |
| `AutofillGenAiSettings` | `2` | DWord | AI autofill sends form structure to a model server |
| `GeminiActOnWebAllowedForURLs` | `@()` | MultiString | An allowlist can re-enable Gemini acting on sites |
| `GeminiActOnWebBlockedForURLs` | `@("*")` | MultiString | Gemini integrations act on page content |
| `GeminiChromeFileUploadSettings` | `1` | DWord | File uploads hand documents to Gemini |
| `ThirdPartyAiChatSettings` | `1` | DWord | Third-party AI chat receives page context |
| `TryOnYouSettings` | `2` | DWord | Try-on AI sends images to a model server |
| `VoiceTypingSettings` | `2` | DWord | AI voice typing sends audio to a model server |
| `AlternativeBrowserParameters` | `@()` | MultiString | Extra parameters reach an external browser |
| `AlternativeBrowserPath` | `(empty)` | String | Launching an external browser widens the attack surface |
| `BrowserSwitcherChromeParameters` | `@()` | MultiString | External-browser parameters reach Brave |
| `BrowserSwitcherChromePath` | `(empty)` | String | A configured path can redirect the switch |
| `BrowserSwitcherDelay` | `0` | DWord | Only varies the switch timing |
| `BrowserSwitcherEnabled` | `0` | DWord | Switching hands URLs to a legacy browser |
| `BrowserSwitcherExternalGreylistUrl` | `(empty)` | String | A remote list rewrites switch rules |
| `BrowserSwitcherExternalSitelistUrl` | `(empty)` | String | A remote list redirects traffic to another browser |
| `BrowserSwitcherKeepLastChromeTab` | `1` | DWord | Keeps Brave alive after a switch |
| `BrowserSwitcherParsingMode` | `0` | DWord | Parsing mode changes which rules match |
| `BrowserSwitcherUrlGreylist` | `@()` | MultiString | Greylist rules can leave URLs in the wrong browser |
| `BrowserSwitcherUrlList` | `@()` | MultiString | Listed sites open outside Brave's protections |
| `BrowserSwitcherUseIeSitelist` | `0` | DWord | Reads IE's site list from the registry |
| `WebRtcDiagnosticLogCollectionAllowedForOrigins` | `@()` | MultiString | Diagnostic logs expose network details |
| `AutomatedPasswordChangeSettings` | `2` | DWord | AI-driven password change can rewrite site credentials |
| `PsstEnabled` | `0` | DWord | Auto-tunes site privacy settings |
| `BraveLocalAIEnabled` | `0` | DWord | Local AI surfaces stay available |
| `BrowserLegacyExtensionPointsBlocked` | `1` | DWord | Legacy extension points stay open |
| `ComponentUpdatesEnabled` | `1` | DWord | Component security updates can be turned off |
| `EnableExperimentalPolicies` | `@()` | MultiString | Experimental policies load |
| `FeedbackSurveysEnabled` | `0` | DWord | In-product surveys collect feedback |
| `BuiltInAIAPIsEnabled` | `0` | DWord | Pages can drive built-in AI models |
| `GoogleSearchSidePanelEnabled` | `0` | DWord | The Google search side panel exposes page context |
| `AdsSettingForIntrusiveAdsSites` | `2` | DWord | Intrusive ad networks track on offending sites |
| `PrefetchWithServiceWorkerEnabled` | `0` | DWord | ServiceWorker-controlled prefetch spends bandwidth unasked |
| `ExtensionInstallTypeBlocklist` | `@("command_line")` | MultiString | Command-line extension installs bypass review |
| `ProtectedContentIdentifiersAllowed` | `1` | DWord | Protected content identifiers (declarative default; overridden to `0` in Strict) |

### Balanced Level — Essential + Security Baseline (54 Additional)

| Registry Key | Value | Type | Effect |
| -------------- | ------- | ------ | -------- |
| `WebRtcIPHandling` | `disable_non_proxied_udp` | String | WebRTC IP exposure |
| `WebRtcLocalIpsAllowedUrls` | `@()` | MultiString | Local IP via ICE |
| `HttpsOnlyMode` | `force_enabled` | String | HTTPS enforcement |
| `DnsOverHttpsMode` | `automatic` | String | Encrypted DNS (`off` in Advanced for centralized DNS; `secure` in Strict) |
| `BlockThirdPartyCookies` | `1` | DWord | Cross-site tracking |
| `PasswordManagerEnabled` | `0` | DWord | Built-in password storage |
| `PasswordManagerPasskeysEnabled` | `0` | DWord | Passkey storage |
| `AutofillSettings` | `[{"url_pattern":"*","blocked_types":["all"]}]` | String | Blocks all autofill data types |
| `ShowFullUrlsInAddressBar` | `1` | DWord | Anti-phishing URL display |
| `QuicAllowed` | `1` | DWord | QUIC protocol (declarative default) |
| `NetworkPredictionOptions` | `2` | DWord | DNS prefetch / pre-connect / prerendering disabled |
| `ChromeVariations` | `1` | DWord | Critical field trials only |
| `NetworkServiceSandboxEnabled` | `1` | DWord | Network sandbox |
| `AudioSandboxEnabled` | `1` | DWord | Audio sandbox |
| `DefaultGeolocationSetting` | `2` | DWord | Device location access |
| `DefaultNotificationsSetting` | `2` | DWord | Notification prompts |
| `DefaultPopupsSetting` | `2` | DWord | Pop-up windows |
| `DefaultBraveHttpsUpgradeSetting` | `2` | DWord | Brave HTTPS upgrade |
| `DefaultBraveReferrersSetting` | `2` | DWord | Brave referrer cap |
| `BraveSyncUrl` | `https://sync-v2.brave.com/v2` | String | Sync server URL |
| `DefaultWindowManagementSetting` | `2` | DWord | Window management permission |
| `SitePerProcess` | `1` | DWord | Site isolation |
| `IntensiveWakeUpThrottlingEnabled` | `1` | DWord | Background timer throttling |
| `UserFeedbackAllowed` | `0` | DWord | User feedback prompts |
| `ExtensionInstallForcelist` | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | MultiString | Force-installed extension |
| `DownloadDirectory` | `%USERPROFILE%\Downloads\` | ExpandString | Download path |
| `PromptForDownloadLocation` | `0` | DWord | Download location prompt |
| `RelaunchNotification` | `2` | DWord | Browser relaunch notification |
| `RelaunchNotificationPeriod` | `3600000` | DWord | Relaunch timer (1 hour) |
| `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | `0` | DWord | Local network permission default |
| `GenAILocalFoundationalModelSettings` | `1` | DWord | On-device AI model |
| `DisableSafeBrowsingProceedAnyway` | `1` | DWord | Malware warning bypass |
| `WebRtcPostQuantumKeyAgreement` | `1` | DWord | Without PQ key agreement, WebRTC keys are quantum-exposed |
| `AccessCodeCastDeviceDuration` | `0` | DWord | A long-lived entry keeps a cast device visible |
| `AccessCodeCastEnabled` | `0` | DWord | Access-code casting reaches unknown devices |
| `EnableMediaRouter` | `0` | DWord | Google Cast opens an unmanaged media channel |
| `MediaRouterCastAllowAllIPs` | `0` | DWord | Cast can reach devices outside private ranges |
| `ShowCastIconInToolbar` | `0` | DWord | A permanent cast entry point invites use |
| `ShowCastSessionsStartedByOtherDevices` | `0` | DWord | Other devices' sessions get media controls |
| `PasswordDismissCompromisedAlertEnabled` | `0` | DWord | A dismissible alert hides a leaked credential |
| `PrintHeaderFooter` | `0` | DWord | Printed headers leak URLs and page metadata |
| `PrintingLPACSandboxEnabled` | `1` | DWord | A weak printing sandbox exposes privileged services |
| `NTPCardsVisible` | `0` | DWord | Behavior-based cards on the new tab page |
| `NTPCustomBackgroundEnabled` | `0` | DWord | Custom backgrounds override the black theme |
| `NTPOutlookCardVisible` | `0` | DWord | Outlook calendar card on the new tab page |
| `NTPSharepointCardVisible` | `0` | DWord | SharePoint/OneDrive card on the new tab page |
| `PromotionsEnabled` | `0` | DWord | Promotional content and welcome pages |
| `ShoppingListEnabled` | `0` | DWord | Shopping list and price tracking |
| `DeletingUndecryptablePasswordsEnabled` | `1` | DWord | Undecryptable passwords stay and break the manager |
| `ExtensionForceInstallWithSearchOrNewTabOverridesEnabled` | `0` | DWord | Forced extensions can hijack search and the new tab page |
| `MediaRecommendationsEnabled` | `0` | DWord | Media recommendations are personalized from browsing |
| `SharedArrayBufferUnrestrictedAccessAllowed` | `0` | DWord | Shared memory widens Spectre-class side channels |
| `ApplicationBoundEncryptionEnabled` | `1` | DWord | Storage keys unbound from the app can be read by others |
| `BuiltInDnsClientEnabled` | `1` | DWord | Built-in DNS client; inherited by higher tiers |

### Advanced Level — Balanced + Enhanced Privacy (76 Total)

| Registry Key | Value | Type | Effect |
| -------------- | ------- | ------ | -------- |
| `DefaultSensorsSetting` | `2` | DWord | Device motion/light sensors |
| `DefaultLocalFontsSetting` | `2` | DWord | Font fingerprinting |
| `DefaultSerialGuardSetting` | `2` | DWord | Serial API access |
| `DefaultIdleDetectionSetting` | `2` | DWord | Idle state detection |
| `BrowserGuestModeEnabled` | `0` | DWord | Guest profile |
| `BrowserAddPersonEnabled` | `0` | DWord | New profile creation |
| `ImportAutofillFormData` | `0` | DWord | Cross-browser autofill |
| `ImportHistory` | `0` | DWord | Cross-browser history |
| `ImportSavedPasswords` | `0` | DWord | Cross-browser passwords |
| `ImportSearchEngine` | `0` | DWord | Cross-browser search engine |
| `ImportHomepage` | `0` | DWord | Cross-browser homepage |
| `ExtensionInstallBlocklist` | `*` | MultiString | Extension blocklist |
| `ExtensionInstallAllowlist` | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | MultiString | Extension allowlist |
| `ExtensionAllowedTypes` | `extension` | MultiString | Allowed extension types |
| `BlockExternalExtensions` | `1` | DWord | External extension install |
| `ExtensionSettings` | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | String | Extension policy matrix |
| `NativeMessagingAllowlist` | `com.microsoft.outlook.smime.chromenativeapp` | MultiString | Native messaging host allowlist |
| `NativeMessagingUserLevelHosts` | `1` | DWord | User-level native messaging hosts |
| `DnsOverHttpsMode` | `off` | String | Disables DoH for centralized OS/network DNS management (override) |
| `NotificationsAllowedForUrls` | `@("https://web.whatsapp.com", "https://outlook.live.com", "https://outlook.office.com")` | MultiString | Narrows the notification allowlist to WhatsApp Web and Outlook (override) |
| `AudioCaptureAllowedUrls` | `@()` | MultiString | Clears inherited microphone allowlist (override) |
| `VideoCaptureAllowedUrls` | `@()` | MultiString | Clears inherited camera allowlist (override) |
| `ScreenCaptureAllowedByOrigins` | `@()` | MultiString | Clears inherited screen-capture allowlist (override) |
| `ShowHomeButton` | `0` | DWord | Home button visibility |
| `HideWebStoreIcon` | `1` | DWord | Web Store icon |
| `DefaultJavaScriptSetting` | `1` | DWord | Allows all sites to run JavaScript |
| `GeminiSettings` | `1` | DWord | Gemini AI suggestions |
| `AIModeSettings` | `1` | DWord | AI Mode in Search |
| `ChromeSuggestionsSettings` | `1` | DWord | Chrome suggestions |
| `CreateThemesSettings` | `2` | DWord | Theme creation |
| `DevToolsGenAiSettings` | `2` | DWord | DevTools AI assistant |
| `HelpMeWriteSettings` | `2` | DWord | Help Me Write |
| `SearchContentSharingSettings` | `1` | DWord | Search content sharing |
| `SmartTabSharingSettings` | `1` | DWord | Smart tab sharing |
| `TabCompareSettings` | `2` | DWord | Tab comparison |
| `GeminiActOnWebSettings` | `1` | DWord | Gemini web actions |
| `GeminiSparkSettings` | `1` | DWord | Gemini page spark |
| `RendererAppContainerEnabled` | `1` | DWord | Renderer sandbox |
| `LocalNetworkAccessAllowedForUrls` | `@()` | MultiString | Local network allowlist |
| `LocalNetworkAccessBlockedForUrls` | `@()` | MultiString | Local network blocklist |
| `LocalNetworkAccessIpAddressSpaceOverrides` | `@(25 CIDR)` | MultiString | Local network IP overrides |
| `LocalNetworkAccessRestrictionsTemporaryOptOut` | `0` | DWord | Local network opt-out |
| `WebRtcIPHandlingUrl` | `[{"url":"*","handling":"disable_non_proxied_udp"}]` | String | Per-URL handling can override the strict global value |
| `AllHttpAuthSchemesAllowedForOrigins` | `@()` | MultiString | An origin allowed every auth scheme can force credential prompts |
| `AllowCrossOriginAuthPrompt` | `0` | DWord | Third-party images can phish credentials across origins |
| `AuthNegotiateDelegateAllowlist` | `(empty)` | String | Delegated Kerberos credentials reach a server |
| `DisableAuthNegotiateCnameLookup` | `1` | DWord | DNS canonical-name lookup feeds the Kerberos SPN |
| `EnableAuthNegotiatePort` | `0` | DWord | A non-standard port enters the Kerberos SPN |
| `LoopbackNetworkAllowedForUrls` | `@()` | MultiString | An allowlist can bypass loopback protections |
| `LoopbackNetworkBlockedForUrls` | `@()` | MultiString | A blocklist entry can cut off a local UI |
| `PasswordManagerBlocklist` | `*` | MultiString | The manager can fill passwords on any site |
| `PasswordSharingEnabled` | `0` | DWord | Passwords leave the device through family sharing |
| `PrinterTypeDenyList` | `local` | MultiString | Native printers expose more than the PDF destination |
| `PrintingAllowedBackgroundGraphicsModes` | `disabled` | String | Background graphics print hidden content |
| `PrintingBackgroundGraphicsDefault` | `disabled` | String | Background graphics default to on |
| `PrintPreviewUseSystemDefaultPrinter` | `0` | DWord | The OS default printer displaces the PDF destination |
| `RemoteAccessHostAllowClientPairing` | `0` | DWord | Pairing removes the per-connection PIN |
| `RemoteAccessHostAllowFileTransfer` | `0` | DWord | Files move over a remote session |
| `RemoteAccessHostAllowPinAuthentication` | `0` | DWord | PIN authentication accepts remote clients |
| `RemoteAccessHostAllowRelayedConnection` | `0` | DWord | Relayed connections traverse NAT and firewalls |
| `RemoteAccessHostAllowRemoteAccessConnections` | `0` | DWord | Unattended remote access can start |
| `RemoteAccessHostAllowRemoteSupportConnections` | `0` | DWord | Remote support sessions can start |
| `RemoteAccessHostAllowUiAccessForRemoteAssistance` | `0` | DWord | A remote user reaches elevated windows |
| `RemoteAccessHostAllowUrlForwarding` | `0` | DWord | Host URLs open in the client browser |
| `RemoteAccessHostClientDomainList` | `@()` | MultiString | Unrestricted client domains can connect |
| `RemoteAccessHostClipboardSizeBytes` | `0` | DWord | The clipboard syncs into a remote session |
| `RemoteAccessHostDomainList` | `@()` | MultiString | Hosts can be shared with any account |
| `RemoteAccessHostFirewallTraversal` | `0` | DWord | STUN discloses the host across firewalls |
| `RemoteAccessHostMaximumSessionDurationMinutes` | `30` | DWord | An unbounded session can last indefinitely |
| `RemoteAccessHostRequireCurtain` | `1` | DWord | Local input stays live during a remote session |
| `RemoteAccessHostUdpPortRange` | `12400-12409` | String | An open UDP range widens the host surface |
| `SyncTypesListDisabled` | `@(11 types)` | MultiString | Every sync type except bookmarks stays off |
| `ExternalProtocolDialogShowAlwaysOpenCheckbox` | `0` | DWord | A permanent always-open consent bypasses future prompts |
| `AllowBackForwardCacheForCacheControlNoStorePageEnabled` | `0` | DWord | no-store pages can reappear from the back/forward cache |
| `RestrictCoreSharingOnRenderer` | `1` | DWord | Renderer memory is exposed to cross-process side channels |
| `EnableUnsafeSwiftShader` | `0` | DWord | The software WebGL fallback carries the removed SwiftShader risk |

### Strict Level — Advanced + Maximum Privacy (32 New Policies, 9 Overrides)

| Registry Key | Value | Type | Effect |
| -------------- | ------- | ------ | -------- |
| `CACertificateManagementAllowed` | `0` | DWord | Users can edit or remove trusted CAs |
| `CACertificates` | `@()` | MultiString | An extra trusted CA extends the trust store |
| `CACertificatesWithConstraints` | `(empty)` | String | Constrained CAs can still be added |
| `CADistrustedCertificates` | `@()` | MultiString | A distrusted certificate is still trusted |
| `CAHintCertificates` | `@()` | MultiString | Hint certificates aid path building |
| `CAPlatformIntegrationEnabled` | `1` | DWord | Platform certificates stop being trusted |
| `DisableScreenshots` | `1` | DWord | In-browser screenshots stay available |
| `VideoCaptureAllowedUrls` | `@("https://web.whatsapp.com")` | MultiString | Narrows the camera allowlist to WhatsApp Web (override) |
| `AudioCaptureAllowedUrls` | `@("https://web.whatsapp.com")` | MultiString | Narrows the microphone allowlist to WhatsApp Web (override) |
| `NotificationsAllowedForUrls` | `@("https://web.whatsapp.com")` | MultiString | Narrows the notification allowlist to WhatsApp Web (override) |
| `TranslateEnabled` | `0` | DWord | Text to Google for translation |
| `DefaultFileSystemReadGuardSetting` | `2` | DWord | File system read |
| `DefaultFileSystemWriteGuardSetting` | `2` | DWord | File system write |
| `DefaultInsecureContentSetting` | `2` | DWord | Mixed content |
| `DefaultJavaScriptJitSetting` | `2` | DWord | JIT compilation |
| `DefaultCookiesSetting` | `2` | DWord | All cookies |
| `ImportBookmarks` | `0` | DWord | Cross-browser bookmarks |
| `DefaultBraveRemember1PStorageSetting` | `2` | DWord | First-party storage |
| `IncognitoModeAvailability` | `1` | DWord | Incognito mode |
| `DownloadRestrictions` | `1` | DWord | Blocks malicious downloads and dangerous file types |
| `ProtectedContentIdentifiersAllowed` | `0` | DWord | Disables protected content identifiers (override) |
| `TaskManagerEndProcessEnabled` | `0` | DWord | Task Manager |
| `PrintingEnabled` | `0` | DWord | Print function |
| `PrinterTypeDenyList` | `local, cloud, extension, pdf` | MultiString | Blocks every printer destination (override) |
| `DisablePrintPreview` | `1` | DWord | Print preview |
| `DeveloperToolsAvailability` | `2` | DWord | Developer Tools |
| `BrowsingDataLifetime` | `{"data_types"=@(…);"time_to_live…"=24}` | String | Auto-clear browsing data |
| `AlwaysOpenPdfExternally` | `1` | DWord | Built-in PDF viewer |
| `CertificateTransparencyEnforcementDisabledForUrls` | `@()` | MultiString | Certificate Transparency |
| `PasswordLeakDetectionEnabled` | `1` | DWord | Password leak detection |
| `SpellCheckServiceEnabled` | `0` | DWord | Spell check network service |
| `BrowserSignin` | `0` | DWord | Chrome sign-in prompt |
| `SyncDisabled` | `1` | DWord | Brave Sync |
| `ScreenCaptureAllowedByOrigins` | `@("https://web.whatsapp.com")` | MultiString | Narrows the screen-capture allowlist to WhatsApp Web (override) |
| `SameOriginTabCaptureAllowedByOrigins` | `@()` | MultiString | Same-origin tab capture |
| `TabCaptureAllowedByOrigins` | `@()` | MultiString | Tab capture allowlist |
| `WindowCaptureAllowedByOrigins` | `@()` | MultiString | Window capture allowlist |
| `LocalNetworkAllowedForUrls` | `@()` | MultiString | Local network capture allowlist |
| `LocalNetworkBlockedForUrls` | `@()` | MultiString | Local network capture blocklist |
| `DnsOverHttpsMode` | `secure` | String | Enforces encrypted DNS (override) |
| `DnsOverHttpsTemplates` | `https://one.one.one.one/dns-query https://dns.quad9.net/dns-query` | String | Strict DoH resolvers (Cloudflare primary, Quad9 fallback) |

> The Advanced profile overrides five inherited policies: `DnsOverHttpsMode`
> (`off`) for centralized OS/network DNS management, `NotificationsAllowedForUrls`
> (WhatsApp Web and Outlook), and it clears the microphone, camera, and
> screen-capture allowlists. It inherits `BuiltInDnsClientEnabled=1` from
> Balanced. The Strict profile overrides nine inherited policies: it narrows all
> four permission allowlists to WhatsApp Web, extends `PrinterTypeDenyList`,
> enforces `DnsOverHttpsMode` (`secure`, paired with `DnsOverHttpsTemplates`), sets
> `ProtectedContentIdentifiersAllowed` to `0`, disables Incognito mode, and
> changes `DownloadRestrictions` to `1`. The 14 overrides across Advanced and
> Strict leave 247 unique policies across 261 declarations.
> `SafeBrowsingDeepScanningEnabled=0`
> is set at Essential and inherited by every higher tier.

---

## Registry Paths

| Hive | Path |
| ------ | ------ |
| **HKCU (Tier 1)** | `HKCU:\Software\BraveSoftware\Brave-Browser` |
| **HKLM (Tier 2)** | `HKLM:\SOFTWARE\Policies\BraveSoftware\Brave` |
| **Omaha GUID (Tier 3)** | `HKCU:\Software\BraveSoftware\Update\ClientState\{GUID}` |

---

## Verification

After running Brave Omega, verify all policies at:

```
brave://policy
```

All 247 policies should show as **Active** (green checkmark).

---

## Excluded Policies (Documented)

| Policy | Reason |
|--------|--------|
| `BraveShieldsDefault` | Not in Brave's official ADMX templates. Shields managed via URL-based policies (`BraveShieldsEnabledForUrls`, `BraveShieldsDisabledForUrls`). Global aggressive mode applied via Preferences JSON, not enterprise registry policy. |

---

## Sources

| Source | URL |
| -------- | ----- |
| Brave ADMX Templates | [brave-core policy templates](https://github.com/brave/brave-core/tree/master/components/policy/resources/templates/policy_definitions/BraveSoftware) |
| Chromium Enterprise Policies | [chromium.org/administrators/policy-list-3](https://www.chromium.org/administrators/policy-list-3) |
| Google Omaha Architecture | [omaha documentation](https://github.com/google/omaha) |

---

## Related Pages

- [🏗️ Architecture](Architecture) — Three-tier enforcement model
- [🔧 Installation](Installation) — How to apply policies
- [🛡️ Security](Security) — Safety model
- [🔍 Troubleshooting](Troubleshooting) — Policy verification issues

---

---

<a id="-türkçe"></a>

# 📋 Politika Başvurusu — Tam Kayıt Defteri Tablosu

Brave Omega v3.6.0.0 için tam politika başvurusu — 5 kademeli ilerleyici kısıtlama düzeyinde **247 kurumsal politika** ve belgelenmiş 2 eski HKCU kullanıcı tercihi anahtarı.

---

## Seviye Genel Bakış

| Seviye | Ek Politikalar | HKCU | HKLM | Kümülatif Toplam |
| -------- | ---------- | ------ | ------ | ----------- |
| **1. Brave Yalnız** | 22 (22 Brave) | — | 22 | Temel |
| **2. Temel** ⭐ | 68 | UsageStatsInSample | 90 | 1. Seviyeyi kapsar |
| **3. Dengeli** | 54 | UsageStatsInSample | 144 | 1-2. Seviyeleri kapsar |
| **4. Gelişmiş** | 76 (5 geçersiz kılma) | UsageStatsInSample | 215 | 1-3. Seviyeleri kapsar |
| **5. Katı** | 41 (9 geçersiz kılma) | UsageStatsInSample | 247 | 1-4. Seviyeleri kapsar |

**Temel, önerilen günlük kullanım katmanıdır (performans + temel gizlilik).** Bilinçli ödün: Temel, `NetworkPredictionOptions` ayarını boş bırakır; böylece DNS ön getirme, ön bağlantı ve sayfa ön işleme kullanılabilir ve kullanıcı tarafından değiştirilebilir kalır. Dengeli ve üzeri tüm katmanlar `NetworkPredictionOptions=2` değerini uygular (ağ öngörüsü yok).

## Seviyelere göre Politika Başvurusu

> 247 kurumsal politikanın tamamı (artık eski olarak işaretlenmiş 2 HKCU anahtarı) aşağıda listelenmiştir — betik kaynağına bakmanıza gerek yok. Politikalar kayıt defteri kovanı ve sıkılaştırma seviyesine göre düzenlenmiştir.

### HKCU — Kullanıcı Düzeyi Tercihleri (Tüm Seviyeler)

| Kayıt Defteri Anahtarı | Kovan | Değer | Tür | Etki |
| ------------------------ | ------- | ------- | ----- | ------ |
| `UsageStatsInSample` | HKCU | `0` | DWord | Tarayıcı düzeyi kullanım istatistikleri örneklemesini devre dışı bırakır |
| `ChromeVariations` | HKCU | `1` | DWord | Chromium'u yalnızca kritik alan denemeleriyle sınırlar |
| `usagestats` *(GUID başına)* | HKCU | `0` | DWord | Uygulama GUID tanımlayıcısı başına Omaha güncelleyici veri aktarımını devre dışı bırakır |

### Brave Yalnız Seviyesi — Brave'e Özgü Politikalar (22)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
| ------------------------ | ------- | ----- | ------ |
| `BraveRewardsDisabled` | `1` | DWord | Brave Rewards veri toplama |
| `BraveWalletDisabled` | `1` | DWord | Kripto cüzdan adres ifşası |
| `BraveVPNDisabled` | `1` | DWord | VPN hizmeti meta veri sızıntısı |
| `BraveAIChatEnabled` | `0` | DWord | Leo AI, Brave sunucularına prompt gönderir |
| `BraveTalkDisabled` | `1` | DWord | Video konferans meta verileri |
| `BraveNewsDisabled` | `1` | DWord | Haber akışı ağ istekleri |
| `BravePlaylistEnabled` | `1` | DWord | Playlist etkin; kullanıcı devre dışı bırakamaz |
| `BraveSpeedreaderEnabled` | `0` | DWord | Okuma modu sayfa analizi |
| `BraveWaybackMachineEnabled` | `0` | DWord | İnternet Arşivi sorguları |
| `BraveP3AEnabled` | `0` | DWord | P3A telemetri verileri |
| `BraveStatsPingEnabled` | `0` | DWord | Kimlik doğrulama / durum pingi |
| `BraveWebDiscoveryEnabled` | `0` | DWord | Arama dizini katkısı |
| `TorDisabled` | `1` | DWord | Tor entegrasyon kod yolu |
| `BraveDeAmpEnabled` | `1` | DWord | AMP atlatma |
| `BraveDebouncingEnabled` | `1` | DWord | Sıçrama izleme |
| `BraveReduceLanguageEnabled` | `1` | DWord | Dil parmak izi |
| `BraveTrackingQueryParametersFilteringEnabled` | `1` | DWord | URL izleme parametreleri |
| `DefaultBraveAdblockSetting` | `2` | DWord | Kalkan reklam engelleme düzeyi |
| `DefaultBraveFingerprintingV2Setting` | `3` | DWord | Kalkan parmak izi düzeyi |
| `BraveShieldsDisabledForUrls` | `@()` | MultiString | Kalkan atlama listesi |
| `BraveShieldsEnabledForUrls` | `@()` | MultiString | Kalkan zorlama listesi |
| `EmailAliasesEnabled` | `0` | DWord | Anonim e-posta takma adları |

### Temel Seviye — Önerilen Günlük Kullanım: Performans ve Temel Gizlilik (68 Ek)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
| ------------------------ | ------- | ----- | ------ |
| `DefaultClipboardSetting` | `2` | DWord | Pano site iznini engeller; güvenilir kopyalama ve yapıştırma kullanılabilir |
| `IncognitoModeAvailability` | `0` | DWord | Gizli mod etkindir; Katı kapatır |
| `MetricsReportingEnabled` | `0` | DWord | Chromium kullanım/çökme metrikleri |
| `UrlKeyedAnonymizedDataCollectionEnabled` | `0` | DWord | Ziyaret edilen URL'ler Google'a |
| `SearchSuggestEnabled` | `0` | DWord | Tuş vuruşu veri sızıntısı |
| `SpellcheckEnabled` | `1` | DWord | Yazım denetimi (yerel motor) |
| `AlternateErrorPagesEnabled` | `0` | DWord | DNS hatasında ağ istekleri |
| `BrowserNetworkTimeQueriesEnabled` | `0` | DWord | Google'a zaman senkronizasyonu |
| `DomainReliabilityAllowed` | `0` | DWord | Google'a tanı verisi |
| `BackgroundModeEnabled` | `0` | DWord | Arka plan işlem izleme |
| `SafeBrowsingSurveysEnabled` | `0` | DWord | Gezinti sonrası anketler |
| `SafeBrowsingDeepScanningEnabled` | `0` | DWord | Şüpheli indirmelerin Google'a derin tarama için gönderilmesini önler |
| `SafeBrowsingProtectionLevel` | `1` | DWord | Standart Safe Browsing koruması |
| `PasswordProtectionWarningTrigger` | `1` | DWord | Korumalı parolanın izin verilmeyen sitede yeniden kullanımında uyarır |
| `NotificationsAllowedForUrls` | `@("https://mail.google.com", "https://outlook.live.com", "https://outlook.office.com", "https://mail.proton.me", "https://mail.yahoo.com", "https://www.icloud.com", "https://app.fastmail.com", "https://mail.zoho.com", "https://web.whatsapp.com")` | MultiString | Listelenen e-posta, sohbet ve toplantı kaynaklarına bildirim izni verir, diğer tüm kaynaklar engelli kalır; Katı bu listeyi WhatsApp Web ile daraltır |
| `WebRtcEventLogCollectionAllowed` | `0` | DWord | WebRTC olay günlükleri Google'a |
| `WebRtcTextLogCollectionAllowed` | `0` | DWord | WebRTC metin günlükleri Google'a |
| `AudioCaptureAllowed` | `0` | DWord | Mikrofon erişimi |
| `VideoCaptureAllowed` | `0` | DWord | Kamera erişimi |
| `AudioCaptureAllowedUrls` | `@("https://chatgpt.com", "https://claude.ai", "https://gemini.google.com", "https://chat.mistral.ai", "https://duck.ai", "https://lumo.proton.me", "https://www.perplexity.ai", "https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Listelenen yapay zeka asistanı ve toplantı kaynaklarına mikrofon erişimi verir, diğer tüm kaynaklar engelli kalır |
| `VideoCaptureAllowedUrls` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Listelenen toplantı kaynaklarına kamera erişimi verir, diğer tüm kaynaklar engelli kalır |
| `ScreenCaptureAllowedByOrigins` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Listelenen toplantı kaynaklarına ekran yakalama izni verir, diğer tüm kaynaklar engelli kalır |
| `BraveGlobalPrivacyControlEnabled` | `1` | DWord | GPC başlığı |
| `DefaultWebUsbGuardSetting` | `2` | DWord | USB cihaz erişimi |
| `DefaultWebBluetoothGuardSetting` | `2` | DWord | Bluetooth cihaz erişimi |
| `DefaultWebHidGuardSetting` | `2` | DWord | HID cihaz erişimi |
| `EncryptedClientHelloEnabled` | `1` | DWord | TLS ClientHello şifreleme |
| `PaymentMethodQueryEnabled` | `0` | DWord | Ödeme yöntemi parmak izi |
| `SuppressDifferentOriginSubframeDialogs` | `1` | DWord | Farklı köken alt çerçeve diyalogları |
| `EnableOnlineRevocationChecks` | `0` | DWord | Sertifika iptal kontrolleri |
| `ProxySettings` | `{"ProxyMode":"system"}` | String | Vekil sunucu yapılandırması |
| `ExtensionInstallSources` | `@()` | MultiString | Eklenti yükleme kaynakları |
| `ScreenCaptureAllowed` | `0` | DWord | Ekran yakalama API'si |
| `DownloadRestrictions` | `4` | DWord | Safe Browsing'in kötü amaçlı olduğunu doğruladığı indirmeleri engeller |
| `AutofillGenAiSettings` | `2` | DWord | Otomatik doldurmadaki yapay zeka, form yapısını model sunucusuna gönderir |
| `GeminiActOnWebAllowedForURLs` | `@()` | MultiString | İzin listesi, Gemini'nin sitelerde eyleme geçmesini yeniden açabilir |
| `GeminiActOnWebBlockedForURLs` | `@("*")` | MultiString | Gemini entegrasyonları sayfa içeriği üzerinde eylem yapar |
| `GeminiChromeFileUploadSettings` | `1` | DWord | Dosya yükleme, belgeleri Gemini'ye verir |
| `ThirdPartyAiChatSettings` | `1` | DWord | Üçüncü taraf yapay zeka sohbeti sayfa bağlamını alır |
| `TryOnYouSettings` | `2` | DWord | Deneme yapay zekası görselleri model sunucusuna gönderir |
| `VoiceTypingSettings` | `2` | DWord | Yapay zeka sesle yazma, sesi model sunucusuna gönderir |
| `AlternativeBrowserParameters` | `@()` | MultiString | Ek parametreler harici tarayıcıya ulaşır |
| `AlternativeBrowserPath` | `(empty)` | String | Harici tarayıcı başlatmak saldırı yüzeyini genişletir |
| `BrowserSwitcherChromeParameters` | `@()` | MultiString | Harici tarayıcı parametreleri Brave'e ulaşır |
| `BrowserSwitcherChromePath` | `(empty)` | String | Yapılandırılmış bir yol geçişi saptırabilir |
| `BrowserSwitcherDelay` | `0` | DWord | Yalnızca geçiş zamanlamasını değiştirir |
| `BrowserSwitcherEnabled` | `0` | DWord | Geçiş, URL'leri eski tarayıcıya devreder |
| `BrowserSwitcherExternalGreylistUrl` | `(empty)` | String | Uzak liste geçiş kurallarını yeniden yazar |
| `BrowserSwitcherExternalSitelistUrl` | `(empty)` | String | Uzak liste trafiği başka bir tarayıcıya yönlendirir |
| `BrowserSwitcherKeepLastChromeTab` | `1` | DWord | Geçişten sonra Brave'i açık tutar |
| `BrowserSwitcherParsingMode` | `0` | DWord | Ayrıştırma modu hangi kuralların eşleştiğini değiştirir |
| `BrowserSwitcherUrlGreylist` | `@()` | MultiString | Gri liste kuralları URL'leri yanlış tarayıcıda bırakabilir |
| `BrowserSwitcherUrlList` | `@()` | MultiString | Listedeki siteler Brave korumalarının dışında açılır |
| `BrowserSwitcherUseIeSitelist` | `0` | DWord | IE'nin site listesini kayıt defterinden okur |
| `WebRtcDiagnosticLogCollectionAllowedForOrigins` | `@()` | MultiString | Tanılama günlükleri ağ ayrıntılarını ifşa eder |
| `AutomatedPasswordChangeSettings` | `2` | DWord | Yapay zekâ destekli şifre değiştirme, sitedeki kimlik bilgilerini yeniden yazabilir |
| `PsstEnabled` | `0` | DWord | Site gizlilik ayarlarını otomatik ayarlar |
| `BraveLocalAIEnabled` | `0` | DWord | Yerel yapay zekâ yüzeyleri açık kalır |
| `BrowserLegacyExtensionPointsBlocked` | `1` | DWord | Eski uzantı noktaları açık kalır |
| `ComponentUpdatesEnabled` | `1` | DWord | Bileşen güvenlik güncellemeleri kapatılabilir |
| `EnableExperimentalPolicies` | `@()` | MultiString | Deneysel politikalar yüklenir |
| `FeedbackSurveysEnabled` | `0` | DWord | Ürün içi anketler geri bildirim toplar |
| `BuiltInAIAPIsEnabled` | `0` | DWord | Sayfalar yerleşik yapay zekâ modellerini kullanabilir |
| `GoogleSearchSidePanelEnabled` | `0` | DWord | Google arama yan paneli sayfa bağlamını dışarı açar |
| `AdsSettingForIntrusiveAdsSites` | `2` | DWord | Rahatsız edici reklam ağları bu sitelerde izler |
| `PrefetchWithServiceWorkerEnabled` | `0` | DWord | ServiceWorker denetiminde ön getirme izinsiz ağ trafiği harcar |
| `ExtensionInstallTypeBlocklist` | `@("command_line")` | MultiString | Komut satırından uzantı yüklemesi denetimi atlar |
| `ProtectedContentIdentifiersAllowed` | `1` | DWord | Korumalı içerik tanımlayıcıları (deklaratif varsayılan; Katı'da `0` olarak geçersiz kılınır) |

### Dengeli Seviye — Temel + Güvenlik Taban Çizgisi (54 Ek)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
| ------------------------ | ------- | ----- | ------ |
| `WebRtcIPHandling` | `disable_non_proxied_udp` | String | WebRTC IP ifşası |
| `WebRtcLocalIpsAllowedUrls` | `@()` | MultiString | ICE yoluyla yerel IP |
| `HttpsOnlyMode` | `force_enabled` | String | HTTPS zorlaması |
| `DnsOverHttpsMode` | `automatic` | String | Şifreli DNS (merkezi DNS için Gelişmiş'te `off`; Katı'da `secure`) |
| `BlockThirdPartyCookies` | `1` | DWord | Siteler arası izleme |
| `PasswordManagerEnabled` | `0` | DWord | Yerleşik parola depolama |
| `PasswordManagerPasskeysEnabled` | `0` | DWord | Passkey depolama |
| `AutofillSettings` | `[{"url_pattern":"*","blocked_types":["all"]}]` | String | Tüm otomatik doldurma veri türlerini engeller |
| `ShowFullUrlsInAddressBar` | `1` | DWord | Oltalama önleme URL gösterimi |
| `QuicAllowed` | `1` | DWord | QUIC protokolü (deklaratif varsayılan) |
| `NetworkPredictionOptions` | `2` | DWord | DNS ön getirme / ön bağlantı / ön işleme kapalı |
| `ChromeVariations` | `1` | DWord | Yalnızca kritik alan denemeleri |
| `NetworkServiceSandboxEnabled` | `1` | DWord | Ağ kum havuzu |
| `AudioSandboxEnabled` | `1` | DWord | Ses kum havuzu |
| `DefaultGeolocationSetting` | `2` | DWord | Cihaz konumu erişimi |
| `DefaultNotificationsSetting` | `2` | DWord | Bildirim istemleri |
| `DefaultPopupsSetting` | `2` | DWord | Açılır pencereler |
| `DefaultBraveHttpsUpgradeSetting` | `2` | DWord | Brave HTTPS yükseltme |
| `DefaultBraveReferrersSetting` | `2` | DWord | Brave yönlendiren sınırı |
| `BraveSyncUrl` | `https://sync-v2.brave.com/v2` | String | Senkronizasyon sunucu URL'si |
| `DefaultWindowManagementSetting` | `2` | DWord | Pencere yönetimi izni |
| `SitePerProcess` | `1` | DWord | Site izolasyonu |
| `IntensiveWakeUpThrottlingEnabled` | `1` | DWord | Arka plan zamanlayıcı kısıtlaması |
| `UserFeedbackAllowed` | `0` | DWord | Kullanıcı geri bildirim istemleri |
| `ExtensionInstallForcelist` | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | MultiString | Zorunlu eklenti |
| `DownloadDirectory` | `%USERPROFILE%\Downloads\` | ExpandString | İndirme yolu |
| `PromptForDownloadLocation` | `0` | DWord | İndirme konumu istemi |
| `RelaunchNotification` | `2` | DWord | Tarayıcı yeniden başlatma bildirimi |
| `RelaunchNotificationPeriod` | `3600000` | DWord | Yeniden başlatma zamanlayıcı (1 saat) |
| `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | `0` | DWord | Yerel ağ izin varsayılanı |
| `GenAILocalFoundationalModelSettings` | `1` | DWord | Cihaz içi yapay zeka modeli |
| `DisableSafeBrowsingProceedAnyway` | `1` | DWord | Kötü amaçlı yazılım uyarı atlama |
| `WebRtcPostQuantumKeyAgreement` | `1` | DWord | PQ anahtar anlaşması olmadan WebRTC anahtarları kuantuma açık |
| `AccessCodeCastDeviceDuration` | `0` | DWord | Uzun ömürlü kayıt yayın cihazını görünür tutar |
| `AccessCodeCastEnabled` | `0` | DWord | Erişim kodlu yayın bilinmeyen cihazlara ulaşır |
| `EnableMediaRouter` | `0` | DWord | Google Cast yönetilmeyen bir medya kanalı açar |
| `MediaRouterCastAllowAllIPs` | `0` | DWord | Cast özel aralık dışındaki cihazlara ulaşabilir |
| `ShowCastIconInToolbar` | `0` | DWord | Kalıcı yayın girişi kullanımı davet eder |
| `ShowCastSessionsStartedByOtherDevices` | `0` | DWord | Diğer cihazların oturumları medya denetimi alır |
| `PasswordDismissCompromisedAlertEnabled` | `0` | DWord | Kapatılabilir uyarı, sızmış kimlik bilgisini gizler |
| `PrintHeaderFooter` | `0` | DWord | Yazdırılan üstbilgi URL ve sayfa üst-verisini sızdırır |
| `PrintingLPACSandboxEnabled` | `1` | DWord | Zayıf yazdırma sandbox'ı ayrıcalıklı servisleri açar |
| `NTPCardsVisible` | `0` | DWord | Yeni sekmede davranış tabanlı kartlar |
| `NTPCustomBackgroundEnabled` | `0` | DWord | Özel arka planlar siyah temayı ezer |
| `NTPOutlookCardVisible` | `0` | DWord | Yeni sekmede Outlook takvim kartı |
| `NTPSharepointCardVisible` | `0` | DWord | Yeni sekmede SharePoint/OneDrive kartı |
| `PromotionsEnabled` | `0` | DWord | Tanıtım içeriği ve karşılama sayfaları |
| `ShoppingListEnabled` | `0` | DWord | Alışveriş listesi ve fiyat izleme |
| `DeletingUndecryptablePasswordsEnabled` | `1` | DWord | Çözülemeyen parolalar kalır ve yöneticiyi bozar |
| `ExtensionForceInstallWithSearchOrNewTabOverridesEnabled` | `0` | DWord | Zorunlu uzantılar arama motorunu ve yeni sekmeyi ele geçirebilir |
| `MediaRecommendationsEnabled` | `0` | DWord | Medya önerileri gezinmeye göre kişiselleştirilir |
| `SharedArrayBufferUnrestrictedAccessAllowed` | `0` | DWord | Paylaşılan bellek Spectre sınıfı yan kanalları genişletir |
| `ApplicationBoundEncryptionEnabled` | `1` | DWord | Uygulamaya bağlanmayan depolama anahtarları başkalarınca okunabilir |
| `BuiltInDnsClientEnabled` | `1` | DWord | Yerleşik DNS istemcisi; üst seviyeler devralır |

### Gelişmiş Seviye — Dengeli + Gelişmiş Gizlilik (76 Toplam)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
| ------------------------ | ------- | ----- | ------ |
| `DefaultSensorsSetting` | `2` | DWord | Hareket/ışık sensörleri |
| `DefaultLocalFontsSetting` | `2` | DWord | Yazı tipi parmak izi |
| `DefaultSerialGuardSetting` | `2` | DWord | Serial API erişimi |
| `DefaultIdleDetectionSetting` | `2` | DWord | Boşta algılama |
| `BrowserGuestModeEnabled` | `0` | DWord | Misafir profili |
| `BrowserAddPersonEnabled` | `0` | DWord | Yeni profil oluşturma |
| `ImportAutofillFormData` | `0` | DWord | Tarayıcılar arası otomatik doldurma |
| `ImportHistory` | `0` | DWord | Tarayıcılar arası geçmiş |
| `ImportSavedPasswords` | `0` | DWord | Tarayıcılar arası parolalar |
| `ImportSearchEngine` | `0` | DWord | Tarayıcılar arası arama motoru |
| `ImportHomepage` | `0` | DWord | Tarayıcılar arası ana sayfa |
| `ExtensionInstallBlocklist` | `*` | MultiString | Eklenti engelleme listesi |
| `ExtensionInstallAllowlist` | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | MultiString | Eklenti izin listesi |
| `ExtensionAllowedTypes` | `extension` | MultiString | İzin verilen eklenti türleri |
| `BlockExternalExtensions` | `1` | DWord | Harici eklenti yükleme |
| `ExtensionSettings` | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | String | Eklenti politika matrisi |
| `NativeMessagingAllowlist` | `com.microsoft.outlook.smime.chromenativeapp` | MultiString | S/MIME yerel mesajlaşma ana bilgisayarı |
| `NativeMessagingUserLevelHosts` | `1` | DWord | Kullanıcı düzeyi yerel mesajlaşma ana bilgisayarları |
| `DnsOverHttpsMode` | `off` | String | Merkezi işletim sistemi/ağ DNS yönetimi için DoH'u kapatır (geçersiz kılma) |
| `NotificationsAllowedForUrls` | `@("https://web.whatsapp.com", "https://outlook.live.com", "https://outlook.office.com")` | MultiString | Bildirim listesini WhatsApp Web ve Outlook ile sınırlar (geçersiz kılma) |
| `AudioCaptureAllowedUrls` | `@()` | MultiString | Devralınan mikrofon izin listesini temizler (geçersiz kılma) |
| `VideoCaptureAllowedUrls` | `@()` | MultiString | Devralınan kamera izin listesini temizler (geçersiz kılma) |
| `ScreenCaptureAllowedByOrigins` | `@()` | MultiString | Devralınan ekran yakalama izin listesini temizler (geçersiz kılma) |
| `ShowHomeButton` | `0` | DWord | Ana sayfa düğmesi görünürlüğü |
| `HideWebStoreIcon` | `1` | DWord | Web Mağazası simgesi |
| `DefaultJavaScriptSetting` | `1` | DWord | Tüm sitelerin JavaScript çalıştırmasına izin verir |
| `GeminiSettings` | `1` | DWord | Gemini AI önerileri |
| `AIModeSettings` | `1` | DWord | Arama'da AI Modu |
| `ChromeSuggestionsSettings` | `1` | DWord | Chrome önerileri |
| `CreateThemesSettings` | `2` | DWord | Tema oluşturma |
| `DevToolsGenAiSettings` | `2` | DWord | Geliştirici araçları AI asistanı |
| `HelpMeWriteSettings` | `2` | DWord | Yazmaya Yardım Et |
| `SearchContentSharingSettings` | `1` | DWord | Arama içeriği paylaşma |
| `SmartTabSharingSettings` | `1` | DWord | Akıllı sekme paylaşma |
| `TabCompareSettings` | `2` | DWord | Sekme karşılaştırma |
| `GeminiActOnWebSettings` | `1` | DWord | Gemini web işlemleri |
| `GeminiSparkSettings` | `1` | DWord | Gemini sayfa kıvılcımı |
| `RendererAppContainerEnabled` | `1` | DWord | İşleyici kum havuzu |
| `LocalNetworkAccessAllowedForUrls` | `@()` | MultiString | Yerel ağ izin listesi |
| `LocalNetworkAccessBlockedForUrls` | `@()` | MultiString | Yerel ağ engelleme listesi |
| `LocalNetworkAccessIpAddressSpaceOverrides` | `@(25 CIDR)` | MultiString | Yerel ağ IP overrides |
| `LocalNetworkAccessRestrictionsTemporaryOptOut` | `0` | DWord | Yerel ağ çıkış seçeneği |
| `WebRtcIPHandlingUrl` | `[{"url":"*","handling":"disable_non_proxied_udp"}]` | String | URL bazlı işleme sıkı genel değeri geçersiz kılabilir |
| `AllHttpAuthSchemesAllowedForOrigins` | `@()` | MultiString | Her şemaya izin verilen kaynak kimlik istemini zorlayabilir |
| `AllowCrossOriginAuthPrompt` | `0` | DWord | Üçüncü taraf görseller kökenler arası kimlik avı yapabilir |
| `AuthNegotiateDelegateAllowlist` | `(empty)` | String | Devredilen Kerberos kimlik bilgileri sunucuya ulaşır |
| `DisableAuthNegotiateCnameLookup` | `1` | DWord | DNS kanonik ad sorgusu Kerberos SPN'sini besler |
| `EnableAuthNegotiatePort` | `0` | DWord | Standart dışı port Kerberos SPN'sine girer |
| `LoopbackNetworkAllowedForUrls` | `@()` | MultiString | İzin listesi geri döngü korumalarını atlayabilir |
| `LoopbackNetworkBlockedForUrls` | `@()` | MultiString | Engel girdisi yerel arayüzü kesebilir |
| `PasswordManagerBlocklist` | `*` | MultiString | Yönetici her sitede şifre doldurabilir |
| `PasswordSharingEnabled` | `0` | DWord | Şifreler aile paylaşımıyla cihazdan çıkar |
| `PrinterTypeDenyList` | `local` | MultiString | Yerel yazıcılar PDF hedefinden fazlasını açar |
| `PrintingAllowedBackgroundGraphicsModes` | `disabled` | String | Arka plan grafikleri gizli içeriği yazdırır |
| `PrintingBackgroundGraphicsDefault` | `disabled` | String | Arka plan grafikleri varsayılan olarak açık |
| `PrintPreviewUseSystemDefaultPrinter` | `0` | DWord | İşletim sistemi varsayılan yazıcısı PDF hedefinin yerini alır |
| `RemoteAccessHostAllowClientPairing` | `0` | DWord | Eşleştirme her bağlantıdaki PIN'i kaldırır |
| `RemoteAccessHostAllowFileTransfer` | `0` | DWord | Dosyalar uzaktan oturumla taşınır |
| `RemoteAccessHostAllowPinAuthentication` | `0` | DWord | PIN kimlik doğrulaması uzak istemcileri kabul eder |
| `RemoteAccessHostAllowRelayedConnection` | `0` | DWord | Aktarımlı bağlantılar NAT ve güvenlik duvarını aşar |
| `RemoteAccessHostAllowRemoteAccessConnections` | `0` | DWord | Denetimsiz uzaktan erişim başlayabilir |
| `RemoteAccessHostAllowRemoteSupportConnections` | `0` | DWord | Uzaktan destek oturumları başlayabilir |
| `RemoteAccessHostAllowUiAccessForRemoteAssistance` | `0` | DWord | Uzak kullanıcı yükseltilmiş pencerelere ulaşır |
| `RemoteAccessHostAllowUrlForwarding` | `0` | DWord | Host URL'leri istemci tarayıcısında açılır |
| `RemoteAccessHostClientDomainList` | `@()` | MultiString | Kısıtsız istemci alanları bağlanabilir |
| `RemoteAccessHostClipboardSizeBytes` | `0` | DWord | Pano uzaktan oturuma eşitlenir |
| `RemoteAccessHostDomainList` | `@()` | MultiString | Host'lar her hesapla paylaşılabilir |
| `RemoteAccessHostFirewallTraversal` | `0` | DWord | STUN host'u güvenlik duvarları ötesinde ifşa eder |
| `RemoteAccessHostMaximumSessionDurationMinutes` | `30` | DWord | Sınırsız oturum süresiz sürebilir |
| `RemoteAccessHostRequireCurtain` | `1` | DWord | Uzaktan oturumda yerel giriş canlı kalır |
| `RemoteAccessHostUdpPortRange` | `12400-12409` | String | Açık UDP aralığı host yüzeyini genişletir |
| `SyncTypesListDisabled` | `@(11 tür)` | MultiString | Yer imleri dışındaki tüm senkron türleri kapalı |
| `ExternalProtocolDialogShowAlwaysOpenCheckbox` | `0` | DWord | Kalıcı her zaman aç onayı sonraki istemleri atlar |
| `AllowBackForwardCacheForCacheControlNoStorePageEnabled` | `0` | DWord | no-store sayfaları geri-ileri önbelleğinden yeniden görünebilir |
| `RestrictCoreSharingOnRenderer` | `1` | DWord | Oluşturucu belleği süreçler arası yan kanallara açıktır |
| `EnableUnsafeSwiftShader` | `0` | DWord | Yazılım WebGL yedeği, desteği bitirilen SwiftShader riskini taşır |

### Katı Seviye — Gelişmiş + Azami Gizlilik (32 Yeni Politika, 9 Geçersiz Kılma)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
| ------------------------ | ------- | ----- | ------ |
| `CACertificateManagementAllowed` | `0` | DWord | Kullanıcılar güvenilen CA'ları düzenleyip kaldırabilir |
| `CACertificates` | `@()` | MultiString | Ek güvenilen CA, güven deposunu genişletir |
| `CACertificatesWithConstraints` | `(empty)` | String | Kısıtlı CA'lar yine eklenebilir |
| `CADistrustedCertificates` | `@()` | MultiString | Güvenilmeyen sertifika hâlâ güvenilir |
| `CAHintCertificates` | `@()` | MultiString | İpucu sertifikaları yol inşasına yardım eder |
| `CAPlatformIntegrationEnabled` | `1` | DWord | Platform sertifikaları güvenilmez hale gelir |
| `DisableScreenshots` | `1` | DWord | Tarayıcı içi ekran görüntüsü açık kalır |
| `VideoCaptureAllowedUrls` | `@("https://web.whatsapp.com")` | MultiString | Kamera izin listesini WhatsApp Web ile sınırlar (geçersiz kılma) |
| `AudioCaptureAllowedUrls` | `@("https://web.whatsapp.com")` | MultiString | Mikrofon izin listesini WhatsApp Web ile sınırlar (geçersiz kılma) |
| `NotificationsAllowedForUrls` | `@("https://web.whatsapp.com")` | MultiString | Bildirim listesini yalnızca WhatsApp Web'e sınırlar (geçersiz kılma) |
| `TranslateEnabled` | `0` | DWord | Google'a çeviri için metin |
| `DefaultFileSystemReadGuardSetting` | `2` | DWord | Dosya sistemi okuma |
| `DefaultFileSystemWriteGuardSetting` | `2` | DWord | Dosya sistemi yazma |
| `DefaultInsecureContentSetting` | `2` | DWord | Karma içerik |
| `DefaultJavaScriptJitSetting` | `2` | DWord | JIT derleme |
| `DefaultCookiesSetting` | `2` | DWord | Tüm çerezler |
| `ImportBookmarks` | `0` | DWord | Tarayıcılar arası yer imleri |
| `DefaultBraveRemember1PStorageSetting` | `2` | DWord | Birinci taraf depolama |
| `IncognitoModeAvailability` | `1` | DWord | Gizli mod |
| `DownloadRestrictions` | `1` | DWord | Kötü amaçlı indirmeleri ve tehlikeli dosya türlerini engeller |
| `ProtectedContentIdentifiersAllowed` | `0` | DWord | Korumalı içerik tanımlayıcılarını kapatır (geçersiz kılma) |
| `TaskManagerEndProcessEnabled` | `0` | DWord | Görev Yöneticisi |
| `PrintingEnabled` | `0` | DWord | Yazdırma işlevi |
| `PrinterTypeDenyList` | `local, cloud, extension, pdf` | MultiString | Tüm yazıcı hedeflerini engeller (geçersiz kılma) |
| `DisablePrintPreview` | `1` | DWord | Yazdırma önizleme |
| `DeveloperToolsAvailability` | `2` | DWord | Geliştirici araçları |
| `BrowsingDataLifetime` | `{"data_types"=@(…);"time_to_live…"=24}` | String | Otomatik gezinti verisi temizleme |
| `AlwaysOpenPdfExternally` | `1` | DWord | Yerleşik PDF görüntüleyici |
| `CertificateTransparencyEnforcementDisabledForUrls` | `@()` | MultiString | Sertifika Saydamlığı |
| `PasswordLeakDetectionEnabled` | `1` | DWord | Parola sızıntısı algılama |
| `SpellCheckServiceEnabled` | `0` | DWord | Yazım denetimi ağ hizmeti |
| `BrowserSignin` | `0` | DWord | Chrome giriş istemi |
| `SyncDisabled` | `1` | DWord | Brave Sync |
| `ScreenCaptureAllowedByOrigins` | `@("https://web.whatsapp.com")` | MultiString | Ekran yakalama izin listesini WhatsApp Web ile sınırlar (geçersiz kılma) |
| `SameOriginTabCaptureAllowedByOrigins` | `@()` | MultiString | Aynı köken sekme yakalama |
| `TabCaptureAllowedByOrigins` | `@()` | MultiString | Sekme yakalama izin listesi |
| `WindowCaptureAllowedByOrigins` | `@()` | MultiString | Pencere yakalama izin listesi |
| `LocalNetworkAllowedForUrls` | `@()` | MultiString | Yerel ağ yakalama izin listesi |
| `LocalNetworkBlockedForUrls` | `@()` | MultiString | Yerel ağ yakalama engelleme listesi |
| `DnsOverHttpsMode` | `secure` | String | Şifreli DNS'i zorunlu kılar (geçersiz kılma) |
| `DnsOverHttpsTemplates` | `https://one.one.one.one/dns-query https://dns.quad9.net/dns-query` | String | Katı DoH çözümleyicileri (Cloudflare birincil, Quad9 yedek) |

> Gelişmiş profili beş devralınan politikayı geçersiz kılar: merkezi işletim sistemi/ağ DNS yönetimi için `DnsOverHttpsMode` (`off`), `NotificationsAllowedForUrls` (WhatsApp Web ve Outlook) ve mikrofon, kamera ile ekran yakalama izin listelerini temizler. `BuiltInDnsClientEnabled=1` değerini Dengeli'den devralır. Katı profili dokuz devralınan politikayı geçersiz kılar: dört izin listesini WhatsApp Web ile sınırlar, `PrinterTypeDenyList` listesini genişletir, `DnsOverHttpsMode` (`secure`, `DnsOverHttpsTemplates` ile birlikte) uygular, `ProtectedContentIdentifiersAllowed` değerini `0` yapar, Gizli modu kapatır ve `DownloadRestrictions` değerini `1` yapar. Gelişmiş ve Katı'daki 14 geçersiz kılmayla benzersiz toplam 247 (261 tanım) olur. `SafeBrowsingDeepScanningEnabled=0` Temel'de tanımlanır ve üst seviyelere devredilir.

---

## Kayıt Defteri Yolları

| Kovan | Yol |
| ------- | ----- |
| **HKCU (Katman 1)** | `HKCU:\Software\BraveSoftware\Brave-Browser` |
| **HKLM (Katman 2)** | `HKLM:\SOFTWARE\Policies\BraveSoftware\Brave` |
| **Omaha GUID (Katman 3)** | `HKCU:\Software\BraveSoftware\Update\ClientState\{GUID}` |

---

## Doğrulama

Brave Omega'yı çalıştırdıktan sonra tüm politikaları şu adreste doğrulayın:

```
brave://policy
```

247 politikanın tümü **Etkin** (yeşil onay işareti) olarak görünmelidir.

---

## Hariç Tutulan Politikalar (Belgelenmiş)

| Politika | Gerekçe |
|----------|---------|
| `BraveShieldsDefault` | Brave'in resmî ADMX şablonlarında bulunmamaktadır. Kalkanlar URL bazlı politikalarla (`BraveShieldsEnabledForUrls`, `BraveShieldsDisabledForUrls`) yönetilir. Genel saldırgan mod, kurumsal kayıt defteri politikası değil; Preferences JSON aracılığıyla uygulanır. |

---

## Kaynaklar

| Kaynak | URL |
| -------- | ----- |
| Brave ADMX Şablonları | [brave-core policy templates](https://github.com/brave/brave-core/tree/master/components/policy/resources/templates/policy_definitions/BraveSoftware) |
| Chromium Kurumsal Politikaları | [chromium.org/administrators/policy-list-3](https://www.chromium.org/administrators/policy-list-3) |
| Google Omaha Mimarisi | [omaha belgelendirmesi](https://github.com/google/omaha) |

---

## İlgili Sayfalar

- [🏗️ Mimari](Architecture#-türkçe) — Üç katmanlı zorunlu kılma modeli
- [🔧 Kurulum](Installation#-türkçe) — Politikalar nasıl uygulanır
- [🛡️ Güvenlik](Security#-türkçe) — Güvenlik modeli
- [🔍 Sorun Giderme](Troubleshooting#-türkçe) — Politika doğrulama sorunları
