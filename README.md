# TCL Google TV Optimizer (Debloater) 🧹📺

<p align="center">
  <a href="README.md">🇹🇷 Türkçe</a> • 
  <a href="README_en.md">🇬🇧 English</a> • 
  <a href="README_ru.md">🇷🇺 Русский</a>
</p>

---

**TCL Google TV'nizden gereksiz uygulamaları (bloatware) tek komutla temizleyin.** Reklam servisleri, veri toplama yazılımları ve kullanılmayan sistem uygulamalarını güvenle kaldırarak TV'nizin performansını artırın.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

## ⚡ Tek Komutla Çalıştır

PowerShell'i açın ve aşağıdaki komutu yapıştırın:

```powershell
irm https://raw.githubusercontent.com/Livvaa/TCL-Google-TV-Debloat-Optimizer/main/tcl-debloat-optimizer.ps1 | iex
```

> **Hiçbir ön kurulum gerekmez.** Script, Google'dan ADB'yi otomatik indirir, işlemi yapar ve sonunda kendini temizler. Sisteminizde hiçbir iz bırakmaz.

## 🎯 Ne Yapar?

| Özellik | Açıklama |
|---|---|
| 🛡️ **Veri Toplama Kaldırma** | Samba TV, TCL telemetri ve kullanım takip servislerini siler |
| 🚫 **Reklam Engelleme** | Ana ekran sponsorlu içerikleri ve interaktif reklamları temizler |
| 🧹 **Sistem Temizliği** | TV'de yeri olmayan takvim, kişiler, yazıcı gibi Android servislerini kaldırır |
| 📺 **Yayın Platformu Temizliği** | Kullanmadığınız ön yüklü yayın platformlarını siler |
| ⚡ **Performans Artışı** | ~250+ MB RAM ve arka plan servis yükünden kurtulursunuz |
| 🔒 **Güvenli** | Sadece `--user 0` ile kaldırır, fabrika ayarlarına dönünce her şey geri gelir |
| 🧼 **İzsiz Çalışma** | ADB'yi indirir, kullanır ve sonra siler — sisteminizde iz bırakmaz |

## 📋 Kaldırılan Uygulamalar

*Aşağıdaki listedeki paketler tamamen kaldırılır.*

| Kategori | Paketler |
|---|---|
| **TCL Bloatware** | `com.tcl.ttvs`, `com.tcl.interactive`, `tv.samba.ssm.ui`, `com.tcl.waterfall.overseas`, `com.tcl.partnercustomizer`, `com.tcl.useragreement`, `com.tcl.logkit`, `com.tcl.guard`, `com.tcl.exhibit`, `com.tcl.messagebox`, `com.tcl.dashboard`, `com.tcl.tv.tclhome_passive`, `com.tcl.usercenter` |
| **Google/Android** | `com.google.android.tungsten.setupwraith`, `com.google.android.feedback`, `com.google.android.syncadapters.calendar`, `com.google.android.marvin.talkback`, `com.google.android.onetimeinitializer`, `com.google.android.videos`, `com.google.android.tts`, `com.google.android.partnersetup`, `com.google.android.play.games`, `com.android.providers.calendar`, `com.android.providers.contacts`, `com.android.printspooler`, `com.android.dreams.basic`, `com.android.wallpaper.livepicker`, `com.android.wallpaperbackup`, `com.android.htmlviewer`, `com.android.providers.userdictionary`, `com.android.cts.priv.ctsshim`, `com.android.cts.ctsshim`, `com.android.managedprovisioning`, `com.android.hotspot2.osulogin`, `com.android.soundpicker` |
| **Gereksiz Servisler** | `com.tcl.channelplus`, `com.tcl.magiconnectfree`, `com.tcl.smartalexa`, `com.tcl.esticker`, `com.tcl.hearaid`, `com.tcl.repairguide`, `com.tcl.ocean.instructions`, `com.tcl.t_solo`, `com.tcl.suspension`, `com.tcl.ui_mediaCenter` |
| **Yayın Platformları** | `com.iqiyi.i18n.tv`, `com.amazon.amazonvideo.livingroom`, `com.disney.disneyplus`, `com.exxen.android`, `com.digiturk.iq.mobil`, `com.turkcell.ott`, `com.netflix.ninja`, `com.google.android.youtube.tvmusic` |

## 🛡️ Dokunulmayan Kritik Paketler

Aşağıdaki paketler TV'nin çalışması için **zorunludur** ve script tarafından **kesinlikle kaldırılmaz**:
`YouTube`, `Google TV Ana Ekranı`, `Google Asistan`, `Play Store`, `Chromecast`, `Bluetooth`, `Oyun Modu`, `Kumanda Eşleştirme`.

## 📖 Başlamadan Önce

Script çalıştırmadan önce TV'nizde şu adımları tamamlayın:

1. **Ayarlar** > **Sistem** > **Hakkında** bölümüne gidin
2. **"Derleme Numarası"** üzerine **7 kez** tıklayın
3. **"Artık bir gelistiricisiniz"** mesajını görmelisiniz
4. **Ayarlar** > **Sistem** > **Geliştirici Seçenekleri**'ne gidin
5. **"USB Hata Ayıklama"** seçeneğini **AÇIN**
6. TV ve bilgisayarınızın **aynı WiFi ağında** olduğundan emin olun

<br>

---

<div align="center">

TCL Google TV için yapıldı ❤️ by [Livvaa](https://github.com/Livvaa)

</div>
