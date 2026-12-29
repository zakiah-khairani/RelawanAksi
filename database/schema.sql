-- Skema basis data relasional RelawanAksi (MySQL / PostgreSQL compatible)

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('admin', 'relawan') NOT NULL DEFAULT 'relawan',
    hp VARCHAR(30) NULL,
    foto_url LONGTEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS keahlian (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL UNIQUE,
    deskripsi TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS relawan_profil (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    tentang TEXT NULL,
    jam_tersedia VARCHAR(50) DEFAULT '08:00 - 16:00',
    jam_kontribusi INT DEFAULT 0,
    CONSTRAINT fk_relawan_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS relawan_keahlian (
    relawan_id INT NOT NULL,
    keahlian_id INT NOT NULL,
    PRIMARY KEY (relawan_id, keahlian_id),
    CONSTRAINT fk_rk_relawan FOREIGN KEY (relawan_id) REFERENCES relawan_profil(id) ON DELETE CASCADE,
    CONSTRAINT fk_rk_keahlian FOREIGN KEY (keahlian_id) REFERENCES keahlian(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ketersediaan_jadwal (
    id INT AUTO_INCREMENT PRIMARY KEY,
    relawan_id INT NOT NULL,
    hari ENUM('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu') NOT NULL,
    jam_mulai TIME NOT NULL,
    jam_selesai TIME NOT NULL,
    CONSTRAINT fk_jadwal_relawan FOREIGN KEY (relawan_id) REFERENCES relawan_profil(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS kegiatan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(150) NOT NULL,
    tugas VARCHAR(150) NOT NULL,
    lokasi VARCHAR(200) NOT NULL,
    tanggal DATE NOT NULL,
    hari ENUM('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu') NOT NULL,
    jam VARCHAR(40) NOT NULL,
    keahlian_id INT NOT NULL,
    kuota INT NOT NULL DEFAULT 5,
    status ENUM('Aktif','Terjadwal','Selesai') NOT NULL DEFAULT 'Terjadwal',
    CONSTRAINT fk_kegiatan_keahlian FOREIGN KEY (keahlian_id) REFERENCES keahlian(id)
);

CREATE TABLE IF NOT EXISTS penempatan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    relawan_id INT NOT NULL,
    kegiatan_id INT NOT NULL,
    tugas VARCHAR(150) NOT NULL,
    status ENUM('Menunggu','Ditempatkan','Selesai','Ditolak') NOT NULL DEFAULT 'Menunggu',
    tanggal_buat DATE NOT NULL,
    CONSTRAINT fk_penempatan_relawan FOREIGN KEY (relawan_id) REFERENCES relawan_profil(id) ON DELETE CASCADE,
    CONSTRAINT fk_penempatan_kegiatan FOREIGN KEY (kegiatan_id) REFERENCES kegiatan(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS kehadiran (
    id INT AUTO_INCREMENT PRIMARY KEY,
    relawan_id INT NOT NULL,
    kegiatan_id INT NOT NULL,
    status ENUM('Hadir','Izin','Tidak Hadir') NOT NULL,
    catatan VARCHAR(255) NULL,
    tanggal DATE NOT NULL,
    CONSTRAINT fk_kehadiran_relawan FOREIGN KEY (relawan_id) REFERENCES relawan_profil(id) ON DELETE CASCADE,
    CONSTRAINT fk_kehadiran_kegiatan FOREIGN KEY (kegiatan_id) REFERENCES kegiatan(id) ON DELETE CASCADE
);