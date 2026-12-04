<div align="center">

## NO ROOT • NO PC • 100% TERMUX NATIVE

**`PLATFORM: ANDROID (TERMUX)`** • **`ROOT: NOT REQUIRED`** • **`ENGINE: APKTOOL + JADX`** • **`RELEASE: v1.0.0`** • **`AUTHOR: HUZEF DEV`**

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

### Quick Install (Termux)

```bash
git clone https://github.com/huzefdev/rea-android.git
cd rea-android
bash install.sh
```

### Usage

```bash
inspect path/to/application.apk
```

### Disclaimer

Built strictly for **educational research, learning Android app architecture, and auditing open-source or self-built applications**.

---

<div align="center">
  <sub>Built by <a href="[https://github.com/huzefdev](https://github.com/huzefdev)"><b>Huzef Dev</b></a> • <a href="[https://youtube.com/@HuzefDev](https://youtube.com/@HuzefDev)">YouTube</a></sub>
</div>
