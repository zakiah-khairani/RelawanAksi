const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json({ limit: '5mb' }));

// Penyimpanan simulasi di memori untuk demo API lokal
const state = {
  keahlian: [
    { id: 1, nama: 'Pemrograman Web', deskripsi: 'Mengembangkan aplikasi web dan sistem informasi kegiatan' },
    { id: 2, nama: 'Desain Grafis', deskripsi: 'Mendesain poster, publikasi, dan konten visual acara' },
    { id: 3, nama: 'Kesehatan', deskripsi: 'Memberikan bantuan medis dasar dan P3K di lapangan' },
    { id: 4, nama: 'Komunikasi', deskripsi: 'Menjalin komunikasi efektif dengan masyarakat & peserta' },
    { id: 5, nama: 'Administrasi', deskripsi: 'Mengelola data registrasi, absensi, dan dokumen' },
    { id: 6, nama: 'Logistik', deskripsi: 'Mengatur perlengkapan, konsumsi, dan distribusi lapangan' }
  ],
  relawan: [
    { id: 1, nama: 'Siti Aisyah', email: 'siti@relawanaksi.id', hp: '0812 3456 7890', keahlianIds: [1, 2], hariTersedia: ['Sabtu', 'Minggu'] },
    { id: 2, nama: 'Ahmad Rizki', email: 'ahmad@relawanaksi.id', hp: '0813 9876 5432', keahlianIds: [4, 5, 6], hariTersedia: ['Senin', 'Rabu', 'Sabtu'] },
    { id: 3, nama: 'Nurul Hidayah', email: 'nurul@relawanaksi.id', hp: '0852 1122 3344', keahlianIds: [3, 6], hariTersedia: ['Sabtu', 'Minggu', 'Kamis'] }
  ],
  kegiatan: [
    { id: 1, nama: 'Aksi Bersih Sungai', tugas: 'Dokumentasi & Publikasi', hari: 'Sabtu', tanggal: '2026-12-26', keahlianId: 2, kuota: 5, status: 'Aktif' },
    { id: 2, nama: 'Donor Darah', tugas: 'Pendaftaran Peserta', hari: 'Senin', tanggal: '2026-12-28', keahlianId: 5, kuota: 4, status: 'Terjadwal' }
  ],
  penempatan: [
    { id: 1, relawanId: 1, kegiatanId: 1, tugas: 'Dokumentasi & Publikasi', status: 'Ditempatkan' }
  ],
  kehadiran: [
    { id: 1, relawanId: 1, kegiatanId: 1, status: 'Hadir', tanggal: '2026-12-26' }
  ]
};

// Auth simulasi
app.post('/api/auth/login', (req, res) => {
  const { email } = req.body || {};
  if (!email) {
    return res.status(400).json({ success: false, message: 'Email wajib diisi' });
  }
  const isAdmin = String(email).toLowerCase().includes('admin');
  return res.json({
    success: true,
    token: 'demo-jwt-token',
    user: { role: isAdmin ? 'admin' : 'relawan', email }
  });
});

app.post('/api/auth/logout', (_req, res) => {
  res.json({ success: true, message: 'Logout berhasil' });
});

// CRUD Keahlian
app.get('/api/keahlian', (_req, res) => res.json({ success: true, data: state.keahlian }));

app.post('/api/keahlian', (req, res) => {
  const { nama, deskripsi } = req.body || {};
  if (!nama || !deskripsi) {
    return res.status(400).json({ success: false, message: 'Nama dan deskripsi wajib diisi' });
  }
  const newItem = {
    id: state.keahlian.length ? Math.max(...state.keahlian.map(i => i.id)) + 1 : 1,
    nama: String(nama).trim(),
    deskripsi: String(deskripsi).trim()
  };
  state.keahlian.push(newItem);
  return res.status(201).json({ success: true, data: newItem });
});

app.put('/api/keahlian/:id', (req, res) => {
  const id = Number(req.params.id);
  const item = state.keahlian.find(i => i.id === id);
  if (!item) return res.status(404).json({ success: false, message: 'Keahlian tidak ditemukan' });
  if (req.body.nama) item.nama = String(req.body.nama).trim();
  if (req.body.deskripsi) item.deskripsi = String(req.body.deskripsi).trim();
  return res.json({ success: true, data: item });
});

app.delete('/api/keahlian/:id', (req, res) => {
  const id = Number(req.params.id);
  const before = state.keahlian.length;
  state.keahlian = state.keahlian.filter(i => i.id !== id);
  if (state.keahlian.length === before) {
    return res.status(404).json({ success: false, message: 'Keahlian tidak ditemukan' });
  }
  return res.status(204).send();
});

// Relawan, Kegiatan, Penempatan, Kehadiran
app.get('/api/relawan', (_req, res) => res.json({ success: true, data: state.relawan }));
app.get('/api/kegiatan', (_req, res) => res.json({ success: true, data: state.kegiatan }));
app.get('/api/penempatan', (_req, res) => res.json({ success: true, data: state.penempatan }));
app.get('/api/kehadiran', (_req, res) => res.json({ success: true, data: state.kehadiran }));

// Smart Matching Endpoint
app.post('/api/penempatan/match', (req, res) => {
  const { kegiatan_id: kegiatanId } = req.body || {};
  const kegiatan = state.kegiatan.find(k => k.id === Number(kegiatanId));
  if (!kegiatan) {
    return res.status(404).json({ success: false, message: 'Kegiatan tidak ditemukan' });
  }

  const ranked = state.relawan.map(r => {
    const skillMatch = r.keahlianIds.includes(kegiatan.keahlianId);
    const dayMatch = r.hariTersedia.includes(kegiatan.hari);
    const score = (skillMatch ? 65 : 0) + (dayMatch ? 35 : 0);
    return {
      relawan_id: r.id,
      nama: r.nama,
      skor_kecocokan: score,
      keahlian_cocok: skillMatch,
      jadwal_cocok: dayMatch
    };
  }).sort((a, b) => b.skor_kecocokan - a.skor_kecocokan);

  return res.json({ success: true, kegiatan_id: kegiatan.id, data: ranked });
});

app.use((err, _req, res, _next) => {
  console.error(err);
  res.status(500).json({ success: false, message: 'Terjadi kesalahan internal server' });
});

app.listen(PORT, () => {
  console.log(`RelawanAksi API berjalan di http://localhost:${PORT}`);
});