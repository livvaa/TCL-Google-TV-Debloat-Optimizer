# TCL Google TV Debloater 🧹📺

*Read in [English](#english-version) | [Türkçe](#türkçe-versiyon) okuyun*

---

## English Version

**Remove unnecessary applications (bloatware) from your TCL Google TV with a single command.** Safely uninstall ad services, telemetry software, and unused system applications to boost your TV's performance.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

### ⚡ Run with One Command

Open PowerShell and paste the following command:

```powershell
irm https://raw.githubusercontent.com/Livvaa/tcl-debloat/main/tcl-debloat.ps1 | iex
```

> **No installation required.** The script automatically downloads ADB from Google, performs the debloat process, and cleans up after itself. It leaves no trace on your system.

### 🎯 What does it do?

| Feature | Description |
|---|---|
| 🛡️ **Remove Telemetry** | Removes Samba TV, TCL telemetry, and usage tracking services. |
| 🚫 **Ad Blocker** | Cleans up sponsored content and interactive ads on the home screen. |
| 🧹 **System Cleanup** | Removes useless Android services on TV like calendar, contacts, and print spooler. |
| 📺 **Streaming App Cleanup** | Deletes unused pre-installed streaming platforms. |
| ⚡ **Performance Boost** | Frees up ~250+ MB of RAM and reduces background processing load. |
| 🔒 **Safe** | Uninstalls with `--user 0` only. Everything returns if you factory reset. |
| 🧼 **Traceless Execution** | Downloads ADB, uses it, and then deletes it — leaves zero trace on your PC. |

### 📖 Before You Start

Complete these steps on your TV before running the script:

1. Go to **Settings** > **System** > **About**
2. Click **"Build Number"** 7 times
3. You should see a **"You are now a developer"** message
4. Go to **Settings** > **System** > **Developer Options**
5. **TURN ON "USB Debugging"**
6. Make sure your TV and PC are on the **same WiFi network**

### 🔒 Post-Process Security

After the cleanup is complete, for your **security**:

1. Go to **Settings** > **System** > **Developer Options**
2. **TURN OFF "USB Debugging"**
3. **TURN OFF** the main **"Developer Options"** toggle

> ⚠️ These steps are critical to prevent unauthorized access to your TV.

---

## Türkçe Versiyon

**TCL Google TV'nizden gereksiz uygulamaları (bloatware) tek komutla temizleyin.** Reklam servisleri, veri toplama yazılımları ve kullanılmayan sistem uygulamalarını güvenle kaldırarak TV'nizin performansını artırın.

### ⚡ Tek Komutla Çalıştır

PowerShell'i açın ve aşağıdaki komutu yapıştırın:

```powershell
irm https://raw.githubusercontent.com/Livvaa/tcl-debloat/main/tcl-debloat.ps1 | iex
```

> **Hiçbir ön kurulum gerekmez.** Script, Google'dan ADB'yi otomatik indirir, işlemi yapar ve sonunda kendini temizler. Sisteminizde hiçbir iz bırakmaz.

### 🎯 Ne Yapar?

| Özellik | Açıklama |
|---|---|
| 🛡️ **Veri Toplama Kaldırma** | Samba TV, TCL telemetri ve kullanım takip servislerini siler |
| 🚫 **Reklam Engelleme** | Ana ekran sponsorlu içerikleri ve interaktif reklamları temizler |
| 🧹 **Sistem Temizliği** | TV'de yeri olmayan takvim, kişiler, yazıcı gibi Android servislerini kaldırır |
| 📺 **Yayın Platformu Temizliği** | Kullanmadığınız ön yüklü yayın platformlarını siler |
| ⚡ **Performans Artışı** | ~250+ MB RAM ve arka plan servis yükünden kurtulursunuz |
| 🔒 **Güvenli** | Sadece `--user 0` ile kaldırır, fabrika ayarlarına dönünce her şey geri gelir |
| 🧼 **İzsiz Çalışma** | ADB'yi indirir, kullanır ve sonra siler — sisteminizde iz bırakmaz |

### 📖 Başlamadan Önce

Script çalıştırmadan önce TV'nizde şu adımları tamamlayın:

1. **Ayarlar** > **Sistem** > **Hakkında** bölümüne gidin
2. **"Derleme Numarası"** (Build Number) üzerine **7 kez** tıklayın
3. **"Artık bir gelistiricisiniz"** mesajını görmelisiniz
4. **Ayarlar** > **Sistem** > **Geliştirici Seçenekleri**'ne gidin
5. **"USB Hata Ayıklama"** (USB Debugging) seçeneğini **AÇIN**
6. TV ve bilgisayarınızın **aynı WiFi ağında** olduğundan emin olun

### 🔒 İşlem Sonrası Güvenlik

Temizlik tamamlandıktan sonra **güvenliğiniz için**:

1. **Ayarlar** > **Sistem** > **Geliştirici Seçenekleri**'ne gidin
2. **"USB Hata Ayıklama"** seçeneğini **KAPATIN**
3. **"Geliştirici Seçenekleri"** anahtarını **KAPATIN**

> ⚠️ Bu adımlar TV'nize yetkisiz erişimi engellemek için kritik öneme sahiptir.

---

## 🛡️ Protected Packages / Dokunulmayan Kritik Paketler

The following packages are **mandatory** for the TV to function and are **never** removed:
*Aşağıdaki paketler TV'nin çalışması için **zorunludur** ve **kesinlikle kaldırılmaz**:*

- ✅ YouTube (`com.google.android.youtube.tv`)
- ✅ Netflix (`com.netflix.ninja`)
- ✅ Google TV Launcher (`com.google.android.apps.tv.launcherx`)
- ✅ Google Assistant (`com.google.android.katniss`)
- ✅ Google Play Store (`com.android.vending`)
- ✅ Google Play Services (`com.google.android.gms`)
- ✅ Chromecast (`com.google.android.apps.mediashell`)
- ✅ Bluetooth (`com.android.bluetooth`)
- ✅ TCL TV Core (`com.tcl.tv`, `com.tcl.tvinput`)
- ✅ Game Mode (`com.tcl.gamebar`)
- ✅ Remote Autopair (`com.tcl.autopair`)
- ✅ Miracast / AirPlay (`com.tcl.miracast`, `com.tcl.airplay2`)

---

## ❓ FAQ / Sıkça Sorulan Sorular

<details>
<summary><b>What happens if I factory reset? / Fabrika ayarlarına sıfırladığımda ne olur?</b></summary>
<b>EN:</b> All deleted apps will be restored. You just need to run the script again.<br>
<b>TR:</b> Silinen tüm uygulamalar geri yüklenir. Script'i tekrar çalıştırmanız yeterlidir.
</details>

<details>
<summary><b>Can I restore an app I accidentally deleted? / Bir uygulamayı yanlışlıkla sildim, geri yükleyebilir miyim?</b></summary>
<b>EN:</b> Yes! You can restore it using ADB: <code>adb shell cmd package install-existing &lt;package_name&gt;</code><br>
<b>TR:</b> Evet! ADB ile geri yükleyebilirsiniz: <code>adb shell cmd package install-existing &lt;paket_adi&gt;</code>
</details>

<details>
<summary><b>Is the script safe? / Script güvenli mi?</b></summary>
<b>EN:</b> The script is open-source. Packages are uninstalled with <code>--user 0</code>, meaning they are not deleted from the system partition.<br>
<b>TR:</b> Script açık kaynaklıdır. Paketler <code>--user 0</code> parametresiyle kaldırılır, yani sistem bölümünden silinmez.
</details>

---

## 📜 License / Lisans

This project is licensed under the [MIT License](LICENSE). / Bu proje MIT Lisansı ile lisanslanmıştır.

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/Livvaa">Livvaa</a>
</p>
