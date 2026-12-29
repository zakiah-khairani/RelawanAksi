# RelawanAksi — Sistem Informasi Penempatan Relawan Terintegrasi (Frontend)

Aplikasi web frontend berbasis HTML tunggal (`relawan_aksi-v2.html`) untuk pengelolaan relawan, keahlian, ketersediaan jadwal, kegiatan/tugas sosial, penempatan otomatis (*Smart Matching*), pencatatan kehadiran, serta simulasi dokumentasi REST API.

## Fitur Utama

- **Autentikasi & Multi-Role (Simulasi)**
  - Login dengan form email/password, simulasi **Masuk dengan Google**, dan **Login Cepat** untuk **Admin / Koordinator** maupun **Relawan**.
- **Mode Admin / Koordinator**
  - **Dashboard**: KPI ringkasan, daftar kegiatan terbaru, dan grafik statistik relawan (Chart.js).
  - **Data Keahlian**: CRUD keahlian relawan beserta jumlah relawan terkait.
  - **Ketersediaan**: Pemantauan jadwal relawan, deteksi bentrok jadwal penempatan, dan ubah jadwal.
  - **Tugas & Kegiatan**: Pembuatan kegiatan/tugas baru, kuota, keahlian dibutuhkan, dan pemicu *Smart Matching*.
  - **Penempatan**: Pencocokan otomatis (*Smart Matching* berbasis keahlian, hari tersedia, dan konflik jadwal), penempatan manual, filter, serta ubah status.
  - **Kehadiran**: Rekap absensi, pembaruan status (`Hadir`, `Izin`, `Tidak Hadir`), dan cetak/simpan laporan PDF (`window.print()`).
  - **Dokumentasi API**: Daftar endpoint RESTful serta tombol *Try It* untuk simulasi respons JSON.
  - **Pengaturan**: Edit profil Admin termasuk unggah/hapus foto profil (maks. 2 MB).
- **Mode Relawan**
  - **Dashboard**: Ringkasan tugas diikuti, jam kontribusi, dan tugas menunggu konfirmasi.
  - **Profil Relawan**: Tab informasi diri, keahlian, riwayat penugasan, serta edit profil & foto.
  - **Keahlian Saya & Ketersediaan**: Pengaturan mandiri keahlian dan jadwal kosong.
  - **Daftar Tugas, Penempatan & Kehadiran**: Melihat kegiatan, menerima/menolak tugas, dan memantau riwayat kehadiran.
- **Responsif (Desktop & HP)**: Menggunakan Tailwind CSS, *drawer* sidebar di mobile, dan *bottom navigation* pada layar kecil.

## Struktur Folder yang Disarankan

```text
RelawanAksi/
└── frontend/
    ├── relawan_aksi-v2.html
    ├── README.md
    └── assets/
        ├── Gemini_Generated_Image_197afe848f85925d (1).jpeg
        ├── Gemini_Generated_Image_197afe848f85925d.png
        ├── watermarked_img_12368091978685439723.jpg
        └── watermarked_img_5719159345502294451.jpg
```

## Cara Menjalankan

### 1. Di Komputer
- Buka `relawan_aksi-v2.html` langsung di browser, atau jalankan lewat *local server* (disarankan agar path aset dan *storage* konsisten), misalnya dengan VS Code Live Server.

### 2. Di HP
- **Lewat hosting/server (disarankan)**: Unggah folder `frontend` (beserta `assets/`) ke GitHub Pages, Vercel, Netlify, atau server lokal di jaringan Wi-Fi yang sama, lalu buka URL-nya di browser HP.
- **Transfer file**: Salin `relawan_aksi-v2.html` beserta folder `assets` ke perangkat HP lalu buka di browser.
- Catatan: Koneksi internet diperlukan saat pertama kali memuat CDN (Tailwind CSS, Google Fonts, Font Awesome, dan Chart.js).

## Penyimpanan Data (Database Saat Ini)

- Saat ini aplikasi menggunakan **`localStorage`** browser dengan kunci `relawanaksi_db_v1` (diinisialisasi dari `DEFAULT_DB`).
- Data tersimpan per browser/perangkat (tidak otomatis sinkron lintas HP/laptop) dan dapat dikembalikan ke kondisi awal melalui tombol **Reset Data Demo** di sidebar.
- Untuk penggunaan produksi atau multi-user, sambungkan fungsi `loadDB()`/`saveDB()` ke backend REST API (misalnya Node.js/Express atau Laravel + PostgreSQL/MySQL) atau BaaS seperti Supabase.
