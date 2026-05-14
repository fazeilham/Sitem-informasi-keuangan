-- ============================================
-- UPDATE DATABASE - UNTUK PHPMYADMIN
-- ============================================
-- Cara menggunakan:
-- 1. Buka phpMyAdmin: http://localhost/phpmyadmin
-- 2. Pilih database: financetracker_bengkel
-- 3. Klik tab "SQL"
-- 4. Copy paste query di bawah ini
-- 5. Klik "Go" atau tekan Ctrl+Enter
-- ============================================

USE financetracker_bengkel;

-- Tambahkan kolom unit_keterangan
ALTER TABLE transaksi ADD COLUMN unit_keterangan VARCHAR(255) NULL AFTER kategori;

-- Tambahkan kolom jasa_detail
ALTER TABLE transaksi ADD COLUMN jasa_detail TEXT NULL AFTER unit_keterangan;

-- Tambahkan kolom barang_sparepart
ALTER TABLE transaksi ADD COLUMN barang_sparepart TEXT NULL AFTER jasa_detail;

-- ============================================
-- SELESAI!
-- ============================================
-- Jika ada error "Duplicate column name", 
-- berarti kolom sudah ada - tidak masalah!
-- ============================================
