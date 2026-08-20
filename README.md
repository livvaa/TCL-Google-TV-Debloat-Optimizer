# TCL Google TV Debloater 🧹📺

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

<br>

<details open>
<summary><h2>🇹🇷 Türkçe Oku (Turkish)</h2></summary>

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

### 📋 Kaldırılan Uygulamalar

*Aşağıdaki listedeki paketler tamamen kaldırılır.*

| Kategori | Açıklama |
|---|---|
| **TCL Bloatware** | `com.tcl.ttvs`, `com.tcl.interactive`, `tv.samba.ssm.ui`, `com.tcl.waterfall.overseas`, `com.tcl.partnercustomizer`, `com.tcl.useragreement`, `com.tcl.logkit`, `com.tcl.guard`, `com.tcl.exhibit`, `com.tcl.messagebox`, `com.tcl.dashboard`, `com.tcl.tv.tclhome_passive`, `com.tcl.usercenter` |
| **Google/Android** | `com.google.android.tungsten.setupwraith`, `com.google.android.feedback`, `com.google.android.syncadapters.calendar`, `com.google.android.marvin.talkback`, `com.google.android.onetimeinitializer`, `com.google.android.videos`, `com.google.android.tts`, `com.google.android.partnersetup`, `com.google.android.youtube.tvmusic`, `com.google.android.play.games`, `com.android.providers.calendar`, `com.android.providers.contacts`, `com.android.printspooler`, `com.android.dreams.basic`, `com.android.wallpaper.livepicker`, `com.android.wallpaperbackup`, `com.android.htmlviewer`, `com.android.providers.userdictionary`, `com.android.cts.priv.ctsshim`, `com.android.cts.ctsshim`, `com.android.managedprovisioning`, `com.android.hotspot2.osulogin`, `com.android.soundpicker` |
| **Kullanılmayan Servisler** | `com.tcl.channelplus`, `com.tcl.magiconnectfree`, `com.tcl.smartalexa`, `com.tcl.esticker`, `com.tcl.hearaid`, `com.tcl.repairguide`, `com.tcl.ocean.instructions`, `com.tcl.t_solo`, `com.tcl.suspension`, `com.tcl.ui_mediaCenter` |
| **Yayın Platformları** | `com.iqiyi.i18n.tv`, `com.amazon.amazonvideo.livingroom`, `com.disney.disneyplus`, `com.exxen.android`, `com.digiturk.iq.mobil`, `com.turkcell.ott` |

### 🛡️ Dokunulmayan Kritik Paketler

Aşağıdaki paketler TV'nin çalışması için **zorunludur** ve script tarafından **kesinlikle kaldırılmaz**:
`YouTube`, `Netflix`, `Google TV Ana Ekranı`, `Google Asistan`, `Play Store`, `Chromecast`, `Bluetooth`, `Oyun Modu`, `Kumanda Eşleştirme`.

### 📖 Başlamadan Önce

Script çalıştırmadan önce TV'nizde şu adımları tamamlayın:

1. **Ayarlar** > **Sistem** > **Hakkında** bölümüne gidin
2. **"Derleme Numarası"** üzerine **7 kez** tıklayın
3. **"Artık bir gelistiricisiniz"** mesajını görmelisiniz
4. **Ayarlar** > **Sistem** > **Geliştirici Seçenekleri**'ne gidin
5. **"USB Hata Ayıklama"** seçeneğini **AÇIN**
6. TV ve bilgisayarınızın **aynı WiFi ağında** olduğundan emin olun

</details>

<details>
<summary><h2>🇬🇧 Read in English</h2></summary>

**Remove unnecessary applications (bloatware) from your TCL Google TV with a single command.** Safely uninstall ad services, telemetry software, and unused system applications to boost your TV's performance.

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

</details>

<details>
<summary><h2>🇷🇺 Читать на русском (Russian)</h2></summary>

**Удалите ненужные приложения (bloatware) с вашего TCL Google TV с помощью одной команды.** Безопасно удаляйте рекламные сервисы, программы телеметрии и неиспользуемые системные приложения, чтобы повысить производительность вашего телевизора.

### ⚡ Запуск одной командой

Откройте PowerShell и вставьте следующую команду:

```powershell
irm https://raw.githubusercontent.com/Livvaa/tcl-debloat/main/tcl-debloat.ps1 | iex
```

> **Предварительная установка не требуется.** Скрипт автоматически скачивает ADB от Google, выполняет процесс очистки и затем удаляет себя. Он не оставляет следов в вашей системе.

### 🎯 Что он делает?

| Функция | Описание |
|---|---|
| 🛡️ **Удаление телеметрии** | Удаляет Samba TV, телеметрию TCL и сервисы отслеживания использования. |
| 🚫 **Блокировка рекламы** | Очищает спонсорский контент и интерактивную рекламу на главном экране. |
| 🧹 **Очистка системы** | Удаляет бесполезные на телевизоре службы Android, такие как календарь, контакты и служба печати. |
| 📺 **Очистка приложений для стриминга** | Удаляет неиспользуемые предустановленные стриминговые платформы. |
| ⚡ **Повышение производительности** | Освобождает ~250+ МБ оперативной памяти и снижает фоновую нагрузку. |
| 🔒 **Безопасность** | Удаление происходит только с параметром `--user 0`. Все возвращается после сброса до заводских настроек. |
| 🧼 **Работа без следов** | Скачивает ADB, использует его и затем удаляет — не оставляет никаких следов на вашем ПК. |

### 📖 Перед началом работы

Выполните эти шаги на вашем телевизоре перед запуском скрипта:

1. Перейдите в **Настройки** > **Система** > **Об устройстве**
2. Нажмите на **"Номер сборки"** 7 раз
3. Вы должны увидеть сообщение **"Вы стали разработчиком"**
4. Перейдите в **Настройки** > **Система** > **Для разработчиков**
5. **ВКЛЮЧИТЕ "Отладка по USB"**
6. Убедитесь, что ваш телевизор и компьютер находятся в **одной сети WiFi**

</details>

<br>

---

<div align="center">

TCL Google TV için yapıldı ❤️ by [Livvaa](https://github.com/Livvaa)

</div>
