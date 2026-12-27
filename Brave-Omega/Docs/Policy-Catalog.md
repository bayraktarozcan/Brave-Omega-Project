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

> **Source:** `BraveOmega.ps1` v3.6.0.0 (bilingual EN/TR)\
> **Date:** 2026-12-18\
> **Total unique policies:** 246 (251 declarations; 5 intentional overrides)\
> **Type distribution:** 185 DWord · 19 String · 41 MultiString · 1 ExpandString\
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
| 25 | `NotificationsAllowedForUrls` | MultiString | `@("https://web.whatsapp.com", "https://outlook.live.com", "https://outlook.office.com")` | BraveOnly | Windows·Linux | Allows WhatsApp Web and Outlook notifications while every other origin stays blocked; Strict clears this list |
| 26 | `MetricsReportingEnabled` | DWord | `0` | Essential | Windows·Linux | Chromium usage/crash metrics |
| 27 | `UrlKeyedAnonymizedDataCollectionEnabled` | DWord | `0` | Essential | Windows·Linux | Visited URLs to Google |
| 28 | `SearchSuggestEnabled` | DWord | `0` | Essential | Windows·Linux | Keystroke data leak |
| 29 | `NetworkPredictionOptions` | DWord | `2` | Balanced | Windows·Linux | DNS prefetch / pre-connect |
| 30 | `SpellcheckEnabled` | DWord | `1` | Essential | Windows·Linux | Spellcheck (local engine) |
| 31 | `AlternateErrorPagesEnabled` | DWord | `0` | Essential | Windows·Linux | DNS failure network requests |
| 32 | `BrowserNetworkTimeQueriesEnabled` | DWord | `0` | Essential | Windows·Linux | Time sync to Google |
| 33 | `DomainReliabilityAllowed` | DWord | `0` | Essential | Windows·Linux | Diagnostic data to Google |
| 34 | `BackgroundModeEnabled` | DWord | `0` | Essential | Windows·Linux | Background process tracking |
| 35 | `SafeBrowsingSurveysEnabled` | DWord | `0` | Essential | Windows·Linux | Post-browsing surveys |
| 36 | `SafeBrowsingDeepScanningEnabled` | DWord | `0` | Essential | Windows·Linux | Prevents suspicious downloads from being sent to Google for deep scanning; Enterprise Connectors analysis is unaffected |
| 37 | `WebRtcEventLogCollectionAllowed` | DWord | `0` | Essential | Windows·Linux | WebRTC event logs to Google |
| 38 | `WebRtcTextLogCollectionAllowed` | DWord | `0` | Essential | Windows·Linux | WebRTC text logs to Google |
| 39 | `AudioCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Microphone access |
| 40 | `VideoCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Camera access |
| 41 | `BraveGlobalPrivacyControlEnabled` | DWord | `1` | Essential | Windows·Linux | GPC header |
| 42 | `DefaultWebUsbGuardSetting` | DWord | `2` | Essential | Windows·Linux | USB device access |
| 43 | `DefaultWebBluetoothGuardSetting` | DWord | `2` | Essential | Windows·Linux | Bluetooth device access |
| 44 | `DefaultWebHidGuardSetting` | DWord | `2` | Essential | Windows·Linux | HID device access |
| 45 | `EncryptedClientHelloEnabled` | DWord | `1` | Essential | Windows·Linux | TLS ClientHello encryption |
| 46 | `PaymentMethodQueryEnabled` | DWord | `0` | Essential | Windows·Linux | Payment method fingerprint |
| 47 | `SuppressDifferentOriginSubframeDialogs` | DWord | `1` | Essential | Windows·Linux | Cross-origin dialog abuse |
| 48 | `EnableOnlineRevocationChecks` | DWord | `0` | Essential | Windows·Linux | Certificate revocation checks |
| 49 | `ProxySettings` | String | `{"ProxyMode":"system"}` | Essential | Windows·Linux | Proxy configuration |
| 50 | `ExtensionInstallSources` | MultiString | `@()` | Essential | Windows·Linux | Extension install sources |
| 51 | `ScreenCaptureAllowed` | DWord | `0` | Essential | Windows·Linux | Screen capture API |
| 52 | `DownloadRestrictions` | DWord | `4` | Essential | Windows·Linux | Dangerous download warnings suppressed |
| 53 | `AutofillGenAiSettings` | DWord | `2` | Essential | Windows·Linux | AI autofill sends form structure to a model server |
| 54 | `GeminiActOnWebAllowedForURLs` | MultiString | `@()` | Essential | Windows·Linux | An allowlist can re-enable Gemini acting on sites |
| 55 | `GeminiActOnWebBlockedForURLs` | MultiString | `@("*")` | Essential | Windows·Linux | Gemini integrations act on page content |
| 56 | `GeminiChromeFileUploadSettings` | DWord | `1` | Essential | Windows·Linux | File uploads hand documents to Gemini |
| 57 | `ThirdPartyAiChatSettings` | DWord | `1` | Essential | Windows·Linux | Third-party AI chat receives page context |
| 58 | `TryOnYouSettings` | DWord | `2` | Essential | Windows·Linux | Try-on AI sends images to a model server |
| 59 | `VoiceTypingSettings` | DWord | `2` | Essential | Windows·Linux | AI voice typing sends audio to a model server |
| 60 | `AlternativeBrowserParameters` | MultiString | `@()` | Essential | Windows·Linux | Extra parameters reach an external browser |
| 61 | `AlternativeBrowserPath` | String | `(empty)` | Essential | Windows·Linux | Launching an external browser widens the attack surface |
| 62 | `BrowserSwitcherChromeParameters` | MultiString | `@()` | Essential | Windows·Linux | External-browser parameters reach Brave |
| 63 | `BrowserSwitcherChromePath` | String | `(empty)` | Essential | Windows·Linux | A configured path can redirect the switch |
| 64 | `BrowserSwitcherDelay` | DWord | `0` | Essential | Windows·Linux | Only varies the switch timing |
| 65 | `BrowserSwitcherEnabled` | DWord | `0` | Essential | Windows·Linux | Switching hands URLs to a legacy browser |
| 66 | `BrowserSwitcherExternalGreylistUrl` | String | `(empty)` | Essential | Windows·Linux | A remote list rewrites switch rules |
| 67 | `BrowserSwitcherExternalSitelistUrl` | String | `(empty)` | Essential | Windows·Linux | A remote list redirects traffic to another browser |
| 68 | `BrowserSwitcherKeepLastChromeTab` | DWord | `1` | Essential | Windows·Linux | Keeps Brave alive after a switch |
| 69 | `BrowserSwitcherParsingMode` | DWord | `0` | Essential | Windows·Linux | Parsing mode changes which rules match |
| 70 | `BrowserSwitcherUrlGreylist` | MultiString | `@()` | Essential | Windows·Linux | Greylist rules can leave URLs in the wrong browser |
| 71 | `BrowserSwitcherUrlList` | MultiString | `@()` | Essential | Windows·Linux | Listed sites open outside Brave's protections |
| 72 | `BrowserSwitcherUseIeSitelist` | DWord | `0` | Essential | Windows·Linux | Reads IE's site list from the registry |
| 73 | `WebRtcDiagnosticLogCollectionAllowedForOrigins` | MultiString | `@()` | Essential | Windows·Linux | Diagnostic logs expose network details |
| 74 | `AutomatedPasswordChangeSettings` | DWord | `2` | Essential | Windows·Linux | AI-driven password change can rewrite site credentials |
| 75 | `PsstEnabled` | DWord | `0` | Essential | Windows·Linux | Auto-tunes site privacy settings |
| 76 | `BraveLocalAIEnabled` | DWord | `0` | Essential | Windows·Linux | Local AI surfaces stay available |
| 77 | `BrowserLegacyExtensionPointsBlocked` | DWord | `1` | Essential | Windows·Linux | Legacy extension points stay open |
| 78 | `ComponentUpdatesEnabled` | DWord | `1` | Essential | Windows·Linux | Component security updates can be turned off |
| 79 | `EnableExperimentalPolicies` | MultiString | `@()` | Essential | Windows·Linux | Experimental policies load |
| 80 | `FeedbackSurveysEnabled` | DWord | `0` | Essential | Windows·Linux | In-product surveys collect feedback |
| 81 | `BuiltInAIAPIsEnabled` | DWord | `0` | Essential | Windows·Linux | Pages can drive built-in AI models |
| 82 | `GoogleSearchSidePanelEnabled` | DWord | `0` | Essential | Windows·Linux | The Google search side panel exposes page context |
| 83 | `AdsSettingForIntrusiveAdsSites` | DWord | `2` | Essential | Windows·Linux | Intrusive ad networks track on offending sites |
| 84 | `PrefetchWithServiceWorkerEnabled` | DWord | `0` | Essential | Windows·Linux | ServiceWorker-controlled prefetch spends bandwidth unasked |
| 85 | `ExtensionInstallTypeBlocklist` | MultiString | `@("command_line")` | Essential | Windows·Linux | Command-line extension installs bypass review |
| 86 | `ProtectedContentIdentifiersAllowed` | DWord | `1` | Essential | Windows | Protected content identifiers (declarative default; overridden to `0` in Strict) |
| 87 | `WebRtcIPHandling` | String | `disable_non_proxied_udp` | Balanced | Windows·Linux | WebRTC IP exposure |
| 88 | `WebRtcLocalIpsAllowedUrls` | MultiString | `@()` | Balanced | Windows·Linux | Local IP via ICE |
| 89 | `HttpsOnlyMode` | String | `force_enabled` | Balanced | Windows·Linux | HTTPS enforcement |
| 90 | `DnsOverHttpsMode` | String | `automatic` | Balanced | Windows·Linux | Encrypted DNS (`off` in Advanced for centralized DNS; `secure` in Strict) |
| 91 | `BlockThirdPartyCookies` | DWord | `1` | Balanced | Windows·Linux | Cross-site tracking |
| 92 | `PasswordManagerEnabled` | DWord | `0` | Balanced | Windows·Linux | Built-in password storage |
| 93 | `PasswordManagerPasskeysEnabled` | DWord | `0` | Balanced | Windows·Linux | Passkey storage |
| 94 | `AutofillSettings` | String | `[{"url_pattern":"*","blocked_types":["all"]}]` | Balanced | Windows·Linux | Blocks all autofill data types |
| 95 | `ShowFullUrlsInAddressBar` | DWord | `1` | Balanced | Windows·Linux | Anti-phishing URL display |
| 96 | `QuicAllowed` | DWord | `1` | Balanced | Windows·Linux | QUIC protocol (declarative default) |
| 97 | `ChromeVariations` | DWord | `1` | Balanced | Windows·Linux | Critical field trials only |
| 98 | `NetworkServiceSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | Network sandbox |
| 99 | `AudioSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | Audio sandbox |
| 100 | `DefaultGeolocationSetting` | DWord | `2` | Balanced | Windows·Linux | Device location access |
| 101 | `DefaultNotificationsSetting` | DWord | `2` | Balanced | Windows·Linux | Notification prompts |
| 102 | `DefaultPopupsSetting` | DWord | `2` | Balanced | Windows·Linux | Pop-up windows |
| 103 | `DefaultBraveHttpsUpgradeSetting` | DWord | `2` | Balanced | Windows·Linux | Brave HTTPS upgrade |
| 104 | `DefaultBraveReferrersSetting` | DWord | `2` | Balanced | Windows·Linux | Brave referrer cap |
| 105 | `BraveSyncUrl` | String | `https://sync-v2.brave.com/v2` | Balanced | Windows·Linux | Sync server URL |
| 106 | `DefaultWindowManagementSetting` | DWord | `2` | Balanced | Windows·Linux | Window management permission |
| 107 | `SitePerProcess` | DWord | `1` | Balanced | Windows·Linux | Site isolation |
| 108 | `IntensiveWakeUpThrottlingEnabled` | DWord | `1` | Balanced | Windows·Linux | Background timer throttling |
| 109 | `UserFeedbackAllowed` | DWord | `0` | Balanced | Windows·Linux | User feedback prompts |
| 110 | `ExtensionInstallForcelist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | Balanced | Windows·Linux | Force-installed extension |
| 111 | `DownloadDirectory` | ExpandString | `%USERPROFILE%\Downloads\` | Balanced | Windows·Linux | Download path |
| 112 | `PromptForDownloadLocation` | DWord | `0` | Balanced | Windows·Linux | Download location prompt |
| 113 | `RelaunchNotification` | DWord | `2` | Balanced | Windows·Linux | Browser relaunch notification |
| 114 | `RelaunchNotificationPeriod` | DWord | `3600000` | Balanced | Windows·Linux | Relaunch timer (1 hour) |
| 115 | `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | DWord | `0` | Balanced | Windows·Linux | Local network permission default |
| 116 | `GenAILocalFoundationalModelSettings` | DWord | `1` | Balanced | Windows·Linux | On-device AI model |
| 117 | `DisableSafeBrowsingProceedAnyway` | DWord | `1` | Balanced | Windows·Linux | Malware warning bypass |
| 118 | `WebRtcPostQuantumKeyAgreement` | DWord | `1` | Balanced | Windows·Linux | Without PQ key agreement, WebRTC keys are quantum-exposed |
| 119 | `AccessCodeCastDeviceDuration` | DWord | `0` | Balanced | Windows·Linux | A long-lived entry keeps a cast device visible |
| 120 | `AccessCodeCastEnabled` | DWord | `0` | Balanced | Windows·Linux | Access-code casting reaches unknown devices |
| 121 | `EnableMediaRouter` | DWord | `0` | Balanced | Windows·Linux | Google Cast opens an unmanaged media channel |
| 122 | `MediaRouterCastAllowAllIPs` | DWord | `0` | Balanced | Windows·Linux | Cast can reach devices outside private ranges |
| 123 | `ShowCastIconInToolbar` | DWord | `0` | Balanced | Windows·Linux | A permanent cast entry point invites use |
| 124 | `ShowCastSessionsStartedByOtherDevices` | DWord | `0` | Balanced | Windows·Linux | Other devices' sessions get media controls |
| 125 | `PasswordDismissCompromisedAlertEnabled` | DWord | `0` | Balanced | Windows·Linux | A dismissible alert hides a leaked credential |
| 126 | `PrintHeaderFooter` | DWord | `0` | Balanced | Windows·Linux | Printed headers leak URLs and page metadata |
| 127 | `PrintingLPACSandboxEnabled` | DWord | `1` | Balanced | Windows·Linux | A weak printing sandbox exposes privileged services |
| 128 | `NTPCardsVisible` | DWord | `0` | Balanced | Windows·Linux | Behavior-based cards on the new tab page |
| 129 | `NTPCustomBackgroundEnabled` | DWord | `0` | Balanced | Windows·Linux | Custom backgrounds override the black theme |
| 130 | `NTPOutlookCardVisible` | DWord | `0` | Balanced | Windows·Linux | Outlook calendar card on the new tab page |
| 131 | `NTPSharepointCardVisible` | DWord | `0` | Balanced | Windows·Linux | SharePoint/OneDrive card on the new tab page |
| 132 | `PromotionsEnabled` | DWord | `0` | Balanced | Windows·Linux | Promotional content and welcome pages |
| 133 | `ShoppingListEnabled` | DWord | `0` | Balanced | Windows·Linux | Shopping list and price tracking |
| 134 | `DeletingUndecryptablePasswordsEnabled` | DWord | `1` | Balanced | Windows·Linux | Undecryptable passwords stay and break the manager |
| 135 | `ExtensionForceInstallWithSearchOrNewTabOverridesEnabled` | DWord | `0` | Balanced | Windows·Linux | Forced extensions can hijack search and the new tab page |
| 136 | `MediaRecommendationsEnabled` | DWord | `0` | Balanced | Windows·Linux | Media recommendations are personalized from browsing |
| 137 | `SharedArrayBufferUnrestrictedAccessAllowed` | DWord | `0` | Balanced | Windows·Linux | Shared memory widens Spectre-class side channels |
| 138 | `ApplicationBoundEncryptionEnabled` | DWord | `1` | Balanced | Windows·Linux | Storage keys unbound from the app can be read by others |
| 139 | `BuiltInDnsClientEnabled` | DWord | `1` | Balanced | Windows·Linux | Built-in DNS client; inherited by higher tiers |
| 140 | `DefaultSensorsSetting` | DWord | `2` | Advanced | Windows·Linux | Device motion/light sensors |
| 141 | `DefaultLocalFontsSetting` | DWord | `2` | Advanced | Windows·Linux | Font fingerprinting |
| 142 | `DefaultSerialGuardSetting` | DWord | `2` | Advanced | Windows·Linux | Serial API access |
| 143 | `DefaultIdleDetectionSetting` | DWord | `2` | Advanced | Windows·Linux | Idle state detection |
| 144 | `BrowserGuestModeEnabled` | DWord | `0` | Advanced | Windows·Linux | Guest profile |
| 145 | `BrowserAddPersonEnabled` | DWord | `0` | Advanced | Windows·Linux | New profile creation |
| 146 | `ImportAutofillFormData` | DWord | `0` | Advanced | Windows·Linux | Cross-browser autofill |
| 147 | `ImportHistory` | DWord | `0` | Advanced | Windows·Linux | Cross-browser history |
| 148 | `ImportSavedPasswords` | DWord | `0` | Advanced | Windows·Linux | Cross-browser passwords |
| 149 | `ImportSearchEngine` | DWord | `0` | Advanced | Windows·Linux | Cross-browser search engine |
| 150 | `ImportHomepage` | DWord | `0` | Advanced | Windows·Linux | Cross-browser homepage |
| 151 | `ExtensionInstallBlocklist` | MultiString | `*` | Advanced | Windows·Linux | Extension blocklist |
| 152 | `ExtensionInstallAllowlist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | Advanced | Windows·Linux | Extension allowlist |
| 153 | `ExtensionAllowedTypes` | MultiString | `extension` | Advanced | Windows·Linux | Allowed extension types |
| 154 | `BlockExternalExtensions` | DWord | `1` | Advanced | Windows·Linux | External extension install |
| 155 | `ExtensionSettings` | String | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | Advanced | Windows·Linux | Extension policy matrix |
| 156 | `NativeMessagingAllowlist` | MultiString | `com.microsoft.outlook.smime.chromenativeapp` | Advanced | Windows·Linux | Native messaging host allowlist |
| 157 | `NativeMessagingUserLevelHosts` | DWord | `1` | Advanced | Windows·Linux | User-level native messaging hosts |
| 158 | `ShowHomeButton` | DWord | `0` | Advanced | Windows·Linux | Home button visibility |
| 159 | `HideWebStoreIcon` | DWord | `1` | Advanced | Windows·Linux | Web Store icon |
| 160 | `DefaultJavaScriptSetting` | DWord | `1` | Advanced | Windows·Linux | Allows all sites to run JavaScript |
| 161 | `GeminiSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini AI suggestions |
| 162 | `AIModeSettings` | DWord | `1` | Advanced | Windows·Linux | AI Mode in Search |
| 163 | `ChromeSuggestionsSettings` | DWord | `1` | Advanced | Windows·Linux | Chrome suggestions |
| 164 | `CreateThemesSettings` | DWord | `2` | Advanced | Windows·Linux | Theme creation |
| 165 | `DevToolsGenAiSettings` | DWord | `2` | Advanced | Windows·Linux | DevTools AI assistant |
| 166 | `HelpMeWriteSettings` | DWord | `2` | Advanced | Windows·Linux | Help Me Write |
| 167 | `SearchContentSharingSettings` | DWord | `1` | Advanced | Windows·Linux | Search content sharing |
| 168 | `SmartTabSharingSettings` | DWord | `1` | Advanced | Windows·Linux | Smart tab sharing |
| 169 | `TabCompareSettings` | DWord | `2` | Advanced | Windows·Linux | Tab comparison |
| 170 | `GeminiActOnWebSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini web actions |
| 171 | `GeminiSparkSettings` | DWord | `1` | Advanced | Windows·Linux | Gemini page spark |
| 172 | `RendererAppContainerEnabled` | DWord | `1` | Advanced | Windows·Linux | Renderer sandbox |
| 173 | `LocalNetworkAccessAllowedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | Local network allowlist |
| 174 | `LocalNetworkAccessBlockedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | Local network blocklist |
| 175 | `LocalNetworkAccessIpAddressSpaceOverrides` | MultiString | `@(25 CIDR)` | Advanced | Windows·Linux | Local network IP overrides |
| 176 | `LocalNetworkAccessRestrictionsTemporaryOptOut` | DWord | `0` | Advanced | Windows·Linux | Local network opt-out |
| 177 | `WebRtcIPHandlingUrl` | String | `[{"url":"*","handling":"disable_non_proxied_udp"}]` | Advanced | Windows·Linux | Per-URL handling can override the strict global value |
| 178 | `AllHttpAuthSchemesAllowedForOrigins` | MultiString | `@()` | Advanced | Windows·Linux | An origin allowed every auth scheme can force credential prompts |
| 179 | `AllowCrossOriginAuthPrompt` | DWord | `0` | Advanced | Windows·Linux | Third-party images can phish credentials across origins |
| 180 | `AuthNegotiateDelegateAllowlist` | String | `(empty)` | Advanced | Windows·Linux | Delegated Kerberos credentials reach a server |
| 181 | `DisableAuthNegotiateCnameLookup` | DWord | `1` | Advanced | Windows·Linux | DNS canonical-name lookup feeds the Kerberos SPN |
| 182 | `EnableAuthNegotiatePort` | DWord | `0` | Advanced | Windows·Linux | A non-standard port enters the Kerberos SPN |
| 183 | `LoopbackNetworkAllowedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | An allowlist can bypass loopback protections |
| 184 | `LoopbackNetworkBlockedForUrls` | MultiString | `@()` | Advanced | Windows·Linux | A blocklist entry can cut off a local UI |
| 185 | `PasswordManagerBlocklist` | MultiString | `*` | Advanced | Windows·Linux | The manager can fill passwords on any site |
| 186 | `PasswordSharingEnabled` | DWord | `0` | Advanced | Windows·Linux | Passwords leave the device through family sharing |
| 187 | `PrinterTypeDenyList` | MultiString | `local` | Advanced | Windows·Linux | Native printers expose more than the PDF destination |
| 188 | `PrintingAllowedBackgroundGraphicsModes` | String | `disabled` | Advanced | Windows·Linux | Background graphics print hidden content |
| 189 | `PrintingBackgroundGraphicsDefault` | String | `disabled` | Advanced | Windows·Linux | Background graphics default to on |
| 190 | `PrintPreviewUseSystemDefaultPrinter` | DWord | `0` | Advanced | Windows·Linux | The OS default printer displaces the PDF destination |
| 191 | `RemoteAccessHostAllowClientPairing` | DWord | `0` | Advanced | Windows·Linux | Pairing removes the per-connection PIN |
| 192 | `RemoteAccessHostAllowFileTransfer` | DWord | `0` | Advanced | Windows·Linux | Files move over a remote session |
| 193 | `RemoteAccessHostAllowPinAuthentication` | DWord | `0` | Advanced | Windows·Linux | PIN authentication accepts remote clients |
| 194 | `RemoteAccessHostAllowRelayedConnection` | DWord | `0` | Advanced | Windows·Linux | Relayed connections traverse NAT and firewalls |
| 195 | `RemoteAccessHostAllowRemoteAccessConnections` | DWord | `0` | Advanced | Windows·Linux | Unattended remote access can start |
| 196 | `RemoteAccessHostAllowRemoteSupportConnections` | DWord | `0` | Advanced | Windows·Linux | Remote support sessions can start |
| 197 | `RemoteAccessHostAllowUiAccessForRemoteAssistance` | DWord | `0` | Advanced | Windows·Linux | A remote user reaches elevated windows |
| 198 | `RemoteAccessHostAllowUrlForwarding` | DWord | `0` | Advanced | Windows·Linux | Host URLs open in the client browser |
| 199 | `RemoteAccessHostClientDomainList` | MultiString | `@()` | Advanced | Windows·Linux | Unrestricted client domains can connect |
| 200 | `RemoteAccessHostClipboardSizeBytes` | DWord | `0` | Advanced | Windows·Linux | The clipboard syncs into a remote session |
| 201 | `RemoteAccessHostDomainList` | MultiString | `@()` | Advanced | Windows·Linux | Hosts can be shared with any account |
| 202 | `RemoteAccessHostFirewallTraversal` | DWord | `0` | Advanced | Windows·Linux | STUN discloses the host across firewalls |
| 203 | `RemoteAccessHostMaximumSessionDurationMinutes` | DWord | `30` | Advanced | Windows·Linux | An unbounded session can last indefinitely |
| 204 | `RemoteAccessHostRequireCurtain` | DWord | `1` | Advanced | Windows·Linux | Local input stays live during a remote session |
| 205 | `RemoteAccessHostUdpPortRange` | String | `12400-12409` | Advanced | Windows·Linux | An open UDP range widens the host surface |
| 206 | `SyncTypesListDisabled` | MultiString | `@(11 types)` | Advanced | Windows·Linux | Every sync type except bookmarks stays off |
| 207 | `ExternalProtocolDialogShowAlwaysOpenCheckbox` | DWord | `0` | Advanced | Windows·Linux | A permanent always-open consent bypasses future prompts |
| 208 | `AllowBackForwardCacheForCacheControlNoStorePageEnabled` | DWord | `0` | Advanced | Windows·Linux | no-store pages can reappear from the back/forward cache |
| 209 | `RestrictCoreSharingOnRenderer` | DWord | `1` | Advanced | Windows | Renderer memory is exposed to cross-process side channels |
| 210 | `EnableUnsafeSwiftShader` | DWord | `0` | Advanced | Windows·Linux | The software WebGL fallback carries the removed SwiftShader risk |
| 211 | `CACertificateManagementAllowed` | DWord | `0` | Strict | Windows·Linux | Users can edit or remove trusted CAs |
| 212 | `CACertificates` | MultiString | `@()` | Strict | Windows·Linux | An extra trusted CA extends the trust store |
| 213 | `CACertificatesWithConstraints` | String | `(empty)` | Strict | Windows·Linux | Constrained CAs can still be added |
| 214 | `CADistrustedCertificates` | MultiString | `@()` | Strict | Windows·Linux | A distrusted certificate is still trusted |
| 215 | `CAHintCertificates` | MultiString | `@()` | Strict | Windows·Linux | Hint certificates aid path building |
| 216 | `CAPlatformIntegrationEnabled` | DWord | `1` | Strict | Windows·Linux | Platform certificates stop being trusted |
| 217 | `DisableScreenshots` | DWord | `1` | Strict | Windows·Linux | In-browser screenshots stay available |
| 218 | `VideoCaptureAllowedUrls` | MultiString | `@()` | Strict | Windows·Linux | Listed URLs bypass the camera prompt |
| 219 | `TranslateEnabled` | DWord | `0` | Strict | Windows·Linux | Text to Google for translation |
| 220 | `DefaultClipboardSetting` | DWord | `2` | Strict | Windows·Linux | Clipboard read/write |
| 221 | `DefaultFileSystemReadGuardSetting` | DWord | `2` | Strict | Windows·Linux | File system read |
| 222 | `DefaultFileSystemWriteGuardSetting` | DWord | `2` | Strict | Windows·Linux | File system write |
| 223 | `DefaultInsecureContentSetting` | DWord | `2` | Strict | Windows·Linux | Mixed content |
| 224 | `DefaultJavaScriptJitSetting` | DWord | `2` | Strict | Windows·Linux | JIT compilation |
| 225 | `DefaultCookiesSetting` | DWord | `2` | Strict | Windows·Linux | All cookies |
| 226 | `ImportBookmarks` | DWord | `0` | Strict | Windows·Linux | Cross-browser bookmarks |
| 227 | `DefaultBraveRemember1PStorageSetting` | DWord | `2` | Strict | Windows·Linux | First-party storage |
| 228 | `IncognitoModeAvailability` | DWord | `1` | Strict | Windows·Linux | Incognito mode |
| 229 | `TaskManagerEndProcessEnabled` | DWord | `0` | Strict | Windows·Linux | Task Manager |
| 230 | `PrintingEnabled` | DWord | `0` | Strict | Windows·Linux | Print function |
| 231 | `DisablePrintPreview` | DWord | `1` | Strict | Windows·Linux | Print preview |
| 232 | `DeveloperToolsAvailability` | DWord | `2` | Strict | Windows·Linux | Developer Tools |
| 233 | `BrowsingDataLifetime` | String | `{"data_types"=@(…);"time_to_live…"=24}` | Strict | Windows·Linux | Auto-clear browsing data |
| 234 | `AlwaysOpenPdfExternally` | DWord | `1` | Strict | Windows·Linux | Built-in PDF viewer |
| 235 | `CertificateTransparencyEnforcementDisabledForUrls` | MultiString | `@()` | Strict | Windows·Linux | Certificate Transparency |
| 236 | `PasswordLeakDetectionEnabled` | DWord | `1` | Strict | Windows·Linux | Password leak detection |
| 237 | `SpellCheckServiceEnabled` | DWord | `0` | Strict | Windows·Linux | Spell check network service |
| 238 | `BrowserSignin` | DWord | `0` | Strict | Windows·Linux | Chrome sign-in prompt |
| 239 | `SyncDisabled` | DWord | `1` | Strict | Windows·Linux | Brave Sync |
| 240 | `ScreenCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Screen capture allowlist |
| 241 | `SameOriginTabCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Same-origin tab capture |
| 242 | `TabCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Tab capture allowlist |
| 243 | `WindowCaptureAllowedByOrigins` | MultiString | `@()` | Strict | Windows·Linux | Window capture allowlist |
| 244 | `LocalNetworkAllowedForUrls` | MultiString | `@()` | Strict | Windows·Linux | Local network capture allowlist |
| 245 | `LocalNetworkBlockedForUrls` | MultiString | `@()` | Strict | Windows·Linux | Local network capture blocklist |
| 246 | `DnsOverHttpsTemplates` | String | `https://one.one.one.one/dns-query https://dns.quad9.net/dns-query` | Strict | Windows·Linux | Strict DoH resolvers (Cloudflare primary, Quad9 fallback) |

