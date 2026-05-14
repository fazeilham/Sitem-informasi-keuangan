-- ============================================
-- UPDATE DATABASE UNTUK BENGKEL BIYAI RACING SHOP
-- ============================================
-- Jalankan query ini di phpMyAdmin atau MySQL CLI
-- untuk menambahkan kolom baru pada tabel transaksi
-- ============================================

USE financetracker_bengkel;

-- Cek apakah kolom sudah ada, jika belum tambahkan
-- Untuk MySQL 5.7 ke atas, gunakan query berikut:

-- 1. Tambahkan kolom unit_keterangan
ALTER TABLE transaksi 
ADD COLUMN unit_keterangan VARCHAR(255) NULL AFTER kategori;

-- 2. Tambahkan kolom jasa_detail
ALTER TABLE transaksi 
ADD COLUMN jasa_detail TEXT NULL AFTER unit_keterangan;

-- 3. Tambahkan kolom barang_sparepart
ALTER TABLE transaksi 
ADD COLUMN barang_sparepart TEXT NULL AFTER jasa_detail;

-- ============================================
-- CATATAN:
-- ============================================
-- Jika kolom sudah ada, query akan error dengan pesan:
-- "Duplicate column name 'unit_keterangan'"
-- 
-- Untuk menghindari error, gunakan query berikut yang lebih aman:
-- ============================================

-- Alternatif: Gunakan stored procedure untuk menambahkan kolom jika belum ada
-- (Hanya untuk MySQL 5.7+)

DELIMITER $$

CREATE PROCEDURE IF NOT EXISTS AddColumnsIfNotExists()
BEGIN
    -- Cek dan tambahkan unit_keterangan
    IF NOT EXISTS (
        SELECT * FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_SCHEMA = 'financetracker_bengkel' 
        AND TABLE_NAME = 'transaksi' 
        AND COLUMN_NAME = 'unit_keterangan'
    ) THEN
        ALTER TABLE transaksi ADD COLUMN unit_keterangan VARCHAR(255) NULL AFTER kategori;
    END IF;
    
    -- Cek dan tambahkan jasa_detail
    IF NOT EXISTS (
        SELECT * FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_SCHEMA = 'financetracker_bengkel' 
        AND TABLE_NAME = 'transaksi' 
        AND COLUMN_NAME = 'jasa_detail'
    ) THEN
        ALTER TABLE transaksi ADD COLUMN jasa_detail TEXT NULL AFTER unit_keterangan;
    END IF;
    
    -- Cek dan tambahkan barang_sparepart
    IF NOT EXISTS (
        SELECT * FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_SCHEMA = 'financetracker_bengkel' 
        AND TABLE_NAME = 'transaksi' 
        AND COLUMN_NAME = 'barang_sparepart'
    ) THEN
        ALTER TABLE transaksi ADD COLUMN barang_sparepart TEXT NULL AFTER jasa_detail;
    END IF;
END$$

DELIMITER ;

-- Jalankan stored procedure
CALL AddColumnsIfNotExists();

-- Hapus stored procedure setelah digunakan (opsional)
DROP PROCEDURE IF EXISTS AddColumnsIfNotExists;

-- ============================================
-- VERIFIKASI:
-- ============================================
-- Untuk memastikan kolom sudah ditambahkan, jalankan:
-- DESCRIBE transaksi;
-- atau
-- SHOW COLUMNS FROM transaksi;
-- ============================================
