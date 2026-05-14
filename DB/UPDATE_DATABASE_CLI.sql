-- ============================================
-- UPDATE DATABASE - BENGKEL BIYAI RACING SHOP
-- ============================================
-- Copy paste query ini di phpMyAdmin SQL tab
-- atau MySQL CLI untuk update database
-- ============================================

-- 1. Pilih database
USE financetracker_bengkel;

-- 2. Tambahkan kolom unit_keterangan (jika belum ada)
ALTER TABLE transaksi 
ADD COLUMN IF NOT EXISTS unit_keterangan VARCHAR(255) NULL AFTER kategori;

-- Jika MySQL versi lama (tidak support IF NOT EXISTS), gunakan:
-- ALTER TABLE transaksi ADD COLUMN unit_keterangan VARCHAR(255) NULL AFTER kategori;

-- 3. Tambahkan kolom jasa_detail (jika belum ada)
ALTER TABLE transaksi 
ADD COLUMN IF NOT EXISTS jasa_detail TEXT NULL AFTER unit_keterangan;

-- Jika MySQL versi lama, gunakan:
-- ALTER TABLE transaksi ADD COLUMN jasa_detail TEXT NULL AFTER unit_keterangan;

-- 4. Tambahkan kolom barang_sparepart (jika belum ada)
ALTER TABLE transaksi 
ADD COLUMN IF NOT EXISTS barang_sparepart TEXT NULL AFTER jasa_detail;

-- Jika MySQL versi lama, gunakan:
-- ALTER TABLE transaksi ADD COLUMN barang_sparepart TEXT NULL AFTER jasa_detail;

-- ============================================
-- VERIFIKASI
-- ============================================
-- Jalankan query berikut untuk memastikan kolom sudah ditambahkan:
-- DESCRIBE transaksi;
-- atau
-- SHOW COLUMNS FROM transaksi;
-- ============================================

-- ============================================
-- CATATAN
-- ============================================
-- Jika muncul error "Duplicate column name", 
-- berarti kolom sudah ada dan tidak perlu ditambahkan lagi
-- ============================================