---

## Tier Breakdown

### BraveOnly — 25 policies
All Brave-specific features disabled or restricted. Zero usability impact for power users.

### Essential — 60 policies (+60 = 85 cumulative)
Data leak prevention. No usability impact. Stops all Chromium/Brave telemetry, background networking, and media capture. Blocks USB/Bluetooth/HID device access. Disables generative AI features, Legacy Browser Support and WebRTC diagnostic logs.

### Balanced — 54 policies (+54 = 139 cumulative)
Security & convenience balance. WebRTC hardening, automatic encrypted DNS (`DnsOverHttpsMode=automatic`, `BuiltInDnsClientEnabled=1`, `QuicAllowed=1`), cookie blocking, password/autofill disable, permission defaults, site isolation, download controls, Dark Reader extension. Adds WebRTC post-quantum key agreement.

### Advanced — 72 policies (+72 = 210 cumulative)
Extended hardening. Disables sensors, fonts, serial, idle detection, guest mode, cross-browser imports, extension restrictions, AI features disabled; allows JavaScript by default. Google Cast is disabled end to end and per-URL WebRTC handling is pinned to the strict value. Intentionally overrides `DnsOverHttpsMode=off` (1 override) for centralized OS/network DNS management; it inherits `BuiltInDnsClientEnabled=1` from Balanced.

