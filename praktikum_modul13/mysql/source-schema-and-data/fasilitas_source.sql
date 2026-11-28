USE campus_facility_report;

-- Struktur tabel sumber fasilitas sebelum migrasi selektif
SHOW CREATE TABLE fasilitas;

-- Data sumber fasilitas
SELECT id_fasilitas, nama_fasilitas, jenis_fasilitas, lokasi, spesifikasi
FROM fasilitas;