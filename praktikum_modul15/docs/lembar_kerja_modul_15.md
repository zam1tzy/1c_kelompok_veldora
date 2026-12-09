# Lembar Kerja Praktikum Modul 15 - Proyek Perancangan Basis Data

## A. Identitas Proyek Kelompok
* **Nama kelompok:** Kelompok Veldora
* **Anggota kelompok (NIM & Nama):** 264311060 Adam Chesta Aditio, 264311073 Jalalluddin Az-Zam Zami Ibnu Suta, 264311071 Iltizam Achmad Syahida, 264311086 Vicky Aditya Surya Samudra
* **Objek & proses bisnis organisasi:** Sistem Informasi Pelaporan Kerusakan Fasilitas Kampus (`campus_facility_report`), mencakup pengelolaan akun pengguna dan petugas, katalog fasilitas kampus beserta spesifikasi tiap jenisnya, pelaporan kerusakan fasilitas, serta pencatatan penanganan oleh petugas.
* **DBMS sumber:** MySQL 8.4.6 (InnoDB, phpMyAdmin)
* **DBMS tujuan migrasi:** ArangoDB 3.12.13 Enterprise Edition (Document Database)
* **Tautan repositori Git:** https://github.com/zam1tzy/1c_kelompok_veldora

## B. Pemetaan Proses Bisnis ke Struktur Database

| No. | Proses Bisnis Utama | Tabel di MySQL (Jika Tetap) | Struktur / Koleksi di DBMS Tujuan |
| :--- | :--- | :--- | :--- |
| 1 | Pengelolaan data pengguna, petugas, dan kategori kerusakan | Tabel `user`, `petugas`, dan `kategori_kerusakan` tetap di MySQL (skema relasional tetap). | Tidak dimigrasikan (tetap dikelola di MySQL). |
| 2 | Pengelolaan katalog fasilitas kampus dan detail spesifikasi yang beragam | Dimigrasikan secara selektif ke ArangoDB agar struktur spesifikasi lebih fleksibel. | Koleksi dokumen `fasilitas` di database `campus_facility_report` (`_key`, `id_fasilitas`, `nama_fasilitas`, `jenis_fasilitas`, `lokasi`, `spesifikasi` JSON, Persistent Index `["jenis_fasilitas", "lokasi"]`). |
| 3 | Pelaporan kerusakan oleh pengguna dan pencatatan penanganan oleh petugas | Tabel `laporan` dan `penanganan` tetap di MySQL karena membutuhkan relasi ketat (`FOREIGN KEY`) dan transaksi ACID. | Terhubung lintas DBMS lewat nilai `id_fasilitas` yang merujuk ke dokumen koleksi `fasilitas` di ArangoDB. |

## C. Bukti Unjuk Kerja CRUD pada DBMS Tujuan (ArangoDB)

| Operasi | Perintah yang Dijalankan | Hasil / Kondisi Data Setelah Eksekusi |
| :--- | :--- | :--- |
| **SELECT** | `FOR f IN fasilitas FILTER f.jenis_fasilitas == "Laboratorium Komputer" AND f.lokasi == "Gedung C" RETURN { kode: f._key, nama: f.nama_fasilitas, lokasi: f.lokasi, spesifikasi: f.spesifikasi }` | Berhasil menampilkan 1 dokumen hasil migrasi `F003` (Lab Komputer 1, Gedung C) beserta detail JSON spesifikasi (`jumlah_pc: 45`, `ram: 16GB`, `prosesor: Intel Core i5`) dalam waktu `1,672 ms`. |
| **INSERT** | `INSERT { _key: "F004", id_fasilitas: 4, nama_fasilitas: "Proyektor Ruang Teori 1", jenis_fasilitas: "Proyektor", lokasi: "Gedung B Lt.2", spesifikasi: { merk: "Epson", resolusi: "Full HD", kondisi: "Baik" } } INTO fasilitas RETURN NEW` | 1 dokumen uji baru `_key "F004"` berhasil ditambahkan (`1 write executed`, waktu `0,957 ms`). |
| **UPDATE** | `UPDATE "F004" WITH { lokasi: "Gedung B Lt.3", spesifikasi: { kondisi: "Perlu Perbaikan" } } INTO fasilitas RETURN { lama: OLD, baru: NEW }` | Lokasi `F004` berubah dari `Gedung B Lt.2` menjadi `Gedung B Lt.3` dan `spesifikasi.kondisi` berubah menjadi `Perlu Perbaikan` tanpa menghapus `merk` dan `resolusi` (`1 write executed`, waktu `0,733 ms`). |
| **DELETE** | `REMOVE "F004" INTO fasilitas RETURN OLD` dilanjutkan `FOR f IN fasilitas SORT f.id_fasilitas ASC RETURN { kode: f._key, nama: f.nama_fasilitas, jenis: f.jenis_fasilitas, lokasi: f.lokasi }` | Dokumen uji `F004` berhasil dihapus (`1 write executed`, waktu `1,483 ms`). Verifikasi `SELECT` (`1,006 ms`) menampilkan 3 data asli (`F001`, `F002`, `F003`). |

