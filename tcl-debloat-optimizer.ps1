# ============================================================
#  TCL Google TV Optimizer (Debloater) v1.0
#  by Livvaa (github.com/Livvaa)
#
#  Kullanim:
#    irm https://raw.githubusercontent.com/Livvaa/tcl-google-tv-debloat-optimizer/main/tcl-debloat-optimizer.ps1 | iex
# ============================================================

function Show-Banner {
    $banner = @"

  _____ ____ _       ____       _     _             _
 |_   _/ ___| |     |  _ \  ___| |__ | | ___   __ _| |_ ___ _ __
   | || |   | |     | | | |/ _ \ '_ \| |/ _ \ / _`` | __/ _ \ '__|
   | || |___| |___  | |_| |  __/ |_) | | (_) | (_| | ||  __/ |
   |_| \____|_____| |____/ \___|_.__/|_|\___/ \__,_|\__\___|_|

                   TCL Google TV Optimizer (Debloater) v1.0
                          by Livvaa

"@
    Write-Host $banner -ForegroundColor Cyan
}

function Write-Step {
    param([string]$Message, [string]$Type = "INFO")
    switch ($Type) {
        "OK"      { Write-Host "  [+] " -ForegroundColor Green -NoNewline; Write-Host $Message }
        "FAIL"    { Write-Host "  [-] " -ForegroundColor Red -NoNewline; Write-Host $Message }
        "WARN"    { Write-Host "  [!] " -ForegroundColor Yellow -NoNewline; Write-Host $Message }
        "INFO"    { Write-Host "  [*] " -ForegroundColor Cyan -NoNewline; Write-Host $Message }
        "DELETE"  { Write-Host "  [X] " -ForegroundColor Magenta -NoNewline; Write-Host $Message }
    }
}

function Write-Section {
    param([string]$Title)
    Write-Host ""
    Write-Host "  ============================================================" -ForegroundColor DarkGray
    Write-Host "   $Title" -ForegroundColor Yellow
    Write-Host "  ============================================================" -ForegroundColor DarkGray
}

function Remove-Package {
    param([string]$ADB, [string]$Device, [string]$Package)
    $result = & $ADB -s $Device shell pm uninstall -k --user 0 $Package 2>&1
    if ($result -match "Success") {
        Write-Step "$Package" "DELETE"
        return $true
    } else {
        Write-Step "$Package (zaten silinmis veya bulunamadi)" "WARN"
        return $false
    }
}

# ============================================================
#  ANA SCRIPT BASLANGICI
# ============================================================

Clear-Host
Show-Banner

# ---- BASLAMADAN ONCE TALIMATLAR ----
Write-Section "BASLAMADAN ONCE"
Write-Host ""
Write-Host "  TV'nizde asagidaki adimlari tamamlayin:" -ForegroundColor White
Write-Host ""
Write-Host "    1. " -ForegroundColor Cyan -NoNewline; Write-Host "Ayarlar > Sistem > Hakkinda bolumune gidin"
Write-Host "    2. " -ForegroundColor Cyan -NoNewline; Write-Host "'Derleme Numarasi' (Build Number) uzerine 7 kez tiklayin"
Write-Host "    3. " -ForegroundColor Cyan -NoNewline; Write-Host "'Artik bir gelistiricisiniz' mesajini gormelisiniz"
Write-Host "    4. " -ForegroundColor Cyan -NoNewline; Write-Host "Ayarlar > Sistem > Gelistirici Secenekleri'ne gidin"
Write-Host "    5. " -ForegroundColor Cyan -NoNewline; Write-Host "'USB Hata Ayiklama' (USB Debugging) secenegini ACIN"
Write-Host "    6. " -ForegroundColor Cyan -NoNewline; Write-Host "TV ve bilgisayarinizin AYNI WiFi aginda oldugundan emin olun"
Write-Host ""

$ready = Read-Host "  Yukaridaki adimlari tamamladiniz mi? (E/H)"
if ($ready -ne "E" -and $ready -ne "e") {
    Write-Step "Lutfen once yukaridaki adimlari tamamlayin ve tekrar calistirin." "WARN"
    return
}

# ---- PLATFORM-TOOLS INDIRME ----
Write-Section "ADB PLATFORM-TOOLS INDIRILIYOR"

$ptUrl  = "https://dl.google.com/android/repository/platform-tools-latest-windows.zip"
$ptZip  = "$env:TEMP\platform-tools.zip"
$ptDir  = "$env:TEMP\platform-tools"
$adb    = "$ptDir\adb.exe"

# Onceki kalan varsa temizle
if (Test-Path $ptDir) { Remove-Item $ptDir -Recurse -Force }
if (Test-Path $ptZip) { Remove-Item $ptZip -Force }

Write-Step "Google'dan platform-tools indiriliyor..." "INFO"
try {
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $ptUrl -OutFile $ptZip -UseBasicParsing
    Write-Step "Indirme tamamlandi ($([math]::Round((Get-Item $ptZip).Length / 1MB, 1)) MB)" "OK"
} catch {
    Write-Step "Indirme basarisiz: $_" "FAIL"
    return
}