### Strict — 40 policies (+40 = 246 cumulative)
Maximum privacy. Disables translation, clipboard, file system, JIT, cookies, printing, downloads, developer tools, cloud reporting. Auto-clears browsing data every 24 hours. Enforces `DnsOverHttpsTemplates` (Cloudflare primary, Quad9 fallback) alongside 4 overrides: `NotificationsAllowedForUrls`, `PrinterTypeDenyList`, `DnsOverHttpsMode=secure`, and `ProtectedContentIdentifiersAllowed=0`.

---

## Type Distribution

| Type | Count | Percentage |
|------|-------|------------|
| DWord | 185 | 75.2% |
| String | 19 | 7.7% |
| MultiString | 41 | 16.7% |
| ExpandString | 1 | 0.4% |
| **Total (unique)** | **246** | **100%** |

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

All 25 BraveOnly policies are also applied on Linux through the managed JSON installer; macOS support is planned. Windows seals policies in HKLM and anchors them to the Omaha GUID. Two policies are Windows-only (`ProtectedContentIdentifiersAllowed`, `RestrictCoreSharingOnRenderer`), so Linux `brave`/`Strict` renders 244 policies and `chrome`/`Strict` renders 215.

---

<!-- ============================================================ -->
<!-- TÜRKÇE / TURKISH                                           -->
<!-- ============================================================ -->

