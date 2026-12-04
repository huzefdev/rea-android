<div align="center">

```text
╔══════════════════════════════════════════════════════════════════════╗
║                                                                      ║
║   ██████╗ ███████╗ █████╗      █████╗ ███╗   ██╗██████╗ ██████╗      ║
║   ██╔══██╗██╔════╝██╔══██╗    ██╔══██╗████╗  ██║██╔══██╗██╔══██╗     ║
║   ██████╔╝█████╗  ███████║    ███████║██╔██╗ ██║██║  ██║██████╔╝     ║
║   ██╔══██╗██╔══╝  ██╔══██║    ██╔══██║██║╚██╗██║██║  ██║██╔══██╗     ║
║   ██║  ██║███████╗██║  ██║    ██║  ██║██║ ╚████║██████╔╝██║  ██║     ║
║   ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝    ╚═╝  ╚═╝╚═╝  ╚═══╝╚═════╝ ╚═╝  ╚═╝     ║
║                                                                      ║
║        MOBILE STATIC & APK INSPECTOR  •  NO ROOT  •  NO PC           ║
║                     ENGINEERED BY HUZEF DEV                          ║
║                                                                      ║
╚══════════════════════════════════════════════════════════════════════╝
```

**`PLATFORM: ANDROID (TERMUX)`** • **`ROOT: NOT REQUIRED`** • **`ENGINE: APKTOOL + JADX`** • **`RELEASE: v1.0.0`**

</div>

---

### Overview

**REA Android** is a terminal-native static inspection utility engineered for **Termux**. It automates binary fingerprinting, native `.so` library auditing, `AndroidManifest.xml` extraction, and DEX-to-Java decompilation on unrooted Android devices without requiring a desktop workstation.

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
1. Install the latest **Termux** app from **F-Droid** (avoid the outdated Play Store build).
2. Open Termux and grant storage permission so you can access APKs in your `Downloads` folder:
```bash
termux-setup-storage
```

#### Step 2: One-Command Installation
Copy and paste these commands into Termux to clone the repository and automatically install `openjdk-17`, `apktool`, `jadx`, and the `inspect` CLI command:
```bash
pkg update -y && pkg install -y git
git clone https://github.com/huzefdev/rea-android.git
cd rea-android
bash install.sh
```

#### Step 3: Inspect Any APK File
Run `inspect` followed by the path to your target APK:
```bash
inspect /sdcard/Download/your_app.apk
```

#### Step 4: Browse Extracted Code & Manifest
Once finished, open the generated `./inspect_out_<appname>/` directory:
```bash
cd inspect_out_*
ls
```
* **`resources/AndroidManifest.xml`** — Declared permissions, activities, services, and package metadata.
* **`resources/res/`** — Decoded XML UI layouts, strings, and assets.
* **`source/`** — Decompiled Java classes and application logic.

---

### Disclaimer

Built strictly for **educational research, learning Android application architecture, and auditing open-source or self-built applications**.

---

<div align="center">
  <b>Engineered by <a href="[https://github.com/huzefdev](https://github.com/huzefdev)">Huzef Dev</a></b> • <a href="[https://youtube.com/@HuzefDev](https://youtube.com/@HuzefDev)">YouTube</a>
</div>