Write-Step "Arsiv cikartiliyor..." "INFO"
try {
    Expand-Archive -Path $ptZip -DestinationPath $env:TEMP -Force
    Write-Step "Platform-tools hazir: $ptDir" "OK"
} catch {
    Write-Step "Arsiv cikarma basarisiz: $_" "FAIL"
    return
}

if (-not (Test-Path $adb)) {
    Write-Step "ADB bulunamadi: $adb" "FAIL"
    return
}

# ---- ADB SUNUCUSU ----
& $adb start-server 2>&1 | Out-Null
Write-Step "ADB sunucusu baslatildi" "OK"

# ---- TV IP ADRESI ----
Write-Section "TV BAGLANTISI"
Write-Host ""
$tvIP = Read-Host "  TV'nin IP adresini girin (ornek: 10.0.1.108)"

if ([string]::IsNullOrWhiteSpace($tvIP)) {
    Write-Step "IP adresi bos birakilamaz!" "FAIL"
    return
}

$device = "${tvIP}:5555"
Write-Step "$device adresine baglaniliyor..." "INFO"
$connectResult = & $adb connect $device 2>&1
Write-Host "  $connectResult" -ForegroundColor DarkGray

# Baglanti kontrolu
Start-Sleep -Seconds 2
$testResult = & $adb -s $device shell echo "ok" 2>&1
if ($testResult -notmatch "ok") {
    Write-Step "TV'ye baglanilamadi!" "FAIL"
    Write-Host ""
    Write-Host "  - TV'nin ayni WiFi aginda oldugundan emin olun" -ForegroundColor Yellow
    Write-Host "  - USB Hata Ayiklama'nin acik oldugundan emin olun" -ForegroundColor Yellow
    Write-Host "  - TV ekranindaki izin penceresini onaylayin ve tekrar deneyin" -ForegroundColor Yellow
    return
}
Write-Step "TV'ye basariyla baglanildi!" "OK"

# ---- TV BILGILERI ----
Write-Section "TV BILGILERI"
$model   = (& $adb -s $device shell getprop ro.product.model 2>&1).Trim()
$brand   = (& $adb -s $device shell getprop ro.product.brand 2>&1).Trim()
$android = (& $adb -s $device shell getprop ro.build.version.release 2>&1).Trim()
$build   = (& $adb -s $device shell getprop ro.build.display.id 2>&1).Trim()

Write-Host ""
Write-Host "    Model   : " -ForegroundColor Cyan -NoNewline; Write-Host $model
Write-Host "    Marka   : " -ForegroundColor Cyan -NoNewline; Write-Host $brand
Write-Host "    Android : " -ForegroundColor Cyan -NoNewline; Write-Host $android
Write-Host "    Build   : " -ForegroundColor Cyan -NoNewline; Write-Host $build
Write-Host ""

# ---- ONAY ----
Write-Section "ONAY"
Write-Host ""
Write-Host "  Asagidaki islemler yapilacak:" -ForegroundColor White
Write-Host "    - 50 adet gereksiz uygulama/servis kaldirilacak" -ForegroundColor Yellow
Write-Host "    - TCL veri toplama, reklam ve bloatware servisleri silinecek" -ForegroundColor Yellow
Write-Host "    - Android/Google gereksiz paketleri silinecek" -ForegroundColor Yellow
Write-Host "    - Kullanilmayan yayin platformlari silinecek" -ForegroundColor Yellow
Write-Host ""
Write-Host "    Korunan: " -ForegroundColor Green -NoNewline
Write-Host "YouTube, GameBar, Autopair" -ForegroundColor White
Write-Host ""

$confirm = Read-Host "  Devam etmek istiyor musunuz? (E/H)"
if ($confirm -ne "E" -and $confirm -ne "e") {
    Write-Step "Islem iptal edildi." "WARN"
    return
}

# ============================================================
#  PAKET LISTELERI
# ============================================================

$kategori1 = @(
    "com.tcl.ttvs",
    "com.tcl.interactive",
    "tv.samba.ssm.ui",
    "com.tcl.waterfall.overseas",
    "com.tcl.partnercustomizer",
    "com.tcl.useragreement",
    "com.tcl.logkit",
    "com.tcl.guard",
    "com.tcl.exhibit",
    "com.tcl.messagebox",
    "com.tcl.dashboard",
    "com.tcl.tv.tclhome_passive",
    "com.tcl.usercenter"
)

$kategori2 = @(
    "com.google.android.tungsten.setupwraith",
    "com.google.android.feedback",
    "com.google.android.syncadapters.calendar",
    "com.google.android.marvin.talkback",
    "com.google.android.onetimeinitializer",
    "com.google.android.videos",
    "com.google.android.tts",
    "com.google.android.partnersetup",
    "com.google.android.play.games",
    "com.android.providers.calendar",
    "com.android.providers.contacts",
    "com.android.printspooler",
    "com.android.dreams.basic",
    "com.android.wallpaper.livepicker",
    "com.android.wallpaperbackup",
    "com.android.htmlviewer",
    "com.android.providers.userdictionary",
    "com.android.cts.priv.ctsshim",
    "com.android.cts.ctsshim",
    "com.android.managedprovisioning",
    "com.android.hotspot2.osulogin",
    "com.android.soundpicker"
)

