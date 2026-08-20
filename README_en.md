# TCL Google TV Optimizer (Debloater) 🧹📺

<p align="center">
  <a href="README.md">🇹🇷 Türkçe</a> • 
  <a href="README_en.md">🇬🇧 English</a> • 
  <a href="README_ru.md">🇷🇺 Русский</a>
</p>

---

**Remove unnecessary applications (bloatware) from your TCL Google TV with a single command.** Safely uninstall ad services, telemetry software, and unused system applications to boost your TV's performance.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

## ⚡ Run with One Command

Open PowerShell and paste the following command:

```powershell
irm https://raw.githubusercontent.com/Livvaa/tcl-google-tv-debloat-optimizer/main/tcl-debloat-optimizer.ps1 | iex
```

> **No installation required.** The script automatically downloads ADB from Google, performs the debloat process, and cleans up after itself. It leaves no trace on your system.

## 🎯 What does it do?

| Feature | Description |
|---|---|
| 🛡️ **Remove Telemetry** | Removes Samba TV, TCL telemetry, and usage tracking services. |
| 🚫 **Ad Blocker** | Cleans up sponsored content and interactive ads on the home screen. |
| 🧹 **System Cleanup** | Removes useless Android services on TV like calendar, contacts, and print spooler. |
| 📺 **Streaming App Cleanup** | Deletes unused pre-installed streaming platforms. |
| ⚡ **Performance Boost** | Frees up ~250+ MB of RAM and reduces background processing load. |
| 🔒 **Safe** | Uninstalls with `--user 0` only. Everything returns if you factory reset. |
| 🧼 **Traceless Execution** | Downloads ADB, uses it, and then deletes it — leaves zero trace on your PC. |

## 📋 Removed Packages

*The packages listed below are completely removed.*

| Category | Packages |
|---|---|
| **TCL Bloatware** | `com.tcl.ttvs`, `com.tcl.interactive`, `tv.samba.ssm.ui`, `com.tcl.waterfall.overseas`, `com.tcl.partnercustomizer`, `com.tcl.useragreement`, `com.tcl.logkit`, `com.tcl.guard`, `com.tcl.exhibit`, `com.tcl.messagebox`, `com.tcl.dashboard`, `com.tcl.tv.tclhome_passive`, `com.tcl.usercenter` |
| **Google/Android** | `com.google.android.tungsten.setupwraith`, `com.google.android.feedback`, `com.google.android.syncadapters.calendar`, `com.google.android.marvin.talkback`, `com.google.android.onetimeinitializer`, `com.google.android.videos`, `com.google.android.tts`, `com.google.android.partnersetup`, `com.google.android.play.games`, `com.android.providers.calendar`, `com.android.providers.contacts`, `com.android.printspooler`, `com.android.dreams.basic`, `com.android.wallpaper.livepicker`, `com.android.wallpaperbackup`, `com.android.htmlviewer`, `com.android.providers.userdictionary`, `com.android.cts.priv.ctsshim`, `com.android.cts.ctsshim`, `com.android.managedprovisioning`, `com.android.hotspot2.osulogin`, `com.android.soundpicker` |
| **Unused Services** | `com.tcl.channelplus`, `com.tcl.magiconnectfree`, `com.tcl.smartalexa`, `com.tcl.esticker`, `com.tcl.hearaid`, `com.tcl.repairguide`, `com.tcl.ocean.instructions`, `com.tcl.t_solo`, `com.tcl.suspension`, `com.tcl.ui_mediaCenter` |
| **Streaming Apps** | `com.iqiyi.i18n.tv`, `com.amazon.amazonvideo.livingroom`, `com.disney.disneyplus`, `com.exxen.android`, `com.digiturk.iq.mobil`, `com.turkcell.ott`, `com.netflix.ninja`, `com.google.android.youtube.tvmusic` |

## 🛡️ Protected Packages

The following packages are **mandatory** for the TV to function and are **never** removed by the script:
`YouTube`, `Google TV Home`, `Google Assistant`, `Play Store`, `Chromecast`, `Bluetooth`, `Game Mode`, `Remote Autopair`.

## 📖 Before You Start

Complete these steps on your TV before running the script:

1. Go to **Settings** > **System** > **About**
2. Click **"Build Number"** 7 times
3. You should see a **"You are now a developer"** message
4. Go to **Settings** > **System** > **Developer Options**
5. **TURN ON "USB Debugging"**
6. Make sure your TV and PC are on the **same WiFi network**

<br>

---

<div align="center">

Made for TCL Google TV ❤️ by [Livvaa](https://github.com/Livvaa)

</div>
