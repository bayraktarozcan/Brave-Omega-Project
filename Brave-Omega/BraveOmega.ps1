# ==============================================================================
# ==============================================================================
#
#                   BRAVE OMEGA PROJECT (Community Edition)
#
# ==============================================================================
# ==============================================================================
# VERSION CONTEXT  : Windows 11 (all builds) — V3 version-agnostic design
#                    All Brave + Chromium versions (no pinned validation target)
# FILE TYPE        : Advanced Multi-Tier Browser Hardening Script (.ps1)
# PURPOSE          : Protect user privacy, prevent data leaks, strip the
#                    browser of unnecessary services. Supports 5 hardening
#                    tiers: Brave Only, Essential, Balanced, Advanced, Strict.
#
# V3 DESIGN NOTE   : No browser version is pinned; the installed Brave/Chromium
#                    is detected at runtime and detection never blocks execution.
#                    Brave Stable, Beta, and Nightly are all supported: every
#                    installed channel is detected and receives user-level
#                    preferences at its own HKCU data root. Policy definitions
#                    are reviewed against the Brave Stable ADMX package, so
#                    runtime detection alone is not a guarantee that a policy
#                    is still honored by a future browser build.
#
# CHANGELOG (v3.6.0.0)
# ─────────────────────────────────────────────────────────────────────────────
# v3.6.0.0             Feature release — 14 additional hardening policies:
#
#     [ADDED]       Built-in AI APIs, the Google search side panel, intrusive
#                   ads and ServiceWorker prefetch controlled (Essential);
#                   extension search/NTP override guard, media recommendations
#                   off, SharedArrayBuffer and app-bound encryption pinned
#                   (Balanced); external-protocol always-open checkbox off,
#                   no-store pages kept out of the back/forward cache, cache
#                   encryption on, renderer core sharing restricted (Windows
#                   11 24H2+), unsafe SwiftShader fallback off (Advanced).
#
#     [CHANGED]     Totals 231 → 244 unique (246 declarations); cumulative
#                   chain 25 → 84 → 136 → 208 → 244. CacheEncryptionEnabled
#                   dropped again: Brave ignores it from machine policy
#                   (cloud user policy only).
# ─────────────────────────────────────────────────────────────────────────────
# v3.5.0.1             Patch release — ProcessIsolationEnabled removed:
#
#     [REMOVED]     ProcessIsolationEnabled=1 (Balanced) broke Brave's
#                   startup (BEX64 / 0xc0000409 fail-fast) on a real machine.
#
#     [CHANGED]     Totals 232 → 231 unique (233 declarations); cumulative
#                   chain 25 → 79 → 127 → 195 → 231.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.5.0.0             Feature release — 15 additional hardening policies:
#
#     [ADDED]       15 policies: legacy extension points blocked, component
#                   updates and experimental policies locked, in-product
#                   surveys off (Essential); NTP cards, custom background,
#                   Outlook/SharePoint cards, promotions and the shopping list
#                   off, undecryptable passwords cleaned, process isolation on
#                   (Balanced); sync limited to bookmarks (Advanced);
#                   screenshots disabled and video-capture URL exceptions
#                   cleared (Strict).
#
#     [CHANGED]     Totals 217 → 232 unique (234 declarations); cumulative
#                   chain 25 → 79 → 128 → 196 → 232.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.4.1.0             Minor release — BraveLocalAIEnabled applied at Essential:
#
#     [ADDED]       BraveLocalAIEnabled=0 disables Brave's local AI master
#                   switch (history embeddings and on-device AI surfaces) at
#                   Essential. A live test proved Brave honors the policy, so
#                   the vendored ADMX keeps it again.
#
#     [CHANGED]     Totals 210 → 211 unique (213 declarations); cumulative
#                   chain 25 → 75 → 116 → 183 → 211.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.4.0.1             Patch release — PsstEnabled applied at Essential:
#
#     [ADDED]       PsstEnabled=0 disables Brave's Privacy Settings Tuning
#                   Tool (Essential). A live test proved Brave honors the
#                   policy, so the vendored ADMX keeps it again.
#
#     [CHANGED]     Totals 209 → 210 unique (212 declarations); cumulative
#                   chain 25 → 74 → 115 → 182 → 210.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.4.0.0             Feature release — policy expansion and ADMX currency:
#
#     [ADDED]       32 policies hardening HTTP authentication, local network
#                   access, the password manager, printing and remote access
#                   (177 → 209 unique). Kerberos delegation, CNAME SPN lookup,
#                   non-standard SPN ports and cross-origin auth prompts are
#                   closed while AuthSchemes, AuthServerAllowlist and
#                   BasicAuthOverHttpEnabled stay untouched, so local network
#                   device web UIs keep working at every tier. The IANA
#                   non-globally-reachable ranges are classified for Local
#                   Network Access. Remote access is disabled end to end. At
#                   Advanced only the built-in PDF print destination remains;
#                   Strict denies every printer type.
#
#     [CHANGED]     Totals 177 → 209 unique (211 declarations); cumulative
#                   chain 25 → 73 → 114 → 181 → 209. The ADMX snapshot is
#                   refreshed to the official 160.1.104.1 templates (772
#                   entries, zero documented exceptions) and kept current by
#                   Scripts/Update-ADMX.ps1 and the weekly admx-refresh.yml.
#
#     [FIXED]       Release tags are proven signed before they are pushed.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.3.0.0             Feature release — AI, Cast, LBS and WebRTC lockdown:
#
#     [ADDED]       29 policies across four vendor categories.
#                   Generative AI: AutofillGenAiSettings=2,
#                   GeminiActOnWebAllowedForURLs=[], GeminiActOnWebBlockedForURLs=[*],
#                   GeminiChromeFileUploadSettings=1, ThirdPartyAiChatSettings=1,
#                   TryOnYouSettings=2, VoiceTypingSettings=2 (Essential).
#                   Legacy Browser Support: the feature is disabled and every
#                   parameter left inert (Essential, 13 policies).
#                   WebRTC: WebRtcDiagnosticLogCollectionAllowedForOrigins=[]
#                   (Essential), WebRtcPostQuantumKeyAgreement=1 (Balanced),
#                   WebRtcIPHandlingUrl pins disable_non_proxied_udp for * (Advanced).
#                   Google Cast: disabled end to end, 6 policies (Advanced).
#                   Three policies are documented ADMX exceptions: the
#                   preserved Brave 154 snapshot predates them.
#
#     [CHANGED]      Totals 148 → 177 unique (178 declarations); cumulative
#                   chain 25 → 72 → 110 → 149 → 177.
#
#     [UNCHANGED]    ADMX vendor snapshot preserved (763 entries).
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.2.0.0             Feature release — double-click launcher:
#
#     [ADDED]       BraveOmega.bat beside the unified script. Prefers
#                   PowerShell 7, passes -NoProfile -ExecutionPolicy Bypass
#                   as launch flags only, requests administrator rights
#                   through UAC for a real run (-WhatIf stays unelevated),
#                   forwards every argument, and returns the exit code.
#                   Shipped inside the Brave-Omega folder of the Windows
#                   package; Tests/Launcher.Tests.ps1 pins it.
#
#     [FIXED]       Release.ps1 creates the signed tag with a message (-m),
#                   so an unattended release cannot stall in an editor.
#
#     [UNCHANGED]   No policy change: 148 policies, chain 25 → 51 → 82 →
#                   120 → 148, ADMX 148/148.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.7             Patch release — Brave-retired policy removal:
#
#     [REMOVED]     HistorySearchSettings from the Advanced tier. Brave
#                   marks it removed in the current ADMX package (1.103.x),
#                   so brave://policy/ reported it as unknown.
#                   Advanced drops 39 → 38; totals 149 → 148; cumulative
#                   chain 25 → 51 → 82 → 120 → 148.
#
#     [UNCHANGED]   ADMX entries remain 763 (vendor snapshot preserved).
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.6             Feature release — Brave Playlist enabled in every tier with full channel coverage:
#
#     [ADDED]       Stable, Beta and Nightly detection with per-channel HKCU routing.
#     [CHANGED]     BravePlaylistEnabled is 1 in every tier; the policy set stays at 149.
#     [ADDED]       Canonical bilingual release notes generated from CHANGELOG.md.
#     [FIXED]       Release, CI and documentation audit findings; 447 tests green.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.5             Patch release — release-note and formatting corrections:
#
#     [FIXED]       Turkish release-note typo ("bululan" -> "bulunan").
#     [FIXED]       Missing space in Turkish compatibility rows ("deprecated,yukarı akış").
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.4             Patch release — dependency currency, CI hardening and parity:
#
#     [CHANGED]     CI tracks latest action refs, floating images and latest tools; checksummed downloads resolve the latest release and its checksum together.
#     [ADDED]       Guards for action refs, pin regressions, heading case and a real GitLab ADMX version comparison.
#     [FIXED]       Stale documentation, version parity, Turkish mirror, landing page, pre-push hook portability and dead code.
#
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.3             Patch release — deprecated Autofill policy removal:
#
#     [REMOVED]     AutofillPredictionSettings from the Advanced tier.
#                   Deprecated in Chromium M157 (replaced by
#                   AutofillGenAiSettings in upstream Chromium).
#                   Advanced drops 40 → 39; totals 150 → 149; cumulative
#                   chain 25 → 51 → 82 → 121 → 149; Chrome 123 → 122.
#
#     [UNCHANGED]   ADMX entries remain 763 (vendor snapshot preserved).
#
# CHANGELOG (v3.1.0.2)
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.2             Patch release — notification allowlist and release parity:
#
#     [ADDED]       NotificationsAllowedForUrls in BraveOnly with
#                   https://web.whatsapp.com; Essential, Balanced, and Advanced
#                   inherit it, Strict clears it. Totals 149 → 150; chain
#                   25 → 51 → 82 → 122 → 150; Chrome 122 → 123.
#
#     [FIXED]       Scripts/Release.ps1 deprecates the previous release on
#                   GitLab as well as GitHub.
#
#     [FIXED]       ConvertTo-OmegaRegContent deletes list-valued policy keys
#                   before rewriting them, so Strict's empty override clears
#                   the inherited WhatsApp Web entry.
#
#     [UNCHANGED]   ADMX entries remain 763.
#
#     [ADDED]     ExtensionInstallAllowlist and ExtensionSettings in Advanced now also allow
#                 jcokkipkhhgiakinbnnplhkdbjbgcgpe and ejoelgckfgogkoppbgkklbbjdkjdbmen;
#                 both are marked allowed in ExtensionSettings. No new policy is defined, so
#                 totals stay 150 (chain 25 → 51 → 82 → 122 → 150; Chrome 123).
#
# CHANGELOG (v3.1.0.1)
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.1             Patch release — deprecated Chromium policy removal:
#
#     [REMOVED]     SafeBrowsingExtendedReportingEnabled from the Essential
#                   tier and the ADMX templates. Chromium removed the policy;
#                   Brave ignores it, so brave://policy/ reported it as
#                   unknown. Essential 27 → 26; ADMX entries 764 → 763.
#
#     [REPLACED]    AutofillAddressEnabled and AutofillCreditCardEnabled in
#                   Balanced with one AutofillSettings string policy blocking
#                   every autofill data type, including shopping.
#                   Balanced 32 → 31.
#
#     [TOTALS]      Brave 151 → 149; Chrome 124 → 122; cumulative chain
#                   24 → 50 → 81 → 121 → 149.
#
#     [UNCHANGED]   The S/MIME extension policies stay untouched.
#
# CHANGELOG (v3.1.0.0)
# ─────────────────────────────────────────────────────────────────────────────
# v3.1.0.0             Feature release — Windows Chrome target:
#
#     [NEW]         -Browser/-Tarayici parameter (Brave/Chrome) plus an opening
#                   browser menu. Chrome runs target HKLM\SOFTWARE\Policies\
#                   Google\Chrome, per-profile HKCU under Software\Google, and
#                   Google Update Omaha GUIDs; Brave-only policies are skipped
#                   by origin tag. Default stays Brave: existing runs behave
#                   byte-identically.
#
#     [UNCHANGED]   No policy definition, registry, or ADMX change. Totals
#                   remain 151 across 5 tiers (chain: 24 → 51 → 83 →
#                   123 → 151).
#
# CHANGELOG (v3.0.2.0)
# ─────────────────────────────────────────────────────────────────────────────
# v3.0.2.0             Compatibility release — Linux support + generic Chromium:
#
#     [CHANGED]     Policy data carries origin (chromium/brave, 27 brave) and
#                   platform (windows/linux) tags; new Browsers/brave.json +
#                   chrome.json profiles; Scripts/Render-PolicyJSON.py renders
#                   managed JSON per profile and tier; new POSIX installer
#                   Scripts/Install-OmegaLinux.sh writes managed policies with
#                   root-only permissions; gate gains json-validity and
#                   shellcheck jobs on both CI hosts.
#
#     [UNCHANGED]   Windows behavior byte-identical. No policy definition,
#                   registry, or ADMX change. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
# CHANGELOG (v3.0.1.0)
# ─────────────────────────────────────────────────────────────────────────────
# v3.0.1.0             Compatibility release — Administrator protection support:
#
#     [CHANGED]     Per-user operations now target every local profile by SID
#                   under HKEY_USERS instead of the process HKCU: drive. Under
#                   Administrator protection an elevated process runs in an
#                   isolated admin profile, so HKCU: no longer points at the
#                   real user; all HKCU preferences, Omaha telemetry flags,
#                   backups, and reset removals now resolve each local profile
#                   (loaded hives directly, offline hives via reg load/unload),
#                   and Brave detection scans every profile's AppData instead
#                   of the isolated LOCALAPPDATA.
#
#     [UNCHANGED]   No policy definition, registry, or ADMX change. Totals
#                   remain 151 across 5 tiers (chain: 24 → 51 → 83 →
#                   123 → 151).
#
# CHANGELOG (v3.0.0.0)
# ─────────────────────────────────────────────────────────────────────────────
# v3.0.0.0             Major release — version-agnostic global compatibility:
#
#     [CHANGED]     $ValidatedBrave / $ValidatedChromium are no longer pinned.
#                   They are populated at runtime from Get-BraveVersion. The
#                   version gate never blocks, never prompts, never fails on a
#                   new Brave release. After V3, no Brave/Chromium bump will ever
#                   require a project update.
#
#     [UNCHANGED]   No policy definition, registry, or ADMX change. Totals
#                   remain 151 across 5 tiers (chain: 24 → 51 → 83 →
#                   123 → 151).
#
# CHANGELOG (v2.8.1.1)
# ─────────────────────────────────────────────────────────────────────────────
# v2.8.1.1             Patch release — ExpandString reporting fix:
#
#     [FIXED]        The "Types Applied" summary omitted REG_EXPAND_SZ. The
#                   type counter was seeded with only DWord/String/
#                   MultiString, so the ExpandString policy
#                   (DownloadDirectory, inherited from the Balanced tier)
#                   was applied but never counted. On the Balanced,
#                   Advanced, and Strict tiers the three reported numbers
#                   summed to one less than the applied policy count.
#                   The counter and the EN/TR summary format now carry an
#                   ExpandString slot.
#
#     [FIXED]        Policy catalog type distribution was wrong in both
#                   languages: 8 String was really 7 String + 1
#                   ExpandString, and DownloadDirectory was listed as
#                   String. Counts are now 124 DWord / 7 String /
#                   19 MultiString / 1 ExpandString = 151.
#
#     [UNCHANGED]   No policy definition, registry, or ADMX change. Totals
#                   remain 151 across 5 tiers (chain: 24 → 51 → 83 →
#                   123 → 151). Still validated against Brave 1.96.59
#                   (Chromium 154.0.8037.58).
#
# v2.8.1.0             Patch release — Brave 1.96.59 compatibility validation:
#
#     [CHANGED]     Validated against Brave 1.96.59 (Chromium 154.0.8037.58),
#                   released September 24, 2026. Brave 1.95.104 (Chromium
#                   153.0.8010.53) remains supported.
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.8.0.0             Feature release — Data-layer refactor:
#
#     [CHANGED]     Policy definitions moved out of the script body into a
#                   validated data layer: `config.json` (registry targets +
#                   level order) and `Profiles/<Tier>.json` (one file per
#                   tier, 151 policies) ship next to the script. Runtime
#                   loads them via Import-OmegaPolicyData into $OmegaState.
#                   Byte-identical registry output; totals remain 151 across
#                   5 tiers (chain: 24 → 51 → 83 → 123 → 151).
#                   ADMX validator, Pester suite, and catalog generator all
#                   read the same data layer (single source of truth).
#                   CI Pester job emits a CodeCoverage report.
#
# v2.7.3.0             Patch release — Brave 1.95.104 compatibility validation:
#
#     [CHANGED]     Validated against Brave 1.95.104 (Chromium 153.0.8010.53),
#                   released September 18, 2026. Brave 1.95.102 (Chromium
#                   153.0.8010.48) remains supported.
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.7.2.0             Patch release — Brave 1.95.102 compatibility validation:
#
#     [CHANGED]     Validated against Brave 1.95.102 (Chromium 153.0.8010.48),
#                   released September 16, 2026. Brave 1.95.101 (Chromium
#                   153.0.8010.37) remains supported.
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.7.1.0             Patch release — Brave 1.95.101 compatibility validation:
#
#     [CHANGED]     Validated against Brave 1.95.101 (Chromium 153.0.8010.37),
#                   released September 11, 2026. Brave 1.94.121 (Chromium
#                   152.0.7977.83) remains supported.
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.7.0.0             Feature release — unified bilingual script:
#
#     [NEW]         BraveOmega-EN.ps1 and BraveOmega-TR.ps1 merged into a
#                   single BraveOmega.ps1 with a 108-key EN/TR strings table.
#                   First launch asks for EN/TR with a bilingual prompt;
#                   -Language EN|TR|Auto pins the language (Auto prompts when
#                   interactive, else EN). TR aliases kept: -Seviye, -Sifirla,
#                   -SenkronizasyonaIzinVer, -Dil.
#
#     [FIX]         Latent TR bug fixed: the S/MIME install notice never
#                   displayed in Turkish runs (Turkish display name compared
#                   against English level keys). Canonical $Level fixes it.
#
#     [CHANGED]     Brave Omega/ now holds exactly one script. Gitleaks
#                   secret-scan CI added (pinned v8.30.1 binary, full history).
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151). Validated Brave
#                   stays 1.94.121 (Chromium 152.0.7977.83).
#
#   v2.6.2.0             Patch release — Brave 1.94.121 compatibility validation:
#
#     [CHANGED]     Validated against Brave 1.94.121 (Chromium 152.0.7977.83),
#                   released September 4, 2026. Brave 1.94.117 (Chromium
#                   152.0.7977.64) remains supported.
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.6.1.1             Patch release — S/MIME documentation correction &
#                        release-notes cleanup:
#
#     [CHANGED]     S/MIME allow-list entry corrected: it is an allow-list entry
#                   that uses brave-extension:// (chrome://policy correctly
#                   reflects the value) — not a force-install. Brave silently
#                   blocks force-installed CRX files from outside the Chrome Web
#                   Store and requires a one-time manual acceptance per profile
#                   (OWA install prompt or chrome://extensions). The manual-
#                   acceptance guidance is now documented as an allow-list
#                   behavior, not a force-install behavior.
#
#     [REMOVED]     release-notes/ directory removed — release documentation is
#                   consolidated in CHANGELOG.md and the GitHub Wiki.
#
#     [UNCHANGED]   No policy changes. Totals remain 151 across 5 tiers
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.6.1.0             Patch release — remove unsupported ChromeOS-only policy:
#
#     [REMOVED]     DeviceAttributesAllowedForOrigins removed from the Essential
#                   tier and the reset list. It is a ChromeOS-only Device
#                   Attributes API policy that Brave on Windows does not support,
#                   so chrome://policy reported "Bilinmeyen politika." with
#                   value {} — a visible error on every run. Removed entirely;
#                   the ADMX documented-exception map is now empty.
#
#     [CHANGED]     Tier counts changed — Essential 28 → 27, total 152 → 151
#                   (chain: 24 → 51 → 83 → 123 → 151).
#
#   v2.6.0.0             Feature release — Microsoft S/MIME for Outlook Web Access:
#
#     [ADD]         Microsoft S/MIME extension (maafgiompdekodanheihhgilkjchcakm) is
#                   allow-listed at the Balanced tier and above via
#                   ExtensionInstallForcelist. At the Advanced tier it is added to
#                   the ExtensionInstallAllowlist and ExtensionSettings (with
#                   override_update_url) so the Outlook Web Access S/MIME postbox
#                   (https://outlook.office.com/owa/SmimeCrxUpdate.ashx) is honored.
#                   Brave blocks silent force-install of CRX files from outside the
#                   Chrome Web Store, so the extension is NOT auto-installed — a
#                   one-time manual acceptance (OWA install prompt or
#                   chrome://extensions) is required; a note is printed at runtime.
#
#     [ADD]         2 new Advanced-tier policies enable S/MIME native messaging in
#                   OWA: NativeMessagingAllowlist (com.microsoft.outlook.smime.
#                   chromenativeapp) and NativeMessagingUserLevelHosts (=1), keeping
#                   user-level native hosts active per Microsoft's OWA S/MIME guide.
#
#     [CHANGED]     Tier counts changed — Advanced 38 → 40, total 150 → 152
#                   (chain: 24 → 52 → 84 → 124 → 152).
#
#     [DOC]         policy-catalog, Brave-Group-Policy-Reference, Wiki, README,
#                   SECURITY.md, index.html and test suite updated to 152 policies.
#
#   v2.5.5.4             Patch release — Brave 1.94.117 compatibility validation:
#
#     [CHANGED]     Validated against Brave 1.94.117 (Chromium 152.0.7977.64),
#                   released August 26, 2026. Brave 1.93.138 (Chromium
#                   151.0.7922.173), Brave 1.93.136 (Chromium 151.0.7922.137)
#                   and Brave 1.93.129 (Chromium 151.0.7922.71) remain supported.
#
#     [DOC]         Version references refreshed across README, index.html,
#                   Wiki, SECURITY.md and the test suite. No policy definitions
#                   changed — tier counts remain BraveOnly 24, Essential 28,
#                   Balanced 32, Advanced 38, Strict 28 (total 150).
#
#   v2.5.5.3             Patch release — Brave 1.93.138 compatibility validation:
#
#   v2.5.5.2             Patch release — Brave 1.93.136 validation & ADMX CI fixes:
#
#     [FIX]         Critical Reset-mode regression: $HKCU_Target/$HKLM_Target path
#                   constants were defined AFTER the -Reset block, so Reset mode
#                   crashed on Test-Path $null (PowerShell 5.1). Moved definitions
#                   above the Reset block.
#
#     [FIX]         admx/admx-validate.ps1 no longer hardcodes a partial policy
#                   map. It auto-discovers all 150 policies from BraveOmega.ps1
#                   and validates every one against brave.admx. Added a documented-
#                   exception mechanism for Chromium policies intentionally absent
#                   from Brave's ADMX (e.g. DeviceAttributesAllowedForOrigins).
#
#     [CHANGED]     Validated against Brave 1.93.136 (Chromium 151.0.7922.137).
#                   Brave 1.93.129 (Chromium 151.0.7922.71) remains supported.
#
#   v2.5.5.1             Patch release — CI/Release fixes & documentation consistency:
#
#     [FIX]         Release.ps1 now works under Windows PowerShell 5.1 (native
#                   git/gh/glab output handling). Wiki-sync workflow auth corrected
#                   to Basic x-access-token scheme.
#
#     [DOC]         Stale policy counts/chains corrected to 24 -> 52 -> 84 -> 122 -> 150
#                   across README, Wiki, index.html, SECURITY.md (some showed 51/82/120
#                   or 85/123). No policy definitions changed.
#
#   v2.5.5.0             Smart download control — unblocks installers, keeps malware
#                        protection:
#
#     [CHANGED]     v2.5.4.0 loosened downloads too far below Strict. The real culprit
#                   was DownloadRestrictions=1 in Balanced (blocks any download whose
#                   signature is not well known, e.g. driver installers), not the
#                   Safe Browsing policies. v2.5.5.0 restores a precise setting:
#                   DownloadRestrictions moved to Essential with Value=4 (only downloads
#                   verified as malicious are blocked — legitimate installers always
#                   proceed). The old Behavior=1 value is NOT used at any tier.
#
#     [CHANGED]     DisableSafeBrowsingProceedAnyway moved back from Strict to Balanced.
#                   It never blocked downloads; it only prevents bypassing malware/
#                   phishing warnings. Balanced now enforces the warning again while
#                   leaving downloads unrestricted.
#
#     [UNCHANGED]   SafeBrowsingDeepScanningEnabled stays Strict-only (server-side
#                   scanning of downloads is a privacy trade-off; kept off below Strict).
#                   SafeBrowsingProtectionLevel=2 (Enhanced) remains active at every tier.
#
#     [NET]         Tier counts: BraveOnly 24, Essential 28, Balanced 32, Advanced 38,
#                   Strict 28 (total 150). Cumulative chain: 24 -> 52 -> 84 -> 122 -> 150.
#                   Strict no longer performs a blanket download block (3); it blocks
#                   only confirmed-malicious downloads via the Essential value (4).
#
#   v2.5.4.0             Per-run stale policy cleanup — deterministic registry state
#                        (download narrative superseded by v2.5.5.0):
#
#     [NEW]         On every run, the script now removes any previously-applied
#                   Omega policy that is NOT part of the selected level's merged
#                   set (e.g. leftover DownloadRestrictions when moving from
#                   Balanced/Strict down to a lower tier). The registry ends in
#                   an exact, deterministic state matching the chosen level.
#
#     [NEW]         Smart cleanup only touches values present in the registry and
#                   managed by Omega; user-set foreign values are preserved.
#                   Respects -WhatIf (preview only) and updates the summary report.
#
#   v2.5.3.0             Brave Sync policy relocation — sync available except Strict:
#
#     [CHANGED]     BrowserSignin moved from Essential to Strict. Brave Sync is
#                   now usable at Brave Only, Essential, Balanced, and Advanced.
#                   Only Strict disables sync (BrowserSignin=0 + SyncDisabled=1).
#
#     [NEW]         -AllowSync switch parameter (Strict opt-in).
#                   Passing -AllowSync excludes both policies from the merged
#                   set and clears previously applied values, so Brave Sync
#                   stays available even at the Strict tier.
#
#   v2.5.0.0             Full policy expansion — 30 new policies (133→153→150):
#
#     [NEW]         30 Chromium enterprise policies added across 5 tiers.
#
#     [NEW]         Essential (+1): ScreenCaptureAllowed (blocks web capture APIs,
#                                 Windows native tools still work)
#     [NEW]         Balanced (+2): LocalNetworkAccessPermissionsPolicyDefaultEnabled,
#                   GenAILocalFoundationalModelSettings (moved from Advanced)
#     [NEW]         Advanced (+15): 13 AI policies (AIModeSettings,
#                   AutofillPredictionSettings, ChromeSuggestionsSettings,
#                   CreateThemesSettings, DevToolsGenAiSettings,
#                   HelpMeWriteSettings, HistorySearchSettings,
#                   SearchContentSharingSettings, SmartTabSharingSettings,
#                   TabCompareSettings, GeminiActOnWebSettings,
#                   GeminiSparkSettings, GenAILocalFoundationalModelSettings),
#                   RendererAppContainerEnabled (sandbox hardening),
#                   LocalNetworkAccessAllowedForUrls, LocalNetworkAccessBlockedForUrls
#     [NEW]         Strict (+8): ScreenCaptureAllowedByOrigins,
#                   SameOriginTabCaptureAllowedByOrigins,
#                   TabCaptureAllowedByOrigins, WindowCaptureAllowedByOrigins,
#                   LocalNetworkAccessIpAddressSpaceOverrides,
#                   LocalNetworkAccessRestrictionsTemporaryOptOut,
#                   LocalNetworkAllowedForUrls, LocalNetworkBlockedForUrls
#
#     [REMOVED]     6 broken/unrecognized policies: ContextualSearchEnabled,
#                   CrossOriginEmbedderPolicy, CrossOriginOpPolicyHeader,
#                   DanglingOriginCheckEnforcement, PasswordReuseDetectionEnabled,
#                   TabDiscardingEnabled
#
#     [IMPROVED]    Cumulative counts: BraveOnly 24, Essential 53, Balanced 86,
#                   Advanced 124, Strict 150.
#
#   v2.2.0.2             WebRTC policy alignment — Balanced upgraded to maximum:
#
#     [CHANGED]     WebRtcIPHandling in Balanced changed from
#                   "default_public_interface_only" to "disable_non_proxied_udp"
#                   — same value used by Strict. Override is now a no-op.
#
#     [IMPROVED]    Documentation: README, Wiki/Policy-Reference,
#                   index.html, policy-catalog.md updated for consistency.
#
#     [REMOVED]     All references to GitHub Projects/Issues removed.
#
#   v2.1.6               Phase 2 — Brave policy expansion (+15 policies):
#
#     [NEW]        15 new Brave-specific enterprise policies added across all
#                   tiers from comprehensive policy gap analysis.
#
#     [NEW]        Essential:    BraveGlobalPrivacyControlEnabled
#     [NEW]        BraveOnly:    10 policies (DeAmp, Debouncing, Shields,
#                                 ReduceLanguage, TrackingParams, Adblock,
#                                 Fingerprinting, ShieldUrlLists, LocalAI,
#                                 EmailAliases)
#     [NEW]        Balanced:     DefaultBraveHttpsUpgradeSetting (Strict),
#                                 DefaultBraveReferrersSetting (Cap),
#                                 BraveSyncUrl
#     [NEW]        Strict:       DefaultBraveRemember1PStorageSetting
#
#     [REMOVED]     CloudPrintProxyEnabled removed (deprecated by Chromium).
#
#     [IMPROVED]    Policy counts updated: BraveOnly 13→23, Essential 16→17,
#                   Balanced 18→21 (cumulative tier architecture preserved).
#
#   v2.1                 Feature expansion — Version check, -WhatIf, -Reset:
#
#     [NEW]        Automated Brave version detection.
#                   Warns when installed Brave differs from validated version.
#
#     [NEW]        -WhatIf parameter (standard PowerShell semantics).
#                   Preview all changes without writing to the registry.
#
#     [NEW]        -Reset parameter.
#                   Removes all Brave Omega policies across HKCU, HKLM, and
#                   Omaha GUID — clean uninstall in one command.
#
#     [IMPROVED]    Write-PolicyValue now accepts -WhatIf for preview mode.
#                   Backup and directory steps skipped in -WhatIf mode.
#
#   v2.0                 Complete architectural overhaul — Multi-Tier System:
#
#     [NEW]        4-Tier hardening model:
#                     Brave Only → Essential → Balanced → Advanced → Strict
#                     Each level cumulatively includes all policies below it.
#
#     [NEW]        Multi-type registry support:
#                     - DWord      (REG_DWORD)   for boolean/integer policies
#                     - String     (REG_SZ)      for string-enum policies
#                     - MultiString -> subkey + numbered REG_SZ rows (Chromium <list>) for list-type policies
#
#     [NEW]        Interactive level selection when run without parameters.
#                   -Level parameter for silent/automated deployment.
#
#     [NEW]        50+ Chromium enterprise policies added across all tiers.
#                   Brave Only: 22 Brave-specific policies
#                   Essential:  +17 data-leak prevention policies
#                   Balanced:   +21 security & convenience balance
#                   Advanced:   +11 extended privacy policies
#                   Strict:     +9 maximum privacy policies
#
#     [IMPROVED]    Registry writing engine now dispatches by type and
#                   produces a comprehensive per-policy audit trail.
#
#     All v1.x fixes (process control, backup, try-catch, exit codes, GUID
#     resolution, UAC check) are preserved and enhanced.
#
#   v2.3.0.0             Phase 8 — Policy expansion (+22 policies, 92→114 unique):
#
#     [NEW]        22 new Chromium enterprise policies added across all 5 tiers.
#
#     [NEW]        BraveOnly (+2): SafeBrowsingProtectionLevel,
#                                  PasswordProtectionWarningTrigger
#     [NEW]        Essential (+1): EnableOnlineRevocationChecks
#     [NEW]        Balanced (+4):  ExtensionInstallForcelist,
#                                  DownloadRestrictions, DownloadDirectory,
#                                  PromptForDownloadLocation
#     [NEW]        Advanced (+8):  ExtensionInstallBlocklist,
#                                  ExtensionInstallAllowlist,
#                                  ExtensionAllowedTypes, BlockExternalExtensions,
#                                  ExtensionSettings,
#                                  DeveloperToolsAvailability,
#                                  BuiltInDnsClientEnabled
#     [NEW]        Strict (+4):    IncognitoModeAvailability,
#                                  TaskManagerEndProcessEnabled, PrintingEnabled,
#                                  DisablePrintPreview
#     [CHANGED]    11 extension/devtool/proxy/DNS policies reclassified from
#                  Strict to Advanced.
#     [FIXED]      ExtensionSettings JSON schema — invalid "allowlist" property
#                  replaced with per-extension "installation_mode":"allowed".
#
#     [IMPROVED]    Cumulative counts: BraveOnly 24, Essential 49, Balanced 78,
#                   Advanced 96, Strict 110.
#     [IMPROVED]    Validated Brave version updated to 1.92.138
#                   (Chromium 150.0.7871.101).
#
#   v2.3.1.0             ProxySettings added — silences deprecated ProxyMode warning:
#
#     [NEW]        Essential (+1): ProxySettings (String, '{"ProxyMode":"system"}')
#     [IMPROVED]    Cumulative counts: BraveOnly 24, Essential 50, Balanced 79,
#                   Advanced 96, Strict 110.
#     [NEW]         v2.4.2.0 — Brave 1.92.141 (Chromium 150.0.7871.128) compatibility
#     [IMPROVED]    Validated Brave version updated to 1.92.141
#                   (Chromium 150.0.7871.128).
#
#   v2.4.0.0             Phase 9 — 30 new policies (111→141 unique):
#
#     [NEW]        30 new Chromium enterprise policies added across all 5 tiers.
#
#     [NEW]        Essential (+3): BrowserSignin, SigninAllowed,
#                                  ExtensionInstallSources
#     [NEW]        Balanced (+3):  AutoFillEnabled, RelaunchNotification,
#                                  RelaunchNotificationPeriod
#     [NEW]        Advanced (+10): HomepageLocation, ShowHomeButton,
#                                  RestoreOnStartup, NewTabPageLocation,
#                                  HideWebStoreIcon, DefaultJavaScriptSetting,
#                                  DefaultMediaStreamSetting, GeminiSettings,
#                                  GenAiDefaultSettings, TabFreezingEnabled
#     [NEW]        Strict (+6):    BrowsingDataLifetime,
#                                  AlwaysOpenPdfExternally,
#                                  CertificateTransparencyEnforcementDisabledForUrls,
#                                  PasswordLeakDetectionEnabled,
#                                  SpellCheckServiceEnabled, SyncDisabled
#     [REMOVED]    CloudReportingEnabled, InsecureFormsWarningsEnabled,
#                  CacheEncryptionEnabled — not functional on local HKLM
#     [REMOVED]    CrossOriginOpPolicyHeader, CrossOriginEmbedderPolicy,
#                  DanglingOriginCheckEnforcement, PasswordReuseDetectionEnabled,
#                  TabDiscardingEnabled, ContextualSearchEnabled — not recognized
#                  by Brave ADMX (editor: "Unknown policy")
#     [CHANGED]    SpellcheckEnabled changed from 0 to 1 — local Hunspell
#                  spellcheck is offline-only, disabling gains no privacy.
#     [REMOVED]    ExtensionManifestV2Availability — removed in Chrome 139.
#     [REMOVED]    DefaultThirdPartyStoragePartitioningSetting — deprecated in
#                  Chrome 145.
#
#     [IMPROVED]    Cumulative counts: BraveOnly 24, Essential 53, Balanced 85,
#                   Advanced 112, Strict 141.
#     [IMPROVED]    Issue: https://github.com/bayraktarozcan/Brave-Omega-Project/issues/50
#
#   v2.4.1.0             Phase 9 fix — remove 8 broken/deprecated policies (141→133):
#
#     [REMOVED]    AutoFillEnabled — deprecated in Chromium (redundant with
#                  AutofillAddressEnabled + AutofillCreditCardEnabled).
#     [REMOVED]    SigninAllowed — deprecated in Chrome 137+ (redundant with
#                  BrowserSignin=0).
#     [REMOVED]    DefaultMediaStreamSetting — deprecated (replaced by
#                  DefaultCameraSetting/DefaultMicrophoneSetting).
#     [REMOVED]    TabFreezingEnabled — unrecognized by Brave 150
#                  ("Bilinmeyen politika" error).
#     [REMOVED]    HomepageLocation — blocked by Brave 150
#                  ("Bu politika engellendiği için politikanın değeri yoksayılacak").
#     [REMOVED]    NewTabPageLocation — blocked by Brave 150.
#     [REMOVED]    RestoreOnStartup — blocked by Brave 150.
#     [REMOVED]    GenAiDefaultSettings — ignored, requires cloud source.
#
#     [IMPROVED]    Cumulative counts: BraveOnly 24, Essential 52, Balanced 83,
#                   Advanced 104, Strict 133.
# ==============================================================================

