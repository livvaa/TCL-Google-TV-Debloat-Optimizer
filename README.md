# TCL Google TV Debloater 🧹📺

🇬🇧 **[Read in English](README_en.md)**

---

**TCL Google TV'nizden gereksiz uygulamaları (bloatware) tek komutla temizleyin.** Reklam servisleri, veri toplama yazılımları ve kullanılmayan sistem uygulamalarını güvenle kaldırarak TV'nizin performansını artırın.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

## ⚡ Tek Komutla Çalıştır

PowerShell'i açın ve aşağıdaki komutu yapıştırın:

```powershell
irm https://raw.githubusercontent.com/Livvaa/tcl-debloat/main/tcl-debloat.ps1 | iex
```

> **Hiçbir ön kurulum gerekmez.** Script, Google'dan ADB'yi otomatik indirir, işlemi yapar ve sonunda kendini temizler. Sisteminizde hiçbir iz bırakmaz.

---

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

---

## 📋 Kaldırılan Uygulamalar

### 🔴 Kategori 1: TCL Bloatware (Veri Toplama ve Reklam)
> Bu paketler arka planda sürekli çalışarak veri toplar, reklam gösterir ve TV'yi yavaşlatır.

| Paket | Açıklama |
|---|---|
| `com.tcl.ttvs` | TCL telemetri servisi — 5 ayrı arka plan servisi çalıştırır |
| `com.tcl.interactive` | İnteraktif reklam/öneri servisi |
| `tv.samba.ssm.ui` | Samba TV — İzleme alışkanlığı takip yazılımı |
| `com.tcl.waterfall.overseas` | Ana ekranda sponsorlu içerik |
| `com.tcl.partnercustomizer` | Zorla uygulama kuran iş ortağı servisi |
| `com.tcl.useragreement` | Veri paylaşım izni servisi |
| `com.tcl.logkit` | Arka plan log kaydı servisi |
| `com.tcl.guard` | Sahte "hızlandırıcı/temizleyici" |
| `com.tcl.exhibit` | Mağaza demo modu |
| `com.tcl.messagebox` | Gereksiz bildirim kutusu |
| `com.tcl.dashboard` | TCL kontrol paneli |
| `com.tcl.tv.tclhome_passive` | TCL Home reklam eklentisi |
| `com.tcl.usercenter` | TCL kullanıcı merkezi |

### 🟠 Kategori 2: Android/Google Gereksiz Paketler
> TV'de hiçbir işe yaramayan telefon özellikleri ve tamamlanmış kurulum servisleri.

| Paket | Açıklama |
|---|---|
| `com.google.android.tungsten.setupwraith` | Kurulum sihirbazı (kurulum bitti, ~100 MB RAM boşuna) |
| `com.google.android.feedback` | Google geri bildirim servisi |
| `com.google.android.syncadapters.calendar` | Takvim senkronizasyonu |
| `com.google.android.marvin.talkback` | Ekran okuyucu (erişilebilirlik) |
| `com.google.android.onetimeinitializer` | Tek seferlik kurulum başlatıcı |
| `com.google.android.videos` | Google TV Film Kiralama |
| `com.google.android.tts` | Metin okuma (Text-to-Speech) |
| `com.google.android.partnersetup` | İş ortağı kurulum servisi |
| `com.google.android.youtube.tvmusic` | YouTube Music |
| `com.google.android.play.games` | Google Play Oyunlar |
| `com.android.providers.calendar` | Takvim sağlayıcı |
| `com.android.providers.contacts` | Kişiler sağlayıcı |
| `com.android.printspooler` | Yazıcı kuyruğu |
| `com.android.dreams.basic` | Temel ekran koruyucu |
| `com.android.wallpaper.livepicker` | Canlı duvar kağıdı seçici |
| `com.android.wallpaperbackup` | Duvar kağıdı yedekleme |
| `com.android.htmlviewer` | HTML görüntüleyici |
| `com.android.providers.userdictionary` | Kullanıcı sözlüğü |
| `com.android.cts.priv.ctsshim` | Uyumluluk test paketi |
| `com.android.cts.ctsshim` | Uyumluluk test paketi (2) |
| `com.android.managedprovisioning` | İş profili yönetimi |
| `com.android.hotspot2.osulogin` | Hotspot 2.0 giriş |
| `com.android.soundpicker` | Ses seçici |

### 🟡 Kategori 3: Kullanılmayan TCL Servisleri

| Paket | Açıklama |
|---|---|
| `com.tcl.channelplus` | TCL Channel ücretsiz kanallar |
| `com.tcl.magiconnectfree` | MagiConnect telefon yansıtma |
| `com.tcl.smartalexa` | Alexa entegrasyonu |
| `com.tcl.esticker` | Dekoratif ekran sticker'ları |
| `com.tcl.hearaid` | İşitme cihazı desteği |
| `com.tcl.repairguide` | Tamir rehberi |
| `com.tcl.ocean.instructions` | Kullanım kılavuzu |
| `com.tcl.t_solo` | T-Solo soundbar bağlantısı |
| `com.tcl.suspension` | Bildirim baloncuğu servisi |
| `com.tcl.ui_mediaCenter` | Medya merkezi |

