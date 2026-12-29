<!-- ================================================================== -->
<!--                  BRAVE OMEGA PROJECT — README.md                   -->
<!--          Community Edition · Open Source · Privacy First           -->
<!-- ================================================================== -->

<div align="center">

<br>

# 🦁 Brave Omega Project

**Community Edition — Enterprise-Grade Browser Privacy Hardening**

<br>

[![Platform](https://img.shields.io/badge/Platform-Windows%2011%2026H2-0078D4?style=flat-square&logo=windows11&logoColor=white)](https://www.microsoft.com/en-us/windows/windows-11)
[![Brave](https://img.shields.io/badge/Brave-All%20versions%20%7C%20V3%20agnostic-FF6000?style=flat-square&logo=brave&logoColor=white)](https://brave.com)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?style=flat-square&logo=powershell&logoColor=white)](https://learn.microsoft.com/en-us/powershell/)
[![License](https://img.shields.io/badge/License-MIT-22C55E?style=flat-square)](LICENSE)
[![Maintained](https://img.shields.io/badge/Maintained-Yes-22C55E?style=flat-square)](https://github.com/bayraktarozcan/Brave-Omega-Project)
[![Community](https://img.shields.io/badge/Community-Open%20Source-8B5CF6?style=flat-square)](https://github.com/bayraktarozcan/Brave-Omega-Project)
[![Tests](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/quality.yml?branch=main&label=Tests&style=flat-square&logo=github)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/quality.yml)
[![GitLab Pipeline](https://img.shields.io/gitlab/pipeline-status/bayraktarozcan/Brave-Omega-Project?style=flat-square&logo=gitlab&logoColor=white&label=GitLab%20Pipeline)](https://gitlab.com/bayraktarozcan/Brave-Omega-Project/-/pipelines)
[![Pester](https://img.shields.io/badge/Pester-5.0%2B-FF60A0?style=flat-square&logo=powershell&logoColor=white)](https://pester.dev)
[![Secret Scan](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/secret-scan.yml?branch=main&label=Secret%20Scan&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/secret-scan.yml)
[![Link Check](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/link-check.yml?branch=main&label=Link%20Check&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/link-check.yml)
[![Lint](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/hygiene.yml?branch=main&label=Lint&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/hygiene.yml)
[![ADMX Validate](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/admx-validate.yml?branch=main&label=ADMX%20Validate&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/admx-validate.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/pages.yml?branch=main&label=Pages&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/pages.yml)
[![Version Check](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/version-check.yml?branch=main&label=Version%20Check&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/version-check.yml)
[![Stale](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/stale.yml?branch=main&label=Stale&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/stale.yml)
[![Wiki Sync](https://img.shields.io/github/actions/workflow/status/bayraktarozcan/Brave-Omega-Project/wiki-sync.yml?branch=main&label=Wiki%20Sync&style=flat-square&logo=github&logoColor=white)](https://github.com/bayraktarozcan/Brave-Omega-Project/actions/workflows/wiki-sync.yml)

<br>

> **Language / Dil** &nbsp;
> [EN English](#-english-documentation) &nbsp;·&nbsp; [TR Türkçe](#-türkçe-belgelendirme)

<br>

</div>

---

<a id="-english-documentation"></a>

## EN English Documentation

### Table of Contents

1. [What is Brave Omega?](#1-what-is-brave-omega)
2. [Why Brave Omega Exists](#2-why-brave-omega-exists)
3. [Key Features](#3-key-features)
4. [Prerequisites](#4-prerequisites)
5. [Quick Start](#5-quick-start)
6. [How It Works](#6-how-it-works)
7. [♻️ Lifecycle Commitment](#7-lifecycle-commitment-throughout-lifecycle-always-up-to-date)
8. [Version Compatibility Matrix](#8-version-compatibility-matrix)
9. [Policy Reference](#9-policy-reference)
10. [Project Structure](#10-project-structure)
11. [Security & Safety](#11-security--safety)
12. [Troubleshooting](#12-troubleshooting)
13. [Roadmap](#13-roadmap)
14. [Contributing](#14-contributing)
15. [License](#15-license)
16. [Disclaimer](#16-disclaimer)
17. [Project Governance](#17-project-governance)
18. [Linux Support](#18-linux-support)

---

### 1. What Is Brave Omega?

Brave Omega is an open-source PowerShell automation project that hardens the
[Brave Browser](https://brave.com) through **official enterprise policy channels**. Using
Windows Registry Group Policy architecture and Brave's official ADMX policy framework, it
systematically disables telemetry, analytics services, background pings, integrated
monetization features, and other privacy-eroding components — all without touching the
browser's internals or requiring any third-party tools.

Brave Omega uses a **five-tier hardening model** — Brave Only (22 policies),
Essential ⭐ (90), Balanced (144), Advanced (215), and Strict (247) — giving users precise control over
their privacy posture, from minimal Brave-specific tweaks to comprehensive enterprise-grade
hardening. Levels are cumulative: each tier includes all policies from previous tiers.

> **One script. Two languages. Zero cost.**
>
> `BraveOmega.ps1` — The single unified bilingual script. On first launch it asks
> `Press 1 for English / Türkçe için 2'ye basın`, or pin the language with
> `-Language EN|TR`. One file, both languages, all 247 policies.

---

### 2. Why Brave Omega Exists

Enterprise browser hardening typically demands one of two things: deep technical expertise in
ADMX policy frameworks and registry architecture, or an expensive premium product subscription.
Brave Omega rejects both constraints.

**Everything needed to achieve serious, registry-enforced browser privacy hardening is already
present in the free, open-source Brave Browser.** The enforcement architecture lives in Brave's
official ADMX templates. The mechanism is built into Windows Registry Group Policy. The knowledge
exists in the official documentation. The only missing piece was a validated, automated, and
well-documented bridge between these components.

Brave Omega builds that bridge — and keeps it current throughout the browser's lifecycle.

---

### 3. Key Features

| Feature | Description |
|---------|-------------|
| 🔒 **Five-Tier Privacy Model** | Choose your hardening level: **Brave Only** (22 policies), **Essential ⭐** (90 policies), **Balanced** (144), **Advanced** (215), or **Strict** (247) |
| 🌐 **Multi-Type Registry Engine** | Supports DWord, String, MultiString, and ExpandString registry types — MultiString uses .NET API (`[Microsoft.Win32.Registry]`) natively since PowerShell lacks `REG_MULTI_SZ` cmdlets, and ExpandString is written as `REG_EXPAND_SZ` so environment variables such as `%USERPROFILE%` resolve |
| 📋 **ADMX-Validated Policies** | Every policy entry sourced and verified against Brave's official ADMX templates and Chromium's policy documentation |
| 🔄 **Idempotent Execution** | Run the script any number of times — same safe, consistent result every time |
| 💾 **Automatic Backup** | Time-stamped `.reg` backups of the HKLM policy hive and the HKCU Brave root before any modifications (stored at `$env:TEMP\BravePolicyBackup\`) |
| 🔁 **One-Command Rollback** | Full restoration with a single command: `reg import "<backup_file.reg>"` |
| 🛡️ **Brave Process Guard** | Detects running Brave instances and presents a continue/cancel decision before applying changes |
| 🔍 **Version Check** | Detects every installed Brave channel (Stable, Beta, Nightly) and reports its version; never blocks on a mismatch |
| 👁️ **Dry-Run Mode** | `-WhatIf` parameter previews all changes without writing to the registry — cascades through every nested function for full fidelity |
| 🧹 **Clean Uninstall** | `-Reset` parameter removes all applied Brave Omega policies from HKLM, HKCU, and Omaha GUIDs |
| 🎯 **Dynamic Omaha GUID Discovery** | Scans registry recursively with regex to find Omaha updater GUIDs — no hardcoded IDs, resilient to version changes |
| 🔄 **CI/CD Validation** | GitHub Actions pipeline validates policy definitions against official ADMX templates weekly |
| 📊 **Execution Summary** | Per-category success/failure type counts with transparent reporting; exit code 0 (success) / 1 (failure) for CI/CD integration |
| 🌍 **Bilingual** | Full Turkish and English versions with identical functionality and parity |
| 🧹 **Terminal Encoding Hardening** | Sets `[Console]::Input/OutputEncoding` to UTF-8 on launch — prevents Turkish character corruption, ensures clean text throughout execution |

---

### 4. Prerequisites

| Requirement | Detail |
|-------------|--------|
| **Operating System** | Windows 11 26H2 (required: build 26300.9550) |
| **Browser** | **Brave Browser — Stable, Beta, or Nightly** (see [brave.com/download](https://brave.com/download)) |
| **PowerShell** | 5.1+ (included with Windows 11 — no additional installation needed; PowerShell 7+ recommended) |
| **Privileges** | Run as Administrator (required for HKLM registry writes) |
| **Execution Policy** | `Bypass` (session-scoped only — see Quick Start) |

> [!IMPORTANT]
> **Brave Stable, Beta, and Nightly are all supported.**
> All three channels share the Windows enterprise policy root, and Brave Omega applies user-level
> preferences to each installed channel's own data root. Brave's enterprise policy landscape evolves
> with every Chromium update, and policy definitions are reviewed against the Brave Stable ADMX
> package, so a Beta or Nightly build may surface a policy before that review reaches it. Running
> against an outdated build may still result in unrecognized policy keys, mismatched registry types,
> or missing features. Check your build at `brave://version` and cross-check with the
> [Version Compatibility Matrix](#8-version-compatibility-matrix) before proceeding.

---

### 5. Quick Start

**Recommended start (Windows):** open the `Brave-Omega` folder and double-click `BraveOmega.bat` — no code to write. It requests administrator approval through UAC, runs the script with the same launch-flag execution policy, and forwards every argument (`BraveOmega.bat -Language EN -Level Essential -WhatIf`).

**Or run it from the command line:**

**Step 1 — Open PowerShell as Administrator**
Right-click the PowerShell icon → **Run as Administrator**

**Step 2 — Navigate to the project folder**
```powershell
cd "$env:USERPROFILE\Downloads\Brave-Omega"
```

**Step 3 — Run the script with temporary bypass**

*Interactive mode (you choose the language, then the browser, then the hardening level, when prompted):*
```powershell
# Single bilingual script — asks: Press 1 for English / Türkçe için 2'ye basın
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1"

# ...or pin the language up front (skips the question):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR
```

*Silent/automated mode (specify level directly):*
```powershell
# Apply Essential (Recommended):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN -Level Essential

# Target Chrome instead of Brave (skips Brave-only policies):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN -Browser Chrome -Level Essential

# Turkish: apply minimal Brave-only policies:
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR -Level "Brave Yalnız"
```

*Preview mode (show all changes without writing to registry):*
```powershell
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN -Level Essential -WhatIf
```

*Reset/clean uninstall (remove all applied policies):*
```powershell
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN -Reset
```

*Keep Brave Sync enabled even at the Strict tier (bookmarks/settings sync stays available):*
```powershell
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN -Level Strict -AllowSync
```

> [!NOTE]
> Brave Sync is **available by default** at Brave Only, Essential, Balanced, and Advanced.
> Only the **Strict** tier disables sync (`BrowserSignin=0` + `SyncDisabled=1`).
> Add `-AllowSync` (alias `-SenkronizasyonaIzinVer`) at the Strict tier to exclude
> `BrowserSignin` and `SyncDisabled` from the applied set and clear previously written
> values — all other hardening remains active. Both spellings work in every entry point.

| Parameter Value (EN) | Parameter Value (TR) | Level | Policies |
|---------------------|---------------------|-------|----------|
| `-Level BraveOnly` | `-Level "Brave Yalnız"` | Brave Only | 22 |
| `-Level Essential` | `-Level Temel` | Essential ⭐ | 90 |
| `-Level Balanced` | `-Level Dengeli` | Balanced | 144 |
| `-Level Advanced` | `-Level Gelişmiş` | Advanced | 215 |
| `-Level Strict` | `-Level Katı` | Strict | 247 |

> The `-ExecutionPolicy Bypass` flag applies only to this single command. No permanent execution policy change is made — close the window and everything resets.

**Step 4 — Restart Brave**
Close all Brave windows completely and reopen. Changes take effect immediately on next launch.

**Step 5 — Verify**
Navigate to `brave://policy` in Brave to confirm all enterprise policies are active and
applied correctly.

---

### 6. How It Works

#### 6.1 Architecture — Five-Tier Enforcement Model

Brave Omega operates at **two infrastructure layers** (HKLM policies + HKCU fallbacks)
and offers **five hardening levels** that determine how many policies are applied.

##### Infrastructure Layers

```text
┌─────────────────────────────────────────────────────────────┐
│  TIER 1 — HKCU (User Preference Layer)                     │
│  HKCU:\Software\BraveSoftware\Brave-Browser                 │
│  HKCU:\Software\BraveSoftware\Brave-Browser-Beta            │
│  HKCU:\Software\BraveSoftware\Brave-Browser-Nightly         │
│  ↳  UsageStatsInSample = 0 (each installed channel)         │
│     ChromeVariations = 1 (HKCU)                             │
│     Chromium user-level telemetry sampling disabled.        │
│     Provides a fallback during policy propagation delays.   │
├─────────────────────────────────────────────────────────────┤
│  TIER 2 — HKLM (Enterprise Policy Layer / ADMX)            │
│  HKLM:\SOFTWARE\Policies\BraveSoftware\Brave                │
│  ↳  23–247 ADMX-validated enterprise policies (level-based).     │
│     Appear gray and locked in browser Settings UI.         │
│     Cannot be overridden by user interaction.              │
├─────────────────────────────────────────────────────────────┤
│  TIER 3 — Omaha Updater GUID Layer                         │
│  HKCU:\Software\BraveSoftware\Update\ClientState\{GUID}     │
│  ↳  usagestats = 0 per application GUID                    │
│     Targets the update infrastructure's own telemetry,     │
│     independently of all browser-level policies.           │
└─────────────────────────────────────────────────────────────┘
```

##### Hardening Levels

| Level | Total Policies | Brave-Origin | Chromium-Origin | Usability Impact |
|-------|---------------|--------------|-----------------|-----------------|
| **Brave Only** | 22 | 22 | 0 | None |
| **Essential ⭐** | 90 | 24 | 66 | Low |
| **Balanced** | 144 | 28 | 116 | Low |
| **Advanced** | 215 | 28 | 187 | Low |
| **Strict** | 247 | 29 | 218 | High |

#### 6.2 Policy Sources & Methodology

> **Core principle: Zero unofficial or speculative registry changes.**

Every policy applied in this project is traceable to one of the following authoritative sources.
Nothing is guesswork. If a policy cannot be verified through official documentation, it is
excluded — along with a documented explanation of why.

| Source | Policies Covered |
|--------|-----------------|
| **Brave Official ADMX Template Package** (`policy_templates.zip`) | `BraveRewardsDisabled`, `BraveWalletDisabled`, `BraveVPNDisabled`, `BraveAIChatEnabled`, `BraveStatsPingEnabled` |
| **Chromium Enterprise Policy Documentation** | `MetricsReportingEnabled`, `SafeBrowsingProtectionLevel` |
| **Google Omaha Updater Architecture** | `usagestats` (per GUID, in HKCU update layer) |
| **Chromium Preferences Schema** | `UsageStatsInSample` (HKCU user preference) |

> [!NOTE]
> **`BraveShieldsDefault` was intentionally excluded.** Despite appearing in some community guides,
> this policy name does not exist in Brave's official ADMX templates. Brave manages Shields
> via URL-based policies (`BraveShieldsEnabledForUrls`, `BraveShieldsDisabledForUrls`). Global
> aggressive mode is applied through user profile preferences (Preferences JSON), not through an
> enterprise registry policy. Including an unrecognized key would create a registry entry that
> appears to work but has zero actual effect. This project documents why each exclusion was made,
> not only what was included.

---

<a id="7-lifecycle-commitment-throughout-lifecycle-always-up-to-date"></a>

### 7. ♻️ Lifecycle Commitment: Throughout Lifecycle Always Up-To-Date

> **A privacy hardening tool that falls out of date is not a safeguard — it is a false sense of security.**

Browser policy landscapes change with every major Chromium release. Policy keys get renamed,
deprecated, or superseded. New privacy-relevant controls are introduced. An unmaintained
hardening script drifts into irrelevance — or worse, silently applies stale configurations that
no longer have any effect.

**Brave Omega is built around a lifecycle-first commitment:**

- **Version-Agnostic Runtime** — V3 detects the installed Brave + Chromium versions at runtime;
  detection never blocks execution and no release pins a browser version. This is a runtime
  property, not a guarantee that every policy is still honored by every future browser build.

- **Policy Review on Every Brave Stable Release** — When Brave ships a new stable version,
  the ADMX template package is reviewed against the previous version. New policies are
  evaluated, deprecated ones are removed, and changed behavior is documented.

- **Breaking Change Notices** — Any removed or renamed policy key is documented in the
  changelog with a migration note. Users upgrading Brave versions will know exactly what
  changed and why.

- **Community-Driven Currency** — Version mismatches, newly deprecated keys, and
  newly available policies identified by contributors are reviewed and merged promptly.

- **Stable, Beta, and Nightly Coverage** — Brave Stable, Beta, and Nightly all share the
  Windows enterprise policy root, and the script detects every installed channel and applies
  user-level preferences to each channel's own data root. Policy definitions are reviewed
  against the Brave Stable ADMX package; a Beta or Nightly build may surface a policy before
  that review reaches it, and the script never blocks on a version mismatch.

---

### 8. Version Compatibility Matrix

| Brave Omega | Brave Version | Chromium | Windows | Status |
|-------------|---------------|----------|---------|--------|
| **v3.6.0.0** *(current)* | all | all | 11 26H2 | ✅ Active |
| **v3.5.0.1** | all | all | 11 26H2 | 📦 Previous |
| **v3.5.0.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.4.1.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.4.0.1** | all | all | 11 26H2 | 📦 Previous |
| **v3.4.0.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.3.0.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.2.0.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.1.0.7** | all | all | 11 26H2 | 📦 Previous |
| **v3.1.0.1** | all | all | 11 26H2 | 📦 Previous |
| **v3.1.0.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.0.2.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.0.1.0** | all | all | 11 26H2 | 📦 Previous |
| **v3.0.0.0** | all | all | 11 26H2 | 📦 Previous |
| v2.8.1.1 | 1.96.59 | 154 | 11 25H2 | 📦 Previous |
| v2.8.0.0 | 1.95.104 | 153 | 11 25H2 | 📦 Previous |
| v2.7.3.0 | 1.95.104 | 153 | 11 25H2 | 📦 Previous |
| v2.7.2.0 | 1.95.102 | 153 | 11 25H2 | 📦 Previous |
| v2.7.1.0 | 1.95.101 | 153 | 11 25H2 | 📦 Previous |
| v2.7.0.0 | 1.94.121 | 152 | 11 25H2 | 📦 Previous |
| **v2.6.2.0** | 1.94.121 | 152 | 11 25H2 | 📦 Previous |
| **v2.6.1.1** | 1.94.117 | 152 | 11 25H2 | 📦 Previous |
| **v2.6.1.0** | 1.94.117 | 152 | 11 25H2 | 📦 Previous |
| **v2.6.0.0** | 1.94.117 | 152 | 11 25H2 | 📦 Previous |
| **v2.5.5.4** | 1.94.117 | 152 | 11 25H2 | 📦 Previous |
| **v2.5.5.3** | 1.93.138 | 151 | 11 25H2 | 📦 Previous |
| **v2.5.5.2** | 1.93.136 | 151 | 11 25H2 | 📦 Previous |
| **v2.5.5.1** | 1.93.129 | 151 | 11 25H2 | 📦 Previous |
| **v2.5.5.0** | 1.93.129 | 151 | 11 25H2 | 📦 Previous |
| **v2.5.3.0** | 1.93.129 | 151 | 11 25H2 | 📦 Previous |
| **v2.5.2.1** | 1.93.129 | 151 | 11 25H2 | 📦 Previous |
| **v2.5.2.0** | 1.92.144 | 150 | 11 25H2 | 📦 Previous |
| **v2.5.1.0** | 1.92.143 | 150 | 11 25H2 | 📦 Previous |
| **v2.5.0.0** | 1.92.141 | 150 | 11 25H2 | 📦 Previous |
| **v2.4.2.0** | 1.92.141 | 150 | 11 25H2 | 📦 Previous |
| **v2.4.1.0** | 1.92.139 | 150 | 11 25H2 | 📦 Previous |
| **v2.3.1.0** | 1.92.139 | 150 | 11 25H2 | 📦 Previous |
| **v2.2.1.0** | 1.92.134 | 150 | 11 25H2 | 📦 Previous |
| **v2.2.0.2** | 1.92.134 | 150 | 11 25H2 | 📦 Previous |
| **v2.2.0.1** | 1.92.134 | 150 | 11 25H2 | 📦 Previous |
| **v2.2.0** | 1.92.134 | 150 | 11 25H2 | 📦 Previous |
| **v2.1.6** | 1.92.134 | 150 | 11 25H2 | 📦 Previous |
| **v2.1.5** | 1.92.134 | 150 | 11 25H2 | 📦 Previous |
| **v2.1.4** | 1.91.180 | 149 | 11 25H2 | 📦 Previous |
| **v2.1.3** | 1.91.178 | 149 | 11 25H2 | 📦 Previous |
| v2.1.2 | 1.91.175 | 149 | 11 25H2 | 📦 Previous |
| v2.1.1 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v2.1 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v2.0 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.2.2 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.2.1 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.2 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.1 | 1.91.168 | 149 | 11 25H2 | 📦 Previous |
| v1.1.1 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.0 | 1.91.168 | 149 | 11 25H2 | 🔒 Archived |

> [!TIP]
> **Before running:** Verify your installed Brave version against the matrix above.
> If a newer Brave version has been released, check the [Releases](https://github.com/bayraktarozcan/Brave-Omega-Project/releases) page
> for a corresponding updated Brave Omega release before running an older script version.
> When in doubt, update Brave to the latest build of your channel first.

---

### 9. Policy Reference

> Brave Omega offers **5 hardening levels** with **247 enterprise policies** total. The policy reference below is organized by registry hive and level.

#### 9.1 HKCU — User-Level Preferences (All Levels)

| Registry Key | Hive | Value | Type | Effect |
|--------------|------|-------|------|--------|
| `UsageStatsInSample` | HKCU | `0` | DWord | Disables browser-level usage statistics sampling |
| `ChromeVariations` | HKCU | `1` | DWord | Restricts Chromium to critical field trials only |
| `usagestats` *(per GUID)* | HKCU | `0` | DWord | Disables Omaha updater telemetry per application GUID |

#### 9.2 Brave Only Level — Brave-Specific Policies (22)

| Registry Key | Value | Type | Effect |
|--------------|-------|------|--------|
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

#### 9.3 Essential Level — Recommended Daily Use: Performance and Basic Privacy (68 Additional)

The recommended daily-use tier combines everyday browsing performance with basic privacy. It keeps telemetry, background pings, leaky features, and unapproved media capture off while allowing microphone, camera, screen capture, and notifications only for the listed origins, and leaves `NetworkPredictionOptions` unset, so DNS prefetching, pre-connection, and prerendering remain available and the user can still change them in browser settings. **Conscious tradeoff:** Essential does not enforce `NetworkPredictionOptions=2`; that network-prediction privacy is traded for browsing responsiveness. Balanced and every higher tier enforce `NetworkPredictionOptions=2` and close this gap.

| Registry Key | Value | Type | Effect |
|--------------|-------|------|--------|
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
| `NotificationsAllowedForUrls` | `@("https://mail.google.com", "https://outlook.live.com", "https://outlook.office.com", "https://mail.proton.me", "https://mail.yahoo.com", "https://www.icloud.com", "https://app.fastmail.com", "https://mail.zoho.com", "https://web.whatsapp.com")` | MultiString | Allows notifications for listed mail, chat, and meeting origins while every other origin stays blocked |
| `AudioCaptureAllowedUrls` | `@("https://chatgpt.com", "https://claude.ai", "https://gemini.google.com", "https://chat.mistral.ai", "https://duck.ai", "https://lumo.proton.me", "https://www.perplexity.ai", "https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Allows microphone access for listed AI assistant and meeting origins while every other origin stays blocked |
| `WebRtcEventLogCollectionAllowed` | `0` | DWord | WebRTC event logs to Google |
| `WebRtcTextLogCollectionAllowed` | `0` | DWord | WebRTC text logs to Google |
| `AudioCaptureAllowed` | `0` | DWord | Microphone access |
| `VideoCaptureAllowed` | `0` | DWord | Camera access |
| `VideoCaptureAllowedUrls` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Allows camera access for listed meeting origins while every other origin stays blocked |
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
| `ScreenCaptureAllowedByOrigins` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Allows screen capture for listed meeting origins while every other origin stays blocked |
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

#### 9.4 Balanced Level — Essential + Security Baseline (54 Additional)

Adds the security baseline and takes over `NetworkPredictionOptions=2`, which forbids DNS prefetching, TCP/SSL pre-connection, and page prerendering on any network connection. This is the first tier that enforces the network-prediction privacy Essential leaves user-controlled.

| Registry Key | Value | Type | Effect |
|--------------|-------|------|--------|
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
| `BuiltInDnsClientEnabled` | `1` | DWord | Enables the built-in DNS client; inherited by higher tiers |

#### 9.5 Advanced Level — Balanced + Enhanced Privacy (76 Additional, 5 Overrides)

| Registry Key | Value | Type | Effect |
|--------------|-------|------|--------|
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

#### 9.6 Strict Level — Advanced + Maximum Privacy (32 New Policies, 9 Overrides)

| Registry Key | Value | Type | Effect |
|--------------|-------|------|--------|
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

---

### 10. Project Structure

Paths marked **required at runtime** are read by `BraveOmega.ps1` on every run;
copy the whole folder, not the single script.

```text
BRAVE OMEGA PROJECT/
│
├── .editorconfig                          Editor rules
├── .gitattributes                         Line-ending rules
├── .gitignore                             Git exclusion rules
├── .gitlab-ci.yml                         Second CI gate (GitLab)
├── .opencode/                             Agent runtime configuration
├── .github/
│   ├── ISSUE_TEMPLATE/                    Bug and feature request forms
│   ├── dependabot.yml                     Dependency update schedule
│   ├── linters/                           Shared markdownlint / yamllint config
│   └── workflows/                         CI/CD workflows (14 files)
├── ADMX/
│   ├── ADMX-Validate.ps1                  Policy cross-reference validator
│   ├── Brave.admx                         Brave ADMX policy template
│   └── Brave.adml                         ADML language resources
├── Brave-Omega/
│   ├── BraveOmega.ps1                     The single bilingual script (EN/TR)
│   ├── BraveOmega.bat                     Double-click launcher (Windows)
│   ├── config.json                        ** required at runtime ** level order + registry targets
│   ├── Profiles/                          ** required at runtime ** policy data layer
│   │   ├── BraveOnly.json                 Tier 1 policies
│   │   ├── Essential.json                 Tier 2 delta
│   │   ├── Balanced.json                  Tier 3 delta
│   │   ├── Advanced.json                  Tier 4 delta
│   │   └── Strict.json                    Tier 5 delta
│   └── Docs/
│       └── Policy-Catalog.md              Policy catalog (EN + TR)
├── Enterprise/
│   ├── levels.json                        Tier metadata for deployment
│   ├── BraveOnly.reg … Strict.reg         Per-tier registry packages
├── Scripts/
│   ├── Invoke-CI.ps1                      Local conformance gate (9 checks)
│   ├── Invoke-FreshGate.ps1               Fresh-clone gate (reachable-only clone)
│   ├── Deploy-Brave-Omega.ps1             Deployment entry point
│   ├── Detect-Brave-Omega.ps1             Installed-state detection
│   ├── Export-PolicyCatalog.ps1           Regenerates the policy catalog
│   ├── Verify-Mirror-Sync.ps1             Bilingual mirror structure check
│   ├── Wiki-Sync.ps1                      Wiki projection sync
│   ├── Release.ps1                        Release automation
│   └── Mojibake-Scan.py                   Character-integrity scanner
├── Tests/                                 Pester suite (latest release; 57 test files + 2 helpers)
├── Wiki/                                  Wiki source of truth (15 pages)
├── index.html                             Landing page (GitHub Pages)
├── AGENTS.md                              Agent and contributor rules
├── README.md                              Documentation (EN + TR)
├── CHANGELOG.md                           Changelog (EN + TR)
├── CONTRIBUTING.md                        Contributing guide (EN + TR)
├── CODE_OF_CONDUCT.md                     Code of conduct
├── SECURITY.md                            Security policy (EN + TR)
├── PRIVACY.md                             Privacy statement
├── SUPPORT.md                             Support channels
├── RELEASE-NOTE-TEMPLATE.md               Release note skeleton
├── CODEOWNERS                             Code ownership
├── LICENSE                                MIT
└── NOTICE                                 Third-party attribution
```

---

### 11. Security & Safety

> [!WARNING]
> This script modifies the Windows Registry and **requires Administrator privileges**.
> Always read and understand the source code before executing any PowerShell script as
> Administrator. Never run untrusted scripts with elevated privileges.

| Concern | How Brave Omega Addresses It |
|---------|------------------------------|
| **Unauthorized changes** | Full source is open for review. No obfuscation. No external network calls. No executables. |
| **Unrecoverable state** | Automatic time-stamped `.reg` backup before any HKLM writes. Restore with `reg import`. |
| **Partial application** | Per-operation try-catch with individual success/failure counters. You know exactly what was applied. |
| **Browser data loss** | Brave process detection with explicit continue/cancel prompt before any changes are made. |
| **Repeated execution** | Idempotent registry writes (`New-Item* -Force` internally). Running multiple times produces no side effects. |

---

### 12. Troubleshooting

> [!NOTE]
> Brave Omega V3 detects the installed Brave + Chromium version at runtime and does not block
> on a version mismatch. Policy validity is reviewed on every stable release; a new browser
> build is not behaviourally verified until that review is done, so absolute compatibility is
> not guaranteed.

| Symptom | Likely Cause | Resolution |
|---------|-------------|------------|
| Script exits with "CRITICAL ERROR" immediately | Not running as Administrator | Right-click PowerShell → **Run as Administrator** |
| `brave://policy` shows no policies after running | Brave was not restarted | Close all Brave windows and reopen |
| `[ERROR]` lines appear in script output | HKLM path permission issue | Confirm Administrator mode; re-run the script |
| Brave appears to overwrite HKCU preferences | Brave was open during execution | Close Brave first; re-run the script |
| A policy key shows "Unknown" in `brave://policy` | Brave/Chromium version mismatch | Verify installed Brave version matches the compatibility matrix |
| `reg export` fails during backup step | Pre-existing HKLM path has restricted permissions | Run `regedit` to inspect the path; check ACL entries |

---

### 13. Roadmap

- [x] **Multi-tier hardening system** — Brave Only / Essential / Balanced / Strict levels with cumulative inheritance (v2.0)
- [x] **Multi-type registry engine** — DWord, String, MultiString, ExpandString type-aware dispatching (v2.0)
- [x] **`-Level` parameter** — silent/automated deployment without interactive menu (v2.0)
- [x] **SECURITY.md** — comprehensive security policy with vulnerability disclosure process (v2.0)
- [x] **177 total policies** — expanded from 17 to 150 across 5 levels (v2.0–v2.5.0.0), reduced to 149 in v3.1.0.3, to 148 in v3.1.0.7, and raised to 177 in v3.3.0.0 (AI, Cast, Legacy Browser Support and WebRTC lockdown). Shipped as v3.3.0.0.
- [x] **v2.2.1.0 — Policy Expansion** — 12 new Chromium security/data policies added across Essential and Balanced levels (v2.2.1.0)
- [x] **v2.3.0.0 — Phase 8 Expansion** — 19 new enterprise policies added across all 5 levels: Safe Browsing protection, extension lockdown (block all + forcelist), Incognito disable, developer tools disable, proxy configuration, printing disable, and more
- [x] **5-tier hardening model** — Advanced level added between Balanced and Strict (v2.2.0)
- [x] **Automated Brave version detection** — warn if installed version differs from validated target (v2.1)
- [x] **Dry-run mode** via `-WhatIf` parameter — preview all changes without writing to registry (v2.1)
- [x] **Reset/uninstall mode** via `-Reset` parameter — remove all applied policies cleanly (v2.1)
- [x] **CONTRIBUTING.md** and GitHub issue templates (v2.1)
- [x] **GitHub Actions ADMX validation pipeline** — weekly automated policy diff validation (v2.1)
- [x] **Quality & Test Infrastructure** — 483 Pester tests (57 test files + 2 helpers), PSScriptAnalyzer, policy integrity CI, platform matrix (Ubuntu + Windows), version-check workflow
- [ ] Additional language editions (community contributions welcome — see CONTRIBUTING.md)
- [ ] Per-policy override support — explicitly include/exclude individual policies from any level
- [ ] PowerShell help system (`Get-Help BraveOmega.ps1 -Detailed`)
- [ ] Signed releases with SHA-256 checksums

---

### 14. Contributing

Contributions are welcome. See [`CONTRIBUTING.md`](CONTRIBUTING.md) for the full
contributing guide, including:

- Code of conduct
- Priority areas (version bumps, new policies, bug fixes, translations)
- Requirements for new policy submissions (must be ADMX-sourced and verified)
- Bug report and feature request templates
- Pull request workflow
- Style guide for PowerShell scripts, Markdown, and HTML
- Security disclosure process

---

### 15. License

This project is released under the **MIT License**.  
See [LICENSE](LICENSE) for full terms.

---

### 16. Disclaimer

Brave Omega is an independent community project and is **not affiliated with, endorsed by, or
officially connected to Brave Software, Inc.** in any way. The Brave name and logo are
registered trademarks of Brave Software, Inc.

All registry modifications are performed at the user's own risk. The project authors accept no
responsibility for system instability, policy conflicts, data loss, or unintended behavior
resulting from the use of this project. Always verify backups, test in a non-production
environment first, and review the source code before executing in any managed or enterprise setting.

---

### 17. Project Governance

Every root document is reachable from here; a document nobody links to does not exist.

| Document | Purpose |
|----------|---------|
| [README.md](README.md) | This page - overview, usage and compatibility |
| [CHANGELOG.md](CHANGELOG.md) | The single canonical version log, newest first |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Contribution process and the bilingual documentation pattern |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Expected behavior in the project community |
| [SECURITY.md](SECURITY.md) | How to report a vulnerability or a leaked secret |
| [PRIVACY.md](PRIVACY.md) | What the script collects, stores and transmits - the answer is nothing |
| [SUPPORT.md](SUPPORT.md) | Where to ask questions and how to report an issue |
| [LICENSE](LICENSE) | MIT License terms |
| [NOTICE](NOTICE) | Third-party attribution |
| [RELEASE-NOTE-TEMPLATE.md](RELEASE-NOTE-TEMPLATE.md) | Structure every release note follows |
| [CODEOWNERS](CODEOWNERS) | Who reviews which path |
| [LOW-GLOW-DESIGN-CORE.md](LOW-GLOW-DESIGN-CORE.md) | Human- and planet-centred design principles behind the low-glow UI |

---

### 18. Linux Support

The same hardening on Linux, for Brave and Chromium. Policies are rendered
from the tagged data layer (`Brave-Omega/Profiles/*.json` +
`Brave-Omega/Browsers/*.json`) into managed JSON and installed by
`Brave-Omega/Install-OmegaLinux.sh`, which requires root and `python3`:

```sh
sudo Brave-Omega/Install-OmegaLinux.sh --browser brave --tier Balanced --dry-run
sudo Brave-Omega/Install-OmegaLinux.sh --browser brave --tier Balanced
```

The installer writes `/etc/<browser>/policies/managed/brave-omega.json`
(`root:root`, `0644`) and never touches user profiles. Only `managed/`
mandatory policies are covered; verify at `brave://policy` (or
`chrome://policy`) and reload policies if the browser is open.

---

<a id="-türkçe-belgelendirme"></a>

## TR Türkçe Belgelendirme

### İçindekiler

1. [Brave Omega Nedir?](#1-brave-omega-nedir)
2. [Brave Omega Neden Var?](#2-brave-omega-neden-var)
3. [Temel Özellikler](#3-temel-özellikler)
4. [Ön Gereksinimler](#4-ön-gereksinimler)
5. [Hızlı Başlangıç](#5-hızlı-başlangıç)
6. [Nasıl Çalışır?](#6-nasıl-çalışır)
7. [♻️ Yaşam Döngüsü Taahhüdü](#7-yaşam-döngüsü-taahhüdü-yaşam-döngüsü-boyunca-her-daim-güncel)
8. [Sürüm Uyumluluk Matrisi](#8-sürüm-uyumluluk-matrisi)
9. [Politika Başvuru Tablosu](#9-politika-başvuru-tablosu)
10. [Proje Yapısı](#10-proje-yapısı)
11. [Güvenlik ve Emniyet](#11-güvenlik-ve-emniyet)
12. [Sorun Giderme](#12-sorun-giderme)
13. [Yol Haritası](#13-yol-haritası)
14. [Katkıda Bulunma](#14-katkıda-bulunma)
15. [Lisans](#15-lisans)
16. [Sorumluluk Reddi](#16-sorumluluk-reddi)
17. [Proje Yönetişimi](#17-proje-yönetişimi)
18. [Linux Desteği](#18-linux-desteği)

---

### 1. Brave Omega Nedir?

Brave Omega, [Brave Browser](https://brave.com)'ı **resmî kurumsal politika kanalları**
aracılığıyla sıkılaştıran açık kaynaklı bir PowerShell özdevim projesidir. Windows Kayıt
Defteri Grup İlkesi mimarisi ve Brave'in resmî ADMX politika çerçevesi kullanılarak; veri
aktarımı (telemetri), analiz hizmetleri, arka plan pingleri, tümleşik para kazanma bileşenleri
ve gizliliği aşındıran diğer özellikler sistematik biçimde devre dışı bırakılır. Tarayıcının iç
yapısına hiç dokunulmaz; herhangi bir üçüncü taraf araç gerekmez.

Brave Omega **beş katmanlı bir sıkılaştırma modeli** sunar — Brave Yalnız (22 politika),
Temel ⭐ (90), Dengeli (144), Gelişmiş (215) ve Katı (247) — kullanıcılara gizlilik duruşları üzerinde hassas kontrol
sağlar. Seviyeler kümülatiftir: her katman bir öncekinin tüm politikalarını içerir.

> **Tek betik. İki dil. Sıfır maliyet.**
>
> `BraveOmega.ps1` — Tek birleşik iki dilli betik. İlk açılışta
> `Press 1 for English / Türkçe için 2'ye basın` diye sorar; `-Language EN|TR`
> ile dil sabitlenebilir. Tek dosya, iki dil, 247 politikanın tamamı.

---

### 2. Brave Omega Neden Var?

Kurumsal düzeyde tarayıcı gizlilik sıkılaştırması iki şeyden birini gerektirir: ADMX politika
çerçeveleri ve kayıt defteri mimarisine derin teknik hâkimiyet ya da pahalı bir ücretli ürün
aboneliği. Brave Omega her iki kısıtlamayı da ortadan kaldırır.

**Ciddi, kayıt defteri düzeyinde zorunlu kılınan tarayıcı gizlilik sıkılaştırması için
gereken her şey, ücretsiz ve açık kaynaklı Brave Browser içinde zaten mevcuttur.** Zorunlu
kılma mimarisi Brave'in resmî ADMX şablonlarında hazır durumdadır. Düzenek, Windows Kayıt
Defteri Grup İlkesi içine yerleşik şekilde çalışır. Bilgi resmî belgelendirmede açıktır. Tek
eksik olan; bu bileşenler arasında doğrulanmış, otomatize edilmiş ve iyi belgelenmiş bir köprüydü.

Brave Omega o köprüyü inşa eder — ve tarayıcının yaşam döngüsü boyunca güncel tutar.

---

### 3. Temel Özellikler

| Özellik | Açıklama |
|---------|----------|
| 🔒 **Beş Katmanlı Gizlilik Modeli** | Sıkılaştırma seviyenizi seçin: **Brave Yalnız** (22 politika), **Temel ⭐** (90), **Dengeli** (144), **Gelişmiş** (215) veya **Katı** (247) |
| 🌐 **Çoklu Tür Kayıt Defteri Motoru** | DWord, String, MultiString ve ExpandString kayıt türlerini otomatik dağıtır — MultiString için .NET API (`[Microsoft.Win32.Registry]`) kullanılır (PowerShell'de `REG_MULTI_SZ` cmdlet'i yoktur), ExpandString ise `REG_EXPAND_SZ` olarak yazılır; böylece `%USERPROFILE%` gibi ortam değişkenleri genişletilir |
| 📋 **ADMX Doğrulamalı İlkeler** | Her politika girişi Brave'in resmî ADMX şablonları ve Chromium politika belgelendirmesi ile doğrulanmıştır |
| 🔄 **Kararsız Olmayan Çalışma** | Betiği istediğiniz kadar çalıştırın — her seferinde aynı güvenli, tutarlı sonuç |
| 💾 **Otomatik Yedekleme** | Değişikliklerden önce HKLM politika kovası ve HKCU Brave kökü için zaman damgalı `.reg` yedekleri (`$env:TEMP\BravePolicyBackup\` konumunda saklanır) |
| 🔁 **Tek Komutla Geri Alma** | Tek komutla tam eski duruma dönüş: `reg import "<yedek_dosyası.reg>"` |
| 🛡️ **Brave Süreç Koruyucusu** | Değişiklik uygulanmadan önce çalışan Brave örnekleri tespit edilip kullanıcıya karar sunulur |
| 🔍 **Sürüm Denetimi** | Kurulu her Brave kanalını (Stable, Beta, Nightly) algılar ve sürümünü bildirir; uyuşmazlıkta asla engellemez |
| 👁️ **Kuru Çalıştırma Kipi** | `-WhatIf` parametresi kayıt defterine yazmadan tüm değişiklikleri önizler — her iç içe fonksiyona yayılarak tam sadakat sağlar |
| 🧹 **Temiz Kaldırma** | `-Sıfırla` parametresi uygulanan tüm Brave Omega politikalarını HKLM, HKCU ve Omaha GUID'lerinden kaldırır |
| 🎯 **Dinamik Omaha GUID Keşfi** | Kayıt defterini regex ile tarayarak Omaha güncelleyici GUID'lerini bulur — sabit kodlanmış ID yok, sürüm değişikliklerine karşı dayanıklı |
| 🔄 **CI/CD Doğrulaması** | GitHub Actions ardışık düzeni, politika tanımlarını haftalık olarak resmî ADMX şablonlarına karşı doğrular |
| 📊 **Yürütme Özeti** | Tür bazında başarı/hata sayaçları ile şeffaf raporlama; çıkış kodu 0 (başarı) / 1 (hata) ile CI/CD entegrasyonu |
| 🌍 **İki Dilli** | Birebir işlevselliğe sahip Türkçe ve İngilizce sürümler |
| 🧹 **Terminal Kodlama Sağlamlaştırması** | `[Console]::Input/OutputEncoding` başlangıçta UTF-8'e ayarlanır — Türkçe karakter bozulmasını önler, temiz metin çıktısı sağlar |

---

### 4. Ön Gereksinimler

| Gereksinim | Ayrıntı |
|------------|---------|
| **İşletim Sistemi** | Windows 11 26H2 (gerekli derleme: 26300.9550) |
| **Tarayıcı** | **Brave Browser — Stable, Beta veya Nightly** (bkz. [brave.com/download](https://brave.com/download)) |
| **PowerShell** | 5.1+ (Windows 11 ile birlikte gelir — ek kurulum gerekmez; PowerShell 7+ önerilir) |
| **Ayrıcalık** | Yönetici olarak çalıştır (HKLM kayıt defteri yazma işlemi için zorunlu) |
| **Çalıştırma İlkesi** | `Bypass` (yalnızca oturum bazında — bkz. Hızlı Başlangıç) |

> [!IMPORTANT]
> **Brave Stable, Beta ve Nightly kanallarının tümü desteklenir.**
> Üç kanal da Windows kurumsal politika kökünü paylaşır ve Brave Omega kullanıcı düzeyi
> tercihleri kurulu her kanalın kendi veri köküne uygular. Brave'in kurumsal politika yapısı her
> Chromium güncellemesiyle birlikte gelişir ve politika tanımları Brave Stable ADMX paketine göre
> gözden geçirilir; bu nedenle Beta veya Nightly derlemesi bir politikayı bu gözden geçirme ona
> ulaşmadan önce sunabilir. Güncel olmayan bir derlemede betiği çalıştırmak yine de tanınmayan
> politika anahtarlarına, kayıt defteri türü uyuşmazlıklarına veya eksik özelliklere yol açabilir.
> Devam etmeden önce derlemenizi `brave://version` adresinde kontrol edin ve
> [Sürüm Uyumluluk Matrisi](#8-sürüm-uyumluluk-matrisi) ile karşılaştırın.

---

### 5. Hızlı Başlangıç

**Önerilen başlangıç (Windows):** `Brave-Omega` klasörünü açıp `BraveOmega.bat` dosyasına çift tıklayın — kod yazmaya gerek yok. UAC üzerinden yönetici onayı ister, betiği aynı oturumluk çalıştırma ilkesiyle çalıştırır ve tüm argümanları iletir (`BraveOmega.bat -Language TR -Level Temel -WhatIf`).

**Veya komut satırından çalıştırın:**

**Adım 1 — PowerShell'i Yönetici olarak aç**
PowerShell simgesine sağ tıkla → **Yönetici olarak çalıştır**

**Adım 2 — Proje klasörüne geç**
```powershell
cd "$env:USERPROFILE\Downloads\Brave-Omega"
```

**Adım 3 — Geçici bypass ile betiği çalıştır**

*Etkileşimli mod (önce dili, sonra tarayıcıyı, sonra seviyeyi seçersiniz):*
```powershell
# Tek iki dilli betik — sorar: Press 1 for English / Türkçe için 2'ye basın
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1"

# ...veya dili önden sabitleyin (soru sorulmaz):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN
```

*Sessiz/otomatik mod (seviyeyi doğrudan belirtin):*
```powershell
# Temel (Önerilen) seviyeyi uygula:
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR -Level Temel

# Brave yerine Chrome'u hedefle (Brave'e özgü politikalar atlanır):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR -Browser Chrome -Level Temel

# İngilizce: en katı seviye:
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN -Level Strict
```

*Önizleme kipi (kayıt defterine yazmadan tüm değişiklikleri göster):*
```powershell
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR -Level Temel -WhatIf
```

*Sıfırlama (uygulanan tüm politikaları kaldır):*
```powershell
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR -Reset
```

*Brave Sync'i Katı kademesinde bile açık tut (yer işareti/ayar senkronu kullanılabilir kalır):*
```powershell
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR -Level Katı -SenkronizasyonaIzinVer
```

> [!NOTE]
> Brave Sync varsayılan olarak Brave Yalnız, Temel, Dengeli ve Gelişmiş kademelerinde **açıktır**.
> Yalnızca **Katı** kademesi sync'i kapatır (`BrowserSignin=0` + `SyncDisabled=1`).
> Katı kademesinde `-SenkronizasyonaIzinVer` (`-AllowSync` ile aynı; her girişte geçerli)
> parametresini ekleyerek `BrowserSignin` ve `SyncDisabled` politikalarını uygulanan kümeden
> çıkarır ve önceden yazılmış değerleri temizlersiniz — diğer tüm sıkılaştırmalar etkin kalır.

| Parametre Değeri (TR) | Parametre Değeri (EN) | Seviye | Politika |
|----------------------|----------------------|--------|----------|
| `-Level "Brave Yalnız"` | `-Level BraveOnly` | Brave Yalnız | 22 |
| `-Level Temel` | `-Level Essential` | Temel ⭐ | 90 |
| `-Level Dengeli` | `-Level Balanced` | Dengeli | 144 |
| `-Level Gelişmiş` | `-Level Advanced` | Gelişmiş | 215 |
| `-Level Katı` | `-Level Strict` | Katı | 247 |

> `-ExecutionPolicy Bypass` bayrağı yalnızca bu tek komut için geçerlidir. Kalıcı bir çalıştırma ilkesi değişikliği yapılmaz — pencereyi kapatın, her şey sıfırlanır.

**Adım 4 — Brave'i yeniden başlat**
Tüm Brave pencerelerini tamamen kapat ve yeniden aç. Değişiklikler bir sonraki açılışta hemen devreye girer.

**Adım 5 — Doğrula**
Tüm kurumsal ilkelerin doğru biçimde etkin olduğunu onaylamak için Brave'de `brave://policy` adresine git.

---

### 6. Nasıl Çalışır?

#### 6.1 Mimari — Beş Katmanlı Zorunlu Kılma Modeli

Brave Omega iki **altyapı katmanında** (HKLM ilkeleri + HKCU yedekleri) çalışır ve
kaç politikanın uygulanacağını belirleyen **beş sıkılaştırma seviyesi** sunar.

##### Altyapı Katmanları

```text
┌─────────────────────────────────────────────────────────────┐
│  KATMAN 1 — HKCU (Kullanıcı Tercihi Katmanı)              │
│  HKCU:\Software\BraveSoftware\Brave-Browser                 │
│  HKCU:\Software\BraveSoftware\Brave-Browser-Beta            │
│  HKCU:\Software\BraveSoftware\Brave-Browser-Nightly         │
│  ↳  UsageStatsInSample = 0 (kurulu her kanal)               │
│     Chromium kullanıcı düzeyi veri aktarımı kapatıldı.     │
│     Politika yayılma gecikmelerinde yedek güvence sağlar.  │
├─────────────────────────────────────────────────────────────┤
│  KATMAN 2 — HKLM (Kurumsal İlke Katmanı / ADMX)           │
│  HKLM:\SOFTWARE\Policies\BraveSoftware\Brave                │
│  ↳  23–247 ADMX doğrulamalı kurumsal ilke (seviye bazlı).  │
│     Tarayıcı Ayarlar arayüzünde gri/kilitli görünür.      │
│     Kullanıcı etkileşimiyle değiştirilemez.               │
├─────────────────────────────────────────────────────────────┤
│  KATMAN 3 — Omaha Güncelleyici GUID Katmanı               │
│  HKCU:\Software\BraveSoftware\Update\ClientState\{GUID}     │
│  ↳  Her uygulama GUID'i için usagestats = 0               │
│     Güncelleme altyapısının kendi veri aktarımını,        │
│     tarayıcı düzeyi ilkelerden bağımsız olarak kapatır.   │
└─────────────────────────────────────────────────────────────┘
```

##### Sıkılaştırma Seviyeleri

| Seviye | Toplam Politika | Brave Kaynaklı | Chromium Kaynaklı | Kullanım Etkisi |
|--------|----------------|----------------|-------------------|-----------------|
| **Brave Yalnız** | 22 | 22 | 0 | Yok |
| **Temel ⭐** | 90 | 24 | 66 | Düşük |
| **Dengeli** | 144 | 28 | 116 | Düşük |
| **Gelişmiş** | 215 | 28 | 187 | Düşük |
| **Katı** | 247 | 29 | 218 | Yüksek |

#### 6.2 Politika Kaynakları ve Yöntem

> **Temel ilke: Sıfır gayri resmî veya spekülatif kayıt defteri değişikliği.**

Bu projede uygulanan her politika, aşağıdaki yetkili kaynaklardan birine izlenebilir.
Hiçbir şey tahmine dayalı değildir. Bir politika resmî belgelendirme aracılığıyla
doğrulanamıyorsa dışarıda bırakılır — neden dışarıda bırakıldığına dair belgelenmiş
açıklamasıyla birlikte.

| Kaynak | Kapsanan Politikalar |
|--------|---------------------|
| **Brave Resmî ADMX Şablon Paketi** (`policy_templates.zip`) | `BraveRewardsDisabled`, `BraveWalletDisabled`, `BraveVPNDisabled`, `BraveAIChatEnabled`, `BraveStatsPingEnabled` |
| **Chromium Kurumsal Politika Belgelendirmesi** | `MetricsReportingEnabled`, `SafeBrowsingProtectionLevel` |
| **Google Omaha Güncelleyici Mimarisi** | `usagestats` (GUID başına, HKCU güncelleme katmanında) |
| **Chromium Tercihler Şeması** | `UsageStatsInSample` (HKCU kullanıcı tercihi) |

> [!NOTE]
> **`BraveShieldsDefault` kasıtlı olarak dışarıda bırakıldı.** Bazı topluluk kılavuzlarında
> yer almasına rağmen bu politika adı Brave'in resmî ADMX şablonlarında bulunmamaktadır.
> Brave, kalkanları URL bazlı politikalarla (`BraveShieldsEnabledForUrls`,
> `BraveShieldsDisabledForUrls`) yönetir. Genel saldırgan mod, kurumsal kayıt defteri
> politikası değil; kullanıcı profil tercihleri (Preferences JSON) aracılığıyla uygulanır.
> Tanınmayan bir anahtar eklemek; gerçekte hiçbir etkisi olmayan ama çalışıyormuş gibi
> görünen bir kayıt defteri kaydı bırakırdı. Bu proje, nelerin dahil edildiğini değil,
> aynı zamanda nelerin ve neden dışarıda bırakıldığını da belgeler.

---

<a id="7-yaşam-döngüsü-taahhüdü-yaşam-döngüsü-boyunca-her-daim-güncel"></a>

### 7. ♻️ Yaşam Döngüsü Taahhüdü: Yaşam Döngüsü Boyunca Her Daim Güncel

> **Güncelliğini yitiren bir gizlilik sıkılaştırma aracı, güvenlik güvencesi değil — yanlış bir güvenlik duygusudur.**

Tarayıcı politika yapıları her büyük Chromium sürümüyle değişir. Politika anahtarları
yeniden adlandırılır, kullanımdan kaldırılır ya da yenileriyle değiştirilir. Yeni gizlilikle
ilgili denetimler tanıtılır. Bakımsız bir sıkılaştırma betiği zamanla anlamsızlaşır — ya da
daha kötüsü, sessizce artık hiçbir etkisi olmayan eski yapılandırmaları uygulamaya devam eder.

**Brave Omega, yaşam döngüsünü esas alan bir taahhüt üzerine inşa edilmiştir:**

- **Sürüm Bağımsız Çalışma Zamanı** — V3 kurulu Brave + Chromium sürümünü çalışma anında tespit
  eder; algılama hiçbir zaman çalışmayı engellemez ve hiçbir sürüm tarayıcı sürümüne sabitlenmez.
  Bu bir çalışma zamanı özelliğidir; her politikanın gelecekteki her tarayıcı sürümünde geçerli
  olduğu garantisi değildir.

- **Her Brave Kararlı Sürümünde Politika Gözden Geçirmesi** — Brave yeni bir kararlı sürüm
  yayımladığında ADMX şablon paketi önceki sürümle karşılaştırılır. Yeni politikalar
  değerlendirilir, kullanımdan kaldırılanlar kaldırılır, değişen davranışlar belgelenir.

- **Kırıcı Değişiklik Bildirimleri** — Kaldırılan veya yeniden adlandırılan her politika
  anahtarı, geçiş notunun eşliğinde değişiklik günlüğünde belgelenir. Brave sürümlerini
  yükseltecek kullanıcılar tam olarak neyin değiştiğini ve neden değiştiğini öğrenir.

- **Topluluk Güdümlü Güncellik** — Katkıda bulunanlar tarafından tespit edilen sürüm
  uyuşmazlıkları, kullanımdan kalkmış anahtarlar ve yeni kullanılabilir politikalar
  hızla gözden geçirilip dahil edilir.

- **Stable, Beta ve Nightly Kapsamı** — Brave Stable, Beta ve Nightly kanalları Windows
  kurumsal politika kökünü paylaşır; betik kurulu her kanalı tespit eder ve kullanıcı düzeyi
  tercihleri her kanalın kendi veri köküne uygular. Politika tanımları Brave Stable ADMX
  paketine göre gözden geçirilir; Beta veya Nightly derlemesi bir politikayı bu gözden geçirme
  ona ulaşmadan önce sunabilir ve betik hiçbir zaman sürüm uyuşmazlığında durmaz.

---

### 8. Sürüm Uyumluluk Matrisi

| Brave Omega | Brave Sürümü | Chromium | Windows | Durum |
|-------------|--------------|----------|---------|-------|
| **v3.6.0.0** *(güncel)* | tümü | tümü | 11 26H2 | ✅ Etkin |
| **v3.5.0.1** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.5.0.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.4.1.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.4.0.1** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.4.0.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.3.0.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.2.0.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.1.0.7** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.1.0.1** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.1.0.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.0.2.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.0.1.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| **v3.0.0.0** | tümü | tümü | 11 26H2 | 📦 Önceki |
| v2.8.1.1 | 1.96.59 | 154 | 11 25H2 | 📦 Önceki |
| v2.8.0.0 | 1.95.104 | 153 | 11 25H2 | 📦 Önceki |
| v2.7.3.0 | 1.95.104 | 153 | 11 25H2 | 📦 Önceki |
| v2.7.2.0 | 1.95.102 | 153 | 11 25H2 | 📦 Önceki |
| v2.7.1.0 | 1.95.101 | 153 | 11 25H2 | 📦 Önceki |
| v2.7.0.0 | 1.94.121 | 152 | 11 25H2 | 📦 Önceki |
| **v2.6.2.0** | 1.94.121 | 152 | 11 25H2 | 📦 Önceki |
| **v2.6.1.1** | 1.94.117 | 152 | 11 25H2 | 📦 Önceki |
| **v2.6.1.0** | 1.94.117 | 152 | 11 25H2 | 📦 Önceki |
| **v2.6.0.0** | 1.94.117 | 152 | 11 25H2 | 📦 Önceki |
| **v2.5.5.4** | 1.94.117 | 152 | 11 25H2 | 📦 Önceki |
| **v2.5.5.3** | 1.93.138 | 151 | 11 25H2 | 📦 Önceki |
| **v2.5.5.2** | 1.93.136 | 151 | 11 25H2 | 📦 Önceki |
| **v2.5.5.1** | 1.93.129 | 151 | 11 25H2 | 📦 Önceki |
| **v2.5.5.0** | 1.93.129 | 151 | 11 25H2 | 📦 Önceki |
| **v2.5.3.0** | 1.93.129 | 151 | 11 25H2 | 📦 Önceki |
| **v2.5.2.1** | 1.93.129 | 151 | 11 25H2 | 📦 Önceki |
| **v2.5.2.0** | 1.92.144 | 150 | 11 25H2 | 📦 Önceki |
| **v2.5.1.0** | 1.92.143 | 150 | 11 25H2 | 📦 Önceki |
| **v2.5.0.0** | 1.92.141 | 150 | 11 25H2 | 📦 Önceki |
| **v2.4.2.0** | 1.92.141 | 150 | 11 25H2 | 📦 Önceki |
| **v2.4.1.0** | 1.92.139 | 150 | 11 25H2 | 📦 Önceki |
| **v2.3.1.0** | 1.92.139 | 150 | 11 25H2 | 📦 Önceki |
| **v2.2.1.0** | 1.92.134 | 150 | 11 25H2 | 📦 Önceki |
| **v2.2.0.2** | 1.92.134 | 150 | 11 25H2 | 📦 Önceki |
| **v2.2.0.1** | 1.92.134 | 150 | 11 25H2 | 📦 Önceki |
| **v2.2.0** | 1.92.134 | 150 | 11 25H2 | 📦 Önceki |
| **v2.1.6** | 1.92.134 | 150 | 11 25H2 | 📦 Önceki |
| **v2.1.5** | 1.92.134 | 150 | 11 25H2 | 📦 Önceki |
| **v2.1.4** | 1.91.180 | 149 | 11 25H2 | 📦 Önceki |
| **v2.1.3** | 1.91.178 | 149 | 11 25H2 | 📦 Önceki |
| v2.1.2 | 1.91.175 | 149 | 11 25H2 | 📦 Önceki |
| v2.1.1 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v2.1 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v2.0 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.2.2 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.2.1 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.2 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.1 | 1.91.168 | 149 | 11 25H2 | 📦 Önceki |
| v1.1.1 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.0 | 1.91.168 | 149 | 11 25H2 | 🔒 Arşivlendi |

> [!TIP]
> **Çalıştırmadan önce:** Yüklü Brave sürümünüzün yukarıdaki matrisle eşleşip eşleşmediğini
> doğrulayın. Daha yeni bir Brave sürümü yayımlandıysa eski bir betik sürümünü çalıştırmadan
> önce [Sürümler](https://github.com/bayraktarozcan/Brave-Omega-Project/releases) sayfasında güncellenmiş bir Brave Omega sürümü olup
> olmadığını kontrol edin. Şüphe durumunda önce Brave'i kendi kanalınızın en güncel derlemesine güncelleyin.

---

### 9. Politika Başvuru Tablosu

> Brave Omega **5 sıkılaştırma seviyesi** ve **247 kurumsal politika** sunmaktadır. Aşağıdaki politika başvuru tablosu kayıt defteri kovanı ve seviyeye göre düzenlenmiştir.

#### 9.1 HKCU — Kullanıcı Düzeyi Tercihleri (Tüm Seviyeler)

| Kayıt Defteri Anahtarı | Kovan | Değer | Tür | Etki |
|------------------------|-------|-------|-----|------|
| `UsageStatsInSample` | HKCU | `0` | DWord | Tarayıcı düzeyi kullanım istatistikleri örneklemesini devre dışı bırakır |
| `ChromeVariations` | HKCU | `1` | DWord | Chromium'u yalnızca kritik alan denemeleriyle sınırlar |
| `usagestats` *(GUID başına)* | HKCU | `0` | DWord | Uygulama GUID tanımlayıcısı başına Omaha güncelleyici veri aktarımını devre dışı bırakır |

#### 9.2 Brave Yalnız Seviyesi — Brave'e Özgü Politikalar (22)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
|------------------------|-------|-----|------|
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

#### 9.3 Temel Seviye — Önerilen Günlük Kullanım: Performans ve Temel Gizlilik (68 Ek)

Önerilen günlük kullanım katmanı, günlük tarama performansını temel gizlilikle birleştirir. Telemetriyi, arka plan ping'lerini, sızdıran özellikleri ve izinsiz medya yakalamayı kapalı tutar; mikrofon, kamera, ekran yakalama ve bildirimlere yalnızca listelenen kaynaklar için izin verir ve `NetworkPredictionOptions` ayarsız kalır, böylece DNS ön getirme, ön bağlantı ve sayfa ön işleme kullanılabilir kalır ve kullanıcı bunları tarayıcı ayarlarından değiştirebilir. **Bilinçli ödün:** Temel, `NetworkPredictionOptions=2` değerini dayatmaz; bu ağ öngörüsü gizliliği günlük tarama akıcılığı lehine bilinçli olarak verilir. Dengeli ve üzeri katmanlar `NetworkPredictionOptions=2` değerini uygular ve bu açığı kapatır.

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
|------------------------|-------|-----|------|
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
| `PasswordProtectionWarningTrigger` | `1` | DWord | Korumalı parolanın izin verilmeyen sitede yeniden kullanılmasını uyarır |
| `NotificationsAllowedForUrls` | `@("https://mail.google.com", "https://outlook.live.com", "https://outlook.office.com", "https://mail.proton.me", "https://mail.yahoo.com", "https://www.icloud.com", "https://app.fastmail.com", "https://mail.zoho.com", "https://web.whatsapp.com")` | MultiString | Listelenen e-posta, sohbet ve toplantı kaynaklarına bildirim izni verir, diğer tüm kaynaklar engelli kalır |
| `AudioCaptureAllowedUrls` | `@("https://chatgpt.com", "https://claude.ai", "https://gemini.google.com", "https://chat.mistral.ai", "https://duck.ai", "https://lumo.proton.me", "https://www.perplexity.ai", "https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Listelenen yapay zeka asistanı ve toplantı kaynaklarına mikrofon erişimi verir, diğer tüm kaynaklar engelli kalır |
| `WebRtcEventLogCollectionAllowed` | `0` | DWord | WebRTC olay günlükleri Google'a |
| `WebRtcTextLogCollectionAllowed` | `0` | DWord | WebRTC metin günlükleri Google'a |
| `AudioCaptureAllowed` | `0` | DWord | Mikrofon erişimi |
| `VideoCaptureAllowed` | `0` | DWord | Kamera erişimi |
| `VideoCaptureAllowedUrls` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Listelenen toplantı kaynaklarına kamera erişimi verir, diğer tüm kaynaklar engelli kalır |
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
| `ScreenCaptureAllowedByOrigins` | `@("https://web.whatsapp.com", "https://teams.microsoft.com", "https://teams.cloud.microsoft", "https://meet.google.com", "https://app.zoom.us", "https://app.zoom.com", "https://web.webex.com")` | MultiString | Listelenen toplantı kaynaklarına ekran yakalama izni verir, diğer tüm kaynaklar engelli kalır |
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

#### 9.4 Dengeli Seviye — Temel + Güvenlik Taban Çizgisi (54 Ek)

Güvenlik taban çizgisini ekler ve `NetworkPredictionOptions=2` değerini devralır; bu değer her ağ bağlantısında DNS ön getirmeyi, TCP/SSL ön bağlantıyı ve sayfa ön işlemeyi yasaklar. Ağ öngörüsü gizliliğini ilk uygulayan katman budur; Temel bu ayarı kullanıcı denetiminde bırakır.

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
|------------------------|-------|-----|------|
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
| `BuiltInDnsClientEnabled` | `1` | DWord | Yerleşik DNS istemcisini açar; üst seviyeler bu değeri devralır |

#### 9.5 Gelişmiş Seviye — Dengeli + Gelişmiş Gizlilik (76 Ek, 5 Geçersiz Kılma)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
|------------------------|-------|-----|------|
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

#### 9.6 Katı Seviye — Gelişmiş + Azami Gizlilik (32 Yeni Politika, 9 Geçersiz Kılma)

| Kayıt Defteri Anahtarı | Değer | Tür | Etki |
|------------------------|-------|-----|------|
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

> Gelişmiş profili beş devralınan politikayı geçersiz kılar: merkezi işletim sistemi/ağ DNS yönetimi için `DnsOverHttpsMode` (`off`), `NotificationsAllowedForUrls` (WhatsApp Web ve Outlook) ve mikrofon, kamera ile ekran yakalama izin listelerini temizler. `BuiltInDnsClientEnabled=1` değerini Dengeli'den devralır. Katı profili dokuz devralınan politikayı geçersiz kılar: dört izin listesini WhatsApp Web ile sınırlar, `PrinterTypeDenyList` listesini genişletir, `DnsOverHttpsMode` (`secure`, `DnsOverHttpsTemplates` ile birlikte) uygular, `ProtectedContentIdentifiersAllowed` değerini `0` yapar, Gizli modu kapatır ve `DownloadRestrictions` değerini `1` yapar. Gelişmiş ve Katı'daki 14 geçersiz kılmayla benzersiz toplam 247 (261 tanım) olur.

---

### 10. Proje Yapısı

`** çalışma anında zorunlu **` ile işaretli yollar, her çalıştırmada
`BraveOmega.ps1` tarafından okunur; klasörün tamamını kopyalayın, tek betiği
değil.

```text
BRAVE OMEGA PROJECT/
│
├── .editorconfig                          Düzenleyici kuralları
├── .gitattributes                         Satır sonu kuralları
├── .gitignore                             Git dışlama kuralları
├── .gitlab-ci.yml                         İkinci kapı (GitLab)
├── .opencode/                             Ajan çalışma zamanı yapılandırması
├── .github/
│   ├── ISSUE_TEMPLATE/                    Hata ve özellik talebi formları
│   ├── dependabot.yml                     Bağımlılık güncelleme takvimi
│   ├── linters/                           Paylaşılan markdownlint / yamllint yapılandırması
│   └── workflows/                         CI/CD iş akışları (14 dosya)
├── ADMX/
│   ├── ADMX-Validate.ps1                  Politika çapraz referans doğrulayıcı
│   ├── Brave.admx                         Brave ADMX politika şablonu
│   └── Brave.adml                         ADML dil kaynakları
├── Brave-Omega/
│   ├── BraveOmega.ps1                     Tek iki dilli betik (EN/TR)
│   ├── BraveOmega.bat                     Çift tık başlatıcı (Windows)
│   ├── config.json                        ** çalışma anında zorunlu ** kademe sırası + kayıt defteri hedefleri
│   ├── Profiles/                          ** çalışma anında zorunlu ** politika veri katmanı
│   │   ├── BraveOnly.json                 1. kademe politikaları
│   │   ├── Essential.json                 2. kademe farkı
│   │   ├── Balanced.json                  3. kademe farkı
│   │   ├── Advanced.json                  4. kademe farkı
│   │   └── Strict.json                    5. kademe farkı
│   └── Docs/
│       └── Policy-Catalog.md              Politika kataloğu (EN + TR)
├── Enterprise/
│   ├── levels.json                        Dağıtım için kademe üstverisi
│   ├── BraveOnly.reg … Strict.reg         Kademe başına kayıt defteri paketleri
├── Scripts/
│   ├── Invoke-CI.ps1                      Yerel uyumluluk kapısı (9 kontrol)
│   ├── Invoke-FreshGate.ps1               Taze klon kapısı (yalnızca erişilebilir nesneler)
│   ├── Deploy-Brave-Omega.ps1             Dağıtım giriş noktası
│   ├── Detect-Brave-Omega.ps1             Kurulu durum algılama
│   ├── Export-PolicyCatalog.ps1           Politika kataloğunu yeniden üretir
│   ├── Verify-Mirror-Sync.ps1             İki dilli yansıma yapı denetimi
│   ├── Wiki-Sync.ps1                      Wiki projeksiyonu eşitleme
│   ├── Release.ps1                        Sürüm otomasyonu
│   └── Mojibake-Scan.py                   Karakter bütünlüğü tarayıcı
├── Tests/                                 Pester paketi (en güncel sürüm; 57 test dosyası + 2 yardımcı)
├── Wiki/                                  Wiki kaynağı (15 sayfa)
├── index.html                             Açılış sayfası (GitHub Pages)
├── AGENTS.md                              Ajan ve katkıcı kuralları
├── README.md                              Belgelendirme (EN + TR)
├── CHANGELOG.md                           Değişiklik günlüğü (EN + TR)
├── CONTRIBUTING.md                        Katkı rehberi (EN + TR)
├── CODE_OF_CONDUCT.md                     Davranış kodu
├── SECURITY.md                            Güvenlik politikası (EN + TR)
├── PRIVACY.md                             Gizlilik beyanı
├── SUPPORT.md                             Destek kanalları
├── RELEASE-NOTE-TEMPLATE.md               Sürüm notu iskeleti
├── CODEOWNERS                             Kod sahipliği
├── LICENSE                                MIT
└── NOTICE                                 Üçüncü taraf atıfları
```

---

### 11. Güvenlik ve Emniyet

> [!WARNING]
> Bu betik Windows Kayıt Defteri'ni değiştirmekte ve **Yönetici ayrıcalıkları**
> gerektirmektedir. Herhangi bir PowerShell betiğini Yönetici olarak çalıştırmadan önce
> kaynak kodu her zaman okuyup anlayın. Güvenilmeyen betikleri asla yükseltilmiş ayrıcalıklarla
> çalıştırmayın.

| Endişe | Brave Omega'nın Yaklaşımı |
|--------|--------------------------|
| **Yetkisiz değişiklikler** | Kaynak tamamen açık incelemeye sunulmuştur. Gizleme yok. Harici ağ çağrısı yok. Çalıştırılabilir dosya yok. |
| **Geri alınamaz durum** | Her HKLM yazma işleminden önce otomatik zaman damgalı `.reg` yedeği. `reg import` ile geri al. |
| **Kısmi uygulama** | Her işlem için bireysel try-catch ve başarı/hata sayaçları. Tam olarak neyin uygulandığını bilirsiniz. |
| **Tarayıcı veri kaybı** | Değişiklik uygulanmadan önce Brave süreç tespiti ve açık devam/iptal istemi. |
| **Yinelenen çalıştırma** | Idempotent kayıt yazmaları (içeride `New-Item* -Force`). Birden fazla çalıştırmanın yan etkisi yoktur. |

---

### 12. Sorun Giderme

> [!NOTE]
> Brave Omega V3 kurulu Brave + Chromium sürümünü çalışma anında tespit eder ve sürüm
> uyuşmazlığında çalışmayı durdurmaz. Politika geçerliliği her kararlı sürümde gözden geçirilir;
> yeni bir tarayıcı sürümü bu gözden geçirme yapılmadan davranışsal olarak doğrulanmış sayılmaz,
> mutlak uyumluluk garanti edilmez.

| Belirti | Olası Neden | Çözüm |
|---------|------------|-------|
| Betik hemen "KRİTİK HATA" ile çıkıyor | Yönetici olarak çalıştırılmıyor | PowerShell'e sağ tıkla → **Yönetici olarak çalıştır** |
| Çalıştırma sonrası `brave://policy` politika göstermiyor | Brave yeniden başlatılmadı | Tüm Brave pencerelerini kapat ve yeniden aç |
| Betik çıktısında `[HATA]` satırları görünüyor | HKLM yolu izin sorunu | Yönetici modunu doğrula; betiği yeniden çalıştır |
| Brave HKCU tercihlerini üzerine yazıyor | Çalışma sırasında Brave açıktı | Önce Brave'i kapat; betiği yeniden çalıştır |
| `brave://policy`'de bir politika anahtarı "Bilinmiyor" gösteriyor | Chromium sürümü uyuşmazlığı | Yüklü Brave sürümünün uyumluluk matrisiyle eşleştiğini doğrula |
| Yedekleme adımında `reg export` başarısız oluyor | Mevcut HKLM yolunda kısıtlı izin | `regedit` ile yolu incele; ACL girdilerini kontrol et |

---

<a id="13-yol-haritası"></a>

### 13. Yol Haritası — 6 Aşamalı Uygulama Planı

#### ✅ Tamamlanan (Önceki Sürümler)

- [x] **Çok katmanlı sıkılaştırma sistemi** — Brave Yalnız / Temel / Dengeli / Katı
- [x] **Çoklu tür kayıt defteri motoru** — DWord, String, MultiString, ExpandString
- [x] **`-Level` parametresi** — sessiz/otomatik dağıtım
- [x] **177 toplam politika** — 17'den 150'e genişletildi, v3.1.0.3'te 149'a, v3.1.0.7'de 148'e indirildi ve v3.3.0.0'da 177'ye çıkarıldı (yapay zeka, Cast, Legacy Browser Support ve WebRTC kilidi); güncel sürüm v3.3.0.0
- [x] **Otomatik Brave sürüm tespiti** — yüklü sürüm doğrulanmış hedeften farklıysa uyar
- [x] **`-WhatIf` parametresiyle kuru çalıştırma kipi**
- [x] **Sıfırlama/kaldırma kipi** — `-Sıfırla` parametresiyle tüm politikaları temizle
- [x] **CONTRIBUTING.md** ve GitHub sorun şablonları
- [x] **GitHub Actions ADMX doğrulama ardışık düzeni**
- [x] **4 parçalı sürümleme şeması** — version.major.minor.revision
- [x] **Kalite hattı temiz** — markdownlint (13/13), yamllint, PowerShell sözdizimi

#### 🔲 Aşama 1 — Denetim

- [x] **Eksik politika analizi** — Brave politika eksiklikleri belirlendi (v2.3.0.0'da 19 yeni politika eklendi)
- [x] **ADMX değer doğrulama** — politika değer aralıkları ve varsayılanlar doğrulandı
- [x] **Deprecated temizlik** — 4 kullanımdan kaldırılmış Chromium politikası kaldırıldı
- [x] **Referans güncelleme** — referans dokümanı satır numaraları güncellendi

#### 🔲 Aşama 2 — Uygulama

- [x] **Politika ekleme** — 19 yeni Brave politikası betiğe eklendi (v2.3.0.0)

#### ✅ Aşama 3 — Kalite & Test

- [x] **Pester test takımı** — 57 birim + entegrasyon test dosyası, 483 test
- [x] **PSScriptAnalyzer** — statik analiz CI entegrasyonu
- [x] **Politika bütünlük CI** — ADMX çapraz referans doğrulama
- [x] **Platform matrisi** — ubuntu + windows CI
- [x] **Sürüm kontrolü** — EN/TR betik sürüm senkronizasyonu

#### 🔲 Aşama 4 — Dokümantasyon/Yaygınlaştırma

- [ ] **Politika kataloğu** — tam meta verili politika listesi

#### 🔲 Aşama 5 — Gelişmiş

- [ ] **Platformlar arası yapılandırma** — Linux JSON + macOS .plist çıktı
- [ ] **Intune/MDM dağıtım kılavuzu** — kurumsal yönetim rehberi
- [ ] **Web tabanlı politika yapılandırıcı** — interaktif arayüz
- [ ] **Modüler mimari** — modüllere ayrılmış PowerShell modülleri

> Tüm aşamalı çalışmalar proje depo takibi ile izlenir.

---

### 14. Katkıda Bulunma

Katkılar memnuniyetle karşılanır. Tam katkı rehberi için [`CONTRIBUTING.md`](CONTRIBUTING.md)
dosyasına bakın:

- Davranış kuralları
- Öncelikli alanlar (sürüm güncellemeleri, yeni politikalar, hata düzeltmeleri, çeviriler)
- Yeni politika gönderimleri için gereksinimler (ADMX kaynaklı ve doğrulanmış olmalı)
- Hata raporu ve özellik talebi şablonları
- Pull request iş akışı
- PowerShell betikleri, Markdown ve HTML için stil rehberi
- Güvenlik bildirim süreci

---

### 15. Lisans

Bu proje **MIT Lisansı** kapsamında yayımlanmıştır.
Tam koşullar için [LICENSE](LICENSE) dosyasına bakın.

---

### 16. Sorumluluk Reddi

Brave Omega, bağımsız bir topluluk projesidir ve hiçbir şekilde **Brave Software, Inc. ile
bağlantılı, onun tarafından onaylanmış veya resmî olarak ilişkili değildir.** Brave adı ve
logosu, Brave Software, Inc.'in tescilli markalarıdır.

Tüm kayıt defteri değişiklikleri kullanıcının kendi sorumluluğundadır. Proje yazarları, bu
projenin kullanımından kaynaklanan sistem kararsızlığı, politika çakışmaları, veri kaybı veya
istenmeyen davranışlardan dolayı hiçbir sorumluluk kabul etmez. Yönetilen ya da kurumsal bir
ortamda çalıştırmadan önce her zaman üretim dışı bir ortamda sınayın, yedekleri doğrulayın ve
kaynak kodu inceleyin.

---

### 17. Proje Yönetişimi

Buraya bağlanmayan belge var olmayan belgedir; her kök belge buradan erişilebilir.

| Belge | Amacı |
|-------|-------|
| [README.md](README.md) | Bu sayfa - genel bakış, kullanım ve uyumluluk |
| [CHANGELOG.md](CHANGELOG.md) | Tek canonical sürüm günlüğü, en yeni en üstte |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Katkı süreci ve iki dilli belge düzeni |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Proje topluluğunda beklenen davranış |
| [SECURITY.md](SECURITY.md) | Bir zafiyeti ya da sızan bir sırrı nasıl bildirilir |
| [PRIVACY.md](PRIVACY.md) | Betiğin topladığı, sakladığı ve ilettiği şey - cevap hiçbir şey |
| [SUPPORT.md](SUPPORT.md) | Sorular nereye sorulur, bir hata nasıl bildirilir |
| [LICENSE](LICENSE) | MIT Lisansı koşulları |
| [NOTICE](NOTICE) | Üçüncü taraf atıfları |
| [RELEASE-NOTE-TEMPLATE.md](RELEASE-NOTE-TEMPLATE.md) | Her sürüm notunun izlediği yapı |
| [CODEOWNERS](CODEOWNERS) | Hangi yolu kim inceler |
| [LOW-GLOW-DESIGN-CORE.md](LOW-GLOW-DESIGN-CORE.md) | Düşük ışıklı arayüzün insan ve gezegen odaklı tasarım ilkeleri |

---

### 18. Linux Desteği

Linux'ta Brave ve Chromium için aynı sertleştirme. Politikalar etiketli
veri katmanından (`Brave-Omega/Profiles/*.json` +
`Brave-Omega/Browsers/*.json`) yönetilen JSON'a dönüştürülüp
`Brave-Omega/Install-OmegaLinux.sh` ile kurulur; root ve `python3` gerekir:

```sh
sudo Brave-Omega/Install-OmegaLinux.sh --browser brave --tier Balanced --dry-run
sudo Brave-Omega/Install-OmegaLinux.sh --browser brave --tier Balanced
```

Kurucu `/etc/<browser>/policies/managed/brave-omega.json` dosyasını yazar
(`root:root`, `0644`) ve kullanıcı profillerine dokunmaz. Yalnızca
`managed/` zorunlu politikaları kapsanır; `brave://policy` (veya
`chrome://policy`) adresinden doğrulayın, tarayıcı açıksa politikaları
yeniden yükleyin.

---

<div align="center">

<br>

**🦁 Brave Omega Project** — Community Edition

*Built with care. Maintained with purpose.*

*Özenle inşa edildi. Amaçla sürdürülüyor.*

<br>

</div>