# ─────────────────────────────────────────────────────────────────────────────
# PARAMETERS
# ─────────────────────────────────────────────────────────────────────────────
param(
    [Alias("Seviye")][string]$Level = "",
    [switch]$WhatIf,
    [Alias("Sifirla")][switch]$Reset,
    [Alias("SenkronizasyonaIzinVer")][switch]$AllowSync,
    [Alias("Dil")][ValidateSet("EN", "TR", "Auto")][string]$Language = "Auto",
    [Alias("Tarayici")][ValidateSet("Brave", "Chrome")][string]$Browser = ""
)

# ─────────────────────────────────────────────────────────────────────────────
# SCRIPT VERSION CONSTANTS
# ─────────────────────────────────────────────────────────────────────────────
$ScriptVersion   = "v3.6.0.0"
# V3 DESIGN: Validated versions are no longer hardcoded.
# The script detects the installed Brave version at runtime and adapts policies
# globally — no future version update of this script is required for new Brave releases.
$ValidatedBrave  = ""  # Populated dynamically at runtime from detected install
$ValidatedChromium = ""  # Populated dynamically at runtime from detected install

# ─────────────────────────────────────────────────────────────────────────────
# TERMINAL ENCODING HARDENING (CHARACTER ERROR RESOLUTION)
# ─────────────────────────────────────────────────────────────────────────────
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding           = [System.Text.Encoding]::UTF8

