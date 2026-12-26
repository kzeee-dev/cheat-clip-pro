# Cheat Clip Pro by Galih Johansa Juan Saputra versi android by kzee-dev

**Cheat Clip Pro** adalah aplikasi untuk membantu mengambil bagian video, menyusun klip pendek, melakukan render, menambahkan subtitle, melihat pratinjau, dan mengunduh hasil render maupun paket ZIP.

> **Catatan penting:** APK Android adalah antarmuka aplikasi. Proses analisis, download sumber, dan render dijalankan oleh backend Python yang harus aktif di perangkat/server. Pada konfigurasi Android saat ini, APK terhubung ke backend lokal di `http://localhost:8000`.

## Fitur

- Analisis video dan pemilihan segmen klip.
- Pengunduhan video/segmen menggunakan backend.
- Pengaturan klip dan proses batch render.
- Subtitle dan pengaturan tampilan video.
- Pratinjau hasil render.
- Unduh video hasil render dan paket ZIP.

Fitur yang tersedia dapat berubah mengikuti versi aplikasi.

## Instalasi Android

Frontend Android didistribusikan sebagai APK, sedangkan backend dipasang sendiri oleh setiap pengguna. APK saat ini mengakses backend lokal pada port **8000**, sehingga backend harus aktif di perangkat yang sama.

**Panduan lengkap instalasi mandiri:** [docs/INSTALLATION.md](docs/INSTALLATION.md)

Panduan tersebut mencakup:
- Unduh dan pasang APK Android.
- Instal Termux, Ubuntu (proot-distro), Node.js di Ubuntu, Python, FFmpeg, dan dependency backend.
- Siapkan virtual environment dan jalankan FastAPI.
- Troubleshooting koneksi APK ke backend lokal.

APK untuk distribusi jangka panjang akan tersedia pada halaman [GitHub Releases](https://github.com/kzeee-dev/cheat-clip-pro/releases) setelah file APK rilis dilampirkan.

## Instalasi untuk Windows / macOS / Linux

### Kebutuhan

- Node.js 22 atau lebih baru.
- Python 3.12 direkomendasikan.
- FFmpeg.
- Git.

### Langkah instalasi

Clone repository:

```bash
git clone https://github.com/kzeee-dev/cheat-clip-pro.git
cd cheat-clip-pro
```

Install dependency frontend:

```bash
npm ci
```

Buat virtual environment Python dan install dependency backend.

**Windows (PowerShell):**

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install -r backend/requirements.txt
```

**macOS / Linux:**

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r backend/requirements.txt
```

Pastikan FFmpeg tersedia di PATH, lalu jalankan:

```bash
npm run dev
```

Aplikasi web tersedia di `http://localhost:5173` dan backend API di `http://localhost:8000`. Dokumentasi API tersedia di `http://localhost:8000/docs`.

> Instalasi backend memerlukan dependency pemrosesan video dan AI yang cukup besar. Waktu instalasi bergantung pada sistem operasi, arsitektur CPU, dan koneksi internet.

## Build APK sendiri

1. Buka tab **Actions** di repository.
2. Pilih workflow **Android debug APK**.
3. Klik **Run workflow** dan pilih branch yang ingin dibangun.
4. Tunggu sampai workflow berstatus **Success**.
5. Unduh artifact `cheat-clip-pro-debug-apk`, lalu ekstrak untuk mendapatkan APK.

Workflow menggunakan Node.js 22 dan Java 21 untuk membangun APK debug.

## Konfigurasi dan keamanan

- Jangan commit file `.env`, API key, password, token, atau file cookies.
- Jangan membagikan file cookies YouTube kepada orang lain. Cookies dapat memberikan akses ke sesi akun.
- API key Gemini dapat dimasukkan melalui antarmuka aplikasi bila fitur tersebut memintanya.
- Jika backend dipasang di server lain, konfigurasi alamat API dan akses jaringan harus disesuaikan. APK Android pada konfigurasi saat ini menggunakan `localhost:8000`.

## Troubleshooting

| Masalah | Yang perlu diperiksa |
|---|---|
| Aplikasi tidak terhubung ke backend | Pastikan Termux dan backend masih berjalan pada port 8000. |
| `node: command not found` | Pada Android, pasang Node.js di Ubuntu PRoot dengan `apt install nodejs npm`; pada desktop, pastikan Node.js tersedia di PATH. |
| FFmpeg tidak ditemukan | Install FFmpeg di lingkungan tempat backend dijalankan dan pastikan tersedia di PATH. |
| Instalasi dependency gagal | Periksa versi Python, arsitektur perangkat, ruang penyimpanan, dan log pip. |
| Download video gagal | Periksa koneksi internet, dukungan sumber video, dan konfigurasi cookies bila diperlukan. |
| APK tidak bisa dipasang sebagai pembaruan | Versi debug dari build yang berbeda bisa memiliki tanda tangan berbeda. Jika Android menolak pembaruan, simpan data penting lalu hapus versi lama sebelum memasang APK baru. |

## Batasan dan tanggung jawab penggunaan

Gunakan aplikasi hanya untuk video yang kamu miliki, berhak gunakan, atau diizinkan untuk diunduh dan diproses. Patuhi ketentuan layanan platform sumber video serta hukum hak cipta yang berlaku. Cheat Clip Pro tidak berafiliasi dengan YouTube atau platform pihak ketiga lainnya.

## Kontribusi dan lisensi

Saran, laporan bug, dan kontribusi dapat dikirim melalui [GitHub Issues](https://github.com/kzeee-dev/cheat-clip-pro/issues).

**Lisensi proyek belum ditetapkan.** Jangan menganggap source code ini telah diberikan di bawah lisensi open-source tertentu sampai file lisensi resmi ditambahkan.
