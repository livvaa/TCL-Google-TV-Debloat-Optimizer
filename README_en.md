# TCL Google TV Debloater 🧹📺

🇹🇷 **[Türkçe Oku](README.md)**

---

**Remove unnecessary applications (bloatware) from your TCL Google TV with a single command.** Safely uninstall ad services, telemetry software, and unused system applications to boost your TV's performance.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D6.svg?logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ADB](https://img.shields.io/badge/ADB-Auto%20Download-orange.svg?logo=android&logoColor=white)](https://developer.android.com/tools/releases/platform-tools)

## ⚡ Run with One Command

Open PowerShell and paste the following command:

```powershell
irm https://raw.githubusercontent.com/Livvaa/tcl-debloat/main/tcl-debloat.ps1 | iex
```

> **No installation required.** The script automatically downloads ADB from Google, performs the debloat process, and cleans up after itself. It leaves no trace on your system.

---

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

---

## 📋 Removed Packages

### 🔴 Category 1: TCL Bloatware (Telemetry & Ads)

| Package | Description |
|---|---|
| `com.tcl.ttvs` | TCL telemetry service — runs 5 background services |
| `com.tcl.interactive` | Interactive ad/recommendation service |
| `tv.samba.ssm.ui` | Samba TV — Viewing habit tracking software |
| `com.tcl.waterfall.overseas` | Sponsored content on the home screen |
| `com.tcl.partnercustomizer` | Partner service that forces app installations |
| `com.tcl.useragreement` | Data sharing permission service |
| `com.tcl.logkit` | Background log recording service |
| `com.tcl.guard` | Fake "speed booster/cleaner" |
| `com.tcl.exhibit` | Store demo mode |
| `com.tcl.messagebox` | Unnecessary notification box |
| `com.tcl.dashboard` | TCL control panel |
| `com.tcl.tv.tclhome_passive` | TCL Home ad plugin |
| `com.tcl.usercenter` | TCL user center |

### 🟠 Category 2: Android/Google Junk Packages

| Package | Description |
|---|---|
| `com.google.android.tungsten.setupwraith` | Setup wizard (takes ~100MB RAM after setup) |
| `com.google.android.feedback` | Google feedback service |
| `com.google.android.syncadapters.calendar` | Calendar sync |
| `com.google.android.marvin.talkback` | Screen reader (accessibility) |
| `com.google.android.onetimeinitializer` | One-time setup initializer |
| `com.google.android.videos` | Google TV Movie Rentals |
| `com.google.android.tts` | Text-to-Speech |
| `com.google.android.partnersetup` | Partner setup service |
| `com.google.android.youtube.tvmusic` | YouTube Music |
| `com.google.android.play.games` | Google Play Games |
| `com.android.providers.calendar` | Calendar provider |
| `com.android.providers.contacts` | Contacts provider |
| `com.android.printspooler` | Print spooler |
| `com.android.dreams.basic` | Basic screensaver |
| `com.android.wallpaper.livepicker` | Live wallpaper picker |
| `com.android.wallpaperbackup` | Wallpaper backup |
| `com.android.htmlviewer` | HTML viewer |
| `com.android.providers.userdictionary` | User dictionary |
| `com.android.cts.priv.ctsshim` | Compatibility test suite |
| `com.android.cts.ctsshim` | Compatibility test suite (2) |
| `com.android.managedprovisioning` | Work profile management |
| `com.android.hotspot2.osulogin` | Hotspot 2.0 login |
| `com.android.soundpicker` | Sound picker |

### 🟡 Category 3: Unused TCL Services

| Package | Description |
|---|---|
| `com.tcl.channelplus` | TCL Channel free channels |
| `com.tcl.magiconnectfree` | MagiConnect screen mirroring |
| `com.tcl.smartalexa` | Alexa integration |
| `com.tcl.esticker` | Decorative screen stickers |
| `com.tcl.hearaid` | Hearing aid support |
| `com.tcl.repairguide` | Repair guide |
| `com.tcl.ocean.instructions` | User manual |
| `com.tcl.t_solo` | T-Solo soundbar connection |
| `com.tcl.suspension` | Notification bubble service |
| `com.tcl.ui_mediaCenter` | Media center |

### 🟢 Category 4: Pre-installed Streaming Platforms

| Package | Application |
|---|---|
| `com.iqiyi.i18n.tv` | iQIYI |
| `com.amazon.amazonvideo.livingroom` | Amazon Prime Video |
| `com.disney.disneyplus` | Disney+ |
| `com.exxen.android` | Exxen |
| `com.digiturk.iq.mobil` | beIN Connect |
| `com.turkcell.ott` | TV+ (Turkcell) |

---

## 🛡️ Protected Packages

The following packages are **mandatory** for the TV to function and are **never** removed by the script:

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

## 📖 Before You Start

Complete these steps on your TV before running the script:

1. Go to **Settings** > **System** > **About**
2. Click **"Build Number"** 7 times
3. You should see a **"You are now a developer"** message
4. Go to **Settings** > **System** > **Developer Options**
5. **TURN ON "USB Debugging"**
6. Make sure your TV and PC are on the **same WiFi network**

---

## ❓ FAQ

<details>
<summary><b>What happens if I factory reset?</b></summary>

All deleted apps will be restored. You just need to run the script again.
</details>

<details>
<summary><b>Can I restore an app I accidentally deleted?</b></summary>

Yes! You can restore it using ADB:
```
adb shell cmd package install-existing <package_name>
```
</details>

<details>
<summary><b>Will Google Assistant continue to work?</b></summary>

Yes! Google Assistant's core packages (`com.google.android.katniss`) are protected.
</details>

<details>
<summary><b>Which TCL TV models is it compatible with?</b></summary>

It is compatible with all TCL TV models running Google TV. It may also work with Android TV models, but some packages might differ.
</details>

<details>
<summary><b>Is the script safe?</b></summary>

The script is open-source and you can review all the code. Packages are uninstalled with the `--user 0` parameter, meaning they are not deleted from the system partition. Everything returns with a factory reset. Additionally, it offers to **automatically turn off developer options** at the end of the process.
</details>

---

## 🤝 Contributing

If you've discovered new bloatware packages for different TCL models, feel free to send a pull request!

1. Fork this repo
2. Create a new branch (`git checkout -b new-packages`)
3. Commit your changes (`git commit -m 'Added new bloatware packages'`)
4. Push to the branch (`git push origin new-packages`)
5. Open a Pull Request

---

## 📜 License

This project is licensed under the [MIT License](LICENSE).

---

## ⭐ Support

If you found this project helpful, don't forget to leave a **star (⭐)**! It helps reach more people.

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/Livvaa">Livvaa</a>
</p>
