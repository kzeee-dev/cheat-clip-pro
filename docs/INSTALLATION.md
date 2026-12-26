# Instalasi Mandiri Cheat Clip Pro

Panduan ini memisahkan **frontend Android (APK)** dan **backend Python**. APK adalah aplikasi yang dipakai sehari-hari. Backend dipasang dan dijalankan sendiri oleh setiap pengguna di perangkat Android melalui Termux + Ubuntu, atau di komputer Ubuntu/Linux.

> **Penting:** APK pada konfigurasi proyek ini mengakses backend lokal di `http://127.0.0.1:8000` / `http://localhost:8000`. Karena itu backend harus aktif pada perangkat yang sama dengan APK. Memasang APK saja belum cukup.

## 1. Unduh dan pasang frontend Android

1. Buka halaman **Releases** repository: https://github.com/kzeee-dev/cheat-clip-pro/releases
2. Unduh file APK CCP yang dilampirkan pada rilis terbaru.
3. Buka APK di Android. Jika diminta, izinkan instalasi dari sumber yang digunakan.
4. Selesaikan instalasi, tetapi jangan mulai proses analisis/render sebelum backend dijalankan.

Jika belum ada APK pada halaman Releases, gunakan APK resmi yang dibagikan oleh pengelola proyek. Jangan memasang APK dari sumber tidak dikenal.

## 2. Instal backend di Android (Termux + Ubuntu)

### A. Pasang Termux

Pasang Termux dari F-Droid atau repositori GitHub resmi Termux. Buka Termux, lalu jalankan:

```bash
pkg update && pkg upgrade -y
pkg install git nodejs-lts proot-distro curl -y
```

### B. Pasang Ubuntu di Termux

```bash
proot-distro install ubuntu
proot-distro login ubuntu
```

### C. Pasang kebutuhan sistem di Ubuntu

Jalankan dari prompt Ubuntu:

```bash
apt update
apt install -y git python3 python3-pip python3-venv python3-dev build-essential ffmpeg
exit
```

### D. Ambil source backend

Kembali ke prompt Termux (bukan Ubuntu):

```bash
cd ~
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
cd cheat-clip-pro
```

Jika folder repository sudah ada, jangan clone ulang. Masuk saja ke folder tersebut dan jalankan `git pull` bila ingin memperbarui source.

### E. Buat virtual environment dan pasang dependency Python

Jalankan dari Termux:

```bash
proot-distro login ubuntu -- bash -lc 'cd /data/data/com.termux/files/home/cheat-clip-pro && python3 -m venv .venv && .venv/bin/python -m pip install --upgrade pip setuptools wheel && .venv/bin/python -m pip install -r backend/requirements.txt'
```

Jika repository berada di lokasi selain `/data/data/com.termux/files/home/cheat-clip-pro`, sesuaikan path tersebut dengan lokasi sebenarnya.

**Dependency backend yang dipasang dari file requirements:**

- FastAPI dan Uvicorn: server API.
- Pydantic, python-multipart, python-dotenv: validasi request, upload, dan konfigurasi.
- Google GenAI: fitur AI Gemini.
- yt-dlp, youtube-transcript-api, requests: pengambilan metadata/transkrip dan download yang didukung.
- PyTorch, OpenAI Whisper, NumPy, tqdm: pemrosesan/transkripsi audio.
- OpenCV dan Pillow: pemrosesan gambar/video.

Instalasi ini dapat mengunduh paket berukuran besar dan memerlukan ruang penyimpanan serta koneksi internet. Kompatibilitas wheel PyTorch/OpenCV bergantung pada versi Python dan arsitektur CPU. Jika pip gagal memasang salah satu paket, simpan pesan error lengkap; jangan menghapus dependency secara acak karena fitur terkait bisa berhenti berfungsi.

### F. Jalankan backend

Dari prompt Termux:

```bash
cd ~/cheat-clip-pro
bash start.sh
```

Skrip akan menjalankan backend melalui Ubuntu. Tunggu sampai server aktif pada port `8000`. Biarkan Termux tetap berjalan selama aplikasi digunakan.

Periksa backend dari sesi Termux lain:

```bash
curl -I http://127.0.0.1:8000/docs
```

Kemudian buka aplikasi CCP. Frontend Android akan berkomunikasi dengan backend lokal.

Untuk menghentikan backend, kembali ke sesi Termux yang menjalankan server lalu tekan `CTRL + C`.

## 3. Instal backend di Ubuntu/Linux desktop

### Kebutuhan

- Git
- Python 3 dan venv (Python 3.10+; gunakan versi yang kompatibel dengan dependency)
- Node.js (untuk launcher proyek)
- FFmpeg
- Build tools untuk paket Python yang memerlukan kompilasi

Contoh untuk Ubuntu:

```bash
sudo apt update
sudo apt install -y git curl ffmpeg python3 python3-pip python3-venv python3-dev build-essential nodejs npm
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
cd cheat-clip-pro
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip setuptools wheel
python -m pip install -r backend/requirements.txt
```

Jalankan backend:

```bash
node scripts/start-backend.js
```

Backend mendengarkan pada port `8000`. Jika ingin memakai APK Android dari perangkat lain, backend perlu dapat dijangkau melalui jaringan lokal dan konfigurasi alamat API pada APK harus mendukung alamat server tersebut. Build APK saat ini ditujukan untuk backend loopback di perangkat yang sama; jangan menganggap APK otomatis dapat terhubung ke IP komputer lain.

## 4. Cara menggunakan

1. Jalankan backend dan pastikan port `8000` aktif.
2. Buka aplikasi CCP Android.
3. Isi konfigurasi/API key yang diminta oleh fitur terkait.
4. Pilih video dan fitur yang ingin digunakan.
5. Jalankan analisis atau proses klip, kemudian render.
6. Periksa hasil dan unduh hasil render dari aplikasi.

## 5. Troubleshooting

| Gejala | Pemeriksaan |
|---|---|
| APK tidak tersambung | Pastikan backend hidup pada perangkat yang sama dan port 8000 aktif. |
| `node: command not found` | Pastikan Node.js dipasang di Termux, bukan hanya Ubuntu; jalankan melalui `bash start.sh`. |
| `python: command not found` | Pasang Python 3 di Ubuntu dengan `apt install python3 python3-venv`. |
| `externally-managed-environment` | Buat dan gunakan virtual environment `.venv`; jangan paksa pip memasang ke Python sistem. |
| PyTorch/OpenCV gagal dipasang | Periksa versi Python, arsitektur CPU, ruang penyimpanan, dan log pip. Jangan menghapus paket dari requirements tanpa audit fitur. |
| FFmpeg tidak ditemukan | Pasang FFmpeg di lingkungan Ubuntu tempat backend berjalan. |
| Port 8000 sudah digunakan | Hentikan proses backend lama sebelum menjalankan instance baru. |

## 6. Keamanan dan batasan

- Jangan membagikan API key, token, file `.env`, atau cookies akun.
- Gunakan video yang dimiliki atau yang memang diizinkan untuk diproses.
- Jangan membuka port backend ke internet publik tanpa autentikasi, firewall, dan konfigurasi keamanan yang sesuai.
- Backend lokal perlu tetap berjalan saat fitur pemrosesan digunakan.
