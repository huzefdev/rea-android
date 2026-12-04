<div align="center">

<img src="[https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=25&duration=3000&pause=1000&color=F59E0B&center=true&vCenter=true&width=680&lines=REA+ANDROID+%7C+MOBILE+STATIC+INSPECTOR;NO+ROOT+%E2%80%A2+NO+PC+%E2%80%A2+100%25+TERMUX+NATIVE;ENGINEERED+BY+HUZEF+DEV](https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=25&duration=3000&pause=1000&color=F59E0B&center=true&vCenter=true&width=680&lines=REA+ANDROID+%7C+MOBILE+STATIC+INSPECTOR;NO+ROOT+%E2%80%A2+NO+PC+%E2%80%A2+100%25+TERMUX+NATIVE;ENGINEERED+BY+HUZEF+DEV)" alt="REA Android" />

<p>
  <img src="[https://img.shields.io/badge/Platform-Android%20(Termux)-0B0F19?style=for-the-badge&logo=android&logoColor=F59E0B](https://img.shields.io/badge/Platform-Android%20(Termux)-0B0F19?style=for-the-badge&logo=android&logoColor=F59E0B)" />
  <img src="[https://img.shields.io/badge/Root-Not%20Required-0B0F19?style=for-the-badge&logoColor=F59E0B](https://img.shields.io/badge/Root-Not%20Required-0B0F19?style=for-the-badge&logoColor=F59E0B)" />
  <img src="[https://img.shields.io/badge/Engine-Apktool%20%2B%20Jadx-0B0F19?style=for-the-badge&logoColor=F59E0B](https://img.shields.io/badge/Engine-Apktool%20%2B%20Jadx-0B0F19?style=for-the-badge&logoColor=F59E0B)" />
  <img src="[https://img.shields.io/badge/Release-v1.0.0-0B0F19?style=for-the-badge&logoColor=F59E0B](https://img.shields.io/badge/Release-v1.0.0-0B0F19?style=for-the-badge&logoColor=F59E0B)" />
  <img src="[https://img.shields.io/badge/Author-Huzef%20Dev-F59E0B?style=for-the-badge&logo=github&logoColor=0B0F19](https://img.shields.io/badge/Author-Huzef%20Dev-F59E0B?style=for-the-badge&logo=github&logoColor=0B0F19)" />
</p>

</div>

---

### Overview

**REA Android** is a terminal-native static inspection utility engineered for **Termux**. It automates binary fingerprinting, native `.so` library auditing, `AndroidManifest.xml` extraction, and DEX-to-Java decompilation on unrooted Android devices without requiring a PC.

### Pipeline Architecture

```text
  [ target.apk ]
        │
        ├──► 01. Fingerprint   ──► File metadata & architecture check
        ├──► 02. Native Audit  ──► Scans embedded .so C/C++ libraries
        ├──► 03. Unpack        ──► Extracts AndroidManifest.xml & res/ (apktool)
        └──► 04. Decompile     ──► Generates readable Java source tree (jadx)
```

---

### Step-by-Step User Guide

#### Step 1: Install Termux & Setup Storage
1. Install the latest **Termux** app from **F-Droid** (do not use the outdated Play Store version).
2. Open Termux and grant storage access so you can inspect APKs from your `Downloads` folder:
```bash
termux-setup-storage
```

#### Step 2: One-Command Installation
Copy and paste these commands into Termux to clone the repository and auto-install `openjdk-17`, `apktool`, `jadx`, and the `inspect` CLI tool:
```bash
pkg update -y && pkg install -y git
git clone https://github.com/huzefdev/rea-android.git
cd rea-android
bash install.sh
```

#### Step 3: Inspect Any APK File
Run the `inspect` command followed by the path to your APK file:
```bash
inspect /sdcard/Download/your_app.apk
```

#### Step 4: View Extracted Code & Manifest
Once complete, a new folder (`./inspect_out_<appname>/`) is created in your current directory:
```bash
cd inspect_out_*
ls
```
* **`resources/AndroidManifest.xml`** — View declared permissions, activities, and app configuration.
* **`resources/res/`** — View extracted XML layouts, strings, and assets.
* **`source/`** — Browse decompiled Java classes and application logic.

---

### Disclaimer

Built strictly for **educational research, learning Android app architecture, and auditing open-source or self-built applications**.

---

<div align="center">
  <sub>Built by <a href="[https://github.com/huzefdev](https://github.com/huzefdev)"><b>Huzef Dev</b></a> • <a href="[https://youtube.com/@HuzefDev](https://youtube.com/@HuzefDev)">YouTube</a></sub>
</div>
