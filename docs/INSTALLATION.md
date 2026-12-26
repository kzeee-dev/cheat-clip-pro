# Instalasi Mandiri Cheat Clip Pro

Panduan ini memisahkan **frontend Android (APK)** dan **backend Python**. APK adalah aplikasi yang dipakai sehari-hari. Backend dipasang dan dijalankan sendiri oleh setiap pengguna di perangkat Android melalui Termux + Ubuntu, atau di komputer Ubuntu/Linux.

> **Penting:** APK ini menggunakan backend lokal pada perangkat yang sama, melalui `http://localhost:8000`. Memasang APK saja belum cukup; backend harus aktif saat fitur pemrosesan digunakan.

## 1. Unduh dan pasang frontend Android

1. Buka halaman [GitHub Releases](https://github.com/kzeee-dev/cheat-clip-pro/releases).
2. Unduh `CCP-Redesign.apk` dari release terbaru.
3. Buka APK di Android. Jika diminta, izinkan instalasi dari sumber yang digunakan.
4. Selesaikan instalasi. Jalankan backend sebelum memakai fitur analisis, download, atau render.

## 2. Instal backend di Android (Termux + Ubuntu PRoot)

### A. Siapkan Termux dan Ubuntu

Pasang Termux dari sumber resmi Termux, lalu buka Termux dan jalankan:

```bash
pkg update && pkg upgrade -y
pkg install git proot-distro -y
proot-distro install ubuntu
```

Jika Ubuntu sudah terpasang, tidak perlu memasangnya lagi.

### B. Siapkan dependency di Ubuntu

Masuk ke Ubuntu:

```bash
proot-distro login ubuntu --shared-tmp
```

Dari prompt Ubuntu, jalankan:

```bash
apt update
apt install -y python3 python3-pip python3-venv python3-dev build-essential ffmpeg git
```

### C. Ambil source code di Termux

Keluar dari Ubuntu:

```bash
exit
```

Dari prompt Termux, clone repository jika belum ada:

```bash
cd ~
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
```

Jika folder `~/cheat-clip-pro` sudah ada, jangan clone ulang. Masuk ke folder tersebut:

```bash
cd ~/cheat-clip-pro
```

### D. Buat virtual environment dan pasang dependency backend

Masuk ke Ubuntu dengan shared storage:

```bash
proot-distro login ubuntu --shared-tmp
```

Lalu dari prompt Ubuntu:

```bash
cd /data/data/com.termux/files/home/cheat-clip-pro
python3 -m venv .venv
.venv/bin/python -m pip install --upgrade pip setuptools wheel
.venv/bin/python -m pip install -r backend/requirements.txt
```

Jika lokasi folder repository berbeda, sesuaikan path tersebut. Instalasi dependency dapat memerlukan ruang penyimpanan besar dan waktu cukup lama. Ketersediaan wheel PyTorch/OpenCV bergantung pada versi Python dan arsitektur perangkat. Jika instalasi gagal, simpan pesan error lengkap untuk diperiksa.

### E. Jalankan backend

Cara menjalankan server yang disediakan untuk instalasi CCP di Termux adalah:

```bash
proot-distro login ubuntu --shared-tmp
cd /data/data/com.termux/files/home/cheat-clip-pro
bash ccp-server.sh start
```

Biarkan sesi Termux/Ubuntu tetap berjalan selama aplikasi digunakan. Backend API berjalan pada port **8000**.

### F. Periksa status server

Dari sesi Ubuntu yang sama atau sesi Ubuntu lain:

```bash
cd /data/data/com.termux/files/home/cheat-clip-pro
bash ccp-server.sh status
curl -I http://127.0.0.1:8000/docs
```

Jika server aktif, endpoint dokumentasi API dapat dibuka di browser pada:

```
http://127.0.0.1:8000/docs
```

Buka aplikasi CCP Redesign setelah backend aktif. APK dan backend harus berada pada perangkat Android yang sama untuk konfigurasi localhost ini.

### G. Hentikan backend

Untuk menghentikan server:

```bash
cd /data/data/com.termux/files/home/cheat-clip-pro
bash ccp-server.sh stop
```

Untuk melihat log backend:

```bash
bash ccp-server.sh logs
```

## 3. Instal backend di Ubuntu/Linux desktop

### Kebutuhan

- Git
- Python 3 dan venv (gunakan versi yang kompatibel dengan dependency)
- FFmpeg
- Build tools untuk paket Python yang memerlukan kompilasi

Contoh untuk Ubuntu:

```bash
sudo apt update
sudo apt install -y git curl ffmpeg python3 python3-pip python3-venv python3-dev build-essential
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
cd cheat-clip-pro
python3 -m venv .venv
.venv/bin/python -m pip install --upgrade pip setuptools wheel
.venv/bin/python -m pip install -r backend/requirements.txt
```

Jalankan API backend:

``` .venv/bin/python -m uvicorn backend.main:app --host 0.0.0.0 --port 8000 ```

Backend mendengarkan pada port **8000**. Build APK saat ini diarahkan ke backend loopback pada perangkat yang sama; jangan menganggap APK otomatis dapat terhubung ke IP komputer lain.

## 4. Cara menggunakan

1. Jalankan backend dan pastikan port 8000 aktif.
2. Buka aplikasi CCP Android.
3. Isi konfigurasi/API key yang diminta oleh fitur terkait.
4. Pilih video dan fitur yang ingin digunakan.
5. Jalankan analisis atau proses klip, kemudian render.
6. Periksa hasil dan unduh hasil render dari aplikasi.

## 5. Troubleshooting

| Gejala | Pemeriksaan |
|---|---|
| APK tidak tersambung | Pastikan backend hidup pada perangkat yang sama dan port 8000 aktif. |
| `python3: command not found` | Pasang Python di Ubuntu: `apt install python3 python3-venv`. |
| `externally-managed-environment` | Buat dan gunakan virtual environment `.venv`; jangan paksa pip memasang ke Python sistem. |
| PyTorch/OpenCV gagal dipasang | Periksa versi Python, arsitektur CPU, ruang penyimpanan, dan log pip. Jangan menghapus paket dari requirements tanpa audit fitur. |
| FFmpeg tidak ditemukan | Pasang FFmpeg di lingkungan Ubuntu tempat backend dijalankan. |
| Port 8000 sudah digunakan | Periksa `bash ccp-server.sh status` dan hentikan instance lama dengan `bash ccp-server.sh stop`. |
| Server gagal start | Periksa log dengan `bash ccp-server.sh logs` dan pastikan dependency di `.venv` sudah terpasang. |

## 6. Keamanan dan batasan

- Jangan membagikan API key, token, file `.env`, atau cookies akun.
- Gunakan video yang dimiliki atau yang memang diizinkan untuk diproses.
- Jangan membuka port backend ke internet publik tanpa autentikasi, firewall, dan konfigurasi keamanan yang sesuai.
- Backend lokal perlu tetap berjalan saat fitur pemrosesan digunakan.
