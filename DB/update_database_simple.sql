-- ============================================
-- UPDATE DATABASE - VERSI SEDERHANA
-- ============================================
-- Copy paste query ini langsung di phpMyAdmin SQL tab
-- atau MySQL CLI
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
-- berarti kolom sudah ada dan tidak perlu ditambahkan lagi
-- ============================================
