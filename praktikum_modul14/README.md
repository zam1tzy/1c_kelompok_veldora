# Praktikum Modul 14 — Optimisasi Query, Transaksi, dan Evaluasi Jenis Basis Data

Repository dokumentasi Praktikum Basis Data Modul 14 untuk proyek PjBL **Sistem Informasi Pelaporan Kerusakan Fasilitas Kampus (`campus_facility_report`)**.

## Identitas Kelompok
* **Kelompok:** Kelompok Veldora (Kelas 1C, D4 TRPL Politeknik Negeri Madiun)
* **Anggota:**
  * Adam Chesta Aditio (264311060)
  * Jalalluddin Az-Zam Zami Ibnu Suta (264311073)
  * Iltizam Achmad Syahida (264311071)
  * Vicky Aditya Surya Samudra (264311086)
* **DBMS Utama:** MySQL 8.4.6 (InnoDB, phpMyAdmin)
* **DBMS Tambahan:** ArangoDB 3.12.13 Enterprise Edition (Document Database)

## Struktur Folder
```text
praktikum_modul14/
├── mysql/
│   ├── query/
│   │   ├── query-before.sql
│   │   └── query-after.sql
│   ├── index/
│   │   └── index-optimization.sql
│   └── transaction/
│       └── transaction-test.sql
├── evidence/
│   ├── explain-before/
│   │   └── explain-before.png
│   ├── explain-after/
│   │   ├── index-creation.png
│   │   └── explain-after.png
│   └── transaction/
│       ├── transaction-commit.png
│       ├── transaction-rollback.png
│       └── transaction-multi-commit.png
├── analysis/
│   └── performance-and-tradeoff.md
└── README.md
```