### 🟢 Kategori 4: Ön Yüklü Yayın Platformları

| Paket | Uygulama |
|---|---|
| `com.iqiyi.i18n.tv` | iQIYI |
| `com.amazon.amazonvideo.livingroom` | Amazon Prime Video |
| `com.disney.disneyplus` | Disney+ |
| `com.exxen.android` | Exxen |
| `com.digiturk.iq.mobil` | beIN Connect |
| `com.turkcell.ott` | TV+ (Turkcell) |

---

## 🛡️ Dokunulmayan Kritik Paketler

Aşağıdaki paketler TV'nin çalışması için **zorunludur** ve script tarafından **kesinlikle kaldırılmaz**:

- ✅ YouTube (`com.google.android.youtube.tv`)
- ✅ Netflix (`com.netflix.ninja`)
- ✅ Google TV Ana Ekranı (`com.google.android.apps.tv.launcherx`)
- ✅ Google Asistan (`com.google.android.katniss`)
- ✅ Google Play Store (`com.android.vending`)
- ✅ Google Play Servisleri (`com.google.android.gms`)
- ✅ Chromecast (`com.google.android.apps.mediashell`)
- ✅ Bluetooth (`com.android.bluetooth`)
- ✅ TCL TV Çekirdeği (`com.tcl.tv`, `com.tcl.tvinput`)
- ✅ Oyun Modu (`com.tcl.gamebar`)
- ✅ Kumanda Eşleştirme (`com.tcl.autopair`)
- ✅ Miracast / AirPlay (`com.tcl.miracast`, `com.tcl.airplay2`)

---

## 📖 Başlamadan Önce

Script çalıştırmadan önce TV'nizde şu adımları tamamlayın:

1. **Ayarlar** > **Sistem** > **Hakkında** bölümüne gidin
2. **"Derleme Numarası"** (Build Number) üzerine **7 kez** tıklayın
3. **"Artık bir gelistiricisiniz"** mesajını görmelisiniz
4. **Ayarlar** > **Sistem** > **Geliştirici Seçenekleri**'ne gidin
5. **"USB Hata Ayıklama"** (USB Debugging) seçeneğini **AÇIN**
6. TV ve bilgisayarınızın **aynı WiFi ağında** olduğundan emin olun

---

## ❓ Sıkça Sorulan Sorular

<details>
<summary><b>Fabrika ayarlarına sıfırladığımda ne olur?</b></summary>

Silinen tüm uygulamalar geri yüklenir. Script'i tekrar çalıştırmanız yeterlidir.
</details>

<details>
<summary><b>Bir uygulamayı yanlışlıkla sildim, geri yükleyebilir miyim?</b></summary>

Evet! ADB ile geri yükleyebilirsiniz:
```
adb shell cmd package install-existing <paket_adi>
```
</details>

<details>
<summary><b>Google Asistan çalışmaya devam eder mi?</b></summary>

Evet! Google Asistan'ın çekirdek paketleri (`com.google.android.katniss`) korunmaktadır.
</details>

<details>
<summary><b>Hangi TCL TV modelleriyle uyumlu?</b></summary>

Google TV işletim sistemine sahip tüm TCL TV modelleriyle uyumludur. Android TV modelleriyle de çalışabilir ancak bazı paketler farklılık gösterebilir.
</details>

<details>
<summary><b>Script güvenli mi?</b></summary>

Script açık kaynaklıdır ve tüm kodları inceleyebilirsiniz. Paketler `--user 0` parametresiyle kaldırılır, yani sistem bölümünden silinmez. Fabrika ayarlarına sıfırlama ile her şey geri gelir. Ayrıca işlem sonunda **otomatik olarak geliştirici seçeneklerini kapatmayı** teklif eder.
</details>

---

## 🤝 Katkıda Bulunma

Farklı TCL modelleri için yeni bloatware paketleri tespit ettiyseniz, pull request göndermekten çekinmeyin!

1. Bu repo'yu fork edin
2. Yeni bir branch oluşturun (`git checkout -b yeni-paketler`)
3. Değişikliklerinizi commit edin (`git commit -m 'Yeni bloatware paketleri eklendi'`)
4. Branch'inizi push edin (`git push origin yeni-paketler`)
5. Pull Request açın

---

## 📜 Lisans

Bu proje [MIT Lisansı](LICENSE) ile lisanslanmıştır.

---

## ⭐ Beğendiyseniz

Bu proje işinize yaradıysa **yıldız (⭐)** bırakmayı unutmayın! Daha fazla kişiye ulaşmasına yardımcı olur.

---

<p align="center">
  <b>TCL Google TV Debloater</b> ile yapıldı ❤️ by <a href="https://github.com/Livvaa">Livvaa</a>
</p>
