// 1. CREATE
INSERT {
  _key: "F004",
  id_fasilitas: 4,
  nama_fasilitas: "Proyektor Ruang 201",
  jenis_fasilitas: "Elektronik",
  lokasi: "Gedung A Lantai 2",
  spesifikasi: { resolusi: "HD", kondisi_lampu: "Redup" }
} INTO fasilitas OPTIONS { overwriteMode: "replace" }
RETURN NEW

// 2. READ
FOR f IN fasilitas
  SORT f.id_fasilitas ASC
  RETURN f

// 3. UPDATE
UPDATE "F004" WITH {
  spesifikasi: { resolusi: "Full HD", kondisi_lampu: "Baik" }
} IN fasilitas
RETURN NEW

// 4. DELETE
REMOVE "F004" IN fasilitas
RETURN OLD