# ─────────────────────────────────────────────
# SINGLE-KEY INPUT
# ─────────────────────────────────────────────
function Read-OmegaChoice {
    # Tek tuş seçimi: sayı yazılır, Enter beklenmez. Etkileşimli bir konsol
    # yoksa (yönlendirilmiş girdi, ISE, CI) Read-Host'a düşer.
    param([string]$Prompt)
    if ($Prompt) { Write-Host $Prompt -NoNewline }
    try {
        if (-not [Console]::IsInputRedirected) {
            $key = [Console]::ReadKey($true)
            # Ctrl+C is intercepted as a key, so cancellation is forwarded by
            # hand: exiting with 130 keeps Read-Host's abort behavior instead of
            # letting the menu treat the control character as a default choice.
            if ([int]$key.KeyChar -eq 3) {
                Write-Host ''
                exit 130
            }
            Write-Host ([string]$key.KeyChar)
            return [string]$key.KeyChar
        }
    } catch { }
    return (Read-Host)
}

# ─────────────────────────────────────────────
# LANGUAGE SELECTION (EN/TR)
# ─────────────────────────────────────────────
# -Language EN/TR pins the interface language (automation-friendly).
# -Language Auto (default): asks once with a bilingual prompt when
# interactive; otherwise falls back to EN without prompting.
$script:Lang = "EN"
if ($Language -eq "EN" -or $Language -eq "TR") {
    $script:Lang = $Language
} else {
    $langInteractive = [Environment]::UserInteractive
    try { $langInteractive = $langInteractive -and -not [Console]::IsInputRedirected } catch { }
    if ($langInteractive) {
        Write-Host ""
        Write-Host "Press 1 for English / Türkçe için 2'ye basın [1]: " -NoNewline
        $langChoice = Read-OmegaChoice
        if ($langChoice -eq "2") { $script:Lang = "TR" }
    }
}

