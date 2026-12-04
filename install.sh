#!/data/data/com.termux/files/usr/bin/bash
pkg update -y && pkg install -y openjdk-17 wget unzip file binutils
mkdir -p ~/tools && cd ~/tools
[ ! -f "$PREFIX/bin/apktool" ] && wget -q https://raw.githubusercontent.com/iBotPeaches/Apktool/master/scripts/linux/apktool -O $PREFIX/bin/apktool && wget -q https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_2.9.3.jar -O $PREFIX/bin/apktool.jar && chmod +x$PREFIX/bin/apktool
[ ! -d "$HOME/tools/jadx" ] && wget -q https://github.com/skylot/jadx/releases/download/v1.5.0/jadx-1.5.0.zip && unzip -q jadx-1.5.0.zip -d ~/tools/jadx && ln -sf ~/tools/jadx/bin/jadx $PREFIX/bin/jadx && rm -f jadx-1.5.0.zip
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -f "$SCRIPT_DIR/bin/inspect" "$PREFIX/bin/inspect" && chmod +x "$PREFIX/bin/inspect"
echo "[+] Installed! Run: inspect <app.apk>"
