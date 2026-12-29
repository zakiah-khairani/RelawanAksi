-- Data awal (seed) untuk demonstrasi RelawanAksi

INSERT INTO users (nama, email, password_hash, role, hp) VALUES
('Admin', 'admin@relawanaksi.id', '$2b$10$demo_hash_admin', 'admin', '0812 0000 0001'),
('Siti Aisyah', 'siti@relawanaksi.id', '$2b$10$demo_hash_siti', 'relawan', '0812 3456 7890'),
('Ahmad Rizki', 'ahmad@relawanaksi.id', '$2b$10$demo_hash_ahmad', 'relawan', '0813 9876 5432'),
('Nurul Hidayah', 'nurul@relawanaksi.id', '$2b$10$demo_hash_nurul', 'relawan', '0852 1122 3344');

INSERT INTO keahlian (nama, deskripsi) VALUES
('Pemrograman Web', 'Mengembangkan aplikasi web dan sistem informasi kegiatan'),
('Desain Grafis', 'Mendesain poster, publikasi, dan konten visual acara'),
('Kesehatan', 'Memberikan bantuan medis dasar dan P3K di lapangan'),
('Komunikasi', 'Menjalin komunikasi efektif dengan masyarakat & peserta'),
('Administrasi', 'Mengelola data registrasi, absensi, dan dokumen'),
('Logistik', 'Mengatur perlengkapan, konsumsi, dan distribusi lapangan');

INSERT INTO relawan_profil (user_id, tentang, jam_kontribusi) VALUES
(2, 'Saya senang berkontribusi untuk kegiatan sosial dan belajar hal baru.', 24),
(3, 'Relawan aktif bidang logistik dan pelayanan masyarakat.', 18),
(4, 'Lulusan keperawatan yang antusias dalam kegiatan donor darah & P3K.', 30);

INSERT INTO relawan_keahlian (relawan_id, keahlian_id) VALUES
(1, 1), (1, 2),
(2, 4), (2, 5), (2, 6),
(3, 3), (3, 6);

INSERT INTO kegiatan (nama, tugas, lokasi, tanggal, hari, jam, keahlian_id, kuota, status) VALUES
('Aksi Bersih Sungai', 'Dokumentasi & Publikasi', 'Tepi Sungai Martapura, Banjarmasin', '2026-12-26', 'Sabtu', '08:00 - 12:00', 2, 5, 'Aktif'),
('Donor Darah', 'Pendaftaran Peserta & Medis', 'Aula Utama Kampus', '2026-12-28', 'Senin', '09:00 - 14:00', 5, 4, 'Terjadwal'),
('Bakti Sosial', 'Distribusi Logistik', 'Kelurahan Sungai Baru', '2026-12-30', 'Rabu', '08:00 - 15:00', 6, 6, 'Terjadwal');

INSERT INTO penempatan (relawan_id, kegiatan_id, tugas, status, tanggal_buat) VALUES
(1, 1, 'Dokumentasi & Publikasi', 'Ditempatkan', '2026-12-20'),
(2, 2, 'Pendaftaran Peserta', 'Ditempatkan', '2026-12-21'),
(3, 3, 'Distribusi Logistik', 'Menunggu', '2026-12-22');

INSERT INTO kehadiran (relawan_id, kegiatan_id, status, catatan, tanggal) VALUES
(1, 1, 'Hadir', 'Tepat waktu', '2026-12-26'),
(2, 2, 'Hadir', 'Membantu registrasi 50 pendonor', '2026-12-28'),
(3, 3, 'Izin', 'Ada tugas jaga klinik', '2026-12-30');