$script:Strings = @{
    AdminError = @{ EN = "CRITICAL ERROR: This script must be run as 'Administrator' to seal enterprise policies in the HKLM (Local Machine) hive! (Use -WhatIf to preview without elevation.)"; TR = "KRİTİK HATA: HKLM (Local Machine) kovanına kurumsal ilkeleri mühürlemek için bu betiğin 'Yönetici Olarak' çalıştırılması zorunludur! (Önizleme için -WhatIf kullanın.)" }
    Banner = @{ EN = "=== BRAVE OMEGA PROJECT {0} — MULTI-TIER HARDENING SCRIPT ==="; TR = "=== BRAVE OMEGA PROJECT {0} — ÇOK KATMANLI SIKILAŞTIRMA BETİĞİ ===" }
    TargetPlatform = @{ EN = "Target Platform : Windows 11 / All Brave + Chromium versions (version-agnostic V3)"; TR = "Hedef Platform : Windows 11 / Tüm Brave + Chromium sürümleri (sürüm-bağımsız V3)" }
    ExecTime = @{ EN = "Execution Time  : {0}`n"; TR = "İşlem Zamanı   : {0}`n" }
    VerDetected = @{ EN = "  Detected: Brave {0} / Chromium {1}"; TR = "  Tespit: Brave {0} / Chromium {1}" }
    VerDetectedChrome = @{ EN = "  Detected: Chrome {0} / Chromium {1}"; TR = "  Tespit: Chrome {0} / Chromium {1}" }
    VerSomePolicies = @{ EN = "  V3 version-agnostic mode: all policies designed for forward/backward compatibility. No version update required."; TR = "  V3 sürüm-bağımsız mod: tüm politikalar ileri/geri uyumlu tasarlandı. Sürüm güncellemesi gerekmez." }
    VerMatch = @{ EN = "[VERSION CHECK] Brave {0} / Chromium {1} detected — V3 global compatibility active.`n"; TR = "[SÜRÜM DENETİMİ] Brave {0} / Chromium {1} tespit edildi — V3 global uyumluluk aktif.`n" }
    VerMatchChrome = @{ EN = "[VERSION CHECK] Chrome {0} / Chromium {1} detected — V3 global compatibility active.`n"; TR = "[SÜRÜM DENETİMİ] Chrome {0} / Chromium {1} tespit edildi — V3 global uyumluluk aktif.`n" }
    VerNoDetect = @{ EN = "[VERSION CHECK] Could not detect Brave installation path."; TR = "[SÜRÜM DENETİMİ] Brave kurulum yolu tespit edilemedi." }
    VerProceed = @{ EN = "  Proceeding — but verify compatibility at brave://settings/help`n"; TR = "  Devam ediliyor — ancak brave://settings/help adresinden uyumluluğu kontrol edin.`n" }
    ResetMode = @{ EN = "[RESET MODE] Removing all Brave Omega policies..."; TR = "[SIFIRLA MODU] Tüm Brave Omega politikaları kaldırılıyor..." }
    ResetOkHklm = @{ EN = "  [OK] HKLM\{0} removed"; TR = "  [OK] HKLM\{0} kaldırıldı" }
    ResetWarnHklm = @{ EN = "  [WARN] HKLM\{0} could not be removed: {1}"; TR = "  [WARN] HKLM\{0} kaldırılamadı: {1}" }
    ResetOkHkcu = @{ EN = "  [OK] HKCU\{0} removed"; TR = "  [OK] HKCU\{0} kaldırıldı" }
    ResetWarnHkcu = @{ EN = "  [WARN] HKCU\{0} could not be removed: {1}"; TR = "  [WARN] HKCU\{0} kaldırılamadı: {1}" }
    ResetOkOmaha = @{ EN = "  [OK] Omaha GUID: usagestats removed"; TR = "  [OK] Omaha GUID: usagestats kaldırıldı" }
    ResetWarnOmaha = @{ EN = "  [WARN] Omaha GUID: usagestats could not be removed: {0}"; TR = "  [WARN] Omaha GUID: usagestats kaldırılamadı: {0}" }
    ResetOkHklmKey = @{ EN = "  [OK] HKLM policy key removed (no policies remain)"; TR = "  [OK] HKLM politika anahtarı kaldırıldı (hiç politika kalmadı)" }
    ResetBackup = @{ EN = "[RESET MODE] Backing up registry hives before removal..."; TR = "[SIFIRLA MODU] Kaldırma öncesi kayıt defteri kovaları yedekleniyor..." }
    ResetBackupFailed = @{ EN = "  [ERROR] Backup of the {0} failed - reset aborted and nothing was removed.`n           Fix the cause and run -Reset again. No change has been made yet."; TR = "  [HATA] {0} yedeği alınamadı - sıfırlama iptal edildi, hiçbir şey kaldırılmadı.`n           Sebebi giderip -Reset komutunu yeniden çalıştırın. Henüz hiçbir değişiklik yapılmadı." }
    ResetBackupWhatIf = @{ EN = "  [WhatIf] Backup skipped (-WhatIf mode)."; TR = "  [WhatIf] Yedekleme atlandı (yalnızca önizleme)." }
    ResetWarnHklmKey = @{ EN = "  [WARN] HKLM policy key could not be removed: {0}"; TR = "  [WARN] HKLM politika anahtarı kaldırılamadı: {0}" }
    ResetComplete = @{ EN = "`n[RESET COMPLETE] HKLM: {0} / HKCU: {1} / Omaha: {2} entries removed."; TR = "`n[SIFIRLA TAMAMLANDI] HKLM: {0} / HKCU: {1} / Omaha: {2} girdi kaldırıldı." }
    ResetFails = @{ EN = "  {0} HKLM, {1} HKCU, {2} Omaha entries could not be removed (may require elevated permissions)."; TR = "  {0} HKLM, {1} HKCU, {2} Omaha girdisi kaldırılamadı (yüksek izin gerekebilir)." }
    ResetReopen = @{ EN = "  Close {0} and reopen for changes to take effect.`n"; TR = "  {0} adlı tarayıcıyı kapatıp yeniden açın.`n" }
    LevelMenuTitle = @{ EN = "Select a hardening level:"; TR = "Bir sıkılaştırma katmanı seçin:" }
    LevelChoice = @{ EN = "Enter choice (1-5)"; TR = "Seçiminiz (1-5)" }
    InvalidLevel = @{ EN = "Invalid level '{0}'. Falling back to Essential."; TR = "Geçersiz katman '{0}'. Temel katmanına dönülüyor." }
    WhatIfMode = @{ EN = "Mode: -WhatIf (preview only — no registry changes will be made)"; TR = "Mod: -WhatIf (yalnızca önizleme — kayıt defterine yazılmaz)" }
    SelectedLevel = @{ EN = "Selected Level: {0}"; TR = "Seçilen Katman: {0}" }
    BrowserMenuTitle = @{ EN = "Select a browser:"; TR = "Bir tarayıcı seçin:" }
    BrowserChoice = @{ EN = "Enter choice (1-2)"; TR = "Seçiminiz (1-2)" }
    InvalidBrowser = @{ EN = "Invalid browser '{0}'. Falling back to Brave."; TR = "Geçersiz tarayıcı '{0}'. Brave'e dönülüyor." }
    SelectedBrowser = @{ EN = "Selected Browser: {0}"; TR = "Seçilen Tarayıcı: {0}" }
    FinalSuccess2Chrome = @{ EN = "            applied to Chrome on Windows 11 26H2."; TR = "            Windows 11 26H2 üzerinde Chrome'a başarıyla uygulandı." }
    ProcCheck = @{ EN = "[CHECK] Inspecting Active {0} Processes..."; TR = "[KONTROL] Aktif {0} Süreçleri Denetleniyor..." }
    ProcWarn = @{ EN = "  [WARNING] {0} {1} process(es) are currently running."; TR = "  [UYARI] {0} adet {1} süreci çalışıyor." }
    ProcOverwrite = @{ EN = "  Some HKCU modifications may be overwritten while the browser is open."; TR = "  Tarayıcı açıkken bazı HKCU değişiklikleri üzerine yazılabilir." }
    ProcCloseRerun = @{ EN = "  It is recommended to close {0} and re-run the script.`n"; TR = "  {0} adlı tarayıcıyı kapatıp betiği yeniden çalıştırmanız önerilir.`n" }
    ProcCancelled = @{ EN = "`n  Operation cancelled by the user. Please close {0} and try again."; TR = "`n  İşlem kullanıcı tarafından iptal edildi. {0} adlı tarayıcıyı kapatıp yeniden deneyin." }
    ProcClean = @{ EN = "  -> Clean: No running {0} processes detected.`n"; TR = "  -> Temiz: Çalışan {0} süreci tespit edilmedi.`n" }
    ProcContinue = @{ EN = "  Continue anyway? [y/N]: "; TR = "  Yine de devam edilsin mi? [e/H]: " }
    InternalErrorLevel = @{ EN = "Internal error: invalid level '{0}'. Exiting."; TR = "İç hata: geçersiz katman '{0}'. Çıkılıyor." }
    InfoApplyCount = @{ EN = "[INFO] Level '{0}' will apply {1} policies.`n"; TR = "[BİLGİ] '{0}' katmanı {1} politika uygulayacak.`n" }
    AllowSyncExcluded = @{ EN = "[INFO] -AllowSync: '{0}' excluded (Brave Sync stays available)."; TR = "[BİLGİ] -SenkronizasyonaIzinVer: '{0}' hariç tutuldu (Brave Sync kullanılabilir kalır)." }
    AllowSyncCleared = @{ EN = "  -> Cleared any previously applied '{0}' value."; TR = "  -> Daha önce uygulanmış '{0}' değeri temizlendi." }
    AllowSyncWouldClear = @{ EN = "  [WhatIf] Would clear previously applied '{0}' value (if present)."; TR = "  [WhatIf] Daha önce uygulanmış '{0}' değeri temizlenecek (varsa)." }
    InfoApplyCountSync = @{ EN = "[INFO] Level '{0}' with -AllowSync will apply {1} policies.`n"; TR = "[BİLGİ] '{0}' katmanı -SenkronizasyonaIzinVer ile {1} politika uygulayacak.`n" }
    WhatIfPolicyLine = @{ EN = "  [WhatIf] {0} :: {1} -> {2}"; TR = "  [WhatIf] {0} :: {1} -> {2}" }
    StepGuidScan = @{ EN = "[1/7] Scanning and Processing Dynamic Client IDs (GUID)..."; TR = "[1/7] Değişken Kimlik Numaraları (GUID) Taranıyor..." }
    GuidDetected = @{ EN = "  -> [Dynamic GUID Detected]: {0}"; TR = "  -> [Değişken GUID Tespit Edildi]: {0}" }
    OmahaDisabling = @{ EN = "  [*] Disabling Omaha Updater Telemetry..."; TR = "  [*] Omaha Güncelleyici Bilgi Aktarımı Kapatılıyor..." }
    OmahaWriteError = @{ EN = "  [ERROR] Failed to write to {0} -> usagestats: {1}"; TR = "  [HATA] {0} -> usagestats yazılamadı: {1}" }
    OmahaSummary = @{ EN = "  -> Omaha: {0} succeeded / {1} failed`n"; TR = "  -> Omaha: {0} başarılı / {1} başarısız`n" }
    OmahaNone = @{ EN = "  -> Info: No dynamic update ID found on the system or the area is already stable.`n"; TR = "  -> Bilgi: Sistemde dinamik güncelleme kimliği bulunamadı veya alan zaten kararlı.`n" }
    Step2Header = @{ EN = "[PRE-FLIGHT] Backing Up Registry Hives..."; TR = "[PRE-FLIGHT] Kayıt Defteri Kovaları Yedekleniyor..." }
    Step2Created = @{ EN = "  -> Backup created     : {0}"; TR = "  -> Yedek oluşturuldu  : {0}" }
    Step2Restore = @{ EN = "  -> To restore, use    : reg import `"{0}`"`n"; TR = "  -> Geri yüklemek için : reg import `"{0}`"`n" }
    Step2Warn = @{ EN = "  -> Warning: Backup could not be completed. Script is continuing."; TR = "  -> Uyarı: Yedek alınamadı. Betik devam ediyor." }
    Step2Reason = @{ EN = "  -> Reason : {0}`n"; TR = "  -> Sebep : {0}`n" }
    Step2NoHive = @{ EN = "  -> Info: HKLM policy hive does not exist yet, backup skipped.`n"; TR = "  -> Bilgi: HKLM politika kovası henüz mevcut değil, yedek atlandı.`n" }
    Step2WhatIf = @{ EN = "[PRE-FLIGHT] Backup Skipped (-WhatIf mode)`n"; TR = "  -> [WhatIf] Yedekleme atlandı (yalnızca önizleme).`n" }
    Step3Header = @{ EN = "[3/7] Preparing Registry Target Directory Structure..."; TR = "[3/7] Kayıt Defteri Hedef Dizin Yapısı Hazırlanıyor..." }
    Step3Hkcu = @{ EN = "  -> HKCU: {0}"; TR = "  -> HKCU: {0}" }
    Step3Hklm = @{ EN = "  -> HKLM: {0}`n"; TR = "  -> HKLM: {0}`n" }
    StepHkcuTelemetry = @{ EN = "[4/7] Applying HKCU User Telemetry Preference..."; TR = "[4/7] HKCU Kullanıcı Bilgi Aktarımı Tercihi Uygulanıyor..." }
    HkcuTelemetryResult = @{ EN = "  {0} UsageStatsInSample -> dword:00000000 (User-Level Telemetry Disabled)`n"; TR = "  {0} UsageStatsInSample -> dword:00000000 (Kullanıcı Düzeyi Bilgi Aktarımı Devre Dışı)`n" }
    HkcuTelemetryError = @{ EN = "  [ERROR] Failed to write UsageStatsInSample: {0}`n"; TR = "  [HATA] UsageStatsInSample yazılamadı: {0}`n" }
    StepPolicies = @{ EN = "[5/7] Processing Enterprise Policies (Level: {0})..."; TR = "[5/7] Kurumsal Politikalar İşleniyor (Katman: {0})..." }
    StaleFound = @{ EN = "  -> [Stale Policy Cleanup] {0} stale value(s) from a previous level detected:"; TR = "  -> [Bayat Politika Temizliği] Önceki kademeden {0} bayat değer bulundu:" }
    StaleRemoveWarn = @{ EN = "    [WARN] {0} could not be removed: {1}"; TR = "    [UYARI] {0} silinemedi: {1}" }
    StaleNone = @{ EN = "  -> [Stale Policy Cleanup] No stale policies found.`n"; TR = "  -> [Bayat Politika Temizliği] Bayat politika bulunamadı.`n" }
    PolicyOk = @{ EN = "  [OK] {0} -> {1}"; TR = "  [OK] {0} -> {1}" }
    PolicyError = @{ EN = "  [ERROR] {0}: {1}"; TR = "  [HATA] {0}: {1}" }
    StepHkcuExtra = @{ EN = "[6/7] Applying Additional HKCU Settings..."; TR = "[6/7] Ek HKCU Ayarları Uygulanıyor..." }
    ChromeVariationsResult = @{ EN = "  {0} ChromeVariations (HKCU) -> dword:1"; TR = "  {0} ChromeVariations (HKCU) -> dword:1" }
    ChromeVariationsWarn = @{ EN = "  [WARN] ChromeVariations (HKCU) could not be set: {0}"; TR = "  [UYARI] ChromeVariations (HKCU) ayarlanamadı: {0}" }
    SummaryTitle = @{ EN = "  EXECUTION SUMMARY REPORT"; TR = "  İŞLEM ÖZET RAPORU" }
    SummaryVersion = @{ EN = "  Script Version    : {0}"; TR = "  Betik Sürümü      : {0}" }
    SummaryLevel = @{ EN = "  Level             : {0} ({1} policies)"; TR = "  Katman             : {0} ({1} politika)" }
    SummaryWhatIf = @{ EN = "  Mode              : -WhatIf (preview only — no changes written)"; TR = "  Mod                : -WhatIf (yalnızca önizleme)" }
    SummarySyncOn = @{ EN = "  Brave Sync        : Enabled (-AllowSync)"; TR = "  Brave Sync         : Açık (-SenkronizasyonaIzinVer)" }
    SummarySyncStrictOff = @{ EN = "  Brave Sync        : Disabled (Strict default)"; TR = "  Brave Sync         : Kapalı (Katı varsayılanı)" }
    SummarySyncDefault = @{ EN = "  Brave Sync        : Enabled (default below Strict)"; TR = "  Brave Sync         : Açık (Katı altı varsayılan)" }
    SummaryOmaha = @{ EN = "  Omaha GUID Record  : {0} succeeded / {1} failed"; TR = "  Omaha GUID Kaydı   : {0} başarılı / {1} başarısız" }
    SummaryHkcu = @{ EN = "  HKCU Preference    : UsageStatsInSample    → {0}"; TR = "  HKCU Tercihi       : UsageStatsInSample    → {0}" }
    SummaryHklm = @{ EN = "  HKLM Policies      : {0} applied / {1} failed"; TR = "  HKLM Politikaları  : {0} uygulandı / {1} başarısız" }
    SummaryStale = @{ EN = "  Stale Cleanup      : {0} removed / {1} failed"; TR = "  Bayat Temizliği    : {0} silindi / {1} başarısız" }
    SummaryTypes = @{ EN = "  Types Applied      : DWord={0} / String={1} / MultiString={2} / ExpandString={3}"; TR = "  Tür Dağılımı       : DWord={0} / String={1} / MultiString={2} / ExpandString={3}" }
    FinalWarn1 = @{ EN = "`n  [WARNING] {0} policy/policies could not be written. Please"; TR = "`n  [UYARI] {0} politika yazılamadı. Lütfen" }
    FinalSuccess1 = @{ EN = "`n  [SUCCESS] {0} enterprise privacy policies were successfully"; TR = "`n  [BAŞARILI] {0} kurumsal gizlilik politikaları" }
    FinalSuccess2 = @{ EN = "            applied to Brave on Windows 11 26H2."; TR = "            Windows 11 26H2 üzerinde Brave'e başarıyla uygulandı." }
    FinalSuccess3 = @{ EN = "            Simply close Brave completely and reopen it for"; TR = "            Brave'i tamamen kapatıp yeniden açtığınızda" }
    FinalSuccess4 = @{ EN = "            the changes to take effect.`n"; TR = "            değişiklikler etkili olacaktır.`n" }
    FinalWhatIfNote = @{ EN = "  [WhatIf] No registry changes were made. Run without -WhatIf to apply.`n"; TR = "  [WhatIf] Hiçbir kayıt defteri değişikliği yapılmadı. Uygulamak için -WhatIf kullanmadan çalıştırın.`n" }
    VerifyTitle = @{ EN = "  VERIFICATION:"; TR = "  DOĞRULAMA:" }
    Verify1 = @{ EN = "  1. Active policies   : {0}://policy"; TR = "  1. Aktif politikalar : {0}://policy" }
    Verify2 = @{ EN = "  2. Registry path     : {0}"; TR = "  2. Kayıt defteri yolu: {0}" }
    Verify3 = @{ EN = "  3. Backup location   : `$env:TEMP\BravePolicyBackup\"; TR = "  3. Yedek konumu      : `$env:TEMP\BravePolicyBackup\" }
    Verify4 = @{ EN = "  4. Rollback command  : reg import `"<backup_file.reg>`"`n"; TR = "  4. Geri alma komutu  : reg import `"<yedek_dosyasi.reg>`"`n" }
    SmimeTitle = @{ EN = "  S/MIME EXTENSION INSTALL (OWA Signing/Encryption)"; TR = "  S/MIME UZANTISI KURULUMU (OWA İmzalama/Şifreleme)" }
    SmimeLine1 = @{ EN = "  Brave cannot auto-install extensions from outside the store,"; TR = "  Brave, mağaza dışı uzantıları otomatik yükleyemediğinden" }
    SmimeLine2 = @{ EN = "  so the Microsoft S/MIME extension is not installed automatically."; TR = "  Microsoft S/MIME uzantısı otomatik olarak kurulmaz." }
    SmimeLine3 = @{ EN = "  Complete the installation using one of the steps below:"; TR = "  Kurulumu aşağıdaki adımlardan biriyle tamamlayın:" }
    SmimeStep1a = @{ EN = "  1) On your first Outlook Web Access visit, accept Microsoft's"; TR = "  1) İlk Outlook Web Access ziyaretinizde Microsoft'un kurulum" }
    SmimeStep1b = @{ EN = "     installation prompt (recommended, automatic suggestion)."; TR = "     isteğini onaylayın (önerilir; otomatik öneri)." }
    SmimeStep2a = @{ EN = "  2) Visit chrome://extensions, search for 'Microsoft S/MIME' and"; TR = "  2) chrome://extensions adresinde 'Microsoft S/MIME' ifadesini" }
    SmimeStep2b = @{ EN = "     install the extension manually."; TR = "     arayıp uzantıyı elle kurun." }
    SmimeDone = @{ EN = "  After installation, OWA signing/encryption features become active."; TR = "  Kurulum sonrası OWA'da imzalama/şifreleme özellikleri aktif olur." }
    Step3WhatIfHkcu = @{ EN = "  [WhatIf] HKCU: {0}"; TR = "  [WhatIf] HKCU: {0}" }
    Step3WhatIfHklm = @{ EN = "  [WhatIf] HKLM: {0}`n"; TR = "  [WhatIf] HKLM: {0}`n" }
    UserHiveTargets = @{ EN = "  User profiles targeted : {0}"; TR = "  Hedeflenen kullanıcı profilleri : {0}" }
    ProfileTarget = @{ EN = "  -> Profile '{0}' : {1}"; TR = "  -> '{0}' profili : {1}" }
    UserHiveMounted = @{ EN = "  [OK] Offline hive mounted for '{0}'"; TR = "  [OK] '{0}' için çevrimdışı kovan bağlandı" }
    UserHiveMountFailed = @{ EN = "  [WARN] Hive for '{0}' unavailable: {1} — profile skipped"; TR = "  [UYARI] '{0}' kovanı kullanılamıyor: {1} — profil atlandı" }
    UserHiveUnmounted = @{ EN = "  [OK] Unmounted hive for '{0}'"; TR = "  [OK] '{0}' kovanı ayrıldı" }
    ProfileSummary = @{ EN = "  User targets       : {0} applied / {1} skipped"; TR = "  Kullanıcı hedefleri : {0} uygulandı / {1} atlandı" }
    SummaryHiveFails = @{ EN = "  User hive mounts   : {0} failed"; TR = "  Kullanıcı kovası bağlama : {0} başarısız" }
    FinalWarn2 = @{ EN = "            review the ERROR lines above and check required permissions."; TR = "            yukarıdaki HATA satırlarını inceleyin ve gerekli izinleri kontrol edin." }
}

function Get-LocalizedString {
    param([string]$Key)
    # Null-safe: helper functions are also exercised standalone (unit tests
    # dot-source function definitions without the strings table).
    $table = $script:Strings
    if ($null -eq $table) { return $Key }
    $entry = $table[$Key]
    if ($null -eq $entry) { return $Key }
    $lang = $script:Lang
    if ([string]::IsNullOrEmpty($lang)) { $lang = "EN" }
    $text = $entry[$lang]
    if ([string]::IsNullOrEmpty($text)) { $text = $entry.EN }
    return $text
}

# ─────────────────────────────────────────────────────────────────────────────
# BROWSER VERSION DETECTION (Brave or Chrome)
# ─────────────────────────────────────────────────────────────────────────────
function Get-OmegaUserProfileList {
    # Read-only local-profile enumeration behind a seam the tests can mock:
    # Get-CimInstance itself does not exist on every platform PowerShell
    # runs on, and Pester cannot mock a command that is not there.
    # Defined before Get-BraveVersion because the script executes top to
    # bottom and the version check runs before the helper section below.
    try {
        return @(Get-CimInstance -ClassName Win32_UserProfile -ErrorAction Stop |
            Where-Object { -not $_.Special -and $_.LocalPath })
    } catch {
        return @()
    }
}

function Get-BraveChannelName {
    param([string]$Vendor)
    # Brave keeps one user-data root per channel and names it after the install
    # directory, so the leaf carries the channel identity. A channel added
    # upstream is named from its suffix without a script update.
    $leaf = ($Vendor -split '\\')[-1]
    switch -Regex ($leaf) {
        '^Brave-Browser$' { return 'Stable' }
        '^Brave-Browser-(.+)$' { return $Matches[1] }
        default { return $null }
    }
}

function Get-BraveChannelList {
    param([string]$Browser = "Brave")
    # Brave ships Stable, Beta, and Nightly as separate install directories
    # that share one enterprise policy root. Detect every channel separately:
    # the user-data root is channel-specific, so a Nightly-only machine must
    # still receive the user-level preferences.
    $vendors = @(
        "BraveSoftware\Brave-Browser",
        "BraveSoftware\Brave-Browser-Beta",
        "BraveSoftware\Brave-Browser-Nightly"
    )
    $exe = "brave.exe"
    if ($Browser -eq "Chrome") {
        $vendors = @("Google\Chrome")
        $exe = "chrome.exe"
    }

    # Filesystem scan, not environment lookup: under Administrator protection
    # an elevated process carries the isolated profile's LOCALAPPDATA, so the
    # real user's per-user install is found by walking every local profile.
    $roots = @()
    foreach ($programFiles in @($env:ProgramFiles, ${env:ProgramFiles(x86)})) {
        if ([string]::IsNullOrEmpty($programFiles)) { continue }
        $roots += @{ Path = $programFiles; Scope = 'Machine' }
    }
    $profiles = Get-OmegaUserProfileList
    foreach ($userProfile in $profiles) {
        if ([string]::IsNullOrEmpty($userProfile.LocalPath)) { continue }
        $roots += @{
            Path  = (Join-Path -Path $userProfile.LocalPath -ChildPath "AppData\Local")
            Scope = 'User'
        }
    }
    if ($profiles.Count -eq 0) {
        $localAppData = $env:LOCALAPPDATA
        if (-not [string]::IsNullOrEmpty($localAppData)) {
            $roots += @{ Path = $localAppData; Scope = 'User' }
        }
    }

    # A channel directory added upstream is still detected: the vendor
    # directory carries the channel name.
    if ($Browser -eq "Brave") {
        foreach ($programFiles in @($env:ProgramFiles, ${env:ProgramFiles(x86)})) {
            if ([string]::IsNullOrEmpty($programFiles)) { continue }
            $vendorRoot = Join-Path $programFiles "BraveSoftware"
            if (-not (Test-Path -LiteralPath $vendorRoot)) { continue }
            foreach ($vendorDir in @(Get-ChildItem -LiteralPath $vendorRoot -Directory -ErrorAction SilentlyContinue)) {
                if ($vendorDir.Name -notlike 'Brave-Browser*') { continue }
                $vendor = "BraveSoftware\" + $vendorDir.Name
                if ($vendors -notcontains $vendor) { $vendors += $vendor }
            }
        }
    }

    $installations = @()
    foreach ($vendor in $vendors) {
        foreach ($root in $roots) {
            $candidate = Join-Path -Path $root.Path -ChildPath "$vendor\Application\$exe"
            if (-not (Test-Path -LiteralPath $candidate)) { continue }
            try {
                $verInfo = (Get-Item -LiteralPath $candidate).VersionInfo
                $productVer = $verInfo.ProductVersion
                if (-not $productVer) { continue }
                $parts = $productVer.Split('.')
                if ($parts.Count -lt 4) { continue }
                $installations += @{
                    Channel       = (Get-BraveChannelName -Vendor $vendor)
                    Vendor        = $vendor
                    Path          = $candidate
                    BraveVersion  = "$($parts[1]).$($parts[2]).$($parts[3])"
                    ChromiumMajor = $parts[0]
                    Scope         = $root.Scope
                }
                break
            } catch { continue }
        }
    }
    return $installations
}

function Get-BraveChannelHkcuTarget {
    param([object[]]$Installations)
    if (-not $Installations -or $Installations.Count -eq 0) {
        $Installations = @(Get-BraveChannelList)
    }
    $targets = @()
    foreach ($installation in $Installations) {
        $target = "HKCU:\Software\" + $installation.Vendor
        if ($targets -notcontains $target) { $targets += $target }
    }
    return $targets
}

function Get-BraveVersion {
    param([string]$Browser = "Brave")
    # Compatibility surface kept for callers and tests: the first installation
    # is the primary channel (Stable, then Beta, then Nightly).
    $installations = @(Get-BraveChannelList -Browser $Browser)
    if ($installations.Count -eq 0) { return $null }
    $primary = $installations[0]
    return @{
        Path          = $primary.Path
        BraveVersion  = $primary.BraveVersion
        ChromiumMajor = $primary.ChromiumMajor
        Channel       = $primary.Channel
    }
}

# ─────────────────────────────────────────────────────────────────────────────
# STEP 0A: USER ACCOUNT CONTROL (UAC) AND ADMINISTRATOR PRIVILEGE VERIFICATION
# ─────────────────────────────────────────────────────────────────────────────
$CurrentIdentity = [Security.Principal.WindowsIdentity]::GetCurrent()
$UserRole = New-Object Security.Principal.WindowsPrincipal($CurrentIdentity)
$IsAdmin = $UserRole.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $IsAdmin -and -not $WhatIf) {
    Write-Error (Get-LocalizedString 'AdminError')
    exit 1
}

Clear-Host
Write-Host ((Get-LocalizedString 'Banner') -f $ScriptVersion) -ForegroundColor Cyan
Write-Host (Get-LocalizedString 'TargetPlatform') -ForegroundColor Gray
Write-Host ((Get-LocalizedString 'ExecTime') -f $(Get-Date -Format 'dd-MM-yyyy HH:mm:ss')) -ForegroundColor Gray


# ─────────────────────────────────────────────────────────────────────────────
# OMEGA DATA LAYER (config.json + Profiles) — Issue #28
# Policy data now lives in config.json + Profiles/*.json; the loaders below
# wire them into the same script variables used throughout (identical runtime
# behavior, data-driven definitions).
# ─────────────────────────────────────────────────────────────────────────────
$OmegaConfigPath  = Join-Path -Path $PSScriptRoot -ChildPath "config.json"
$OmegaProfilesDir = Join-Path -Path $PSScriptRoot -ChildPath "Profiles"

# Convert a ConvertFrom-Json object (PSCustomObject / arrays) into equivalent
# PowerShell hashtables/arrays so downstream JSON re-serialization behaves the
# same as the former inline hashtable literals (e.g. BrowsingDataLifetime).
function ConvertTo-OmegaHashtable {
    param($Value)
    if ($Value -is [System.Management.Automation.PSCustomObject]) {
        $result = @{}
        foreach ($prop in $Value.PSObject.Properties) {
            $result[$prop.Name] = ConvertTo-OmegaHashtable -Value $prop.Value
        }
        return $result
    }
    if ($Value -is [System.Collections.IDictionary]) {
        $result = @{}
        foreach ($key in $Value.Keys) {
            $result[$key] = ConvertTo-OmegaHashtable -Value $Value[$key]
        }
        return $result
    }
    if ($Value -is [System.Collections.IEnumerable] -and $Value -isnot [string]) {
        $items = @()
        foreach ($item in $Value) {
            $items += ConvertTo-OmegaHashtable -Value $item
        }
        return ,$items
    }
    return $Value
}

function Import-OmegaPolicyData {
    $config = Get-Content -LiteralPath $OmegaConfigPath -Raw | ConvertFrom-Json
    $order  = @($config.levelOrder)
    $registry = @{
        hkcuTarget = [string]$config.registry.hkcuTarget
        hklmTarget = [string]$config.registry.hklmTarget
        hkcuRoot   = [string]$config.registry.hkcuRoot
    }

    $definitions = @{}
    $allNames    = @()
    # Policies retired from the data layer but still worth removing from a
    # registry an older release wrote to (brave://policy/ lists a leftover
    # value of a removed policy as an unknown policy).
    $retiredNames = @()
    foreach ($retiredName in @($config.retiredPolicies)) {
        if ([string]::IsNullOrWhiteSpace([string]$retiredName)) { continue }
        $retiredNames += [string]$retiredName
    }
    foreach ($tier in $order) {
        $profilePath = Join-Path -Path $OmegaProfilesDir -ChildPath ("{0}.json" -f $tier)
        $tierProfile = ConvertTo-OmegaHashtable -Value (Get-Content -LiteralPath $profilePath -Raw | ConvertFrom-Json)
        if ($tierProfile['tier'] -ne $tier) {
            throw "Profile tier mismatch: expected '$tier', found '$($tierProfile['tier'])' in $profilePath"
        }
        $tierPolicies = @()
        foreach ($entry in @($tierProfile['policies'])) {
            $name = [string]$entry['name']
            $type = [string]$entry['type']
            $raw  = $entry['value']
            switch ($type) {
                "DWord"        { $value = [int]$raw; break }
                "ExpandString" { $value = [string]$raw; break }
                "MultiString"  {
                    if ($null -eq $raw) {
                        $value = @()
                    } else {
                        $value = @([string[]]$raw)
                        if ($value.Count -eq 1 -and $null -eq $value[0]) { $value = [string[]]@() }
                    }
                    break
                }
                "String"       { $value = $raw; break }
                default        { throw "Unsupported policy type '$type' for policy '$name' in $tier" }
            }
            $tierPolicies += @{ Name = $name; Value = $value; Type = $type; Origin = [string]$entry['origin'] }
            if ($allNames -notcontains $name) { $allNames += $name }
        }
        $definitions[$tier] = $tierPolicies
    }

    return @{
        LevelOrder         = $order
        Registry           = $registry
        AllPolicyNames     = $allNames
        RetiredPolicyNames = $retiredNames
        PolicyDefinitions  = $definitions
    }
}

$OmegaState = Import-OmegaPolicyData


# ─────────────────────────────────────────────────────────────────────────────
# STEP 0B2: BROWSER SELECTION (Brave or generic Chromium)
# ─────────────────────────────────────────────────────────────────────────────
if (-not $Browser -or $Browser -eq "") {
    Write-Host (Get-LocalizedString 'BrowserMenuTitle') -ForegroundColor White
    Write-Host "  1. Brave" -ForegroundColor Gray
    Write-Host "  2. Chrome" -ForegroundColor Gray
    Write-Host ""
    $BrowserChoice = Read-OmegaChoice (Get-LocalizedString 'BrowserChoice')

    $Browser = switch ($BrowserChoice) {
        "1" { "Brave" }
        "2" { "Chrome" }
        default { "Brave" }
    }
}

if ($Browser -ne "Brave" -and $Browser -ne "Chrome") {
    Write-Host ((Get-LocalizedString 'InvalidBrowser') -f $Browser) -ForegroundColor Yellow
    $Browser = "Brave"
}

# Browser profile: allowed origins and Windows registry roots. A missing or
# unreadable profile falls back to the Brave defaults from the data layer so
# the script keeps working exactly as before instead of failing to resolve.
$BrowserProfile = $null
$browserProfilePath = Join-Path -Path $PSScriptRoot -ChildPath ("Browsers/" + $Browser.ToLower() + ".json")
if (Test-Path -LiteralPath $browserProfilePath) {
    try {
        $BrowserProfile = Get-Content -LiteralPath $browserProfilePath -Raw | ConvertFrom-Json
    } catch {
        $BrowserProfile = $null
    }
}
Write-Host ((Get-LocalizedString 'SelectedBrowser') -f $Browser) -ForegroundColor Cyan
Write-Host ""

# ─────────────────────────────────────────────────────────────────────────────
# STEP 0B: VERSION CHECK (V3 DESIGN — Global Compatibility)
# ─────────────────────────────────────────────────────────────────────────────
# Runs after browser selection: in interactive mode the target is only known
# once the menu has been answered. Detecting before that point would report a
# false "not detected" on a Chrome-only machine.
# V3: no hardcoded validated versions. Detection never blocks execution.
# ─────────────────────────────────────────────────────────────────────────────
$OmegaInstalledChannels = @(Get-BraveChannelList -Browser $Browser)
$braveInfo = if ($OmegaInstalledChannels.Count -gt 0) { $OmegaInstalledChannels[0] } else { $null }

if ($braveInfo) {
    $ValidatedBrave = $braveInfo.BraveVersion
    $ValidatedChromium = $braveInfo.ChromiumMajor
    $verDetectedKey = if ($Browser -eq "Chrome") { 'VerDetectedChrome' } else { 'VerDetected' }
    $verMatchKey = if ($Browser -eq "Chrome") { 'VerMatchChrome' } else { 'VerMatch' }
    Write-Host ((Get-LocalizedString $verDetectedKey) -f $ValidatedBrave, $ValidatedChromium) -ForegroundColor DarkGray
    Write-Host ((Get-LocalizedString $verMatchKey) -f $ValidatedBrave, $ValidatedChromium) -ForegroundColor DarkGreen
    Write-Host (Get-LocalizedString 'VerSomePolicies') -ForegroundColor Gray
} else {
    Write-Host (Get-LocalizedString 'VerNoDetect') -ForegroundColor Yellow
    Write-Host (Get-LocalizedString 'VerProceed') -ForegroundColor DarkGray
}


# -----------------------------------------------------------------------------
# Per-user hive resolution (Administrator protection compatibility).
# Under Administrator protection an elevated process runs in an isolated
# admin profile, so HKCU: no longer points at the real user. Every per-user
# operation therefore targets each local profile by SID under HKEY_USERS.
# -----------------------------------------------------------------------------

function Get-OmegaUserHivePath {
    param([string]$Sid)
    return "Registry::HKEY_USERS\$Sid"
}

function Get-OmegaLocalUserHive {
    # Read-only enumeration: no hive is mounted here. Each entry carries the
    # SID, a display label, the registry paths derived from the SID and the
    # given HKCU roots, and the NTUSER.DAT path used to mount offline hives
    # on demand. One entry is emitted per profile and channel target so every
    # installed Brave channel receives its own user-level preferences.
    param([string]$HkcuTarget, [string]$HkcuRoot, [string[]]$HkcuTargets)
    if (-not $HkcuTargets -or $HkcuTargets.Count -eq 0) { $HkcuTargets = @($HkcuTarget) }
    $hives = @()
    $profiles = Get-OmegaUserProfileList
    foreach ($userProfile in $profiles) {
        $sid = [string]$userProfile.SID
        if ([string]::IsNullOrEmpty($sid)) { continue }
        foreach ($channelTarget in $HkcuTargets) {
            $label = Split-Path -Leaf $userProfile.LocalPath
            $channelName = Get-BraveChannelName -Vendor $channelTarget
            if ($channelName) { $label = "$label ($channelName)" }
            $hives += @{
                Sid        = $sid
                Label      = $label
                Channel    = $channelName
                HivePath   = "Registry::HKEY_USERS\$sid"
                HkcuTarget = ($channelTarget -replace '^HKCU:', ("Registry::HKEY_USERS\$sid"))
                HkcuRoot   = ($HkcuRoot -replace '^HKCU:', ("Registry::HKEY_USERS\$sid"))
                NtUserDat  = Join-Path -Path $userProfile.LocalPath -ChildPath "NTUSER.DAT"
                Mounted    = $false
            }
        }
    }
    return $hives
}

function Mount-OmegaUserHive {
    # Makes one profile hive addressable. Already-loaded hives need nothing.
    # In -WhatIf mode nothing is mounted: an offline hive with NTUSER.DAT on
    # disk still counts as a would-process target for preview purposes.
    param($UserHive, [switch]$WhatIf)
    if (Test-Path -LiteralPath $UserHive.HivePath) { return $true }
    if ($WhatIf) { return (Test-Path -LiteralPath $UserHive.NtUserDat) }
    if (-not (Test-Path -LiteralPath $UserHive.NtUserDat)) { return $false }
    $priorErrorPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        & reg load ("HKU\" + $UserHive.Sid) $UserHive.NtUserDat 2>&1 | Out-Null
        $regExitCode = $LASTEXITCODE
    } catch {
        $ErrorActionPreference = $priorErrorPreference
        return $false
    }
    $ErrorActionPreference = $priorErrorPreference
    if ($regExitCode -ne 0 -or -not (Test-Path -LiteralPath $UserHive.HivePath)) { return $false }
    $UserHive.Mounted = $true
    return $true
}

function Dismount-OmegaUserHive {
    # Unloads only hives this run mounted itself; never touches the rest.
    param($UserHive)
    if (-not $UserHive.Mounted) { return $true }
    $priorErrorPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        & reg unload ("HKU\" + $UserHive.Sid) 2>&1 | Out-Null
        $regExitCode = $LASTEXITCODE
    } catch {
        $ErrorActionPreference = $priorErrorPreference
        return $false
    }
    $ErrorActionPreference = $priorErrorPreference
    if ($regExitCode -ne 0) { return $false }
    $UserHive.Mounted = $false
    return $true
}

# ─────────────────────────────────────────────────────────────────────────────
# STEP 0C: RESET MODE
# ─────────────────────────────────────────────────────────────────────────────

# All known policy names (union across all levels, from the data layer).
# Used by both -Reset mode and the per-run stale policy cleanup (v2.5.4.0).
# Retired names are appended so a value written by an older release is still
# removed after its policy definition leaves the data layer.
$allPolicyNames = @($OmegaState.AllPolicyNames) + @($OmegaState.RetiredPolicyNames)


# ─────────────────────────────────────────────────────────────────────────────
# PATH CONSTANTS (resolved per selected browser)
# ─────────────────────────────────────────────────────────────────────────────
if ($BrowserProfile -and $BrowserProfile.windows) {
    $HKCU_Target = $BrowserProfile.windows.hkcuTarget
    $HKLM_Target = $BrowserProfile.windows.hklmRoot
    $BrowserHkcuRoot = $BrowserProfile.windows.hkcuRoot
} else {
    $HKCU_Target = $OmegaState.Registry.hkcuTarget
    $HKLM_Target = $OmegaState.Registry.hklmTarget
    $BrowserHkcuRoot = $OmegaState.Registry.hkcuRoot
}

# Every installed Brave channel has its own user-data root. The enterprise
# policy root is shared, but the two HKCU preferences are read per channel.
$HKCU_Targets = @($HKCU_Target)
if ($Browser -eq "Brave") {
    $channelTargets = @(Get-BraveChannelHkcuTarget -Installations $OmegaInstalledChannels)
    if ($channelTargets.Count -gt 0) { $HKCU_Targets = $channelTargets }
}

# Per-user targets for every local profile. When enumeration finds nothing
# (no CIM, no profiles), fall back to the single current-user context so the
# script keeps working exactly as before instead of skipping silent work.
$OmegaUserHives = Get-OmegaLocalUserHive -HkcuTarget $HKCU_Target -HkcuRoot $BrowserHkcuRoot -HkcuTargets $HKCU_Targets
if (-not $OmegaUserHives -or $OmegaUserHives.Count -eq 0) {
    $OmegaUserHives = @()
    foreach ($channelTarget in $HKCU_Targets) {
        $channelName = Get-BraveChannelName -Vendor $channelTarget
        $fallbackLabel = 'current user'
        if ($channelName) { $fallbackLabel = "current user ($channelName)" }
        $OmegaUserHives += @{
            Sid        = ''
            Label      = $fallbackLabel
            Channel    = $channelName
            HivePath   = 'HKCU:'
            HkcuTarget = $channelTarget
            HkcuRoot   = $BrowserHkcuRoot
            NtUserDat  = ''
            Mounted    = $false
        }
    }
}
Write-Host ((Get-LocalizedString 'UserHiveTargets') -f (($OmegaUserHives | ForEach-Object { $_.Label }) -join ', ')) -ForegroundColor DarkGray


# -----------------------------------------------------------------------------
# Remove a policy entry regardless of its on-disk form: a plain registry value
# or a list-type subkey (Chromium <list> representation).
# -----------------------------------------------------------------------------
function Remove-PolicyEntry {
    param(
        [string]$TargetPath,
        [string]$EntryName
    )

    Remove-ItemProperty -Path $TargetPath -Name $EntryName -ErrorAction SilentlyContinue | Out-Null
    $listKeyPath = Join-Path -Path $TargetPath -ChildPath $EntryName
    if (Test-Path -LiteralPath $listKeyPath) {
        Remove-Item -LiteralPath $listKeyPath -Recurse -Force -ErrorAction SilentlyContinue | Out-Null
    }
}


function Export-OmegaRegistryBackup {
    <#
    .SYNOPSIS
        Exports one registry key to a timestamped .reg file under
        %TEMP%\BravePolicyBackup.

    .DESCRIPTION
        Single owner of the backup step: the apply flow and the reset flow both
        call this, so a restore path is produced by one routine rather than by
        two that can drift apart. Returns the backup file path on success and
        $null when the export failed - callers decide whether that is a warning
        or a stop, because the two paths answer that question differently.
        The caller's own Test-Path check decides whether a missing key is
        simply nothing to back up.
    #>
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string]$FileNamePrefix
    )

    $flatPath = $Path -replace '^HKLM:\\', 'HKLM\' -replace '^HKCU:\\', 'HKCU\' -replace '^Registry::', ''

    $backupFolder = Join-Path -Path $env:TEMP -ChildPath "BravePolicyBackup"
    $backupFile = Join-Path -Path $backupFolder -ChildPath ("{0}_{1}.reg" -f $FileNamePrefix, (Get-Date -Format 'yyyyMMdd_HHmmss'))

    $regExitCode = 0
    # reg writes its status line to stderr, so a redirected call surfaces it as an
    # error record - which a caller running under -ErrorAction Stop would read as a
    # failed export even though reg succeeded. Pin the preference for the call and
    # take the outcome from the exit code, not from whether reg said anything.
    $priorErrorPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        New-Item -Path $backupFolder -ItemType Directory -Force -ErrorAction Stop | Out-Null
        reg export "$flatPath" "$backupFile" /y 2>&1 | Out-Null
        $regExitCode = $LASTEXITCODE
    } catch {
        $ErrorActionPreference = $priorErrorPreference
        Write-Host (Get-LocalizedString 'Step2Warn') -ForegroundColor Yellow
        Write-Host ((Get-LocalizedString 'Step2Reason') -f $($_.Exception.Message)) -ForegroundColor DarkGray
        return $null
    }
    $ErrorActionPreference = $priorErrorPreference

    # reg export reports failure through its exit code, not by throwing, so the
    # file itself is the only trustworthy evidence that a backup exists.
    if ($regExitCode -ne 0 -or -not (Test-Path -LiteralPath $backupFile)) {
        Write-Host (Get-LocalizedString 'Step2Warn') -ForegroundColor Yellow
        Write-Host ((Get-LocalizedString 'Step2Reason') -f "reg export returned $regExitCode") -ForegroundColor DarkGray
        return $null
    }

    Write-Host ((Get-LocalizedString 'Step2Created') -f $backupFile) -ForegroundColor DarkGreen
    Write-Host ((Get-LocalizedString 'Step2Restore') -f $backupFile) -ForegroundColor DarkGray
    return $backupFile
}


if ($Reset) {
    Write-Host (Get-LocalizedString 'ResetMode') -ForegroundColor Magenta
    Write-Host ""

    # A reset removes every policy name this project knows, machine-wide and
    # per-user, and it runs before the apply flow's own backup step. Export both
    # hives first so the removal has a restore path. Here a failed export stops
    # the reset instead of continuing without one: this is the only path in the
    # script that deletes work it did not create in this run.
    if ($WhatIf) {
        Write-Host (Get-LocalizedString 'ResetBackupWhatIf') -ForegroundColor Magenta
    } else {
        Write-Host (Get-LocalizedString 'ResetBackup') -ForegroundColor Gray
        $ResetBackupTargets = @(
            @{ Path = $HKLM_Target; Prefix = "HKLM_BravePolicy"; Label = "HKLM policy hive" }
        )
        $BackedUpHives = @{}
        foreach ($UserHive in $OmegaUserHives) {
            if ($BackedUpHives.ContainsKey($UserHive.HivePath)) { continue }
            $BackedUpHives[$UserHive.HivePath] = $true
            if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) { continue }
            $safeLabel = $UserHive.Label -replace '[^A-Za-z0-9]', '_'
            $ResetBackupTargets += @{ Path = $UserHive.HkcuRoot; Prefix = ("HKCU_BraveSoftware_" + $safeLabel); Label = ("HKCU Brave data [" + $UserHive.Label + "]") }
        }
        foreach ($BackupTarget in $ResetBackupTargets) {
            if (-not (Test-Path $BackupTarget.Path)) {
                continue
            }
            $ResetBackupFile = Export-OmegaRegistryBackup -Path $BackupTarget.Path -FileNamePrefix $BackupTarget.Prefix
            if (-not $ResetBackupFile) {
                Write-Host ((Get-LocalizedString 'ResetBackupFailed') -f $BackupTarget.Label) -ForegroundColor Red
                foreach ($UserHive in $OmegaUserHives) { [void](Dismount-OmegaUserHive -UserHive $UserHive) }
                exit 1
            }
        }
        Write-Host ""
    }

    # Remove from HKLM
    $hkCount = 0
    $hkFail = 0
    if (Test-Path $HKLM_Target) {
        foreach ($name in $allPolicyNames) {
            try {
                if (-not $WhatIf) {
                    Remove-PolicyEntry -TargetPath $HKLM_Target -EntryName $name
                }
                $hkCount++
                Write-Host ((Get-LocalizedString 'ResetOkHklm') -f $name) -ForegroundColor $(if ($WhatIf) { "Magenta" } else { "DarkGreen" })
            } catch {
                $hkFail++
                Write-Host ((Get-LocalizedString 'ResetWarnHklm') -f $name, $($_.Exception.Message)) -ForegroundColor DarkYellow
            }
        }
    }

    # Remove from HKCU (every local profile)
    $hcCount = 0
    $hcFail = 0
    foreach ($UserHive in $OmegaUserHives) {
        if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) { continue }
        if (-not (Test-Path $UserHive.HkcuTarget)) { continue }
        foreach ($name in @("UsageStatsInSample", "ChromeVariations")) {
            try {
                if (-not $WhatIf) {
                    Remove-ItemProperty -Path $UserHive.HkcuTarget -Name $name
                }
                $hcCount++
                Write-Host ((Get-LocalizedString 'ResetOkHkcu') -f ($name + " [" + $UserHive.Label + "]")) -ForegroundColor $(if ($WhatIf) { "Magenta" } else { "DarkGreen" })
            } catch {
                $hcFail++
                Write-Host ((Get-LocalizedString 'ResetWarnHkcu') -f $name, $($_.Exception.Message)) -ForegroundColor DarkYellow
            }
        }
    }

    # Remove Omaha usagestats from GUIDs (every local profile)
    $omahaCount = 0
    $omahaFail = 0
    $OmahaHives = @{}
    foreach ($UserHive in $OmegaUserHives) {
        if ($OmahaHives.ContainsKey($UserHive.HivePath)) { continue }
        $OmahaHives[$UserHive.HivePath] = $true
        if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) { continue }
        $rootPath = $UserHive.HkcuRoot
        if (-not (Test-Path "$rootPath\Update\ClientState")) { continue }
        $guids = Get-ChildItem -Path "$rootPath\Update\ClientState" -Recurse -ErrorAction SilentlyContinue |
            Select-Object -ExpandProperty Name |
            ForEach-Object {
                $_ -replace "HKEY_CURRENT_USER", "HKCU:" -replace "^HKEY_USERS", "Registry::HKEY_USERS"
            } |
            Where-Object { $_ -match "\\\{[a-fA-F0-9-]+\}$" }
        foreach ($guidPath in $guids) {
            try {
                if (-not $WhatIf) {
                    Remove-ItemProperty -Path $guidPath -Name "usagestats"
                }
                $omahaCount++
                Write-Host (Get-LocalizedString 'ResetOkOmaha') -ForegroundColor $(if ($WhatIf) { "Magenta" } else { "DarkGreen" })
            } catch {
                $omahaFail++
                Write-Host ((Get-LocalizedString 'ResetWarnOmaha') -f $($_.Exception.Message)) -ForegroundColor DarkYellow
            }
        }
    }

    # Clean up empty HKLM policy key
    $hkPolicies = Get-ItemProperty -Path $HKLM_Target -ErrorAction SilentlyContinue
    $hkRealProperties = @($hkPolicies.PSObject.Properties | Where-Object { $_.Name -notin @('PSPath','PSParentPath','PSChildName','PSDrive','PSProvider') })
    if ($hkPolicies -and $hkRealProperties.Count -eq 0) {
        try {
            if (-not $WhatIf) {
                Remove-Item -Path $HKLM_Target -Force
            }
            Write-Host (Get-LocalizedString 'ResetOkHklmKey') -ForegroundColor $(if ($WhatIf) { "Magenta" } else { "DarkGreen" })
        } catch {
            Write-Host ((Get-LocalizedString 'ResetWarnHklmKey') -f $($_.Exception.Message)) -ForegroundColor DarkYellow
        }
    }

    Write-Host ((Get-LocalizedString 'ResetComplete') -f $hkCount, $hcCount, $omahaCount) -ForegroundColor Cyan
    if ($hkFail + $hcFail + $omahaFail -gt 0) {
        Write-Host ((Get-LocalizedString 'ResetFails') -f $hkFail, $hcFail, $omahaFail) -ForegroundColor DarkYellow
    }
    Write-Host ((Get-LocalizedString 'ResetReopen') -f $Browser) -ForegroundColor White
    foreach ($UserHive in $OmegaUserHives) { [void](Dismount-OmegaUserHive -UserHive $UserHive) }
    exit 0
}


# ─────────────────────────────────────────────────────────────────────────────
# STEP 0D: LEVEL SELECTION
# ─────────────────────────────────────────────────────────────────────────────
$ValidLevels = $OmegaState.LevelOrder

if (-not $Level -or $Level -eq "") {
    Write-Host (Get-LocalizedString 'LevelMenuTitle') -ForegroundColor White
    Write-Host "  1. Brave Only / Brave Yalnız" -ForegroundColor Gray
    Write-Host "  2. Essential / Temel  [Recommended / Önerilen]" -ForegroundColor Green
    Write-Host "  3. Balanced / Dengeli" -ForegroundColor Yellow
    Write-Host "  4. Advanced / Gelişmiş" -ForegroundColor DarkYellow
    Write-Host "  5. Strict / Katı" -ForegroundColor Red
    Write-Host ""
    $Choice = Read-OmegaChoice (Get-LocalizedString 'LevelChoice')

    $Level = switch ($Choice) {
        "1" { "BraveOnly" }
        "2" { "Essential" }
        "3" { "Balanced" }
        "4" { "Advanced" }
        "5" { "Strict" }
        default { "Essential" }
    }
}

# Map Turkish Names to English
$LevelMap = @{
    "Brave Yalnız" = "BraveOnly"
    "Temel"        = "Essential"
    "Dengeli"      = "Balanced"
    "Gelişmiş"     = "Advanced"
    "Katı"         = "Strict"
}
if ($LevelMap.ContainsKey($Level)) {
    $Level = $LevelMap[$Level]
}

# Validate
if ($ValidLevels -notcontains $Level) {
    Write-Host ((Get-LocalizedString 'InvalidLevel') -f $Level) -ForegroundColor Yellow
    $Level = "Essential"
}

# Localized display name for the resolved level (logic always uses the EN key)
$LevelDisplayNames = @{
    BraveOnly = @{ EN = "Brave Only"; TR = "Brave Yalnız" }
    Essential = @{ EN = "Essential";  TR = "Temel" }
    Balanced  = @{ EN = "Balanced";   TR = "Dengeli" }
    Advanced  = @{ EN = "Advanced";   TR = "Gelişmiş" }
    Strict    = @{ EN = "Strict";      TR = "Katı" }
}
$LevelDisplayName = $LevelDisplayNames[$Level][$script:Lang]

if ($WhatIf) {
    Write-Host (Get-LocalizedString 'WhatIfMode') -ForegroundColor Magenta
}
Write-Host ((Get-LocalizedString 'SelectedLevel') -f $LevelDisplayName) -ForegroundColor Cyan
Write-Host ""


# ─────────────────────────────────────────────────────────────────────────────
# STEP 0E: BRAVE PROCESS CONTROL
# ─────────────────────────────────────────────────────────────────────────────
Write-Host ((Get-LocalizedString 'ProcCheck') -f $Browser) -ForegroundColor Gray

$BrowserProcessName = if ($Browser -eq "Chrome") { "chrome" } else { "brave" }
$BraveProcesses = Get-Process -Name $BrowserProcessName -ErrorAction SilentlyContinue

if ($BraveProcesses) {
    $ProcessCount = $BraveProcesses.Count
    Write-Host ((Get-LocalizedString 'ProcWarn') -f $ProcessCount, $Browser) -ForegroundColor Yellow
    Write-Host (Get-LocalizedString 'ProcOverwrite') -ForegroundColor Yellow
    Write-Host ((Get-LocalizedString 'ProcCloseRerun') -f $Browser) -ForegroundColor Yellow
    Write-Host (Get-LocalizedString 'ProcContinue') -ForegroundColor White -NoNewline
    $DecisionInput = Read-Host

    if ($DecisionInput -notin @("Y", "y", "Yes", "yes", "E", "e", "Evet", "evet", "Devam", "devam")) {
        Write-Host ((Get-LocalizedString 'ProcCancelled') -f $Browser) -ForegroundColor DarkGray
        foreach ($UserHive in $OmegaUserHives) { [void](Dismount-OmegaUserHive -UserHive $UserHive) }
        exit 0
    }
    Write-Host ""
} else {
    Write-Host ((Get-LocalizedString 'ProcClean') -f $Browser) -ForegroundColor DarkGreen
}


# ─────────────────────────────────────────────────────────────────────────────
# LEVEL POLICY DEFINITIONS
# ─────────────────────────────────────────────────────────────────────────────
# Each policy: @{Name=""; Value=; Type="DWord|String|MultiString|ExpandString"}
# Levels are cumulative: each level includes all policies from previous levels.

$PolicyDefinitions = $OmegaState.PolicyDefinitions


# ─────────────────────────────────────────────────────────────────────────────
# POLICY MERGING (Cumulative)
# ─────────────────────────────────────────────────────────────────────────────
$LevelOrder = $OmegaState.LevelOrder

$MergedPolicies = @{}
$SelectedIndex = [array]::IndexOf($LevelOrder, $Level)

if ($SelectedIndex -eq -1) {
    Write-Host ((Get-LocalizedString 'InternalErrorLevel') -f $Level) -ForegroundColor Red
    foreach ($UserHive in $OmegaUserHives) { [void](Dismount-OmegaUserHive -UserHive $UserHive) }
    exit 1
}

for ($i = 0; $i -le $SelectedIndex; $i++) {
    foreach ($Policy in $PolicyDefinitions[$LevelOrder[$i]]) {
        # Later levels override earlier ones. Brave-only policies apply only
        # to the Brave target; the generic Chromium target skips them.
        if ($Policy.Origin -eq "brave" -and $Browser -ne "Brave") { continue }
        $MergedPolicies[$Policy.Name] = $Policy
    }
}

$TotalPolicyCount = $MergedPolicies.Count
Write-Host ((Get-LocalizedString 'InfoApplyCount') -f $LevelDisplayName, $TotalPolicyCount) -ForegroundColor DarkGray

# Every hive this run mounts is released on all exit paths, including an
# unexpected terminating error in the pre-flight backup or the -AllowSync pass.
# The earlier Reset, level and process-guard exits happen before the first
# mount and keep their own explicit unmount.
try {

$HiveMountFailCount = 0

# ─────────────────────────────────────────────────────────────────────────────
# PRE-FLIGHT BACKUP (skipped in -WhatIf mode)
# ─────────────────────────────────────────────────────────────────────────────
# Runs before the first write of the run: the -AllowSync removals below and the
# Omaha telemetry pass both modify the registry, so a backup taken after them
# would capture already-modified state. Per-user hives are backed up regardless
# of whether the HKLM policy key exists yet.
Write-Host (Get-LocalizedString 'Step2Header') -ForegroundColor Gray

if ($WhatIf) {
    Write-Host (Get-LocalizedString 'Step2WhatIf') -ForegroundColor Magenta
} else {
    if (Test-Path $HKLM_Target) {
        $null = Export-OmegaRegistryBackup -Path $HKLM_Target -FileNamePrefix "HKLM_BravePolicy"
    } else {
        Write-Host (Get-LocalizedString 'Step2NoHive') -ForegroundColor DarkGray
    }
    $BackedUpHives = @{}
    foreach ($UserHive in $OmegaUserHives) {
        if ($BackedUpHives.ContainsKey($UserHive.HivePath)) { continue }
        $BackedUpHives[$UserHive.HivePath] = $true
        if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) { continue }
        if (Test-Path $UserHive.HkcuRoot) {
            $safeLabel = ($UserHive.Label -replace '\s*\([^)]*\)$', '') -replace '[^A-Za-z0-9]', '_'
            $null = Export-OmegaRegistryBackup -Path $UserHive.HkcuRoot -FileNamePrefix ("HKCU_BraveSoftware_" + $safeLabel)
        }
    }
}


# ─────────────────────────────────────────────────────────────────────────────
# ALLOW SYNC OVERRIDE (-AllowSync: keep Brave Sync available even at Strict)
# ─────────────────────────────────────────────────────────────────────────────
if ($AllowSync) {
    $SyncBlockingPolicies = @("BrowserSignin", "SyncDisabled")
    foreach ($SyncPolicyName in $SyncBlockingPolicies) {
        if ($MergedPolicies.Remove($SyncPolicyName)) {
            Write-Host ((Get-LocalizedString 'AllowSyncExcluded') -f $SyncPolicyName) -ForegroundColor Green
        }
        if (-not $WhatIf) {
            Remove-ItemProperty -Path $HKLM_Target -Name $SyncPolicyName -ErrorAction SilentlyContinue | Out-Null
            if (-not (Get-ItemProperty -Path $HKLM_Target -Name $SyncPolicyName -ErrorAction SilentlyContinue)) {
                Write-Host ((Get-LocalizedString 'AllowSyncCleared') -f $SyncPolicyName) -ForegroundColor DarkGray
            }
        } else {
            Write-Host ((Get-LocalizedString 'AllowSyncWouldClear') -f $SyncPolicyName) -ForegroundColor Magenta
        }
    }
    $TotalPolicyCount = $MergedPolicies.Count
    Write-Host ((Get-LocalizedString 'InfoApplyCountSync') -f $LevelDisplayName, $TotalPolicyCount) -ForegroundColor DarkGray
}


# ─────────────────────────────────────────────────────────────────────────────
# REGISTRY WRITING HELPER
# ─────────────────────────────────────────────────────────────────────────────
function ConvertTo-OmegaSortedJsonValue {
    <#
    .SYNOPSIS
        Recursively reorders hashtable keys (and nested hashtable keys) into a
        deterministic order so ConvertTo-Json output is identical on every
        platform. Array element order is preserved.
    #>
    param($Value)

    if ($Value -is [System.Collections.IDictionary]) {
        $sorted = [ordered]@{}
        foreach ($key in ($Value.Keys | Sort-Object)) {
            $sorted[$key] = ConvertTo-OmegaSortedJsonValue -Value $Value[$key]
        }
        return $sorted
    }

    if ($Value -is [System.Collections.IEnumerable] -and $Value -isnot [string]) {
        $items = @()
        foreach ($item in $Value) {
            $items += ConvertTo-OmegaSortedJsonValue -Value $item
        }
        return ,$items
    }

    return $Value
}

function Write-PolicyValue {
    <#
        .SYNOPSIS
            Writes a single policy value to the registry.

        .DESCRIPTION
            Policies are written one at a time rather than staged into a .reg file
            and imported in bulk. Measured on the full set with the destination key
            already present, 151 writes average 98 ms in total (~0.65 ms each), so
            batching buys nothing visible. Writing per policy instead keeps a
            single bad value reported by name, keeps -WhatIf on the same code path
            as the real write, and lets MultiString values build their subkey here
            rather than in generated text.
    #>
    param(
        [string]$TargetPath,
        [string]$PolicyName,
        $PolicyValue,
        [string]$ValueType,
        [switch]$WhatIf
    )

    $displayValue = switch ($ValueType) {
        "DWord"      { "dword:$PolicyValue" }
        "String"     { "sz:`"$PolicyValue`"" }
        "ExpandString" { "expandsz:`"$PolicyValue`"" }
        "MultiString" { "list:\`"$($PolicyValue -join ';')\`"" }
        default      { "unknown:$PolicyValue" }
    }

    if ($WhatIf) {
        Write-Host ((Get-LocalizedString 'WhatIfPolicyLine') -f $($TargetPath -replace '^HKLM:\\', 'HKLM\'), $PolicyName, $displayValue) -ForegroundColor Magenta
        return $displayValue
    }

    switch ($ValueType) {
        "DWord" {
            New-ItemProperty -Path $TargetPath -Name $PolicyName -Value $PolicyValue -PropertyType DWord -Force -ErrorAction Stop | Out-Null
            break
        }
        "String" {
            $writeValue = if ($PolicyValue -is [System.Collections.IEnumerable] -and $PolicyValue -isnot [string]) {
                $sortedValue = ConvertTo-OmegaSortedJsonValue -Value $PolicyValue
                (ConvertTo-Json -InputObject $sortedValue -Compress -Depth 5)
            } else { $PolicyValue }
            New-ItemProperty -Path $TargetPath -Name $PolicyName -Value $writeValue -PropertyType String -Force -ErrorAction Stop | Out-Null
            break
        }
        "ExpandString" {
            New-ItemProperty -Path $TargetPath -Name $PolicyName -Value ([string]$PolicyValue) -PropertyType ExpandString -Force -ErrorAction Stop | Out-Null
            break
        }
        "MultiString" {
            $listKeyPath = Join-Path -Path $TargetPath -ChildPath $PolicyName
            Remove-ItemProperty -Path $TargetPath -Name $PolicyName -ErrorAction SilentlyContinue | Out-Null
            if (Test-Path -LiteralPath $listKeyPath) {
                Remove-Item -LiteralPath $listKeyPath -Recurse -Force -ErrorAction SilentlyContinue | Out-Null
            }
            New-Item -Path $listKeyPath -Force -ErrorAction Stop | Out-Null
            if ($PolicyValue -and $PolicyValue.Count -gt 0) {
                $listIndex = 1
                foreach ($policyItem in [string[]]$PolicyValue) {
                    New-ItemProperty -Path $listKeyPath -Name ([string]$listIndex) -Value $policyItem -PropertyType String -Force -ErrorAction Stop | Out-Null
                    $listIndex++
                }
            }
            break
        }
        default {
            throw "Unsupported type: $ValueType"
        }
    }

    return $displayValue
}


# Steps 1-7 run inside the try opened before the pre-flight backup; the
# finally at the end releases every hive this run mounted.

# ─────────────────────────────────────────────────────────────────────────────
# STEP 1: RECURSIVE SCAN, DYNAMIC GUID RESOLUTION, OMAHA TELEMETRY DISABLE
# ─────────────────────────────────────────────────────────────────────────────
Write-Host (Get-LocalizedString 'StepGuidScan') -ForegroundColor Gray

$OmahaSuccessCount = 0
$OmahaErrorCount = 0
$OmahaScanHives = @{}
$FailedHives = @{}

foreach ($UserHive in $OmegaUserHives) {
    # The Omaha data root is per user profile, not per channel: scan it once
    # even though the channel list carries several targets for the same hive.
    if ($OmahaScanHives.ContainsKey($UserHive.HivePath)) { continue }
    $OmahaScanHives[$UserHive.HivePath] = $true
    $RootPath = $UserHive.HkcuRoot
    if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) {
        # Counted once per profile here only. Steps 4 and 6 skip an already-failed
        # hive without adding to their own failure counters, so one locked profile
        # cannot become three failures and force a misleading hard exit.
        if (-not $WhatIf -and -not $FailedHives.ContainsKey($UserHive.HivePath)) {
            $FailedHives[$UserHive.HivePath] = $true
            $HiveMountFailCount++
        }
        Write-Host ((Get-LocalizedString 'UserHiveMountFailed') -f $UserHive.Label, $RootPath) -ForegroundColor Yellow
        continue
    }
    Write-Host ((Get-LocalizedString 'ProfileTarget') -f $UserHive.Label, $RootPath) -ForegroundColor DarkGray

$DynamicPaths = if (Test-Path "$RootPath\Update\ClientState") {
    Get-ChildItem -Path "$RootPath\Update\ClientState" -Recurse -ErrorAction SilentlyContinue |
        Select-Object -ExpandProperty Name |
        ForEach-Object {
            $FormattedPath = $_ -replace "HKEY_CURRENT_USER", "HKCU:" -replace "^HKEY_USERS", "Registry::HKEY_USERS"
            if ($FormattedPath -match "\\\{[a-fA-F0-9-]+\}$") {
                Write-Host ((Get-LocalizedString 'GuidDetected') -f $FormattedPath) -ForegroundColor Yellow
                $FormattedPath
            }
        }
}

if ($DynamicPaths) {
    Write-Host (Get-LocalizedString 'OmahaDisabling') -ForegroundColor Gray
    foreach ($GUIDPath in $DynamicPaths) {
        try {
            if (-not $WhatIf) {
                New-ItemProperty -Path $GUIDPath -Name "usagestats" -Value 0 -PropertyType DWord -Force | Out-Null
            }
            $OmahaSuccessCount++
            $msg = if ($WhatIf) { "[WhatIf] $GUIDPath -> usagestats = 0" } else { "[OK] $GUIDPath -> usagestats = 0" }
            Write-Host "  $msg" -ForegroundColor $(if ($WhatIf) { "Magenta" } else { "DarkGreen" })
        } catch {
            $OmahaErrorCount++
            Write-Host ((Get-LocalizedString 'OmahaWriteError') -f $GUIDPath, $($_.Exception.Message)) -ForegroundColor Red
        }
    }
    Write-Host ((Get-LocalizedString 'OmahaSummary') -f $OmahaSuccessCount, $OmahaErrorCount) -ForegroundColor DarkGray
} else {
    Write-Host (Get-LocalizedString 'OmahaNone') -ForegroundColor DarkGray
}
}


# ─────────────────────────────────────────────────────────────────────────────
# STEP 3: TARGET DIRECTORY INFRASTRUCTURE VERIFICATION (skipped in -WhatIf mode)
# ─────────────────────────────────────────────────────────────────────────────
if (-not $WhatIf) {
    Write-Host (Get-LocalizedString 'Step3Header') -ForegroundColor Gray
    foreach ($UserHive in $OmegaUserHives) {
        if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) { continue }
        New-Item -Path $UserHive.HkcuTarget -Force -ErrorAction SilentlyContinue | Out-Null
        Write-Host ((Get-LocalizedString 'Step3Hkcu') -f $UserHive.HkcuTarget) -ForegroundColor DarkGray
    }
    New-Item -Path $HKLM_Target -Force -ErrorAction SilentlyContinue | Out-Null
    Write-Host ((Get-LocalizedString 'Step3Hklm') -f $HKLM_Target) -ForegroundColor DarkGray
} else {
    foreach ($UserHive in $OmegaUserHives) {
        Write-Host ((Get-LocalizedString 'Step3WhatIfHkcu') -f $UserHive.HkcuTarget) -ForegroundColor Magenta
    }
    Write-Host ((Get-LocalizedString 'Step3WhatIfHklm') -f $HKLM_Target) -ForegroundColor Magenta
}


# ─────────────────────────────────────────────────────────────────────────────
# STEP 4: HKCU — USER-LEVEL TELEMETRY PREFERENCE
# ─────────────────────────────────────────────────────────────────────────────
Write-Host (Get-LocalizedString 'StepHkcuTelemetry') -ForegroundColor Gray

$HKCUSuccess = $false
$HKCUAppliedCount = 0
$HKCUSkippedCount = 0

foreach ($UserHive in $OmegaUserHives) {
    try {
        if (-not $WhatIf) {
            if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) {
                # Already counted in Step 1; skip without a second failure count.
                continue
            }
            New-ItemProperty -Path $UserHive.HkcuTarget -Name "UsageStatsInSample" -Value 0 -PropertyType DWord -Force | Out-Null
        }
        $HKCUAppliedCount++
        $tag = if ($WhatIf) { "[WhatIf]" } else { "[OK]" }
        $fg  = if ($WhatIf) { "Magenta" } else { "White" }
        Write-Host ((Get-LocalizedString 'HkcuTelemetryResult') -f ($tag + " [" + $UserHive.Label + "]")) -ForegroundColor $fg
    } catch {
        $HKCUSkippedCount++
        Write-Host ((Get-LocalizedString 'HkcuTelemetryError') -f $($_.Exception.Message)) -ForegroundColor Red
    }
}
if ($HKCUAppliedCount -gt 0) { $HKCUSuccess = $true }


# ─────────────────────────────────────────────────────────────────────────────
# STEP 5: ENTERPRISE POLICY INJECTION (Multi-Level, Multi-Type)
# ─────────────────────────────────────────────────────────────────────────────
Write-Host ((Get-LocalizedString 'StepPolicies') -f $LevelDisplayName) -ForegroundColor Gray

$SuccessCount = 0
$ErrorCount   = 0

# Track Which Type Counts for Summary
$typeCounts = @{ "DWord" = 0; "String" = 0; "MultiString" = 0; "ExpandString" = 0 }

# ─────────────────────────────────────────────────────────────────────────────
# STALE POLICY CLEANUP (v2.5.4.0)
# Removes any previously-applied Omega policy that is NOT part of the selected
# level's merged set (e.g. leftover DownloadRestrictions when moving from
# Balanced/Strict down to a level that does not include it). User-set foreign
# values are preserved. Respects -WhatIf (preview only).
# ─────────────────────────────────────────────────────────────────────────────
$StaleRemovedCount = 0
$StaleFailCount    = 0
$StaleCandidates   = @()

if (Test-Path $HKLM_Target) {
    $ExistingProps = Get-ItemProperty -Path $HKLM_Target -ErrorAction SilentlyContinue
    if ($ExistingProps) {
        $StaleCandidates = @($ExistingProps.PSObject.Properties |
            Where-Object {
                $_.Name -notin @('PSPath','PSParentPath','PSChildName','PSDrive','PSProvider') -and
                $_.Name -in $allPolicyNames -and
                $_.Name -notin $MergedPolicies.Keys
            } |
            ForEach-Object { $_.Name })
    }
    $StaleSubkeys = @(Get-ChildItem -Path $HKLM_Target -ErrorAction SilentlyContinue |
        Where-Object { $_.PSIsContainer -and $_.PSChildName -in $allPolicyNames -and $_.PSChildName -notin $MergedPolicies.Keys } |
        ForEach-Object { $_.PSChildName })
    if ($StaleSubkeys.Count -gt 0) {
        $StaleCandidates = @($StaleCandidates + $StaleSubkeys | Sort-Object -Unique)
    }
}

if ($StaleCandidates.Count -gt 0) {
    Write-Host ((Get-LocalizedString 'StaleFound') -f $($StaleCandidates.Count)) -ForegroundColor Yellow
    foreach ($StaleName in $StaleCandidates) {
        try {
            if (-not $WhatIf) {
                Remove-ItemProperty -Path $HKLM_Target -Name $StaleName -ErrorAction SilentlyContinue | Out-Null
                $StaleListKeyPath = Join-Path -Path $HKLM_Target -ChildPath $StaleName
                if (Test-Path -LiteralPath $StaleListKeyPath) {
                    Remove-Item -LiteralPath $StaleListKeyPath -Recurse -Force -ErrorAction SilentlyContinue | Out-Null
                }
            }
            $StaleRemovedCount++
            $msg = if ($WhatIf) { "[WhatIf] $StaleName would be removed (stale)" } else { "[OK] $StaleName removed (stale)" }
            Write-Host "    $msg" -ForegroundColor $(if ($WhatIf) { "Magenta" } else { "DarkYellow" })
        } catch {
            $StaleFailCount++
            Write-Host ((Get-LocalizedString 'StaleRemoveWarn') -f $StaleName, $($_.Exception.Message)) -ForegroundColor DarkYellow
        }
    }
    Write-Host ""
} else {
    Write-Host (Get-LocalizedString 'StaleNone') -ForegroundColor DarkGray
}

foreach ($Rule in $MergedPolicies.Values) {
    try {
        $displayValue = Write-PolicyValue -TargetPath $HKLM_Target -PolicyName $Rule.Name -PolicyValue $Rule.Value -ValueType $Rule.Type -WhatIf:$WhatIf
        if (-not $WhatIf) {
            $typeCounts[$Rule.Type]++
            $SuccessCount++
            Write-Host ((Get-LocalizedString 'PolicyOk') -f $($Rule.Name), $displayValue) -ForegroundColor Gray
        } else {
            $typeCounts[$Rule.Type]++
            $SuccessCount++
        }
    } catch {
        $ErrorCount++
        Write-Host ((Get-LocalizedString 'PolicyError') -f $($Rule.Name), $($_.Exception.Message)) -ForegroundColor Red
    }
}


# ─────────────────────────────────────────────────────────────────────────────
# STEP 6: HKCU — ADDITIONAL USER-LEVEL TELEMETRY SETTINGS
# ─────────────────────────────────────────────────────────────────────────────
Write-Host (Get-LocalizedString 'StepHkcuExtra') -ForegroundColor Gray

# Chromium Variations (User-level preference, every local profile)
foreach ($UserHive in $OmegaUserHives) {
    try {
        if (-not $WhatIf) {
            if (-not (Mount-OmegaUserHive -UserHive $UserHive -WhatIf:$WhatIf)) {
                # Already counted in Step 1; skip without a second failure count.
                continue
            }
            New-ItemProperty -Path $UserHive.HkcuTarget -Name "ChromeVariations" -Value 1 -PropertyType DWord -Force | Out-Null
        }
        $tag = if ($WhatIf) { "[WhatIf]" } else { "[OK]" }
        $fg  = if ($WhatIf) { "Magenta" } else { "DarkGreen" }
        Write-Host ((Get-LocalizedString 'ChromeVariationsResult') -f ($tag + " [" + $UserHive.Label + "]")) -ForegroundColor $fg
    } catch {
        $HKCUSkippedCount++
        Write-Host ((Get-LocalizedString 'ChromeVariationsWarn') -f $($_.Exception.Message)) -ForegroundColor Yellow
    }
}

Write-Host ""


# ─────────────────────────────────────────────────────────────────────────────
# STEP 7: SUMMARY REPORT AND VERIFICATION GUIDE
# ─────────────────────────────────────────────────────────────────────────────
$SeparatorLine = "-" * 62

Write-Host "`n$SeparatorLine" -ForegroundColor DarkGray
Write-Host (Get-LocalizedString 'SummaryTitle') -ForegroundColor Cyan
Write-Host ((Get-LocalizedString 'SummaryVersion') -f $ScriptVersion) -ForegroundColor White
Write-Host ((Get-LocalizedString 'SummaryLevel') -f $LevelDisplayName, $TotalPolicyCount) -ForegroundColor White
if ($WhatIf) { Write-Host (Get-LocalizedString 'SummaryWhatIf') -ForegroundColor Magenta }
if ($AllowSync) { Write-Host (Get-LocalizedString 'SummarySyncOn') -ForegroundColor Green }
elseif ($Level -eq "Strict") { Write-Host (Get-LocalizedString 'SummarySyncStrictOff') -ForegroundColor Yellow }
else { Write-Host (Get-LocalizedString 'SummarySyncDefault') -ForegroundColor Green }
Write-Host $SeparatorLine -ForegroundColor DarkGray

$HKCUStatus = if ($HKCUSuccess) { "Applied" } else { "Failed" }
Write-Host ((Get-LocalizedString 'SummaryOmaha') -f $OmahaSuccessCount, $OmahaErrorCount) -ForegroundColor Gray
Write-Host ((Get-LocalizedString 'SummaryHkcu') -f $HKCUStatus) -ForegroundColor Gray
Write-Host ((Get-LocalizedString 'ProfileSummary') -f $HKCUAppliedCount, $HKCUSkippedCount) -ForegroundColor Gray
if ($HiveMountFailCount -gt 0) {
    Write-Host ((Get-LocalizedString 'SummaryHiveFails') -f $HiveMountFailCount) -ForegroundColor Gray
}
Write-Host ((Get-LocalizedString 'SummaryHklm') -f $SuccessCount, $ErrorCount) -ForegroundColor Gray
if ($StaleRemovedCount -gt 0 -or $StaleFailCount -gt 0) {
    Write-Host ((Get-LocalizedString 'SummaryStale') -f $StaleRemovedCount, $StaleFailCount) -ForegroundColor Gray
}
Write-Host ((Get-LocalizedString 'SummaryTypes') -f $($typeCounts.DWord), $($typeCounts.String), $($typeCounts.MultiString), $($typeCounts.ExpandString)) -ForegroundColor Gray
Write-Host $SeparatorLine -ForegroundColor DarkGray

if ($ErrorCount -gt 0) {
    Write-Host ((Get-LocalizedString 'FinalWarn1') -f $ErrorCount) -ForegroundColor Yellow
    Write-Host (Get-LocalizedString 'FinalWarn2') -ForegroundColor Yellow
}

if (-not $WhatIf -and ($SuccessCount -gt 0 -or $OmahaSuccessCount -gt 0)) {
    Write-Host ((Get-LocalizedString 'FinalSuccess1') -f $LevelDisplayName) -ForegroundColor Green
    $finalSuccess2Key = if ($Browser -eq "Chrome") { 'FinalSuccess2Chrome' } else { 'FinalSuccess2' }
    Write-Host (Get-LocalizedString $finalSuccess2Key) -ForegroundColor Green
    Write-Host (Get-LocalizedString 'FinalSuccess3') -ForegroundColor White
    Write-Host (Get-LocalizedString 'FinalSuccess4') -ForegroundColor White
}

if ($WhatIf) {
    Write-Host (Get-LocalizedString 'FinalWhatIfNote') -ForegroundColor Magenta
}

Write-Host (Get-LocalizedString 'VerifyTitle') -ForegroundColor Cyan
Write-Host ((Get-LocalizedString 'Verify1') -f $Browser.ToLower()) -ForegroundColor DarkGray
Write-Host ((Get-LocalizedString 'Verify2') -f ($HKLM_Target -replace '^HKLM:\\', 'HKLM\')) -ForegroundColor DarkGray
Write-Host (Get-LocalizedString 'Verify3') -ForegroundColor DarkGray
Write-Host (Get-LocalizedString 'Verify4') -ForegroundColor DarkGray

# ─────────────────────────────────────────────────────────────────────────────
# S/MIME EXTENSION INSTALL NOTE (v2.6.0+ — OWA signing/encryption)
# ─────────────────────────────────────────────────────────────────────────────
# Brave blocks force-install of CRX files from outside the store, so the
# Microsoft S/MIME extension cannot be auto-installed. It is allowlisted and
# fully configured, but needs one manual/one-time acceptance to appear.
if ($Level -in @("Advanced", "Strict")) {
    Write-Host ""
    Write-Host $SeparatorLine -ForegroundColor Yellow
    Write-Host (Get-LocalizedString 'SmimeTitle') -ForegroundColor Yellow
    Write-Host $SeparatorLine -ForegroundColor Yellow
    Write-Host (Get-LocalizedString 'SmimeLine1') -ForegroundColor DarkYellow
    Write-Host (Get-LocalizedString 'SmimeLine2') -ForegroundColor DarkYellow
    Write-Host (Get-LocalizedString 'SmimeLine3') -ForegroundColor White
    Write-Host ""
    Write-Host (Get-LocalizedString 'SmimeStep1a') -ForegroundColor White
    Write-Host (Get-LocalizedString 'SmimeStep1b') -ForegroundColor White
    Write-Host (Get-LocalizedString 'SmimeStep2a') -ForegroundColor White
    Write-Host (Get-LocalizedString 'SmimeStep2b') -ForegroundColor White
    Write-Host ""
    Write-Host (Get-LocalizedString 'SmimeDone') -ForegroundColor DarkGray
    Write-Host $SeparatorLine -ForegroundColor Yellow
    Write-Host ""
}

# Exit Code
} finally {
    foreach ($UserHive in $OmegaUserHives) { [void](Dismount-OmegaUserHive -UserHive $UserHive) }
}
# A partial HKCU, Omaha or hive-mount failure is a real failure for silent/CI
# runs even when every HKLM policy was written. Each cause is counted once.
if ($ErrorCount -gt 0 -or $StaleFailCount -gt 0 -or $HKCUSkippedCount -gt 0 -or $OmahaErrorCount -gt 0 -or $HiveMountFailCount -gt 0) { exit 1 } else { exit 0 }
