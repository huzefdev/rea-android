<div align="center">

# REA ANDROID — MOBILE STATIC INSPECTOR

**`NO ROOT` • `NO PC` • `100% TERMUX NATIVE` • `BY HUZEF DEV`**

<br>

[![Watch Full Video Walkthrough on YouTube](https://img.youtube.com/vi/eyyL8VxHY64/maxresdefault.jpg)](https://youtu.be/eyyL8VxHY64)

**[▶ Watch Full Video Walkthrough on YouTube](https://youtu.be/eyyL8VxHY64)**

</div>

---

### Overview

**REA Android** is a terminal-native static inspection utility engineered for **Termux**. It automates binary fingerprinting, native `.so` library auditing, `AndroidManifest.xml` extraction, and DEX-to-Java decompilation on unrooted Android devices without requiring a PC[span_1](start_span)[span_1](end_span).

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
1. Install the latest **Termux** app from **F-Droid** (do not use the outdated Play Store version)[span_2](start_span)[span_2](end_span).
2. Open Termux and grant storage access so you can inspect APKs from your `Downloads` folder[span_3](start_span)[span_3](end_span):
```bash
termux-setup-storage
```

#### Step 2: One-Command Installation
Copy and paste these commands into Termux to clone the repository and auto-install `openjdk-17`, `apktool`, `jadx`, and the `inspect` CLI tool[span_4](start_span)[span_4](end_span):
```bash
pkg update -y && pkg install -y git
git clone https://github.com/huzefdev/rea-android.git
cd rea-android
bash install.sh
```

#### Step 3: Inspect Any APK File
Run `inspect` followed by the path to your APK file[span_5](start_span)[span_5](end_span):
```bash
inspect /sdcard/Download/your_app.apk
```

#### Step 4: View Extracted Code & Manifest
Once complete, a new folder (`./inspect_out_<appname>/`) is created in your current directory:
```bash
cd inspect_out_*
ls
```
* **`resources/AndroidManifest.xml`** — Declared permissions, activities, and app configuration.
* **`resources/res/`** — Decoded XML layouts, strings, and assets.
* **`source/`** — Decompiled Java classes and application logic.

---

### Disclaimer

Built strictly for **educational research, learning Android app architecture, and auditing open-source or self-built applications**.

---

<div align="center">
  <b>Engineered by <a href="[https://github.com/huzefdev](https://github.com/huzefdev)">Huzef Dev</a></b> • <a href="[https://youtu.be/eyyL8VxHY64](https://youtu.be/eyyL8VxHY64)">YouTube Walkthrough</a>
</div>
