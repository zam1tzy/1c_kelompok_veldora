USE campus_facility_report;

-- 1. Query dioptimisasi: mengganti SELECT * dengan kolom yang dibutuhkan saja
EXPLAIN
SELECT l.id_laporan, f.nama_fasilitas, k.nama_kategori, l.tanggal_lapor, l.status
FROM laporan l
JOIN fasilitas f ON l.id_fasilitas = f.id_fasilitas
JOIN kategori_kerusakan k ON l.id_kategori = k.id_kategori
WHERE l.status = 'Menunggu'
ORDER BY l.tanggal_lapor DESC;

-- 2. Pengukuran waktu aktual sesudah optimisasi
EXPLAIN ANALYZE
SELECT l.id_laporan, f.nama_fasilitas, k.nama_kategori, l.tanggal_lapor, l.status
FROM laporan l
JOIN fasilitas f ON l.id_fasilitas = f.id_fasilitas
JOIN kategori_kerusakan k ON l.id_kategori = k.id_kategori
WHERE l.status = 'Menunggu'
ORDER BY l.tanggal_lapor DESC;

-- 3. Query agregasi: rekap jumlah laporan berstatus 'Menunggu' per fasilitas
EXPLAIN
SELECT f.nama_fasilitas, COUNT(l.id_laporan) AS total_menunggu
FROM laporan l
JOIN fasilitas f ON l.id_fasilitas = f.id_fasilitas
WHERE l.status = 'Menunggu'
GROUP BY f.id_fasilitas, f.nama_fasilitas
ORDER BY total_menunggu DESC;
