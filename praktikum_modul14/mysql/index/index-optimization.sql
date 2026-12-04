USE campus_facility_report;

-- Cek daftar index yang sudah ada pada tabel laporan
SHOW INDEX FROM laporan;

-- Tambahkan composite index pada kolom filter (status) dan pengurutan (tanggal_lapor)
CREATE INDEX idx_laporan_status_tgl
ON laporan(status, tanggal_lapor);

-- Perbarui statistik tabel agar optimizer MySQL mengenali index baru
ANALYZE TABLE laporan;