$kategori3 = @(
    "com.tcl.channelplus",
    "com.tcl.magiconnectfree",
    "com.tcl.smartalexa",
    "com.tcl.esticker",
    "com.tcl.hearaid",
    "com.tcl.repairguide",
    "com.tcl.ocean.instructions",
    "com.tcl.t_solo",
    "com.tcl.suspension",
    "com.tcl.ui_mediaCenter"
)

$kategori4 = @(
    "com.iqiyi.i18n.tv",
    "com.amazon.amazonvideo.livingroom",
    "com.disney.disneyplus",
    "com.exxen.android",
    "com.digiturk.iq.mobil",
    "com.turkcell.ott",
    "com.netflix.ninja",
    "com.google.android.youtube.tvmusic"
)

# ============================================================
#  SILME ISLEMLERI
# ============================================================

$totalRemoved = 0

Write-Section "KATEGORI 1: TCL Bloatware (Veri Toplama, Reklam)"
foreach ($pkg in $kategori1) {
    if (Remove-Package -ADB $adb -Device $device -Package $pkg) { $totalRemoved++ }
}

Write-Section "KATEGORI 2: Android/Google Gereksiz Paketler"
foreach ($pkg in $kategori2) {
    if (Remove-Package -ADB $adb -Device $device -Package $pkg) { $totalRemoved++ }
}

Write-Section "KATEGORI 3: Kullanilmayan TCL Servisleri"
foreach ($pkg in $kategori3) {
    if (Remove-Package -ADB $adb -Device $device -Package $pkg) { $totalRemoved++ }
}

Write-Section "KATEGORI 4: Kullanilmayan Yayin Platformlari"
foreach ($pkg in $kategori4) {
    if (Remove-Package -ADB $adb -Device $device -Package $pkg) { $totalRemoved++ }
}

# ============================================================
#  SONUC
# ============================================================

Write-Host ""
Write-Host "  ============================================================" -ForegroundColor Green
Write-Host "   TAMAMLANDI! $totalRemoved paket basariyla kaldirildi." -ForegroundColor Green
Write-Host "  ============================================================" -ForegroundColor Green
Write-Host ""

# ---- SON ISLEMLER ----
Write-Section "SON ISLEMLER"
Write-Host ""
Write-Host "  1) Gelistirici seceneklerini KAPAT ve Yeniden Baslat (Onerilen)" -ForegroundColor Green
Write-Host "  2) Gelistirici seceneklerini ACIK BIRAK ve Yeniden Baslat" -ForegroundColor Yellow
Write-Host "  3) Yeniden baslatma" -ForegroundColor DarkGray
Write-Host ""

$choice = Read-Host "  Seciminiz (1/2/3)"

if ($choice -eq "1") {
    Write-Step "Gelistirici secenekleri kapatiliyor ve TV yeniden baslatiliyor..." "INFO"
    # Arka planda 2 saniye sonra reboot atmasini soyle, o sirada ayarlari kapat
    & $adb -s $device shell "(sleep 2 && reboot) &" 2>&1 | Out-Null
    & $adb -s $device shell "settings put global development_settings_enabled 0; settings put global adb_enabled 0" 2>&1 | Out-Null
    Write-Step "Guvenlik onlemleri alindi! TV birazdan yeniden baslayacak." "OK"
} elseif ($choice -eq "2") {
    Write-Step "TV yeniden baslatiliyor..." "INFO"
    & $adb -s $device reboot 2>&1 | Out-Null
    Write-Step "TV yeniden baslatildi! (Gelistirici secenekleri hala acik)" "WARN"
} else {
    Write-Step "Islem tamamlandi. TV yeniden baslatilmadi." "INFO"
}

# ---- ADB SUNUCUSUNU DURDUR VE TEMIZLIK ----
Write-Section "TEMIZLIK"
Write-Step "ADB sunucusu durduruluyor..." "INFO"
& $adb kill-server 2>&1 | Out-Null
Start-Sleep -Seconds 1

Write-Step "Platform-tools siliniyor..." "INFO"
try {
    if (Test-Path $ptZip) { Remove-Item $ptZip -Force }
    if (Test-Path $ptDir) { Remove-Item $ptDir -Recurse -Force }
    Write-Step "Platform-tools temizlendi. Sistemde iz kalmadi!" "OK"
} catch {
    Write-Step "Temizlik sirasinda hata: $_" "WARN"
    Write-Host "  Manuel olarak silebilirsiniz: $ptDir" -ForegroundColor DarkGray
}

Write-Host ""
Write-Host "  ============================================================" -ForegroundColor Green
Write-Host "   GOREV TAMAMLANDI! Iyi seyirler :)" -ForegroundColor Green
Write-Host "  ============================================================" -ForegroundColor Green
Write-Host ""
