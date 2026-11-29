# Praktikum Modul 13: Implementasi Migrasi Selektif Basis Data (Polyglot Persistence)

**Kelompok:** Veldora (Kelas 1C - D4 TRPL Politeknik Negeri Madiun)  
**Proyek:** Sistem Informasi Pelaporan Kerusakan Fasilitas Kampus (`campus_facility_report`)  
**DBMS Sumber:** MySQL 8.4.6  
**DBMS Tujuan:** ArangoDB 3.12.13 Enterprise Edition (Document Database)

## Ringkasan Keputusan Migrasi
- **Dipindahkan ke ArangoDB:** Tabel `fasilitas` (karena atribut kolom `spesifikasi` bervariasi antar jenis fasilitas).
- **Tetap di MySQL:** Tabel `user`, `petugas`, `kategori_kerusakan`, `laporan`, dan `penanganan` (untuk menjaga integritas relasional dan transaksi ACID).

## Struktur Folder
- `mysql/source-schema-and-data/`: Query pengecekan skema dan data sumber `fasilitas` di MySQL.
- `migration/extraction/`: Query ekstraksi dan hasil export `fasilitas.json`.
- `migration/transformation/`: Aturan transformasi baris MySQL ke dokumen JSON (menghapus kolom rekap `jumlah_laporan`, `total_laporan`, `total_berat` dan memetakan `id_fasilitas` ke `_key`).
- `migration/loading/`: Script AQL pemuatan awal data `fasilitas` ke ArangoDB.
- `target-dbms/structure/`: Script pembuatan database, collection `fasilitas`, dan Persistent Index `["jenis_fasilitas", "lokasi"]`.
- `target-dbms/crud/`: Script pengujian operasi Create, Read, Update, dan Delete (AQL).
- `target-dbms/workload-query/`: Query workload filter atribut di dalam nested object `spesifikasi`.
- `evidence/screenshots/`: Bukti tangkapan layar hasil migrasi, CRUD, workload, dan Explain (`IndexNode`).

## Alasan Keputusan Migrasi
Alasan utama kelompok kami memigrasikan Tabel `fasilitas` yang awalnya masih terorganisir pada DBMS MySQL kedalam DBMS ArangoDB.
Hal ini kami putuskan dikarenakan Tabel Fasilitas adalah suatu variabel yang dimana data didalamnya membutuhkan fleksibilitas yang cukup tinggi,
Atributnya yakni `spesifikasi` memiliki variasi yang cukup banyak dan kopleks antar jenis fasilitas mendorong adanya migrasi yang kami lakukan pula,
Juga berbanding terbalik dengan Tabel lain yang membutuhkan konsistensi data dan juga relasi antar tabel yang cukup akurat.
