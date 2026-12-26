#!/data/data/com.termux/files/usr/bin/bash

set -e

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
TERMUX_BIN="/data/data/com.termux/files/usr/bin"

echo "=================================="
echo "       CHEAT CLIP PRO"
echo "=================================="

if ! command -v proot-distro >/dev/null 2>&1; then
    echo "ERROR: proot-distro tidak ditemukan. Pasang dari Termux: pkg install proot-distro"
    exit 1
fi

if ! command -v node >/dev/null 2>&1; then
    echo "ERROR: Node.js tidak ditemukan di Termux. Pasang: pkg install nodejs-lts"
    exit 1
fi

if curl -fsS --max-time 2 http://127.0.0.1:8000/docs -o /dev/null; then
    echo "Backend sudah aktif di port 8000."
    echo "Buka: http://127.0.0.1:8000/docs"
    exit 0
fi

echo "Menjalankan backend melalui Ubuntu..."
echo "Source: $ROOT_DIR"

# Node.js dipasang di Termux, sedangkan Python dan dependency backend
# dipasang di Ubuntu. Tambahkan PATH Termux saat menjalankan launcher di PRoot.
exec proot-distro login ubuntu -- bash -lc "export PATH='$TERMUX_BIN':\$PATH; cd '$ROOT_DIR' && node scripts/start-backend.js"
