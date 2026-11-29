// Menyiapkan database, collection fasilitas, dan Persistent Index di ArangoDB (arangosh)
db._useDatabase("_system");

if (!db._databases().includes("campus_facility_report")) {
  db._createDatabase("campus_facility_report");
}
db._useDatabase("campus_facility_report");

if (!db._collection("fasilitas")) {
  db._create("fasilitas");
}

// Persistent Index untuk mempercepat filter berdasarkan jenis_fasilitas dan lokasi
db.fasilitas.ensureIndex({
  type: "persistent",
  fields: ["jenis_fasilitas", "lokasi"]
});
