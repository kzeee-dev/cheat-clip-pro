# Cheat Clip Pro — Android

**Cheat Clip Pro** membantu menganalisis video, memilih segmen, menyusun klip, menambahkan subtitle, melakukan render, dan mengunduh hasilnya.

> APK Android adalah frontend. Backend Python harus berjalan pada perangkat Android yang sama di `http://localhost:8000`.

## Android APK

- [Unduh CCP-Redesign.apk](https://github.com/kzeee-dev/cheat-clip-pro/releases/download/ccp-redesign-2026-12-26/CCP-Redesign.apk)
- [GitHub Releases](https://github.com/kzeee-dev/cheat-clip-pro/releases)
- [Panduan instalasi backend Termux + Ubuntu](docs/INSTALLATION.md)

## Menjalankan backend Android

Persiapan awal Termux:

```bash
pkg update && pkg upgrade -y
pkg install git proot-distro -y
proot-distro install ubuntu
```

Clone repository di Termux:

```bash
cd ~
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
```

Pasang dependency sistem dan Python di Ubuntu, lalu jalankan backend menggunakan launcher:

```bash
proot-distro login ubuntu --shared-tmp
cd /data/data/com.termux/files/home/cheat-clip-pro
bash ccp-server.sh start
```

Perintah pengelolaan server (dari folder proyek di Ubuntu):

```bash
bash ccp-server.sh status
bash ccp-server.sh logs
bash ccp-server.sh stop
```

Baca [panduan lengkap instalasi dan troubleshooting](docs/INSTALLATION.md) sebelum penggunaan pertama.

## Desktop development

Kebutuhan: Node.js 22+, Python 3.12 (direkomendasikan), FFmpeg, dan Git.

```bash
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
cd cheat-clip-pro
npm ci
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r backend/requirements.txt
npm run dev
```

Frontend tersedia di `http://localhost:5173`; API dan dokumentasi di `http://localhost:8000` dan `http://localhost:8000/docs`.

## Keamanan dan penggunaan

- Jangan commit atau membagikan API key, token, password, file `.env`, atau cookies.
- Gunakan hanya video yang kamu miliki atau berhak proses.
- Jangan membuka backend ke internet publik tanpa autentikasi dan pengamanan yang sesuai.
- Proyek ini tidak berafiliasi dengan YouTube atau platform pihak ketiga.
- Lisensi proyek belum ditetapkan.
