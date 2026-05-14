-- Update database untuk menambahkan kolom baru pada tabel transaksi
-- Jalankan query ini jika kolom belum ada

USE financetracker_bengkel;

-- Tambahkan kolom baru jika belum ada
ALTER TABLE transaksi 
ADD COLUMN IF NOT EXISTS unit_keterangan VARCHAR(255) AFTER kategori,
ADD COLUMN IF NOT EXISTS jasa_detail TEXT AFTER unit_keterangan,
ADD COLUMN IF NOT EXISTS barang_sparepart TEXT AFTER jasa_detail;

-- Atau jika menggunakan MySQL versi lama (tanpa IF NOT EXISTS):
-- ALTER TABLE transaksi ADD COLUMN unit_keterangan VARCHAR(255) AFTER kategori;
-- ALTER TABLE transaksi ADD COLUMN jasa_detail TEXT AFTER unit_keterangan;
-- ALTER TABLE transaksi ADD COLUMN barang_sparepart TEXT AFTER jasa_detail;
