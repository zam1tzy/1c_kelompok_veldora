USE campus_facility_report;

-- 1. Query awal memakai SELECT * dan belum ada composite index pada (status, tanggal_lapor)
EXPLAIN
SELECT *
FROM laporan l
JOIN fasilitas f ON l.id_fasilitas = f.id_fasilitas
JOIN kategori_kerusakan k ON l.id_kategori = k.id_kategori
WHERE l.status = 'Menunggu'
ORDER BY l.tanggal_lapor DESC;

-- 2. Pengukuran waktu aktual sebelum optimisasi
EXPLAIN ANALYZE
SELECT *
FROM laporan l
JOIN fasilitas f ON l.id_fasilitas = f.id_fasilitas
JOIN kategori_kerusakan k ON l.id_kategori = k.id_kategori
WHERE l.status = 'Menunggu'
ORDER BY l.tanggal_lapor DESC;
