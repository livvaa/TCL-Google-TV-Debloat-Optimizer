# TCL Google TV Optimizer (Debloater) 🧹📺

<p align="center">
  <a href="README.md">🇹🇷 Türkçe</a> • 
  <a href="README_en.md">🇬🇧 English</a> • 
  <a href="README_ru.md">🇷🇺 Русский</a>
</p>

---

**Удалите ненужные приложения (bloatware) с вашего TCL Google TV с помощью одной команды.** Безопасно удаляйте рекламные сервисы, программы телеметрии и неиспользуемые системные приложения, чтобы повысить производительность вашего телевизора.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

## ⚡ Запуск одной командой

Откройте PowerShell и вставьте следующую команду:

```powershell
irm https://raw.githubusercontent.com/Livvaa/TCL-Google-TV-Debloat-Optimizer/main/tcl-debloat-optimizer.ps1 | iex
```

> **Предварительная установка не требуется.** Скрипт автоматически скачивает ADB от Google, выполняет процесс очистки и затем удаляет себя. Он не оставляет следов в вашей системе.

## 🎯 Что он делает?

| Функция | Описание |
|---|---|
| 🛡️ **Удаление телеметрии** | Удаляет Samba TV, телеметрию TCL и сервисы отслеживания использования. |
| 🚫 **Блокировка рекламы** | Очищает спонсорский контент и интерактивную рекламу на главном экране. |
| 🧹 **Очистка системы** | Удаляет бесполезные на телевизоре службы Android, такие как календарь, контакты и служба печати. |
| 📺 **Очистка стриминговых приложений** | Удаляет неиспользуемые предустановленные стриминговые платформы. |
| ⚡ **Повышение производительности** | Освобождает ~250+ МБ оперативной памяти и снижает фоновую нагрузку. |
| 🔒 **Безопасность** | Удаление происходит только с параметром `--user 0`. Все возвращается после сброса до заводских настроек. |
| 🧼 **Работа без следов** | Скачивает ADB, использует его и затем удаляет — не оставляет никаких следов на вашем ПК. |

## 📋 Удаленные пакеты

*Пакеты, перечисленные ниже, полностью удаляются.*

| Категория | Пакеты |
|---|---|
| **TCL Bloatware** | `com.tcl.ttvs`, `com.tcl.interactive`, `tv.samba.ssm.ui`, `com.tcl.waterfall.overseas`, `com.tcl.partnercustomizer`, `com.tcl.useragreement`, `com.tcl.logkit`, `com.tcl.guard`, `com.tcl.exhibit`, `com.tcl.messagebox`, `com.tcl.dashboard`, `com.tcl.tv.tclhome_passive`, `com.tcl.usercenter` |
| **Google/Android** | `com.google.android.tungsten.setupwraith`, `com.google.android.feedback`, `com.google.android.syncadapters.calendar`, `com.google.android.marvin.talkback`, `com.google.android.onetimeinitializer`, `com.google.android.videos`, `com.google.android.tts`, `com.google.android.partnersetup`, `com.google.android.play.games`, `com.android.providers.calendar`, `com.android.providers.contacts`, `com.android.printspooler`, `com.android.dreams.basic`, `com.android.wallpaper.livepicker`, `com.android.wallpaperbackup`, `com.android.htmlviewer`, `com.android.providers.userdictionary`, `com.android.cts.priv.ctsshim`, `com.android.cts.ctsshim`, `com.android.managedprovisioning`, `com.android.hotspot2.osulogin`, `com.android.soundpicker` |
| **Ненужные службы** | `com.tcl.channelplus`, `com.tcl.magiconnectfree`, `com.tcl.smartalexa`, `com.tcl.esticker`, `com.tcl.hearaid`, `com.tcl.repairguide`, `com.tcl.ocean.instructions`, `com.tcl.t_solo`, `com.tcl.suspension`, `com.tcl.ui_mediaCenter` |
| **Стриминговые платформы** | `com.iqiyi.i18n.tv`, `com.amazon.amazonvideo.livingroom`, `com.disney.disneyplus`, `com.exxen.android`, `com.digiturk.iq.mobil`, `com.turkcell.ott`, `com.netflix.ninja`, `com.google.android.youtube.tvmusic` |

## 🛡️ Защищенные пакеты

Следующие пакеты **обязательны** для работы телевизора и **никогда** не удаляются скриптом:
`YouTube`, `Google TV Главный экран`, `Google Ассистент`, `Play Маркет`, `Chromecast`, `Bluetooth`, `Игровой режим`, `Сопряжение пульта`.

## 📖 Перед началом работы

Выполните эти шаги на вашем телевизоре перед запуском скрипта:

1. Перейдите в **Настройки** > **Система** > **Об устройстве**
2. Нажмите на **"Номер сборки"** 7 раз
3. Вы должны увидеть сообщение **"Вы стали разработчиком"**
4. Перейдите в **Настройки** > **Система** > **Для разработчиков**
5. **ВКЛЮЧИТЕ "Отладка по USB"**
6. Убедитесь, что ваш телевизор и компьютер находятся в **одной сети WiFi**

<br>

---

<div align="center">

Сделано для TCL Google TV ❤️ by [Livvaa](https://github.com/Livvaa)

</div>
