# Praktikum Modul 15 - Proyek Perancangan Basis Data

Dokumentasi finalisasi rancangan basis data dan unjuk kerja CRUD pada DBMS tujuan untuk proyek PjBL **Sistem Informasi Pelaporan Kerusakan Fasilitas Kampus (`campus_facility_report`)**, mata kuliah Praktik Basis Data (`RPL24108`).

## Identitas Kelompok
* **Kelompok:** Kelompok Veldora (Kelas 1C, D4 TRPL Politeknik Negeri Madiun)
* **Anggota:**
  * 264311060 Adam Chesta Aditio
  * 264311073 Jalalluddin Az-Zam Zami Ibnu Suta
  * 264311071 Iltizam Achmad Syahida
  * 264311086 Vicky Aditya Surya Samudra
* **DBMS Sumber:** MySQL 8.4.6 (InnoDB, phpMyAdmin)
* **DBMS Tujuan Migrasi:** ArangoDB 3.12.13 Enterprise Edition (Document Database)

## Ringkasan Proses Bisnis & Arsitektur
1. **Pengelolaan akun & kategori:** Tabel `user`, `petugas`, dan `kategori_kerusakan` tetap disimpan di MySQL.
2. **Pengelolaan katalog fasilitas:** Koleksi `fasilitas` dimigrasikan secara selektif ke ArangoDB agar detail `spesifikasi` JSON tiap jenis fasilitas (Toilet, Jaringan Internet, Laboratorium Komputer, Proyektor) fleksibel tanpa banyak kolom `NULL`.
3. **Pelaporan & penanganan kerusakan:** Tabel `laporan` dan `penanganan` tetap di MySQL karena membutuhkan relasi ketat (`FOREIGN KEY`) dan transaksi ACID, terhubung ke ArangoDB melalui nilai `id_fasilitas`.

## Struktur Folder
```text
praktikum_modul15/
├── README.md
├── design/
│   └── rancangan-proses-bisnis-database.md
├── mysql/
│   └── schema-and-seed.sql
├── target-db/
│   ├── fasilitas-migration.json
│   └── crud-arangodb.aql
├── evidence/
│   ├── crud-select.png
│   ├── crud-insert.png
│   ├── crud-update.png
│   ├── crud-delete.png
│   └── verifikasi-select.png
└── docs/
    └── lembar_kerja_modul_15.md
```