## Jawaban Pre-Test
1. **Mengapa perancangan struktur basis data harus berangkat dari pemahaman proses bisnis organisasi?**  
   Karena struktur tabel, kolom, dan relasi harus mengikuti aktivitas nyata yang dijalankan organisasi agar tidak muncul data yang kurang, tidak terhubung, atau berlebihan saat sistem dipakai.
2. **Bagaimana cara memastikan struktur data pada DBMS tujuan tetap selaras dengan kebutuhan data organisasi?**  
   Dengan memetakan kebutuhan entitas sebelum migrasi, membersihkan atribut yang tidak relevan, menjaga kesamaan field penghubung (`id_fasilitas`), serta menguji langsung query pencarian dan manipulasi data di DBMS tujuan.
3. **Operasi dasar apa saja yang wajib dibuktikan saat unjuk kerja pada DBMS tujuan migrasi?**  
   Empat operasi dasar CRUD, yaitu `SELECT`, `INSERT`, `UPDATE`, dan `DELETE` yang dilanjutkan verifikasi dengan `SELECT`.

## Jawaban Post-Test
1. **Jelaskan keterkaitan antara proses bisnis organisasi yang Anda pilih dengan struktur database yang dibuat!**  
   Proses utama pelaporan dan penanganan kerusakan membutuhkan relasi ketat dan transaksi konsisten sehingga 5 tabel utama (`user`, `petugas`, `kategori_kerusakan`, `laporan`, `penanganan`) disimpan di MySQL. Sementara katalog `fasilitas` dipindahkan ke koleksi dokumen ArangoDB karena detail spesifikasi tiap jenis fasilitas berbeda-beda sehingga lebih rapi dalam format JSON.
2. **Apa perbedaan cara menjalankan `SELECT`, `INSERT`, `UPDATE`, dan `DELETE` antara MySQL dan DBMS tujuan kelompok Anda?**  
   Di MySQL semua operasi memakai SQL standar pada tabel dan baris (`SELECT ... FROM`, `INSERT INTO`, `UPDATE ... SET`, `DELETE FROM`), sedangkan di ArangoDB memakai AQL pada koleksi dokumen JSON (`FOR ... FILTER ... RETURN`, `INSERT { ... } INTO`, `UPDATE "_key" WITH { ... } INTO`, dan `REMOVE "_key" INTO`).
3. **Kendala apa yang muncul saat mengimplementasikan rancangan ke DBMS tujuan dan bagaimana kelompok menyelesaikannya?**  
   Data hasil ekspor MySQL masih memuat kolom agregasi lama dan ArangoDB tidak mendukung `FOREIGN KEY` lintas DBMS ke tabel `laporan` di MySQL. Kelompok menyelesaikannya dengan membersihkan kolom lama saat migrasi, membuat Persistent Index pada `["jenis_fasilitas", "lokasi"]`, serta menjaga kesamaan nilai `id_fasilitas` sebagai penghubung antar DBMS.
