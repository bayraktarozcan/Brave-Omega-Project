> **Language / Dil** &nbsp;
> [EN English](#-english) &nbsp;·&nbsp; [TR Türkçe](#-türkçe)

<a id="-english"></a>

# 🔧 Installation — Complete Setup Guide

Complete installation guide for Brave Omega v3.6.0.0 (runtime version detection; Stable, Beta, and Nightly channels supported; policy definitions reviewed against the Brave Stable ADMX package).

---

## System Requirements

| Requirement | Minimum | Recommended |
| ------------- | --------- | ------------- |
| **Operating System** | Windows 11 26H2 (build 26300.9550) | Windows 11 26H2 (latest stable) |
| **Brave Browser** | Any current build | Stable, Beta, or Nightly ([brave.com/download](https://brave.com/download)) |
| **PowerShell** | 5.1 | PowerShell 7+ recommended (5.1+ built into Windows 11 also supported) |
| **Privileges** | Administrator | Administrator |
| **Disk Space** | 1 MB | 5 MB (for backups) |

---

## Pre-Installation Checklist

- [ ] Windows 11 installed and updated
- [ ] Brave Browser **Stable, Beta, or Nightly** installed ([brave.com/download](https://brave.com/download))
- [ ] Brave version verified at `brave://version`
- [ ] Version matches [Compatibility Matrix](Version-Compatibility-Matrix)
- [ ] Administrator account available

> ℹ️ **Channel coverage:** Brave Stable, Beta, and Nightly are all supported. All three share the Windows enterprise policy root, and the script applies user-level preferences to each installed channel's own data root. Policy definitions are reviewed against the Brave Stable ADMX package, so a Beta or Nightly build may surface a policy before that review reaches it.

---

## Download

1. Go to [Releases](https://github.com/bayraktarozcan/Brave-Omega-Project/releases/latest)
2. Download `Brave-Omega-Project.zip` from latest release
3. Extract to desired location (e.g., `$env:USERPROFILE\Downloads\Brave-Omega`)

```powershell
# Example: Extract to Downloads
Expand-Archive -Path ".\Brave-Omega-Project.zip" -DestinationPath "$env:USERPROFILE\Downloads\Brave-Omega"
```

---

## Installation Steps

### 1. Open PowerShell as Administrator

- Press `Win` → type `PowerShell`
- Right-click **Windows PowerShell** → **Run as Administrator**

### 2. Navigate to Project Folder

```powershell
cd "$env:USERPROFILE\Downloads\Brave-Omega"
```

> Adjust path to your extraction location.

> [!IMPORTANT]
> **Run the script from inside the `Brave-Omega` folder, with its data files
> next to it.** `BraveOmega.ps1` is the entry point, but the 246 policies are
> not written inside the script — they are read at startup from
> `BraveOmega.ps1`'s own folder:
>
> ```text
> Brave-Omega/
> ├── BraveOmega.ps1     ← the script you run
> ├── BraveOmega.bat     ← double-click launcher (Windows)
> ├── config.json        ← level order + registry targets
> └── Profiles/          ← the policy definitions, one JSON per tier
>     ├── BraveOnly.json
>     ├── Essential.json
>     ├── Balanced.json
>     ├── Advanced.json
>     └── Strict.json
> ```
>
> The script resolves all three paths relative to itself, so you may run it
> from any working directory as long as these files sit beside it. A copy of
> `BraveOmega.ps1` on its own stops with a "config.json not found" error before
> any policy is applied. Copy the whole folder, not the single file.

### 3. Run the Script

**Recommended (Windows):** double-click `BraveOmega.bat` in the same folder. It asks for administrator approval through UAC, keeps the same launch-flag policy, and forwards arguments (`BraveOmega.bat -Language EN -Level Essential -WhatIf`). No code to write.

**Or from the command line:**

```powershell
# Bilingual entry point — first asks: Press 1 for English / Türkçe için 2'ye basın
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1"

# ...or pin the language up front (skips the question):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN
```

> The `-ExecutionPolicy Bypass` flag applies **only to this single command** — no permanent execution policy change.

### 4. Follow On-Screen Prompts

- Script asks for the target browser first (1 = Brave, 2 = Chrome; `-Browser Brave|Chrome` skips the question)
- Script detects running browser processes → prompts continue/cancel
- Creates timestamped `.reg` backup of HKLM policy hive
- Displays level selection menu (1-5) and applies policies based on selected level (23/87/141/212/246 for Brave; Brave-only policies are skipped for Chrome)
- Shows per-category success/failure summary

### 5. Restart Brave

- Close **all** Brave windows completely
- Reopen Brave

### 6. Verify

Navigate to `brave://policy` — all Essential level policies (84) should show **Active**.

---

## Execution Policy Explained

| Method | Persistence | Scope | Security |
| -------- | ------------- | ------- | ---------- |
| `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` | Permanent | User-wide | ❌ Creates attack surface |
| `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` | Session only | Current process | ✅ Better |
| **`PowerShell -ExecutionPolicy Bypass -File ...`** *(used)* | **Single command** | **Child process only** | ✅ **Best — no persistence** |

> **Brave Omega v3.6.0.0 uses the safest method:** `-ExecutionPolicy Bypass` as a launch flag — applies only to the child process, no registry changes, no attack surface.

---

## Verification

### 1. Check `brave://policy`

- Open `brave://policy` in Brave
- All Essential level policies (84) should show **Active** (green ✅)

### 2. Check Registry (Optional)

```powershell
# Tier 1 (HKCU)
Get-ItemProperty "HKCU:\Software\BraveSoftware\Brave-Browser"

# Tier 2 (HKLM)
Get-ItemProperty "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave"

# Tier 3 (Omaha GUID)
Get-ItemProperty "HKCU:\Software\BraveSoftware\Update\ClientState\*"
```

### 3. Check Backup File

Backup file created: `HKLM_BravePolicy_YYYYMMDD_HHMMSS.reg` in
`%TEMP%\BravePolicyBackup`. A `-Reset` run also leaves
`HKCU_BraveSoftware_YYYYMMDD_HHMMSS.reg` beside it.

---

## Rollback / Uninstall

### Via Backup File

```powershell
reg import "$env:TEMP\BravePolicyBackup\HKLM_BravePolicy_20260613_120000.reg"
```

`-Reset` is the other direction: it backs both hives up first, then removes
every policy — and refuses to remove anything if that backup fails.

### Manual Removal

```powershell
# Remove HKLM policies
Remove-Item "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave" -Recurse -Force

# Remove HKCU user preferences
Remove-Item "HKCU:\Software\BraveSoftware\Brave-Browser" -Recurse -Force

# Remove Omaha usagestats
Get-Item "HKCU:\Software\BraveSoftware\Update\ClientState\*" | ForEach-Object {
    Set-ItemProperty $_.PSPath -Name "usagestats" -Value 1
}
```

> 💡 Tip: Use the `-Reset` parameter for automated clean removal:
>
> ```powershell
> PowerShell -ExecutionPolicy Bypass -File .\BraveOmega.ps1 -Reset
> ```

---

## Common Installation Issues

| Issue | Cause | Resolution |
| ------- | ------- | ------------ |
| "CRITICAL ERROR" on launch | Not running as Admin | Right-click PowerShell → **Run as Administrator** |
| Script fails with `[ERROR]` | HKLM permission issue | Confirm Administrator mode; re-run |
| `brave://policy` shows no policies | Brave not restarted | Close **all** Brave windows and reopen |
| "Unknown" policy in `brave://policy` | Version mismatch | Verify Brave version matches [Compatibility Matrix](Version-Compatibility-Matrix) |
| `reg export` fails | Restricted HKLM ACL | Run `regedit` → inspect path → check ACL entries |

---

## File Structure After Extraction

Paths marked **required at runtime** are read by `BraveOmega.ps1` on every run.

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
│   ├── BraveOmega.ps1                     Unified bilingual script (EN/TR)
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
├── Tests/                                 Pester suite (latest release; 54 test files + 2 helpers)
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

## Related Pages

- [🚀 Quick Start](Quick-Start) — One-line execution
- [🏗️ Architecture](Architecture) — Three-tier model
- [📋 Policy Reference](Policy-Reference) — Complete policy table
- [🛡️ Security](Security) — Safety model
- [🔍 Troubleshooting](Troubleshooting) — Common issues

---

---

<a id="-türkçe"></a>

# 🔧 Kurulum — Tam Kurulum Kılavuzu

Brave Omega v3.6.0.0 için tam kurulum kılavuzu (çalışma anında sürüm algılama; Stable, Beta ve Nightly kanalları desteklenir; politika tanımları Brave Stable ADMX paketine göre gözden geçirilir).

---

## Sistem Gereksinimleri

| Gereksinim | Minimum | Önerilen |
| ------------ | --------- | ---------- |
| **İşletim Sistemi** | Windows 11 26H2 (derleme 26300.9550) | Windows 11 26H2 (en güncel kararlı) |
| **Brave Browser** | Güncel herhangi bir derleme | Stable, Beta veya Nightly ([brave.com/download](https://brave.com/download)) |
| **PowerShell** | 5.1 | PowerShell 7+ önerilir (Windows 11 ile gelen 5.1+ da desteklenir) |
| **Ayrıcalık** | Yönetici | Yönetici |
| **Disk Alanı** | 1 MB | 5 MB (yedekler için) |

---

## Kurulum Öncesi Kontrol Listesi

- [ ] Windows 11 yüklü ve güncel
- [ ] Brave Browser **Stable, Beta veya Nightly** sürümü yüklü ([brave.com/download](https://brave.com/download))
- [ ] Brave sürümü `brave://version` adresinde doğrulandı
- [ ] Sürüm, [Uyumluluk Matrisi](Version-Compatibility-Matrix#-türkçe) ile eşleşiyor
- [ ] Yönetici hesabı mevcut

> ℹ️ **Kanal kapsamı:** Brave Stable, Beta ve Nightly kanallarının tümü desteklenir. Üçü de Windows kurumsal politika kökünü paylaşır ve betik kullanıcı düzeyi tercihleri kurulu her kanalın kendi veri köküne uygular. Politika tanımları Brave Stable ADMX paketine göre gözden geçirilir; bu nedenle Beta veya Nightly derlemesi bir politikayı bu gözden geçirme ona ulaşmadan önce sunabilir.

---

## İndirme

1. [Sürümlere](https://github.com/bayraktarozcan/Brave-Omega-Project/releases/latest) gidin
2. En son sürümden `Brave-Omega-Project.zip` dosyasını indirin
3. İstediğiniz konuma çıkarın (ör. `$env:USERPROFILE\Downloads\Brave-Omega`)

```powershell
# Örnek: İndirilenler klasörüne çıkarma
Expand-Archive -Path ".\Brave-Omega-Project.zip" -DestinationPath "$env:USERPROFILE\Downloads\Brave-Omega"
```

---

## Kurulum Adımları

### 1. PowerShell'i Yönetici Olarak Aç

- `Win` tuşuna bas → `PowerShell` yaz
- **Windows PowerShell**'e sağ tıkla → **Yönetici olarak çalıştır**

### 2. Proje Klasörüne Git

```powershell
cd "$env:USERPROFILE\Downloads\Brave-Omega"
```

> Çıkarma konumunuza göre yolu ayarlayın.

> [!IMPORTANT]
> **Betigi, veri dosyaları yanında olacak şekilde `Brave-Omega` klasörünün
> içinden çalıştırın.** `BraveOmega.ps1` giriş noktasıdır, ancak 246 politika
> betiğin içine gömülü değildir — çalışma anında betiğin kendi klasöründeki
> dosyalardan okunur:
>
> ```text
> Brave-Omega/
> ├── BraveOmega.ps1     ← çalıştırdığınız betik
> ├── BraveOmega.bat     ← çift tık başlatıcı (Windows)
> ├── config.json        ← kademe sırası + kayıt defteri hedefleri
> └── Profiles/          ← politika tanımları, her kademe için bir JSON
>     ├── BraveOnly.json
>     ├── Essential.json
>     ├── Balanced.json
>     ├── Advanced.json
>     └── Strict.json
> ```
>
> Betik bu üç yolu da kendine göre çözer; bu yüzden çalışma dizininden
> bağımsız olarak, dosyalar yanında durduğu sürece betiği her yerden
> çalıştırabilirsiniz. Tek başına kopyalanmış bir `BraveOmega.ps1`, hiçbir
> politika uygulanmadan önce "config.json bulunamadı" hatasıyla durur.
> Klasörün tamamını kopyalayın, tek dosyayı değil.

### 3. Betiği Çalıştır

**Önerilen (Windows):** aynı klasördeki `BraveOmega.bat` dosyasına çift tıklayın. UAC üzerinden yönetici onayı ister, aynı oturumluk ilkeyi korur ve argümanları iletir (`BraveOmega.bat -Language TR -Level Temel -WhatIf`). Kod yazmaya gerek yok.

**Veya komut satırından:**

```powershell
# İki dilli giriş noktası — önce dil sorar
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1"

# ...veya dili önden sabitleyin (soru sorulmaz):
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language TR
PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega.ps1" -Language EN
```

> `-ExecutionPolicy Bypass` bayrağı **yalnızca bu tek komut için** geçerlidir — kalıcı çalıştırma ilkesi değişikliği yok.

### 4. Ekran İstemlerini Takip Et

- Betik önce hedef tarayıcıyı sorar (1 = Brave, 2 = Chrome; `-Browser Brave|Chrome` soruyu atlar)
- Betik çalışan tarayıcı süreçlerini tespit eder → devam/iptal istemi gösterir
- HKLM politika kovasının zaman damgalı `.reg` yedeğini oluşturur
- Seviye seçim menüsünü gösterir (1-5) ve seçilen seviyeye göre politikaları uygular (Brave için 23/87/141/212/246; Chrome'da Brave'e özgü politikalar atlanır)
- Kategori bazında başarı/hata özetini gösterir

### 5. Brave'i Yeniden Başlat

- **Tüm** Brave pencerelerini tamamen kapat
- Brave'i yeniden aç

### 6. Doğrula

`brave://policy` adresine git — 84 Temel seviye politikanın tümü **Etkin** görünmelidir.

---

## Çalıştırma İlkesi Açıklaması

| Yöntem | Kalıcılık | Kapsam | Güvenlik |
| -------- | ----------- | -------- | ---------- |
| `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` | Kalıcı | Kullanıcı genelinde | ❌ Saldırı yüzeyi oluşturur |
| `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` | Yalnızca oturum | Geçerli işlem | ✅ Daha iyi |
| **`PowerShell -ExecutionPolicy Bypass -File ...`** *(kullanılan)* | **Tek komut** | **Yalnızca alt işlem** | ✅ **En iyi — kalıcılık yok** |

> **Brave Omega v3.6.0.0 en güvenli yöntemi kullanır:** `-ExecutionPolicy Bypass` başlatma bayrağı olarak — yalnızca alt işlem için geçerlidir, kayıt defteri değişikliği yok, saldırı yüzeyi yok.

---

## Doğrulama

### 1. `brave://policy` Kontrol Et

- Brave'de `brave://policy` adresini aç
- 84 Temel seviye politikanın tümü **Etkin** (yeşil ✅) görünmeli

### 2. Kayıt Defterini Kontrol Et (İsteğe Bağlı)

```powershell
# Katman 1 (HKCU)
Get-ItemProperty "HKCU:\Software\BraveSoftware\Brave-Browser"

# Katman 2 (HKLM)
Get-ItemProperty "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave"

# Katman 3 (Omaha GUID)
Get-ItemProperty "HKCU:\Software\BraveSoftware\Update\ClientState\*"
```

### 3. Yedek Dosyasını Kontrol Et

Yedek dosyası oluşturuldu: `HKLM_BravePolicy_YYYYMMDD_HHMMSS.reg`,
`%TEMP%\BravePolicyBackup` altında. `-Reset` çalıştırması bunun yanına
`HKCU_BraveSoftware_YYYYMMDD_HHMMSS.reg` dosyasını da bırakır.

---

## Geri Alma / Kaldırma

### Yedekten Geri Alma

```powershell
reg import "$env:TEMP\BravePolicyBackup\HKLM_BravePolicy_20260613_120000.reg"
```

`-Reset` bunun ters yönüdür: önce iki kovanın da yedeğini alır, sonra tüm
politikaları kaldırır — yedekleme başarısız olursa hiçbir şeyi kaldırmaz.

### Manuel Kaldırma

```powershell
# HKLM Politikalarını Kaldır
Remove-Item "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave" -Recurse -Force

# HKCU Kullanıcı Tercihlerini Kaldır
Remove-Item "HKCU:\Software\BraveSoftware\Brave-Browser" -Recurse -Force

# Omaha Usagestats'i Sıfırla
Get-Item "HKCU:\Software\BraveSoftware\Update\ClientState\*" | ForEach-Object {
    Set-ItemProperty $_.PSPath -Name "usagestats" -Value 1
}
```

> 💡 İpucu: Otomatik temiz kaldırma için `-Reset` parametresini kullanın:
>
> ```powershell
> PowerShell -ExecutionPolicy Bypass -File .\BraveOmega.ps1 -Reset
> ```

---

## Sık Karşılaşılan Kurulum Sorunları

| Sorun | Neden | Çözüm |
| ------- | ------- | ------- |
| Başlatmada "KRİTİK HATA" | Yönetici olarak çalışmıyor | PowerShell'e sağ tıkla → **Yönetici olarak çalıştır** |
| Betik `[HATA]` ile başarısız | HKLM izin sorunu | Yönetici modunu doğrula; yeniden çalıştır |
| `brave://policy` politika göstermiyor | Brave yeniden başlatılmadı | **Tüm** Brave pencerelerini kapat ve yeniden aç |
| `brave://policy`'de "Bilinmiyor" politikası | Sürüm uyuşmazlığı | Brave sürümünün [Uyumluluk Matrisi](Version-Compatibility-Matrix#-türkçe) ile eşleştiğini doğrula |
| `reg export` başarısız | Kısıtlı HKLM ACL | `regedit` çalıştır → yolu incele → ACL girdilerini kontrol et |

---

## Çıkarma Sonrası Dosya Yapısı

`** çalışma anında zorunlu **` ile işaretli yollar, her çalıştırmada
`BraveOmega.ps1` tarafından okunur.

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
│   ├── BraveOmega.ps1                     Birleşik iki dilli betik (EN/TR)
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
├── Tests/                                 Pester paketi (en güncel sürüm; 53 test dosyası + 2 yardımcı)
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

## İlgili Sayfalar

- [🚀 Hızlı Başlangıç](Quick-Start#-türkçe) — Tek satırda çalıştırma
- [🏗️ Mimari](Architecture#-türkçe) — Üç katmanlı model
- [📋 Politika Başvurusu](Policy-Reference#-türkçe) — Tam politika tablosu
- [🛡️ Güvenlik](Security#-türkçe) — Güvenlik modeli
- [🔍 Sorun Giderme](Troubleshooting#-türkçe) — Sık karşılaşılan sorunlar
