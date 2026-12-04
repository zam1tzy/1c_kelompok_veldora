# Analisis Performa Query, Transaksi, dan Trade-Off DBMS

**Proyek:** Sistem Informasi Pelaporan Kerusakan Fasilitas Kampus (`campus_facility_report`)  
**Kelompok:** Kelompok Veldora (Kelas 1C, D4 TRPL Politeknik Negeri Madiun)  
**DBMS Utama:** MySQL 8.4.6 (InnoDB, phpMyAdmin)  
**DBMS Tambahan:** ArangoDB 3.12.13 Enterprise Edition (Document Database)

## 1. Perbandingan Optimisasi Query (`EXPLAIN` & `EXPLAIN ANALYZE`)

| Indikator | Sebelum Optimisasi | Sesudah Optimisasi |
| :--- | :--- | :--- |
| **Query** | `SELECT *` dengan `JOIN` 3 tabel (`laporan`, `fasilitas`, `kategori_kerusakan`) | 5 kolom spesifik (`id_laporan`, `nama_fasilitas`, `nama_kategori`, `tanggal_lapor`, `status`) |
| **Access Type** | `k`: `ALL`, `l`: `ref`, `f`: `ALL` | `l`: `ref`, `f`: `ALL`, `k`: `ALL` |
| **Indeks Digunakan** | `l`: `id_kategori` (`k` & `f`: `NULL`) | `l`: `idx_laporan_status_tgl` (`f` & `k`: `NULL`) |
| **Estimasi Rows** | `k`: `3`, `l`: `35` (total `3 x 35 = 105` baris), `f`: `3` | `l`: `12` (`filtered = 100.00%`), `f`: `3`, `k`: `3` |
| **Extra** | `k`: `Using temporary; Using filesort`; `l`: `Using where`; `f`: `Using where; Using join buffer (hash join)` | `l`: `Using temporary; Using filesort`; `f` & `k`: `Using where; Using join buffer (hash join)` |
| **Waktu `EXPLAIN ANALYZE`** | `0,0048 detik` (`4,8 ms`) | `0,0033 detik` (`3,3 ms`; `actual time=0.356..0.359`) |

**Kesimpulan Optimisasi:**  
Penambahan composite index `idx_laporan_status_tgl` pada `laporan(status, tanggal_lapor)` dan penghapusan `SELECT *` menurunkan estimasi pembacaan baris pada tabel utama `laporan` dari 105 baris menjadi 12 baris (`filtered = 100.00%`), serta mempercepat eksekusi dari `4,8 ms` menjadi `3,3 ms`.

## 2. Ringkasan Pengujian Transaksi ACID

1. **Transaksi Berhasil (`UPDATE + COMMIT`):** Status `id_laporan = 1` berubah permanen dari `'Menunggu'` menjadi `'Diproses'`.
2. **Transaksi Dibatalkan (`UPDATE + ROLLBACK`):** Perubahan status ke `'Selesai'` dibatalkan sehingga status `id_laporan = 1` tetap `'Diproses'`.
3. **Beberapa Operasi (`UPDATE` + `INSERT penanganan` + `COMMIT`):** Status `id_laporan = 1` berubah menjadi `'Selesai'` bersamaan dengan tersimpannya 1 baris catatan baru di tabel `penanganan` (`id_penanganan = 5`, `id_petugas = 1`, tanggal `2026-12-04`).

## 3. Evaluasi Trade-Off DBMS Tambahan (ArangoDB)

* **Workload yang Ditangani ArangoDB:** Pencarian dan pembacaan daftar `fasilitas` beserta atribut `spesifikasi` JSON yang strukturnya berbeda-beda tiap jenis (Lab Komputer, WiFi, Toilet).
* **Keunggulan:** Dokumen JSON tersimpan utuh tanpa banyak kolom `NULL`, mudah difilter hingga ke field spesifikasi, dan pencarian cepat memakai Persistent Index `["jenis_fasilitas", "lokasi"]`.
* **Keterbatasan:** Tidak mendukung validasi `FOREIGN KEY` lintas DBMS ke tabel `laporan` di MySQL, sehingga validasi `id_fasilitas` perlu dijaga di level aplikasi dan backup berjalan terpisah di dua DBMS.
* **Data yang Tetap di MySQL:** Lima tabel transaksional dan relasional utama (`user`, `petugas`, `kategori_kerusakan`, `laporan`, `penanganan`) tetap di MySQL karena membutuhkan integritas relasi ketat dan transaksi ACID.
