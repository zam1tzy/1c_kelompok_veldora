USE campus_facility_report;

-- Skenario 1: Transaksi Berhasil (UPDATE + COMMIT)
START TRANSACTION;
UPDATE laporan SET status = 'Diproses' WHERE id_laporan = 1;
COMMIT;
SELECT id_laporan, status FROM laporan WHERE id_laporan = 1;

-- Skenario 2: Transaksi Dibatalkan (UPDATE + ROLLBACK)
START TRANSACTION;
UPDATE laporan SET status = 'Selesai' WHERE id_laporan = 1;
ROLLBACK;
SELECT id_laporan, status FROM laporan WHERE id_laporan = 1;

-- Skenario 3: Beberapa Operasi dalam Satu Transaksi + COMMIT
START TRANSACTION;
UPDATE laporan SET status = 'Selesai' WHERE id_laporan = 1;
INSERT INTO penanganan (id_laporan, id_petugas, tanggal_penugasan, tanggal_selesai, catatan)
VALUES (1, 1, NOW(), NOW(), 'Pengujian transaksi Modul 14');
COMMIT;
SELECT id_laporan, status FROM laporan WHERE id_laporan = 1;
SELECT * FROM penanganan WHERE id_laporan = 1;
