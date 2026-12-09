CREATE DATABASE IF NOT EXISTS campus_facility_report;
USE campus_facility_report;

-- 1. Tabel Master Pengguna
CREATE TABLE IF NOT EXISTS user (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    peran ENUM('Mahasiswa', 'Dosen', 'Tendik', 'Admin') DEFAULT 'Mahasiswa'
) ENGINE=InnoDB;

-- 2. Tabel Master Petugas
CREATE TABLE IF NOT EXISTS petugas (
    id_petugas INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    bidang VARCHAR(100)
) ENGINE=InnoDB;

-- 3. Tabel Master Kategori Kerusakan
CREATE TABLE IF NOT EXISTS kategori_kerusakan (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL,
    deskripsi TEXT
) ENGINE=InnoDB;

-- 4. Tabel Fasilitas (Sumber migrasi selektif ke ArangoDB)
CREATE TABLE IF NOT EXISTS fasilitas (
    id_fasilitas INT AUTO_INCREMENT PRIMARY KEY,
    nama_fasilitas VARCHAR(100) NOT NULL,
    jenis_fasilitas VARCHAR(50) NOT NULL,
    lokasi VARCHAR(100) NOT NULL,
    spesifikasi JSON
) ENGINE=InnoDB;

-- 5. Tabel Transaksi Laporan Kerusakan
CREATE TABLE IF NOT EXISTS laporan (
    id_laporan INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT NOT NULL,
    id_fasilitas INT NOT NULL,
    id_kategori INT NOT NULL,
    lokasi_detail VARCHAR(150),
    deskripsi TEXT,
    foto_bukti VARCHAR(255),
    tanggal_lapor DATE NOT NULL,
    status ENUM('Menunggu', 'Diproses', 'Selesai') DEFAULT 'Menunggu',
    INDEX idx_laporan_status_tgl (status, tanggal_lapor),
    FOREIGN KEY (id_user) REFERENCES user(id_user),
    FOREIGN KEY (id_fasilitas) REFERENCES fasilitas(id_fasilitas),
    FOREIGN KEY (id_kategori) REFERENCES kategori_kerusakan(id_kategori)
) ENGINE=InnoDB;

-- 6. Tabel Transaksi Penanganan Petugas
CREATE TABLE IF NOT EXISTS penanganan (
    id_penanganan INT AUTO_INCREMENT PRIMARY KEY,
    id_laporan INT NOT NULL,
    id_petugas INT NOT NULL,
    tanggal_penugasan DATE NOT NULL,
    tanggal_selesai DATE NULL,
    catatan TEXT,
    FOREIGN KEY (id_laporan) REFERENCES laporan(id_laporan),
    FOREIGN KEY (id_petugas) REFERENCES petugas(id_petugas)
) ENGINE=InnoDB;

-- Data Uji Awal
INSERT IGNORE INTO petugas (id_petugas, nama, bidang) VALUES
(1, 'Pak Udin', 'Sarana dan Prasarana'),
(2, 'Pak Setiawan', 'Jaringan dan Lab Komputer');

INSERT IGNORE INTO kategori_kerusakan (id_kategori, nama_kategori, deskripsi) VALUES
(1, 'Ringan', 'Kerusakan kecil yang tidak menghambat aktivitas utama'),
(2, 'Sedang', 'Kerusakan yang mengganggu sebagian fungsi fasilitas'),
(3, 'Berat', 'Kerusakan fatal sehingga fasilitas tidak dapat digunakan');