<a id="-türkçe-katalog"></a>

# Brave Omega — Politika Kataloğu

> **Kaynak:** `BraveOmega.ps1` v3.6.0.0 (iki dilli EN/TR)\
> **Tarih:** 2026-12-18\
> **Toplam benzersiz politika:** 246 (251 tanım; 5 kasıtlı geçersiz kılma)\
> **Tür dağılımı:** 185 DWord · 19 String · 41 MultiString · 1 ExpandString\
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
| DWord | 185 | %75,2 |
| String | 19 | %7,7 |
| MultiString | 41 | %16,7 |
| ExpandString | 1 | %0,4 |
| **Toplam (benzersiz)** | **246** | **%100** |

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
| 25 | `NotificationsAllowedForUrls` | MultiString | `@("https://web.whatsapp.com", "https://outlook.live.com", "https://outlook.office.com")` | Brave Yalnız | Windows·Linux | WhatsApp Web ve Outlook bildirimlerine izin verir, diğer tüm kaynaklar engelli kalır; Katı bu listeyi boşaltır |
| 26 | `MetricsReportingEnabled` | DWord | `0` | Temel | Windows·Linux | Chromium kullanım/çökme metrikleri |
| 27 | `UrlKeyedAnonymizedDataCollectionEnabled` | DWord | `0` | Temel | Windows·Linux | Ziyaret edilen URL'ler Google'a |
| 28 | `SearchSuggestEnabled` | DWord | `0` | Temel | Windows·Linux | Tuş vuruşu veri sızıntısı |
| 29 | `NetworkPredictionOptions` | DWord | `2` | Dengeli | Windows·Linux | DNS ön getirme / ön bağlantı |
| 30 | `SpellcheckEnabled` | DWord | `1` | Temel | Windows·Linux | Yazım denetimi (yerel motor) |
| 31 | `AlternateErrorPagesEnabled` | DWord | `0` | Temel | Windows·Linux | DNS hatasında ağ istekleri |
| 32 | `BrowserNetworkTimeQueriesEnabled` | DWord | `0` | Temel | Windows·Linux | Google'a zaman senkronizasyonu |
| 33 | `DomainReliabilityAllowed` | DWord | `0` | Temel | Windows·Linux | Google'a tanı verisi |
| 34 | `BackgroundModeEnabled` | DWord | `0` | Temel | Windows·Linux | Arka plan işlem izleme |
| 35 | `SafeBrowsingSurveysEnabled` | DWord | `0` | Temel | Windows·Linux | Gezinti sonrası anketler |
| 36 | `SafeBrowsingDeepScanningEnabled` | DWord | `0` | Temel | Windows·Linux | Şüpheli indirmelerin Google'a derin tarama için gönderilmesini önler; Enterprise Connectors analizi etkilenmez |
| 37 | `WebRtcEventLogCollectionAllowed` | DWord | `0` | Temel | Windows·Linux | WebRTC olay günlükleri Google'a |
| 38 | `WebRtcTextLogCollectionAllowed` | DWord | `0` | Temel | Windows·Linux | WebRTC metin günlükleri Google'a |
| 39 | `AudioCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Mikrofon erişimi |
| 40 | `VideoCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Kamera erişimi |
| 41 | `BraveGlobalPrivacyControlEnabled` | DWord | `1` | Temel | Windows·Linux | GPC başlığı |
| 42 | `DefaultWebUsbGuardSetting` | DWord | `2` | Temel | Windows·Linux | USB cihaz erişimi |
| 43 | `DefaultWebBluetoothGuardSetting` | DWord | `2` | Temel | Windows·Linux | Bluetooth cihaz erişimi |
| 44 | `DefaultWebHidGuardSetting` | DWord | `2` | Temel | Windows·Linux | HID cihaz erişimi |
| 45 | `EncryptedClientHelloEnabled` | DWord | `1` | Temel | Windows·Linux | TLS ClientHello şifreleme |
| 46 | `PaymentMethodQueryEnabled` | DWord | `0` | Temel | Windows·Linux | Ödeme yöntemi parmak izi |
| 47 | `SuppressDifferentOriginSubframeDialogs` | DWord | `1` | Temel | Windows·Linux | Farklı köken alt çerçeve diyalogları |
| 48 | `EnableOnlineRevocationChecks` | DWord | `0` | Temel | Windows·Linux | Sertifika iptal kontrolleri |
| 49 | `ProxySettings` | String | `{"ProxyMode":"system"}` | Temel | Windows·Linux | Vekil sunucu yapılandırması |
| 50 | `ExtensionInstallSources` | MultiString | `@()` | Temel | Windows·Linux | Eklenti yükleme kaynakları |
| 51 | `ScreenCaptureAllowed` | DWord | `0` | Temel | Windows·Linux | Ekran yakalama API'si |
| 52 | `DownloadRestrictions` | DWord | `4` | Temel | Windows·Linux | Tehlikeli indirme uyarıları bastırılır |
| 53 | `AutofillGenAiSettings` | DWord | `2` | Temel | Windows·Linux | Otomatik doldurmadaki yapay zeka, form yapısını model sunucusuna gönderir |
| 54 | `GeminiActOnWebAllowedForURLs` | MultiString | `@()` | Temel | Windows·Linux | İzin listesi, Gemini'nin sitelerde eyleme geçmesini yeniden açabilir |
| 55 | `GeminiActOnWebBlockedForURLs` | MultiString | `@("*")` | Temel | Windows·Linux | Gemini entegrasyonları sayfa içeriği üzerinde eylem yapar |
| 56 | `GeminiChromeFileUploadSettings` | DWord | `1` | Temel | Windows·Linux | Dosya yükleme, belgeleri Gemini'ye verir |
| 57 | `ThirdPartyAiChatSettings` | DWord | `1` | Temel | Windows·Linux | Üçüncü taraf yapay zeka sohbeti sayfa bağlamını alır |
| 58 | `TryOnYouSettings` | DWord | `2` | Temel | Windows·Linux | Deneme yapay zekası görselleri model sunucusuna gönderir |
| 59 | `VoiceTypingSettings` | DWord | `2` | Temel | Windows·Linux | Yapay zeka sesle yazma, sesi model sunucusuna gönderir |
| 60 | `AlternativeBrowserParameters` | MultiString | `@()` | Temel | Windows·Linux | Ek parametreler harici tarayıcıya ulaşır |
| 61 | `AlternativeBrowserPath` | String | `(empty)` | Temel | Windows·Linux | Harici tarayıcı başlatmak saldırı yüzeyini genişletir |
| 62 | `BrowserSwitcherChromeParameters` | MultiString | `@()` | Temel | Windows·Linux | Harici tarayıcı parametreleri Brave'e ulaşır |
| 63 | `BrowserSwitcherChromePath` | String | `(empty)` | Temel | Windows·Linux | Yapılandırılmış bir yol geçişi saptırabilir |
| 64 | `BrowserSwitcherDelay` | DWord | `0` | Temel | Windows·Linux | Yalnızca geçiş zamanlamasını değiştirir |
| 65 | `BrowserSwitcherEnabled` | DWord | `0` | Temel | Windows·Linux | Geçiş, URL'leri eski tarayıcıya devreder |
| 66 | `BrowserSwitcherExternalGreylistUrl` | String | `(empty)` | Temel | Windows·Linux | Uzak liste geçiş kurallarını yeniden yazar |
| 67 | `BrowserSwitcherExternalSitelistUrl` | String | `(empty)` | Temel | Windows·Linux | Uzak liste trafiği başka bir tarayıcıya yönlendirir |
| 68 | `BrowserSwitcherKeepLastChromeTab` | DWord | `1` | Temel | Windows·Linux | Geçişten sonra Brave'i açık tutar |
| 69 | `BrowserSwitcherParsingMode` | DWord | `0` | Temel | Windows·Linux | Ayrıştırma modu hangi kuralların eşleştiğini değiştirir |
| 70 | `BrowserSwitcherUrlGreylist` | MultiString | `@()` | Temel | Windows·Linux | Gri liste kuralları URL'leri yanlış tarayıcıda bırakabilir |
| 71 | `BrowserSwitcherUrlList` | MultiString | `@()` | Temel | Windows·Linux | Listedeki siteler Brave korumalarının dışında açılır |
| 72 | `BrowserSwitcherUseIeSitelist` | DWord | `0` | Temel | Windows·Linux | IE'nin site listesini kayıt defterinden okur |
| 73 | `WebRtcDiagnosticLogCollectionAllowedForOrigins` | MultiString | `@()` | Temel | Windows·Linux | Tanılama günlükleri ağ ayrıntılarını ifşa eder |
| 74 | `AutomatedPasswordChangeSettings` | DWord | `2` | Temel | Windows·Linux | Yapay zekâ destekli şifre değiştirme, sitedeki kimlik bilgilerini yeniden yazabilir |
| 75 | `PsstEnabled` | DWord | `0` | Temel | Windows·Linux | Site gizlilik ayarlarını otomatik ayarlar |
| 76 | `BraveLocalAIEnabled` | DWord | `0` | Temel | Windows·Linux | Yerel yapay zekâ yüzeyleri açık kalır |
| 77 | `BrowserLegacyExtensionPointsBlocked` | DWord | `1` | Temel | Windows·Linux | Eski uzantı noktaları açık kalır |
| 78 | `ComponentUpdatesEnabled` | DWord | `1` | Temel | Windows·Linux | Bileşen güvenlik güncellemeleri kapatılabilir |
| 79 | `EnableExperimentalPolicies` | MultiString | `@()` | Temel | Windows·Linux | Deneysel politikalar yüklenir |
| 80 | `FeedbackSurveysEnabled` | DWord | `0` | Temel | Windows·Linux | Ürün içi anketler geri bildirim toplar |
| 81 | `BuiltInAIAPIsEnabled` | DWord | `0` | Temel | Windows·Linux | Sayfalar yerleşik yapay zekâ modellerini kullanabilir |
| 82 | `GoogleSearchSidePanelEnabled` | DWord | `0` | Temel | Windows·Linux | Google arama yan paneli sayfa bağlamını dışarı açar |
| 83 | `AdsSettingForIntrusiveAdsSites` | DWord | `2` | Temel | Windows·Linux | Rahatsız edici reklam ağları bu sitelerde izler |
| 84 | `PrefetchWithServiceWorkerEnabled` | DWord | `0` | Temel | Windows·Linux | ServiceWorker denetiminde ön getirme izinsiz ağ trafiği harcar |
| 85 | `ExtensionInstallTypeBlocklist` | MultiString | `@("command_line")` | Temel | Windows·Linux | Komut satırından uzantı yüklemesi denetimi atlar |
| 86 | `ProtectedContentIdentifiersAllowed` | DWord | `1` | Temel | Windows | Korumalı içerik tanımlayıcıları (deklaratif varsayılan; Katı'da `0` olarak geçersiz kılınır) |
| 87 | `WebRtcIPHandling` | String | `disable_non_proxied_udp` | Dengeli | Windows·Linux | WebRTC IP ifşası |
| 88 | `WebRtcLocalIpsAllowedUrls` | MultiString | `@()` | Dengeli | Windows·Linux | ICE yoluyla yerel IP |
| 89 | `HttpsOnlyMode` | String | `force_enabled` | Dengeli | Windows·Linux | HTTPS zorlaması |
| 90 | `DnsOverHttpsMode` | String | `automatic` | Dengeli | Windows·Linux | Şifreli DNS (merkezi DNS için Gelişmiş'te `off`; Katı'da `secure`) |
| 91 | `BlockThirdPartyCookies` | DWord | `1` | Dengeli | Windows·Linux | Siteler arası izleme |
| 92 | `PasswordManagerEnabled` | DWord | `0` | Dengeli | Windows·Linux | Yerleşik parola depolama |
| 93 | `PasswordManagerPasskeysEnabled` | DWord | `0` | Dengeli | Windows·Linux | Passkey depolama |
| 94 | `AutofillSettings` | String | `[{"url_pattern":"*","blocked_types":["all"]}]` | Dengeli | Windows·Linux | Tüm otomatik doldurma veri türlerini engeller |
| 95 | `ShowFullUrlsInAddressBar` | DWord | `1` | Dengeli | Windows·Linux | Oltalama önleme URL gösterimi |
| 96 | `QuicAllowed` | DWord | `1` | Dengeli | Windows·Linux | QUIC protokolü (deklaratif varsayılan) |
| 97 | `ChromeVariations` | DWord | `1` | Dengeli | Windows·Linux | Yalnızca kritik alan denemeleri |
| 98 | `NetworkServiceSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Ağ kum havuzu |
| 99 | `AudioSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Ses kum havuzu |
| 100 | `DefaultGeolocationSetting` | DWord | `2` | Dengeli | Windows·Linux | Cihaz konumu erişimi |
| 101 | `DefaultNotificationsSetting` | DWord | `2` | Dengeli | Windows·Linux | Bildirim istemleri |
| 102 | `DefaultPopupsSetting` | DWord | `2` | Dengeli | Windows·Linux | Açılır pencereler |
| 103 | `DefaultBraveHttpsUpgradeSetting` | DWord | `2` | Dengeli | Windows·Linux | Brave HTTPS yükseltme |
| 104 | `DefaultBraveReferrersSetting` | DWord | `2` | Dengeli | Windows·Linux | Brave yönlendiren sınırı |
| 105 | `BraveSyncUrl` | String | `https://sync-v2.brave.com/v2` | Dengeli | Windows·Linux | Senkronizasyon sunucu URL'si |
| 106 | `DefaultWindowManagementSetting` | DWord | `2` | Dengeli | Windows·Linux | Pencere yönetimi izni |
| 107 | `SitePerProcess` | DWord | `1` | Dengeli | Windows·Linux | Site izolasyonu |
| 108 | `IntensiveWakeUpThrottlingEnabled` | DWord | `1` | Dengeli | Windows·Linux | Arka plan zamanlayıcı kısıtlaması |
| 109 | `UserFeedbackAllowed` | DWord | `0` | Dengeli | Windows·Linux | Kullanıcı geri bildirim istemleri |
| 110 | `ExtensionInstallForcelist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh;…, maafgiompdekodanheihhgilkjchcakm;https://outlook.office.com/owa/SmimeCrxUpdate.ashx` | Dengeli | Windows·Linux | Zorunlu eklenti |
| 111 | `DownloadDirectory` | ExpandString | `%USERPROFILE%\Downloads\` | Dengeli | Windows·Linux | İndirme yolu |
| 112 | `PromptForDownloadLocation` | DWord | `0` | Dengeli | Windows·Linux | İndirme konumu istemi |
| 113 | `RelaunchNotification` | DWord | `2` | Dengeli | Windows·Linux | Tarayıcı yeniden başlatma bildirimi |
| 114 | `RelaunchNotificationPeriod` | DWord | `3600000` | Dengeli | Windows·Linux | Yeniden başlatma zamanlayıcı (1 saat) |
| 115 | `LocalNetworkAccessPermissionsPolicyDefaultEnabled` | DWord | `0` | Dengeli | Windows·Linux | Yerel ağ izin varsayılanı |
| 116 | `GenAILocalFoundationalModelSettings` | DWord | `1` | Dengeli | Windows·Linux | Cihaz içi yapay zeka modeli |
| 117 | `DisableSafeBrowsingProceedAnyway` | DWord | `1` | Dengeli | Windows·Linux | Kötü amaçlı yazılım uyarı atlama |
| 118 | `WebRtcPostQuantumKeyAgreement` | DWord | `1` | Dengeli | Windows·Linux | PQ anahtar anlaşması olmadan WebRTC anahtarları kuantuma açık |
| 119 | `AccessCodeCastDeviceDuration` | DWord | `0` | Dengeli | Windows·Linux | Uzun ömürlü kayıt yayın cihazını görünür tutar |
| 120 | `AccessCodeCastEnabled` | DWord | `0` | Dengeli | Windows·Linux | Erişim kodlu yayın bilinmeyen cihazlara ulaşır |
| 121 | `EnableMediaRouter` | DWord | `0` | Dengeli | Windows·Linux | Google Cast yönetilmeyen bir medya kanalı açar |
| 122 | `MediaRouterCastAllowAllIPs` | DWord | `0` | Dengeli | Windows·Linux | Cast özel aralık dışındaki cihazlara ulaşabilir |
| 123 | `ShowCastIconInToolbar` | DWord | `0` | Dengeli | Windows·Linux | Kalıcı yayın girişi kullanımı davet eder |
| 124 | `ShowCastSessionsStartedByOtherDevices` | DWord | `0` | Dengeli | Windows·Linux | Diğer cihazların oturumları medya denetimi alır |
| 125 | `PasswordDismissCompromisedAlertEnabled` | DWord | `0` | Dengeli | Windows·Linux | Kapatılabilir uyarı, sızmış kimlik bilgisini gizler |
| 126 | `PrintHeaderFooter` | DWord | `0` | Dengeli | Windows·Linux | Yazdırılan üstbilgi URL ve sayfa üst-verisini sızdırır |
| 127 | `PrintingLPACSandboxEnabled` | DWord | `1` | Dengeli | Windows·Linux | Zayıf yazdırma sandbox'ı ayrıcalıklı servisleri açar |
| 128 | `NTPCardsVisible` | DWord | `0` | Dengeli | Windows·Linux | Yeni sekmede davranış tabanlı kartlar |
| 129 | `NTPCustomBackgroundEnabled` | DWord | `0` | Dengeli | Windows·Linux | Özel arka planlar siyah temayı ezer |
| 130 | `NTPOutlookCardVisible` | DWord | `0` | Dengeli | Windows·Linux | Yeni sekmede Outlook takvim kartı |
| 131 | `NTPSharepointCardVisible` | DWord | `0` | Dengeli | Windows·Linux | Yeni sekmede SharePoint/OneDrive kartı |
| 132 | `PromotionsEnabled` | DWord | `0` | Dengeli | Windows·Linux | Tanıtım içeriği ve karşılama sayfaları |
| 133 | `ShoppingListEnabled` | DWord | `0` | Dengeli | Windows·Linux | Alışveriş listesi ve fiyat izleme |
| 134 | `DeletingUndecryptablePasswordsEnabled` | DWord | `1` | Dengeli | Windows·Linux | Çözülemeyen parolalar kalır ve yöneticiyi bozar |
| 135 | `ExtensionForceInstallWithSearchOrNewTabOverridesEnabled` | DWord | `0` | Dengeli | Windows·Linux | Zorunlu uzantılar arama motorunu ve yeni sekmeyi ele geçirebilir |
| 136 | `MediaRecommendationsEnabled` | DWord | `0` | Dengeli | Windows·Linux | Medya önerileri gezinmeye göre kişiselleştirilir |
| 137 | `SharedArrayBufferUnrestrictedAccessAllowed` | DWord | `0` | Dengeli | Windows·Linux | Paylaşılan bellek Spectre sınıfı yan kanalları genişletir |
| 138 | `ApplicationBoundEncryptionEnabled` | DWord | `1` | Dengeli | Windows·Linux | Uygulamaya bağlanmayan depolama anahtarları başkalarınca okunabilir |
| 139 | `BuiltInDnsClientEnabled` | DWord | `1` | Dengeli | Windows·Linux | Yerleşik DNS istemcisi; üst seviyeler devralır |
| 140 | `DefaultSensorsSetting` | DWord | `2` | İleri | Windows·Linux | Hareket/ışık sensörleri |
| 141 | `DefaultLocalFontsSetting` | DWord | `2` | İleri | Windows·Linux | Yazı tipi parmak izi |
| 142 | `DefaultSerialGuardSetting` | DWord | `2` | İleri | Windows·Linux | Serial API erişimi |
| 143 | `DefaultIdleDetectionSetting` | DWord | `2` | İleri | Windows·Linux | Boşta algılama |
| 144 | `BrowserGuestModeEnabled` | DWord | `0` | İleri | Windows·Linux | Misafir profili |
| 145 | `BrowserAddPersonEnabled` | DWord | `0` | İleri | Windows·Linux | Yeni profil oluşturma |
| 146 | `ImportAutofillFormData` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası otomatik doldurma |
| 147 | `ImportHistory` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası geçmiş |
| 148 | `ImportSavedPasswords` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası parolalar |
| 149 | `ImportSearchEngine` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası arama motoru |
| 150 | `ImportHomepage` | DWord | `0` | İleri | Windows·Linux | Tarayıcılar arası ana sayfa |
| 151 | `ExtensionInstallBlocklist` | MultiString | `*` | İleri | Windows·Linux | Eklenti engelleme listesi |
| 152 | `ExtensionInstallAllowlist` | MultiString | `eimadpbcbfnmbkopoojfekhnkhdbieeh, maafgiompdekodanheihhgilkjchcakm` | İleri | Windows·Linux | Eklenti izin listesi |
| 153 | `ExtensionAllowedTypes` | MultiString | `extension` | İleri | Windows·Linux | İzin verilen eklenti türleri |
| 154 | `BlockExternalExtensions` | DWord | `1` | İleri | Windows·Linux | Harici eklenti yükleme |
| 155 | `ExtensionSettings` | String | `{"*":{"installation_mode":"blocked"},…,"maafgiompdekodanheihhgilkjchcakm":{"installation_mode":"allowed","override_update_url":true}}` | İleri | Windows·Linux | Eklenti politika matrisi |
| 156 | `NativeMessagingAllowlist` | MultiString | `com.microsoft.outlook.smime.chromenativeapp` | İleri | Windows·Linux | S/MIME yerel mesajlaşma ana bilgisayarı |
| 157 | `NativeMessagingUserLevelHosts` | DWord | `1` | İleri | Windows·Linux | Kullanıcı düzeyi yerel mesajlaşma ana bilgisayarları |
| 158 | `ShowHomeButton` | DWord | `0` | İleri | Windows·Linux | Ana sayfa düğmesi görünürlüğü |
| 159 | `HideWebStoreIcon` | DWord | `1` | İleri | Windows·Linux | Web Mağazası simgesi |
| 160 | `DefaultJavaScriptSetting` | DWord | `1` | İleri | Windows·Linux | Tüm sitelerin JavaScript çalıştırmasına izin verir |
| 161 | `GeminiSettings` | DWord | `1` | İleri | Windows·Linux | Gemini AI önerileri |
| 162 | `AIModeSettings` | DWord | `1` | İleri | Windows·Linux | Arama'da AI Modu |
| 163 | `ChromeSuggestionsSettings` | DWord | `1` | İleri | Windows·Linux | Chrome önerileri |
| 164 | `CreateThemesSettings` | DWord | `2` | İleri | Windows·Linux | Tema oluşturma |
| 165 | `DevToolsGenAiSettings` | DWord | `2` | İleri | Windows·Linux | Geliştirici araçları AI asistanı |
| 166 | `HelpMeWriteSettings` | DWord | `2` | İleri | Windows·Linux | Yazmaya Yardım Et |
| 167 | `SearchContentSharingSettings` | DWord | `1` | İleri | Windows·Linux | Arama içeriği paylaşma |
| 168 | `SmartTabSharingSettings` | DWord | `1` | İleri | Windows·Linux | Akıllı sekme paylaşma |
| 169 | `TabCompareSettings` | DWord | `2` | İleri | Windows·Linux | Sekme karşılaştırma |
| 170 | `GeminiActOnWebSettings` | DWord | `1` | İleri | Windows·Linux | Gemini web işlemleri |
| 171 | `GeminiSparkSettings` | DWord | `1` | İleri | Windows·Linux | Gemini sayfa kıvılcımı |
| 172 | `RendererAppContainerEnabled` | DWord | `1` | İleri | Windows·Linux | İşleyici kum havuzu |
| 173 | `LocalNetworkAccessAllowedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ izin listesi |
| 174 | `LocalNetworkAccessBlockedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Yerel ağ engelleme listesi |
| 175 | `LocalNetworkAccessIpAddressSpaceOverrides` | MultiString | `@(25 CIDR)` | İleri | Windows·Linux | Yerel ağ IP overrides |
| 176 | `LocalNetworkAccessRestrictionsTemporaryOptOut` | DWord | `0` | İleri | Windows·Linux | Yerel ağ çıkış seçeneği |
| 177 | `WebRtcIPHandlingUrl` | String | `[{"url":"*","handling":"disable_non_proxied_udp"}]` | İleri | Windows·Linux | URL bazlı işleme sıkı genel değeri geçersiz kılabilir |
| 178 | `AllHttpAuthSchemesAllowedForOrigins` | MultiString | `@()` | İleri | Windows·Linux | Her şemaya izin verilen kaynak kimlik istemini zorlayabilir |
| 179 | `AllowCrossOriginAuthPrompt` | DWord | `0` | İleri | Windows·Linux | Üçüncü taraf görseller kökenler arası kimlik avı yapabilir |
| 180 | `AuthNegotiateDelegateAllowlist` | String | `(empty)` | İleri | Windows·Linux | Devredilen Kerberos kimlik bilgileri sunucuya ulaşır |
| 181 | `DisableAuthNegotiateCnameLookup` | DWord | `1` | İleri | Windows·Linux | DNS kanonik ad sorgusu Kerberos SPN'sini besler |
| 182 | `EnableAuthNegotiatePort` | DWord | `0` | İleri | Windows·Linux | Standart dışı port Kerberos SPN'sine girer |
| 183 | `LoopbackNetworkAllowedForUrls` | MultiString | `@()` | İleri | Windows·Linux | İzin listesi geri döngü korumalarını atlayabilir |
| 184 | `LoopbackNetworkBlockedForUrls` | MultiString | `@()` | İleri | Windows·Linux | Engel girdisi yerel arayüzü kesebilir |
| 185 | `PasswordManagerBlocklist` | MultiString | `*` | İleri | Windows·Linux | Yönetici her sitede şifre doldurabilir |
| 186 | `PasswordSharingEnabled` | DWord | `0` | İleri | Windows·Linux | Şifreler aile paylaşımıyla cihazdan çıkar |
| 187 | `PrinterTypeDenyList` | MultiString | `local` | İleri | Windows·Linux | Yerel yazıcılar PDF hedefinden fazlasını açar |
| 188 | `PrintingAllowedBackgroundGraphicsModes` | String | `disabled` | İleri | Windows·Linux | Arka plan grafikleri gizli içeriği yazdırır |
| 189 | `PrintingBackgroundGraphicsDefault` | String | `disabled` | İleri | Windows·Linux | Arka plan grafikleri varsayılan olarak açık |
| 190 | `PrintPreviewUseSystemDefaultPrinter` | DWord | `0` | İleri | Windows·Linux | İşletim sistemi varsayılan yazıcısı PDF hedefinin yerini alır |
| 191 | `RemoteAccessHostAllowClientPairing` | DWord | `0` | İleri | Windows·Linux | Eşleştirme her bağlantıdaki PIN'i kaldırır |
| 192 | `RemoteAccessHostAllowFileTransfer` | DWord | `0` | İleri | Windows·Linux | Dosyalar uzaktan oturumla taşınır |
| 193 | `RemoteAccessHostAllowPinAuthentication` | DWord | `0` | İleri | Windows·Linux | PIN kimlik doğrulaması uzak istemcileri kabul eder |
| 194 | `RemoteAccessHostAllowRelayedConnection` | DWord | `0` | İleri | Windows·Linux | Aktarımlı bağlantılar NAT ve güvenlik duvarını aşar |
| 195 | `RemoteAccessHostAllowRemoteAccessConnections` | DWord | `0` | İleri | Windows·Linux | Denetimsiz uzaktan erişim başlayabilir |
| 196 | `RemoteAccessHostAllowRemoteSupportConnections` | DWord | `0` | İleri | Windows·Linux | Uzaktan destek oturumları başlayabilir |
| 197 | `RemoteAccessHostAllowUiAccessForRemoteAssistance` | DWord | `0` | İleri | Windows·Linux | Uzak kullanıcı yükseltilmiş pencerelere ulaşır |
| 198 | `RemoteAccessHostAllowUrlForwarding` | DWord | `0` | İleri | Windows·Linux | Host URL'leri istemci tarayıcısında açılır |
| 199 | `RemoteAccessHostClientDomainList` | MultiString | `@()` | İleri | Windows·Linux | Kısıtsız istemci alanları bağlanabilir |
| 200 | `RemoteAccessHostClipboardSizeBytes` | DWord | `0` | İleri | Windows·Linux | Pano uzaktan oturuma eşitlenir |
| 201 | `RemoteAccessHostDomainList` | MultiString | `@()` | İleri | Windows·Linux | Host'lar her hesapla paylaşılabilir |
| 202 | `RemoteAccessHostFirewallTraversal` | DWord | `0` | İleri | Windows·Linux | STUN host'u güvenlik duvarları ötesinde ifşa eder |
| 203 | `RemoteAccessHostMaximumSessionDurationMinutes` | DWord | `30` | İleri | Windows·Linux | Sınırsız oturum süresiz sürebilir |
| 204 | `RemoteAccessHostRequireCurtain` | DWord | `1` | İleri | Windows·Linux | Uzaktan oturumda yerel giriş canlı kalır |
| 205 | `RemoteAccessHostUdpPortRange` | String | `12400-12409` | İleri | Windows·Linux | Açık UDP aralığı host yüzeyini genişletir |
| 206 | `SyncTypesListDisabled` | MultiString | `@(11 tür)` | İleri | Windows·Linux | Yer imleri dışındaki tüm senkron türleri kapalı |
| 207 | `ExternalProtocolDialogShowAlwaysOpenCheckbox` | DWord | `0` | İleri | Windows·Linux | Kalıcı her zaman aç onayı sonraki istemleri atlar |
| 208 | `AllowBackForwardCacheForCacheControlNoStorePageEnabled` | DWord | `0` | İleri | Windows·Linux | no-store sayfaları geri-ileri önbelleğinden yeniden görünebilir |
| 209 | `RestrictCoreSharingOnRenderer` | DWord | `1` | İleri | Windows | Oluşturucu belleği süreçler arası yan kanallara açıktır |
| 210 | `EnableUnsafeSwiftShader` | DWord | `0` | İleri | Windows·Linux | Yazılım WebGL yedeği, desteği bitirilen SwiftShader riskini taşır |
| 211 | `CACertificateManagementAllowed` | DWord | `0` | Katı | Windows·Linux | Kullanıcılar güvenilen CA'ları düzenleyip kaldırabilir |
| 212 | `CACertificates` | MultiString | `@()` | Katı | Windows·Linux | Ek güvenilen CA, güven deposunu genişletir |
| 213 | `CACertificatesWithConstraints` | String | `(empty)` | Katı | Windows·Linux | Kısıtlı CA'lar yine eklenebilir |
| 214 | `CADistrustedCertificates` | MultiString | `@()` | Katı | Windows·Linux | Güvenilmeyen sertifika hâlâ güvenilir |
| 215 | `CAHintCertificates` | MultiString | `@()` | Katı | Windows·Linux | İpucu sertifikaları yol inşasına yardım eder |
| 216 | `CAPlatformIntegrationEnabled` | DWord | `1` | Katı | Windows·Linux | Platform sertifikaları güvenilmez hale gelir |
| 217 | `DisableScreenshots` | DWord | `1` | Katı | Windows·Linux | Tarayıcı içi ekran görüntüsü açık kalır |
| 218 | `VideoCaptureAllowedUrls` | MultiString | `@()` | Katı | Windows·Linux | Listelenen URL'ler kamera istemini atlar |
| 219 | `TranslateEnabled` | DWord | `0` | Katı | Windows·Linux | Google'a çeviri için metin |
| 220 | `DefaultClipboardSetting` | DWord | `2` | Katı | Windows·Linux | Pano okuma/yazma |
| 221 | `DefaultFileSystemReadGuardSetting` | DWord | `2` | Katı | Windows·Linux | Dosya sistemi okuma |
| 222 | `DefaultFileSystemWriteGuardSetting` | DWord | `2` | Katı | Windows·Linux | Dosya sistemi yazma |
| 223 | `DefaultInsecureContentSetting` | DWord | `2` | Katı | Windows·Linux | Karma içerik |
| 224 | `DefaultJavaScriptJitSetting` | DWord | `2` | Katı | Windows·Linux | JIT derleme |
| 225 | `DefaultCookiesSetting` | DWord | `2` | Katı | Windows·Linux | Tüm çerezler |
| 226 | `ImportBookmarks` | DWord | `0` | Katı | Windows·Linux | Tarayıcılar arası yer imleri |
| 227 | `DefaultBraveRemember1PStorageSetting` | DWord | `2` | Katı | Windows·Linux | Birinci taraf depolama |
| 228 | `IncognitoModeAvailability` | DWord | `1` | Katı | Windows·Linux | Gizli mod |
| 229 | `TaskManagerEndProcessEnabled` | DWord | `0` | Katı | Windows·Linux | Görev Yöneticisi |
| 230 | `PrintingEnabled` | DWord | `0` | Katı | Windows·Linux | Yazdırma işlevi |
| 231 | `DisablePrintPreview` | DWord | `1` | Katı | Windows·Linux | Yazdırma önizleme |
| 232 | `DeveloperToolsAvailability` | DWord | `2` | Katı | Windows·Linux | Geliştirici araçları |
| 233 | `BrowsingDataLifetime` | String | `{"data_types"=@(…);"time_to_live…"=24}` | Katı | Windows·Linux | Otomatik gezinti verisi temizleme |
| 234 | `AlwaysOpenPdfExternally` | DWord | `1` | Katı | Windows·Linux | Yerleşik PDF görüntüleyici |
| 235 | `CertificateTransparencyEnforcementDisabledForUrls` | MultiString | `@()` | Katı | Windows·Linux | Sertifika Saydamlığı |
| 236 | `PasswordLeakDetectionEnabled` | DWord | `1` | Katı | Windows·Linux | Parola sızıntısı algılama |
| 237 | `SpellCheckServiceEnabled` | DWord | `0` | Katı | Windows·Linux | Yazım denetimi ağ hizmeti |
| 238 | `BrowserSignin` | DWord | `0` | Katı | Windows·Linux | Chrome giriş istemi |
| 239 | `SyncDisabled` | DWord | `1` | Katı | Windows·Linux | Brave Sync |
| 240 | `ScreenCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Ekran yakalama izin listesi |
| 241 | `SameOriginTabCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Aynı köken sekme yakalama |
| 242 | `TabCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Sekme yakalama izin listesi |
| 243 | `WindowCaptureAllowedByOrigins` | MultiString | `@()` | Katı | Windows·Linux | Pencere yakalama izin listesi |
| 244 | `LocalNetworkAllowedForUrls` | MultiString | `@()` | Katı | Windows·Linux | Yerel ağ yakalama izin listesi |
| 245 | `LocalNetworkBlockedForUrls` | MultiString | `@()` | Katı | Windows·Linux | Yerel ağ yakalama engelleme listesi |
| 246 | `DnsOverHttpsTemplates` | String | `https://one.one.one.one/dns-query https://dns.quad9.net/dns-query` | Katı | Windows·Linux | Katı DoH çözümleyicileri (Cloudflare birincil, Quad9 yedek) |

---

## Katman Bazında Dağılım

### Brave Yalnız — 25 politika
Tüm Brave'e özgü özellikler devre dışı bırakıldı veya kısıtlandı. Güç kullanıcıları için sıfır kullanılabilirlik etkisi.

### Temel — 60 politika (+60 = 85 kümülatif)
Veri sızıntısı önleme. Kullanılabilirlik etkisi yok. Tüm Chromium/Brave telemetrisini, arka plan ağ iletişimini ve medya yakalamayı durdurur. USB/Bluetooth/HID cihaz erişimini engeller. Üretken yapay zeka özelliklerini, Legacy Browser Support'u ve WebRTC tanılama günlüklerini kapatır.

### Dengeli — 54 politika (+54 = 139 kümülatif)
Güvenlik ve kullanım dengesi. WebRTC sıkılaştırması, otomatik şifreli DNS (`DnsOverHttpsMode=automatic`, `BuiltInDnsClientEnabled=1`, `QuicAllowed=1`), çerez engelleme, parola/otomatik doldurma devre dışı bırakma, izin varsayılanları, site izolasyonu, indirme kontrolleri, Dark Reader eklentisi. WebRTC kuantum sonrası anahtar anlaşmasını ekler.

### İleri — 72 politika (+72 = 210 kümülatif)
Genişletilmiş sıkılaştırma. Sensörler, yazı tipleri, seri bağlantı noktası, boşta algılama, misafir modu, tarayıcılar arası içe aktarmalar, eklenti kısıtlamaları ve yapay zeka özellikleri devre dışı; JavaScript'e varsayılan olarak izin verilir. Google Cast uçtan uca kapatılır ve URL bazlı WebRTC işlemesi sıkı değere sabitlenir. Merkezi işletim sistemi/ağ DNS yönetimi için yalnızca `DnsOverHttpsMode=off` değerini bilinçli olarak geçersiz kılar (1 geçersiz kılma); `BuiltInDnsClientEnabled=1` değerini Dengeli'den devralır.

### Katı — 40 politika (+40 = 246 kümülatif)
Azami gizlilik. Çeviri, pano, dosya sistemi, JIT, çerezler, yazdırma, indirmeler, geliştirici araçları, bulut raporlama devre dışı. Gezinti verilerini her 24 saatte bir otomatik temizler. `DnsOverHttpsTemplates` (Cloudflare birincil, Quad9 yedek) ile birlikte 4 geçersiz kılma uygular: `NotificationsAllowedForUrls`, `PrinterTypeDenyList`, `DnsOverHttpsMode=secure` ve `ProtectedContentIdentifiersAllowed=0`.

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

25 Brave Yalnız politikasının tamamı yönetilen JSON kurucusu aracılığıyla Linux'ta da uygulanır; macOS desteği planlanmaktadır. Windows, politikaları HKLM'de mühürler ve Omaha GUID'ine bağlar. İki politika yalnızca Windows içindir (`ProtectedContentIdentifiersAllowed`, `RestrictCoreSharingOnRenderer`); bu nedenle Linux `brave`/`Strict` 244, `chrome`/`Strict` 215 politika üretir.
