// Contoh aturan transformasi data baris MySQL menjadi dokumen JSON ArangoDB
function transformRow(row) {
  return {
    _key: "F" + String(row.id_fasilitas).padStart(3, "0"),
    id_fasilitas: row.id_fasilitas,
    nama_fasilitas: row.nama_fasilitas,
    jenis_fasilitas: row.jenis_fasilitas,
    lokasi: row.lokasi,
    spesifikasi: typeof row.spesifikasi === "string"
      ? JSON.parse(row.spesifikasi)
      : row.spesifikasi
  };
}