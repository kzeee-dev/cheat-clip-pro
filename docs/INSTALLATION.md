# Instalasi Mandiri Cheat Clip Pro

Dokumen ini menjelaskan pemasangan frontend APK dan backend Python secara terpisah. APK Android saat ini mengakses backend pada `http://localhost:8000`; karena itu backend harus berjalan di perangkat Android yang sama.

## 1. Unduh APK

1. Buka [GitHub Releases](https://github.com/kzeee-dev/cheat-clip-pro/releases).
2. Unduh `CCP-Redesign.apk`.
3. Pasang APK di Android. Izinkan instalasi dari sumber yang digunakan jika Android memintanya.

## 2. Persiapan Termux + Ubuntu PRoot

Pasang Termux dari sumber resminya. Di Termux:

```bash
pkg update && pkg upgrade -y
pkg install git proot-distro -y
proot-distro install ubuntu
```

Jika Ubuntu sudah terpasang, lewati perintah instalasinya.

## 3. Clone source di Termux

```bash
cd ~
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
```

Jika folder `~/cheat-clip-pro` sudah ada, jangan clone ulang. Masuk ke folder yang sudah ada.

## 4. Pasang dependency sistem di Ubuntu

Masuk ke Ubuntu:

```bash
proot-distro login ubuntu --shared-tmp
```

Dari prompt Ubuntu:

```bash
apt update
apt install -y python3 python3-pip python3-venv python3-dev build-essential ffmpeg git curl
```

## 5. Pasang dependency Python

Tetap dari prompt Ubuntu:

```bash
cd /data/data/com.termux/files/home/cheat-clip-pro
python3 -m venv .venv
.venv/bin/python -m pip install --upgrade pip setuptools wheel
.venv/bin/python -m pip install -r backend/requirements.txt
```

Instalasi paket pemrosesan video/AI dapat memerlukan ruang penyimpanan dan waktu yang cukup besar. Kesesuaian wheel Python bergantung pada versi Python dan arsitektur perangkat. Jangan menghapus dependency dari requirements hanya untuk melewati error tanpa memeriksa dampaknya.

## 6. Jalankan backend

Dari prompt Ubuntu, pada folder proyek:

```bash
cd /data/data/com.termux/files/home/cheat-clip-pro
bash ccp-server.sh start
```

Launcher memeriksa file backend, virtual environment, dependency FastAPI/Uvicorn/httpx, dan import aplikasi sebelum memulai server di port **8000**. Log dan PID disimpan di direktori sementara Ubuntu.

## 7. Kelola dan periksa backend

Jalankan perintah berikut dari folder proyek di Ubuntu:

```bash
bash ccp-server.sh status
bash ccp-server.sh logs
bash ccp-server.sh stop
```

Dokumentasi API dapat diperiksa di `http://127.0.0.1:8000/docs`. Setelah status menunjukkan server aktif, buka CCP Redesign APK. Biarkan backend tetap berjalan saat fitur analisis, download, atau render digunakan.

## 8. Troubleshooting

| Gejala | Pemeriksaan |
|---|---|
| APK tidak tersambung | Pastikan backend aktif pada perangkat yang sama dan port 8000 merespons. |
| `.venv/bin/python` tidak ditemukan | Buat virtual environment seperti langkah 5. |
| Import FastAPI/Uvicorn gagal | Jalankan ulang pemasangan requirements di dalam venv. |
| Port 8000 sudah digunakan | Periksa `bash ccp-server.sh status` dan proses server lain sebelum menghentikannya. |
| Server gagal start | Lihat `bash ccp-server.sh logs`; periksa error dependency atau import. |
| FFmpeg tidak ditemukan | Pasang FFmpeg di Ubuntu PRoot: `apt install ffmpeg`. |

## 9. Keamanan dan batasan

- Jangan membagikan API key, token, password, file `.env`, atau cookies.
- Gunakan video yang kamu miliki atau memang diizinkan untuk diproses.
- Jangan mengekspos backend ke internet publik tanpa autentikasi, firewall, dan konfigurasi keamanan yang tepat.
- Aplikasi tidak berafiliasi dengan YouTube atau platform pihak ketiga.
