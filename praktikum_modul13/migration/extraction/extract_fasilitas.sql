USE campus_facility_report;

-- Mengambil hanya kolom yang dibutuhkan ke ArangoDB (tanpa kolom agregat statis)
SELECT id_fasilitas, nama_fasilitas, jenis_fasilitas, lokasi, spesifikasi
FROM fasilitas;