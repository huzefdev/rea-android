#!/data/data/com.termux/files/usr/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[*] Installing REA Android Inspector dependencies..."
pkg update -y && pkg install -y openjdk-17 wget unzip file binutils

mkdir -p "$HOME/tools"

if [ ! -f "$PREFIX/bin/apktool" ]; then
  echo "[*] Installing apktool..."
  wget -q [https://raw.githubusercontent.com/iBotPeaches/Apktool/master/scripts/linux/apktool](https://raw.githubusercontent.com/iBotPeaches/Apktool/master/scripts/linux/apktool) -O "$PREFIX/bin/apktool"
  wget -q [https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_2.9.3.jar](https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_2.9.3.jar) -O "$PREFIX/bin/apktool.jar"
  chmod +x "$PREFIX/bin/apktool"
fi

if [ ! -d "$HOME/tools/jadx" ]; then
  echo "[*] Installing jadx..."
  wget -q [https://github.com/skylot/jadx/releases/download/v1.5.0/jadx-1.5.0.zip](https://github.com/skylot/jadx/releases/download/v1.5.0/jadx-1.5.0.zip) -O "$HOME/tools/jadx.zip"
  unzip -q "$HOME/tools/jadx.zip" -d "$HOME/tools/jadx"
  ln -sf "$HOME/tools/jadx/bin/jadx" "$PREFIX/bin/jadx"
  rm -f "$HOME/tools/jadx.zip"
fi

cp -f "$SCRIPT_DIR/bin/inspect" "$PREFIX/bin/inspect"
chmod +x "$PREFIX/bin/inspect"

echo "[+] Installed successfully! Run: inspect <app.apk>"
