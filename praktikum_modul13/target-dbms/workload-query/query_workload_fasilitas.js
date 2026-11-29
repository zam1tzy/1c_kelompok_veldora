// Filter langsung ke atribut jenis_fasilitas (Persistent Index) dan nested object spesifikasi.ram
FOR f IN fasilitas
  FILTER f.jenis_fasilitas == "Laboratorium Komputer" AND f.spesifikasi.ram == "16GB"
  RETURN {
    nama: f.nama_fasilitas,
    lokasi: f.lokasi,
    jumlah_pc: f.spesifikasi.jumlah_pc,
    software: f.spesifikasi.software
  }
