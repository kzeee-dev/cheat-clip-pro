#!/data/data/com.termux/files/usr/bin/bash

set -e

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(basename "$ROOT_DIR")"

echo "=================================="
echo "       CHEAT CLIP PRO"
echo "=================================="

if ! command -v proot-distro >/dev/null 2>&1; then
    echo "ERROR: proot-distro tidak ditemukan. Pasang: pkg install proot-distro"
    exit 1
fi

if ! proot-distro list | grep -qE '^ubuntu([[:space:]]|$)'; then
    echo "ERROR: Ubuntu belum terpasang. Jalankan: proot-distro install ubuntu"
    exit 1
fi

if curl -fsS --max-time 2 http://127.0.0.1:8000/docs -o /dev/null; then
    echo "Backend sudah aktif di port 8000."
    echo "Dokumentasi API: http://127.0.0.1:8000/docs"
    exit 0
fi

echo "Menjalankan backend melalui Ubuntu..."
echo "Source Termux: $ROOT_DIR"

# proot-distro memetakan direktori home Termux ke /root di Ubuntu.
# Node.js, Python, dan dependency backend dijalankan dari Ubuntu.
exec proot-distro login ubuntu -- bash -lc "cd '/root/$PROJECT_DIR' && node scripts/start-backend.js"
