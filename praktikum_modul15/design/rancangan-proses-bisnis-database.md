# Rancangan Basis Data Berbasis Proses Bisnis

**Proyek:** Sistem Informasi Pelaporan Kerusakan Fasilitas Kampus (`campus_facility_report`)  
**Kelompok:** Kelompok Veldora (Kelas 1C, D4 TRPL Politeknik Negeri Madiun)

## 1. Alur Proses Bisnis Organisasi
1. **Pendaftaran & Manajemen Master Data:** Admin mengelola data pengguna pelapor (`user`), petugas teknis (`petugas`), kategori tingkat kerusakan (`kategori_kerusakan`), serta katalog fasilitas kampus (`fasilitas`).
2. **Pelaporan Kerusakan:** Pengguna memilih fasilitas yang rusak dan kategori kerusakannya, lalu mengirimkan laporan beserta deskripsi, lokasi detail, dan foto bukti (`laporan`, status awal `'Menunggu'`).
3. **Penanganan & Penyelesaian:** Petugas menindaklanjuti laporan (status berubah menjadi `'Diproses'`), mencatat riwayat perbaikan pada tabel `penanganan`, lalu menutup laporan menjadi `'Selesai'` dalam satu transaksi ACID.

## 2. Pemetaan Proses Bisnis ke Struktur Database

| No. | Proses Bisnis Utama | Tabel di MySQL (Jika Tetap) | Struktur / Koleksi di DBMS Tujuan (ArangoDB) |
| :--- | :--- | :--- | :--- |
| 1 | Pengelolaan data pengguna, petugas, dan kategori kerusakan | `user`, `petugas`, `kategori_kerusakan` tetap di MySQL (skema relasional tetap). | Tidak dimigrasikan (tetap di MySQL). |
| 2 | Pengelolaan katalog fasilitas kampus dan detail spesifikasi yang beragam | Dimigrasikan secara selektif ke ArangoDB. | Koleksi dokumen `fasilitas` di database `campus_facility_report` (`_key`, `id_fasilitas`, `nama_fasilitas`, `jenis_fasilitas`, `lokasi`, `spesifikasi` JSON, Persistent Index `["jenis_fasilitas", "lokasi"]`). |
| 3 | Pelaporan kerusakan oleh pengguna dan pencatatan penanganan petugas | `laporan`, `penanganan` tetap di MySQL karena butuh `FOREIGN KEY` ketat dan transaksi ACID. | Terhubung lintas DBMS melalui nilai `id_fasilitas` yang merujuk ke dokumen koleksi `fasilitas`. |

## 3. Relasi Antar Entitas
* `user (1) -> (N) laporan` melalui `id_user`
* `kategori_kerusakan (1) -> (N) laporan` melalui `id_kategori`
* `fasilitas (1) -> (N) laporan` melalui `id_fasilitas` (relasi logis lintas DBMS MySQL - ArangoDB)
* `laporan (1) -> (N) penanganan` melalui `id_laporan`
* `petugas (1) -> (N) penanganan` melalui `id_petugas`
