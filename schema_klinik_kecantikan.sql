-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_klinik_kecantikan
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `access_token`
--

DROP TABLE IF EXISTS `access_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `access_token` (
  `id` int NOT NULL AUTO_INCREMENT,
  `token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `user_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `expired` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `expires_at` datetime DEFAULT NULL,
  `datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(100) NOT NULL,
  `keterangan` text,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `config_kode_unique` (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log`
--

DROP TABLE IF EXISTS `log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tgl` date DEFAULT NULL,
  `controller` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `function` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `request` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `stack` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC',
  `datetime` datetime DEFAULT NULL,
  `datetime_eng` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_perubahan`
--

DROP TABLE IF EXISTS `log_perubahan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_perubahan` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `aksi` enum('CREATE','UPDATE','DELETE','RESTORE') CHARACTER SET armscii8 COLLATE armscii8_bin NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `nama_tabel` varchar(50) NOT NULL,
  `kode_referensi` varchar(36) CHARACTER SET armscii8 COLLATE armscii8_bin NOT NULL,
  `data_sebelum` json DEFAULT NULL,
  `data_sesudah` json DEFAULT NULL,
  `tz` varchar(50) DEFAULT 'UTC',
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `created_at_eng` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_log_perubahan_tabel_ref` (`nama_tabel`,`kode_referensi`),
  KEY `idx_log_perubahan_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `master_field_ruangan`
--

DROP TABLE IF EXISTS `master_field_ruangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_field_ruangan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_ruangan` varchar(20) NOT NULL,
  `field_key` varchar(50) NOT NULL,
  `label` varchar(100) NOT NULL,
  `tipe_input` enum('TEXT','NUMBER','SELECT','TEXTAREA') NOT NULL,
  `opsi_select` json DEFAULT NULL,
  `urutan` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='DEPRECATED: form sudah diseragamkan untuk semua ruangan, lihat trx_rekam_medis_ruangan. Tabel ini tidak dipakai lagi untuk render form.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_alat`
--

DROP TABLE IF EXISTS `mst_alat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_alat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_alat` varchar(20) NOT NULL,
  `kode_ruangan` varchar(50) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `merk` varchar(100) DEFAULT NULL,
  `tanggal_beli` date DEFAULT NULL,
  `kondisi` enum('baik','rusak_ringan','rusak_berat','maintenance') NOT NULL DEFAULT 'baik',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_alat` (`kode_alat`),
  KEY `idx_mst_alat_kode_ruangan` (`kode_ruangan`),
  KEY `mst_alat_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_cabang`
--

DROP TABLE IF EXISTS `mst_cabang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_cabang` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode_cabang` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_cabang` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `no_telp` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pj_manager` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('aktif','tidak aktif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'aktif',
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Asia/Jakarta',
  `created_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mst_cabang_kode_cabang_unique` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_detail_paket_layanan`
--

DROP TABLE IF EXISTS `mst_detail_paket_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_detail_paket_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_paket_layanan` varchar(20) NOT NULL,
  `kode_paket_layanan` varchar(20) NOT NULL,
  `kode_layanan` varchar(20) NOT NULL,
  `jumlah_sesi` int NOT NULL DEFAULT '1',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_detail_paket_layanan` (`kode_detail_paket_layanan`),
  KEY `fk_detailpaketlyn_paket` (`kode_paket_layanan`),
  KEY `fk_detailpaketlyn_layanan` (`kode_layanan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_detail_paket_produk`
--

DROP TABLE IF EXISTS `mst_detail_paket_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_detail_paket_produk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_paket_produk` varchar(20) NOT NULL,
  `kode_paket_produk` varchar(20) NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `jumlah` int NOT NULL DEFAULT '1',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_detail_paket_produk` (`kode_detail_paket_produk`),
  KEY `fk_detailpaketprd_paket` (`kode_paket_produk`),
  KEY `fk_detailpaketprd_produk` (`kode_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_detail_promo`
--

DROP TABLE IF EXISTS `mst_detail_promo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_detail_promo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_promo` varchar(30) NOT NULL,
  `kode_promo` varchar(20) NOT NULL,
  `jenis_item` enum('produk','layanan','paket') NOT NULL,
  `kode_item` varchar(20) NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_detail_promo` (`kode_detail_promo`),
  KEY `idx_detail_promo_kode_promo` (`kode_promo`),
  KEY `idx_detail_promo_jenis_item` (`jenis_item`,`kode_item`),
  KEY `mst_detail_promo_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_jadwal_karyawan`
--

DROP TABLE IF EXISTS `mst_jadwal_karyawan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_jadwal_karyawan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_jadwal` varchar(20) NOT NULL,
  `no_sip` varchar(20) NOT NULL,
  `kode_ruangan` varchar(20) DEFAULT NULL,
  `is_penanggung_jawab` tinyint(1) NOT NULL DEFAULT '0',
  `hari` enum('senin','selasa','rabu','kamis','jumat','sabtu','minggu') NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `kuota` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_jadwal` (`kode_jadwal`),
  UNIQUE KEY `uq_jadwal_ruangan_hari_karyawan_jam` (`kode_ruangan`,`hari`,`no_sip`,`jam_mulai`,`jam_selesai`),
  KEY `fk_jadwal_karyawan` (`no_sip`),
  KEY `idx_jadwal_karyawan_kode_ruangan` (`kode_ruangan`),
  KEY `mst_jadwal_karyawan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_kabupaten`
--

DROP TABLE IF EXISTS `mst_kabupaten`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_kabupaten` (
  `kode` varchar(10) NOT NULL,
  `kode_provinsi` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`kode`),
  KEY `mst_kabupaten_kode_provinsi_index` (`kode_provinsi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_karyawan`
--

DROP TABLE IF EXISTS `mst_karyawan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_karyawan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_karyawan` varchar(20) NOT NULL,
  `no_sip` varchar(20) NOT NULL,
  `kode_user` varchar(20) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `jabatan` varchar(50) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `no_sip` (`no_sip`),
  UNIQUE KEY `uq_mst_karyawan_kode` (`kode_karyawan`),
  KEY `fk_karyawan_user` (`kode_user`),
  KEY `mst_karyawan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_kategori_layanan`
--

DROP TABLE IF EXISTS `mst_kategori_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_kategori_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_cabang` varchar(20) DEFAULT NULL,
  `kode_kategori_layanan` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kategori_layanan` (`kode_kategori_layanan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_kategori_produk`
--

DROP TABLE IF EXISTS `mst_kategori_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_kategori_produk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_cabang` varchar(20) DEFAULT NULL,
  `kode_kategori_produk` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kategori_produk` (`kode_kategori_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_kecamatan`
--

DROP TABLE IF EXISTS `mst_kecamatan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_kecamatan` (
  `kode` varchar(10) NOT NULL,
  `kode_kabupaten` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`kode`),
  KEY `mst_kecamatan_kode_kabupaten_index` (`kode_kabupaten`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_kelurahan`
--

DROP TABLE IF EXISTS `mst_kelurahan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_kelurahan` (
  `kode` varchar(15) NOT NULL,
  `kode_kecamatan` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`kode`),
  KEY `mst_kelurahan_kode_kecamatan_index` (`kode_kecamatan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_layanan`
--

DROP TABLE IF EXISTS `mst_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_layanan` varchar(20) NOT NULL,
  `kode_kategori_layanan` varchar(20) NOT NULL,
  `kode_ruangan` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `wajib_konsultasi` enum('tidak','opsional','wajib') NOT NULL DEFAULT 'tidak' COMMENT 'tidak = langsung tindakan; opsional = boleh lewat konsultasi atau tidak; wajib = harus lewat konsultasi dulu',
  `kode_ruangan_konsultasi` varchar(20) DEFAULT NULL COMMENT 'Ruang konsultasi tujuan bila wajib_konsultasi <> tidak. NULL = pakai ruangan dengan mst_ruangan.is_konsultasi=1',
  `kode_layanan_konsultasi` varchar(50) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `harga` decimal(12,2) NOT NULL DEFAULT '0.00',
  `durasi_menit` int NOT NULL DEFAULT '30',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `foto` varchar(255) DEFAULT NULL,
  `tipe` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'BEAUTY TREATMENT',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  `is_include_konsultasi` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = Harga tindakan sudah include/gratis biaya konsultasi dokter di awal, 0 = Tidak include (bayar terpisah)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_layanan` (`kode_layanan`),
  KEY `fk_layanan_kategori` (`kode_kategori_layanan`),
  KEY `idx_kode_ruangan` (`kode_ruangan`),
  KEY `mst_layanan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_level_membership`
--

DROP TABLE IF EXISTS `mst_level_membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_level_membership` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_level` varchar(20) NOT NULL,
  `nama_level` varchar(50) NOT NULL,
  `minimal_poin` int DEFAULT '0',
  `diskon_persen` decimal(5,2) DEFAULT '0.00',
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_level` (`kode_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_master_navigation`
--

DROP TABLE IF EXISTS `mst_master_navigation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_master_navigation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_navigation` varchar(20) NOT NULL,
  `kode_parent` varchar(20) DEFAULT NULL,
  `nama_menu` varchar(100) NOT NULL,
  `url` varchar(150) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `urutan` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_navigation` (`kode_navigation`),
  KEY `fk_nav_parent` (`kode_parent`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_metode_pembayaran`
--

DROP TABLE IF EXISTS `mst_metode_pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_metode_pembayaran` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_metode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe` enum('rekening','qris') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_bank` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_rekening` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atas_nama` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gambar_qris` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `urutan` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'NULL = berlaku semua cabang',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_kode_metode` (`kode_metode`),
  KEY `idx_tipe_status` (`tipe`,`status`),
  KEY `idx_kode_cabang` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_navigation`
--

DROP TABLE IF EXISTS `mst_navigation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_navigation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_paket_layanan`
--

DROP TABLE IF EXISTS `mst_paket_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_paket_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_paket_layanan` varchar(20) NOT NULL,
  `kode_ruangan` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `kode_ruangan_konsultasi` varchar(50) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `harga_paket` decimal(12,2) NOT NULL DEFAULT '0.00',
  `masa_berlaku_hari` int NOT NULL DEFAULT '365',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `foto` varchar(255) DEFAULT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `is_selamanya` tinyint(1) DEFAULT '0',
  `tipe` varchar(50) DEFAULT 'BEAUTY TREATMENT',
  `is_masa_berlaku_selamanya` tinyint(1) DEFAULT '0',
  `kode_cabang` varchar(50) DEFAULT NULL,
  `is_include_konsultasi` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = Harga paket sudah include/gratis biaya konsultasi dokter di awal, 0 = Tidak include',
  `kode_layanan_konsultasi` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_paket_layanan` (`kode_paket_layanan`),
  KEY `idx_kode_ruangan` (`kode_ruangan`),
  KEY `mst_paket_layanan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_paket_produk`
--

DROP TABLE IF EXISTS `mst_paket_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_paket_produk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_paket_produk` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `harga_paket` decimal(12,2) NOT NULL DEFAULT '0.00',
  `masa_berlaku_hari` int NOT NULL DEFAULT '365',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_paket_produk` (`kode_paket_produk`),
  KEY `mst_paket_produk_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_pasien`
--

DROP TABLE IF EXISTS `mst_pasien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_pasien` (
  `id` int NOT NULL AUTO_INCREMENT,
  `no_rm` varchar(20) NOT NULL,
  `kode_level_membership` varchar(20) DEFAULT 'LVL-001',
  `nama` varchar(100) NOT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `golongan_darah` enum('A','B','AB','O','-') DEFAULT NULL,
  `agama` enum('Islam','Kristen','Katolik','Hindu','Buddha','Konghucu','Lainnya') DEFAULT NULL,
  `status_perkawinan` enum('belum_menikah','menikah','cerai_hidup','cerai_mati') DEFAULT NULL,
  `kewarganegaraan` enum('WNI','WNA') NOT NULL DEFAULT 'WNI',
  `pekerjaan` varchar(50) DEFAULT NULL,
  `provinsi` varchar(50) DEFAULT NULL,
  `kota_kabupaten` varchar(50) DEFAULT NULL,
  `kecamatan` varchar(50) DEFAULT NULL,
  `kelurahan_desa` varchar(50) DEFAULT NULL,
  `kode_pos` varchar(10) DEFAULT NULL,
  `patokan` varchar(255) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nama_kontak_darurat` varchar(100) DEFAULT NULL,
  `no_hp_kontak_darurat` varchar(20) DEFAULT NULL,
  `hubungan_kontak_darurat` varchar(30) DEFAULT NULL,
  `alergi` text,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `no_rm` (`no_rm`),
  UNIQUE KEY `nik` (`nik`),
  KEY `mst_pasien_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_produk`
--

DROP TABLE IF EXISTS `mst_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_produk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_produk` varchar(20) NOT NULL,
  `kode_kategori_produk` varchar(20) NOT NULL,
  `kode_supplier` varchar(20) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `satuan` varchar(20) NOT NULL DEFAULT 'pcs',
  `foto` varchar(255) DEFAULT NULL,
  `harga_beli` decimal(12,2) NOT NULL DEFAULT '0.00',
  `harga_jual` decimal(12,2) NOT NULL DEFAULT '0.00',
  `stok_minimum` int NOT NULL DEFAULT '0',
  `stok_tersedia` int NOT NULL DEFAULT '0',
  `no_batch` varchar(50) DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_produk` (`kode_produk`),
  KEY `fk_produk_kategori` (`kode_kategori_produk`),
  KEY `idx_mst_produk_kode_supplier` (`kode_supplier`),
  KEY `mst_produk_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_produk_batch`
--

DROP TABLE IF EXISTS `mst_produk_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_produk_batch` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode_batch` varchar(30) NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `no_batch` varchar(50) NOT NULL,
  `tanggal_kadaluarsa` date NOT NULL,
  `stok_masuk` int NOT NULL DEFAULT '0',
  `stok_sisa` int NOT NULL DEFAULT '0',
  `harga_beli_satuan` decimal(12,2) NOT NULL DEFAULT '0.00',
  `kode_supplier` varchar(20) DEFAULT NULL,
  `kode_po` varchar(20) DEFAULT NULL,
  `is_legacy_estimate` tinyint NOT NULL DEFAULT '0',
  `status` enum('aktif','habis','kadaluarsa') NOT NULL DEFAULT 'aktif',
  `catatan` varchar(255) DEFAULT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mst_produk_batch_kode_batch_unique` (`kode_batch`),
  KEY `idx_batch_produk` (`kode_produk`),
  KEY `idx_batch_supplier` (`kode_supplier`),
  KEY `idx_batch_po` (`kode_po`),
  KEY `idx_batch_cabang` (`kode_cabang`),
  KEY `idx_batch_fefo` (`kode_produk`,`status`,`tanggal_kadaluarsa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_promo`
--

DROP TABLE IF EXISTS `mst_promo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_promo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_promo` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jenis_diskon` enum('persen','nominal') NOT NULL DEFAULT 'persen',
  `nilai_diskon` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_promo` (`kode_promo`),
  KEY `mst_promo_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_provinsi`
--

DROP TABLE IF EXISTS `mst_provinsi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_provinsi` (
  `kode` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_ruangan`
--

DROP TABLE IF EXISTS `mst_ruangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_ruangan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_ruangan` varchar(30) NOT NULL,
  `nama_ruangan` varchar(30) NOT NULL,
  `status` enum('aktif','nonaktif') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_konsultasi` tinyint NOT NULL DEFAULT '0',
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mst_ruangan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_ruangan_form`
--

DROP TABLE IF EXISTS `mst_ruangan_form`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_ruangan_form` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode_ruangan` varchar(20) NOT NULL,
  `label_field` varchar(150) NOT NULL,
  `field_key` varchar(100) DEFAULT NULL,
  `tipe_field` varchar(30) DEFAULT 'text',
  `options` text,
  `is_required` tinyint(1) DEFAULT '0',
  `urutan` int DEFAULT '0',
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` varchar(30) DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `updated_at` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='DEPRECATED: form sudah diseragamkan untuk semua ruangan, lihat trx_rekam_medis_ruangan. Tabel ini tidak dipakai lagi untuk render form.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mst_supplier`
--

DROP TABLE IF EXISTS `mst_supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mst_supplier` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_supplier` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_supplier` (`kode_supplier`),
  KEY `mst_supplier_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_antrian_awal`
--

DROP TABLE IF EXISTS `trx_antrian_awal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_antrian_awal` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_antrian_awal` varchar(50) DEFAULT NULL,
  `nomor_antrian` varchar(10) NOT NULL,
  `status` enum('tersedia','terpakai','dipanggil','dilewati','nonaktif') NOT NULL DEFAULT 'tersedia',
  `no_rm` varchar(20) DEFAULT NULL,
  `kode_kunjungan` varchar(20) DEFAULT NULL,
  `diambil_at` timestamp NULL DEFAULT NULL,
  `dipanggil_at` timestamp NULL DEFAULT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_antrian_awal` (`kode_antrian_awal`),
  KEY `idx_nomor_antrian` (`nomor_antrian`),
  KEY `trx_antrian_awal_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_antrian_layanan`
--

DROP TABLE IF EXISTS `trx_antrian_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_antrian_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_antrian_layanan` varchar(20) NOT NULL,
  `kode_kunjungan` varchar(20) NOT NULL,
  `kode_antrian_asal` varchar(20) DEFAULT NULL COMMENT 'Diisi jika baris ini adalah antrian TINDAKAN hasil lanjutan dari sebuah antrian KONSULTASI. Menunjuk ke trx_antrian_layanan.kode_antrian_layanan milik sesi konsultasi.',
  `nomor_antrian` varchar(10) NOT NULL,
  `kode_ruangan` varchar(20) DEFAULT NULL,
  `kode_karyawan` varchar(20) DEFAULT NULL,
  `nama_ruangan` varchar(100) DEFAULT NULL,
  `catatan_petugas` text,
  `status` enum('menunggu','dipanggil','selesai','batal') NOT NULL DEFAULT 'menunggu',
  `override_peringatan_booking` tinyint NOT NULL DEFAULT '0',
  `catatan_override_booking` varchar(255) DEFAULT NULL,
  `lanjut_ke_tindakan` tinyint(1) DEFAULT NULL COMMENT 'Diisi HANYA pada antrian bertipe konsultasi saat petugas menyelesaikan sesi: 1 = pasien lanjut ke tindakan (sistem auto-generate baris antrian tindakan baru dgn kode_antrian_asal = antrian ini); 0/NULL = konsultasi berdiri sendiri, data cukup tersimpan di rekam medis.',
  `kode_ruangan_tujuan_lanjutan` varchar(20) DEFAULT NULL,
  `dipanggil_at` timestamp NULL DEFAULT NULL,
  `selesai_at` timestamp NULL DEFAULT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `hasil_form` text,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_antrian_layanan` (`kode_antrian_layanan`),
  KEY `fk_antrianlyn_kunjungan` (`kode_kunjungan`),
  KEY `idx_trx_antrian_layanan_karyawan` (`kode_karyawan`),
  KEY `idx_antrian_asal` (`kode_antrian_asal`),
  KEY `trx_antrian_layanan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_booking`
--

DROP TABLE IF EXISTS `trx_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_booking` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_booking` varchar(20) NOT NULL,
  `no_rm` varchar(20) NOT NULL,
  `kode_ruangan` varchar(20) DEFAULT NULL,
  `jenis_layanan` enum('layanan','paket','klaim_paket','campuran') DEFAULT NULL,
  `kode_layanan` varchar(20) DEFAULT NULL,
  `kode_jadwal` varchar(20) NOT NULL,
  `tanggal_booking` date NOT NULL,
  `jam_booking` time NOT NULL,
  `catatan_pasien` text,
  `total_biaya` decimal(12,2) NOT NULL DEFAULT '0.00',
  `butuh_konsul` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('menunggu','dikonfirmasi','dibatalkan','selesai','tidak_hadir') NOT NULL DEFAULT 'menunggu',
  `dp_nominal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `dp_status` enum('belum_bayar','sudah_bayar','hangus','dipotong_treatment') NOT NULL DEFAULT 'belum_bayar',
  `dp_dibayar_at` timestamp NULL DEFAULT NULL,
  `metode_pembayaran_dp` varchar(20) DEFAULT NULL,
  `kode_metode_pembayaran` varchar(50) DEFAULT NULL,
  `bukti_dp` varchar(255) DEFAULT NULL,
  `alasan_bebas_dp` varchar(100) DEFAULT NULL,
  `sumber` varchar(50) NOT NULL DEFAULT 'staff',
  `tz` varchar(50) NOT NULL DEFAULT 'Asia/Jakarta',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kode_booking` (`kode_booking`),
  KEY `no_rm` (`no_rm`),
  KEY `kode_jadwal` (`kode_jadwal`),
  KEY `idx_booking_tgl_status_jam_jadwal` (`tanggal_booking`,`status`,`jam_booking`,`kode_jadwal`),
  KEY `trx_booking_kode_cabang_index` (`kode_cabang`),
  CONSTRAINT `trx_booking_ibfk_1` FOREIGN KEY (`no_rm`) REFERENCES `mst_pasien` (`no_rm`),
  CONSTRAINT `trx_booking_ibfk_2` FOREIGN KEY (`kode_jadwal`) REFERENCES `mst_jadwal_karyawan` (`kode_jadwal`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_detail_antrian_layanan`
--

DROP TABLE IF EXISTS `trx_detail_antrian_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_detail_antrian_layanan` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode_detail_antrian_layanan` varchar(30) NOT NULL,
  `kode_antrian_layanan` varchar(30) NOT NULL,
  `kode_kunjungan` varchar(30) NOT NULL,
  `jenis_layanan` varchar(20) DEFAULT 'layanan',
  `kode_layanan` varchar(50) NOT NULL,
  `nama_layanan` varchar(255) NOT NULL,
  `harga` decimal(15,2) DEFAULT '0.00',
  `durasi_menit` int NOT NULL DEFAULT '30',
  `kode_promo` varchar(30) DEFAULT NULL,
  `nama_promo` varchar(100) DEFAULT NULL,
  `jenis_diskon` varchar(20) DEFAULT NULL,
  `nilai_diskon` decimal(10,2) DEFAULT '0.00',
  `kode_ruangan` varchar(20) DEFAULT NULL,
  `nama_ruangan` varchar(100) DEFAULT NULL,
  `tz` varchar(50) DEFAULT 'Asia/Jakarta',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `trx_detail_antrian_layanan_kode_antrian_layanan_index` (`kode_antrian_layanan`),
  KEY `idx_dal_kode_kunjungan` (`kode_kunjungan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_detail_booking`
--

DROP TABLE IF EXISTS `trx_detail_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_detail_booking` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_booking` varchar(35) NOT NULL,
  `kode_booking` varchar(20) NOT NULL,
  `jenis_layanan` enum('layanan','paket','klaim_paket') NOT NULL,
  `jenis_item` enum('layanan_baru','paket_baru','klaim_paket') NOT NULL DEFAULT 'layanan_baru',
  `kode_layanan` varchar(20) NOT NULL,
  `kode_kepemilikan_paket_layanan` varchar(20) DEFAULT NULL,
  `kode_detail_kepemilikan_paket_layanan` varchar(20) DEFAULT NULL,
  `nama_layanan` varchar(150) NOT NULL,
  `harga` decimal(12,2) NOT NULL DEFAULT '0.00',
  `durasi_menit` int NOT NULL DEFAULT '0',
  `butuh_konsul` tinyint(1) NOT NULL DEFAULT '0',
  `tz` varchar(50) NOT NULL DEFAULT 'Asia/Jakarta',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kode_detail_booking` (`kode_detail_booking`),
  KEY `idx_kode_booking` (`kode_booking`),
  KEY `idx_kpl` (`kode_kepemilikan_paket_layanan`),
  KEY `idx_dkpl` (`kode_detail_kepemilikan_paket_layanan`),
  CONSTRAINT `fk_detail_booking_dkpl` FOREIGN KEY (`kode_detail_kepemilikan_paket_layanan`) REFERENCES `trx_detail_kepemilikan_paket_layanan` (`kode_detail_kepemilikan_paket_layanan`) ON DELETE SET NULL,
  CONSTRAINT `fk_detail_booking_kpl` FOREIGN KEY (`kode_kepemilikan_paket_layanan`) REFERENCES `trx_kepemilikan_paket_layanan` (`kode_kepemilikan_paket_layanan`) ON DELETE SET NULL,
  CONSTRAINT `trx_detail_booking_ibfk_1` FOREIGN KEY (`kode_booking`) REFERENCES `trx_booking` (`kode_booking`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_detail_kepemilikan_paket_layanan`
--

DROP TABLE IF EXISTS `trx_detail_kepemilikan_paket_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_detail_kepemilikan_paket_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_kepemilikan_paket_layanan` varchar(20) NOT NULL,
  `kode_kepemilikan_paket_layanan` varchar(20) NOT NULL,
  `kode_layanan` varchar(20) NOT NULL,
  `sesi_total` int NOT NULL DEFAULT '0',
  `sesi_terpakai` int NOT NULL DEFAULT '0',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_detail_kepemilikan_paket_layanan` (`kode_detail_kepemilikan_paket_layanan`),
  KEY `fk_detailkepemilikanlyn_induk` (`kode_kepemilikan_paket_layanan`),
  KEY `fk_detailkepemilikanlyn_layanan` (`kode_layanan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_detail_purchase_order`
--

DROP TABLE IF EXISTS `trx_detail_purchase_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_detail_purchase_order` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_po` varchar(20) NOT NULL,
  `kode_po` varchar(20) NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `kode_batch` varchar(30) DEFAULT NULL,
  `no_batch` varchar(50) DEFAULT NULL,
  `tanggal_kadaluarsa` date DEFAULT NULL,
  `qty` int NOT NULL DEFAULT '1',
  `harga_satuan` decimal(12,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_detail_po` (`kode_detail_po`),
  KEY `fk_detailpo_po` (`kode_po`),
  KEY `fk_detailpo_produk` (`kode_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_detail_transaksi`
--

DROP TABLE IF EXISTS `trx_detail_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_detail_transaksi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_detail_transaksi` varchar(20) NOT NULL,
  `kode_transaksi` varchar(20) NOT NULL,
  `kode_layanan` varchar(20) DEFAULT NULL,
  `kode_produk` varchar(20) DEFAULT NULL,
  `qty` int NOT NULL DEFAULT '1',
  `harga_satuan` decimal(12,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_from_pendaftaran` tinyint(1) NOT NULL DEFAULT '0',
  `is_expired_override` tinyint NOT NULL DEFAULT '0',
  `catatan_override` text,
  `kode_cabang` varchar(50) DEFAULT NULL,
  `kode_promo` varchar(50) DEFAULT NULL,
  `nama_promo` varchar(150) DEFAULT NULL,
  `jenis_diskon` varchar(20) DEFAULT NULL,
  `nilai_diskon` decimal(12,2) DEFAULT NULL,
  `diskon` decimal(12,2) DEFAULT '0.00',
  `subtotal_setelah_diskon` decimal(12,2) DEFAULT '0.00',
  `nama_item` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_detail_transaksi` (`kode_detail_transaksi`),
  KEY `fk_detailtrx_transaksi` (`kode_transaksi`),
  KEY `fk_detailtrx_layanan` (`kode_layanan`),
  KEY `fk_detailtrx_produk` (`kode_produk`),
  KEY `trx_detail_transaksi_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_kasir_mutasi_kas`
--

DROP TABLE IF EXISTS `trx_kasir_mutasi_kas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_kasir_mutasi_kas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode_mutasi` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_shift` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kasir` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cabang` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipe` enum('modal_awal','penjualan_tunai','kas_masuk','kas_keluar','tutup_shift') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal` decimal(15,2) NOT NULL DEFAULT '0.00',
  `arus` enum('masuk','keluar') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo_setelah` decimal(15,2) NOT NULL DEFAULT '0.00',
  `referensi` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trx_kasir_mutasi_kas_kode_mutasi_unique` (`kode_mutasi`),
  KEY `idx_mutasi_shift` (`kode_shift`),
  KEY `idx_mutasi_user` (`user_code`),
  KEY `idx_mutasi_cabang` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_kasir_shift`
--

DROP TABLE IF EXISTS `trx_kasir_shift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_kasir_shift` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kode_shift` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kasir` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cabang` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `waktu_buka` datetime NOT NULL,
  `waktu_tutup` datetime DEFAULT NULL,
  `modal_awal` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_penjualan_tunai` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_penjualan_nontunai` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_kas_masuk_lain` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_kas_keluar` decimal(15,2) NOT NULL DEFAULT '0.00',
  `kas_diharapkan` decimal(15,2) NOT NULL DEFAULT '0.00',
  `kas_aktual` decimal(15,2) DEFAULT NULL,
  `selisih` decimal(15,2) DEFAULT NULL,
  `status` enum('open','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `catatan_buka` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `catatan_tutup` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `total_qris` decimal(15,2) DEFAULT '0.00',
  `total_transfer` decimal(15,2) DEFAULT '0.00',
  `total_debit` decimal(15,2) DEFAULT '0.00',
  `total_kredit` decimal(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `trx_kasir_shift_kode_shift_unique` (`kode_shift`),
  KEY `idx_shift_user_code` (`user_code`),
  KEY `idx_shift_cabang` (`kode_cabang`),
  KEY `idx_shift_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_kepemilikan_paket_layanan`
--

DROP TABLE IF EXISTS `trx_kepemilikan_paket_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_kepemilikan_paket_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_kepemilikan_paket_layanan` varchar(20) NOT NULL,
  `no_rm` varchar(20) NOT NULL,
  `kode_paket_layanan` varchar(20) NOT NULL,
  `kode_transaksi` varchar(20) DEFAULT NULL,
  `tanggal_beli` date NOT NULL,
  `tanggal_expired` date NOT NULL,
  `status` enum('aktif','habis','expired') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kepemilikan_paket_layanan` (`kode_kepemilikan_paket_layanan`),
  KEY `fk_kepemilikanlyn_pasien` (`no_rm`),
  KEY `fk_kepemilikanlyn_paket` (`kode_paket_layanan`),
  KEY `fk_kepemilikanlyn_transaksi` (`kode_transaksi`),
  KEY `trx_kepemilikan_paket_layanan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_kepemilikan_paket_produk`
--

DROP TABLE IF EXISTS `trx_kepemilikan_paket_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_kepemilikan_paket_produk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_kepemilikan_paket_produk` varchar(20) NOT NULL,
  `no_rm` varchar(20) NOT NULL,
  `kode_paket_produk` varchar(20) NOT NULL,
  `kode_transaksi` varchar(20) DEFAULT NULL,
  `tanggal_beli` date NOT NULL,
  `tanggal_expired` date NOT NULL,
  `status` enum('aktif','habis','expired') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kepemilikan_paket_produk` (`kode_kepemilikan_paket_produk`),
  KEY `fk_kepemilikanprd_pasien` (`no_rm`),
  KEY `fk_kepemilikanprd_paket` (`kode_paket_produk`),
  KEY `fk_kepemilikanprd_transaksi` (`kode_transaksi`),
  KEY `trx_kepemilikan_paket_produk_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_kunjungan`
--

DROP TABLE IF EXISTS `trx_kunjungan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_kunjungan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_kunjungan` varchar(20) NOT NULL,
  `no_rm` varchar(20) NOT NULL,
  `kode_booking` varchar(20) DEFAULT NULL,
  `tanggal_kunjungan` date NOT NULL,
  `jam_datang` time NOT NULL,
  `status` enum('berlangsung','selesai','batal') NOT NULL DEFAULT 'berlangsung',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kunjungan` (`kode_kunjungan`),
  KEY `fk_kunjungan_pasien` (`no_rm`),
  KEY `trx_kunjungan_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_maintenance_alat`
--

DROP TABLE IF EXISTS `trx_maintenance_alat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_maintenance_alat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_maintenance` varchar(20) NOT NULL,
  `kode_alat` varchar(20) NOT NULL,
  `tanggal_maintenance` date NOT NULL,
  `jenis` enum('rutin','perbaikan','kalibrasi') NOT NULL DEFAULT 'rutin',
  `biaya` decimal(12,2) NOT NULL DEFAULT '0.00',
  `keterangan` varchar(255) DEFAULT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_maintenance` (`kode_maintenance`),
  KEY `fk_maintenance_alat` (`kode_alat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_pemakaian_paket_layanan`
--

DROP TABLE IF EXISTS `trx_pemakaian_paket_layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_pemakaian_paket_layanan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_cabang` varchar(50) DEFAULT NULL,
  `kode_pemakaian_paket_layanan` varchar(20) NOT NULL,
  `kode_detail_kepemilikan_paket_layanan` varchar(20) NOT NULL,
  `sesi_ke` int NOT NULL DEFAULT '1',
  `kode_kunjungan` varchar(20) DEFAULT NULL,
  `kode_booking` varchar(20) DEFAULT NULL,
  `tanggal_pakai` date NOT NULL,
  `status_pemakaian` enum('hadir','hangus_no_show') NOT NULL DEFAULT 'hadir',
  `keterangan` varchar(255) DEFAULT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_pemakaian_paket_layanan` (`kode_pemakaian_paket_layanan`),
  KEY `fk_pemakaianlyn_detailkepemilikan` (`kode_detail_kepemilikan_paket_layanan`),
  KEY `fk_pemakaianlyn_kunjungan` (`kode_kunjungan`),
  KEY `idx_ppl_booking` (`kode_booking`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_pengambilan_paket_produk`
--

DROP TABLE IF EXISTS `trx_pengambilan_paket_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_pengambilan_paket_produk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_pengambilan_paket_produk` varchar(20) NOT NULL,
  `kode_kepemilikan_paket_produk` varchar(20) NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `qty_diambil` int NOT NULL DEFAULT '1',
  `tanggal_ambil` date NOT NULL,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_pengambilan_paket_produk` (`kode_pengambilan_paket_produk`),
  KEY `fk_pengambilanprd_kepemilikan` (`kode_kepemilikan_paket_produk`),
  KEY `fk_pengambilanprd_produk` (`kode_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_purchase_order`
--

DROP TABLE IF EXISTS `trx_purchase_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_purchase_order` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_po` varchar(20) NOT NULL,
  `kode_supplier` varchar(20) NOT NULL,
  `tanggal_po` date NOT NULL,
  `total_po` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('draft','dikirim','diterima','batal') NOT NULL DEFAULT 'draft',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_po` (`kode_po`),
  KEY `fk_po_supplier` (`kode_supplier`),
  KEY `trx_purchase_order_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_rekam_medis`
--

DROP TABLE IF EXISTS `trx_rekam_medis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_rekam_medis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_rekam_medis` varchar(20) NOT NULL,
  `kode_kunjungan` varchar(20) NOT NULL,
  `kode_antrian_layanan` varchar(20) DEFAULT NULL,
  `no_rm` varchar(20) NOT NULL,
  `no_sip` varchar(50) DEFAULT '-',
  `kode_karyawan` varchar(20) DEFAULT NULL,
  `keluhan` text COMMENT 'Anamnesis - Keluhan utama pasien',
  `durasi_keluhan` varchar(50) DEFAULT NULL COMMENT 'Anamnesis - Durasi, mis. "± 6 bulan"',
  `riwayat_alergi` text COMMENT 'Anamnesis - Riwayat alergi',
  `riwayat_treatment` text COMMENT 'Anamnesis - Riwayat treatment sebelumnya',
  `pemeriksaan_acne` enum('Tidak Ada','Ringan','Sedang','Berat') DEFAULT NULL COMMENT 'Pemeriksaan - Acne',
  `pemeriksaan_inflammation` enum('Tidak Ada','Ringan','Sedang','Berat') DEFAULT NULL COMMENT 'Pemeriksaan - Inflammation',
  `pemeriksaan_skin_type` enum('Normal','Berminyak','Kering','Kombinasi','Sensitif') DEFAULT NULL COMMENT 'Pemeriksaan - Skin Type',
  `pemeriksaan_pigmentation` enum('Tidak Ada','Ringan','Sedang','Berat') DEFAULT NULL COMMENT 'Pemeriksaan - Pigmentation',
  `pemeriksaan_sensitivity` enum('Rendah','Sedang','Tinggi') DEFAULT NULL COMMENT 'Pemeriksaan - Sensitivity',
  `diagnosis` text COMMENT 'Diagnosis dokter',
  `subjective` text COMMENT 'SOAP - S',
  `objective` text COMMENT 'SOAP - O',
  `assessment` text COMMENT 'SOAP - A',
  `plan` text COMMENT 'SOAP - P',
  `tz` varchar(50) NOT NULL DEFAULT 'Asia/Jakarta',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kode_rekam_medis` (`kode_rekam_medis`),
  KEY `idx_kode_kunjungan` (`kode_kunjungan`),
  KEY `idx_no_rm` (`no_rm`),
  KEY `trx_rekam_medis_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_rekam_medis_foto`
--

DROP TABLE IF EXISTS `trx_rekam_medis_foto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_rekam_medis_foto` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_rekam_medis` int NOT NULL,
  `id_rekam_medis_ruangan` int DEFAULT NULL COMMENT 'FK ke trx_rekam_medis_ruangan.id -- diisi untuk foto baru',
  `tipe` enum('before','after') NOT NULL,
  `url_foto` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `id_rekam_medis` (`id_rekam_medis`),
  KEY `idx_id_rekam_medis_ruangan` (`id_rekam_medis_ruangan`),
  CONSTRAINT `fk_foto_rekam_medis_ruangan` FOREIGN KEY (`id_rekam_medis_ruangan`) REFERENCES `trx_rekam_medis_ruangan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `trx_rekam_medis_foto_ibfk_1` FOREIGN KEY (`id_rekam_medis`) REFERENCES `trx_rekam_medis` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_rekam_medis_ruangan`
--

DROP TABLE IF EXISTS `trx_rekam_medis_ruangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_rekam_medis_ruangan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_rekam_medis_ruangan` varchar(50) NOT NULL,
  `id_rekam_medis` int NOT NULL COMMENT 'FK ke trx_rekam_medis.id (header per kunjungan)',
  `kode_kunjungan` varchar(20) NOT NULL,
  `kode_antrian_layanan` varchar(20) DEFAULT NULL,
  `kode_ruangan` varchar(20) NOT NULL,
  `nama_ruangan` varchar(100) DEFAULT NULL COMMENT 'Denormalisasi nama ruangan saat itu, untuk histori jika nama berubah',
  `kode_karyawan` varchar(20) DEFAULT NULL COMMENT 'Petugas/dokter yang menangani di ruangan ini',
  `area_yang_ditangani` varchar(255) DEFAULT NULL COMMENT 'Area tubuh/wajah/kulit kepala yang ditangani',
  `kondisi_kulit` enum('normal','kering','berminyak','kombinasi','sensitif') DEFAULT NULL,
  `produk_bahan_digunakan` text COMMENT 'Produk, dosis, atau bahan yang dipakai selama sesi',
  `jumlah_satuan` int DEFAULT NULL COMMENT 'Angka umum opsional: jumlah titik injeksi / jumlah pass-shot / dll, tergantung jenis tindakan',
  `data_form` json DEFAULT NULL COMMENT 'DEPRECATED sejak unifikasi form. Hanya untuk baca data lama, jangan tulis data baru ke sini.',
  `catatan_tindakan` text COMMENT 'Catatan tindakan dari Form Penanganan Pasien (step 1)',
  `catatan_petugas` text COMMENT 'Catatan petugas untuk ruangan ini (overwrite, bukan concat)',
  `catatan_hasil_treatment` text COMMENT 'Dari step "Hasil Treatment" -- kondisi pasien setelah treatment',
  `kondisi_setelah_tindakan` varchar(100) DEFAULT NULL COMMENT 'Kondisi pasien setelah tindakan, mis. Normal/Kemerahan/Bengkak/Lainnya',
  `persetujuan_tindakan` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Informed consent pasien, 1 = setuju',
  `status` enum('berlangsung','selesai','batal') NOT NULL DEFAULT 'berlangsung',
  `tz` varchar(50) NOT NULL DEFAULT 'Asia/Jakarta',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kode_rekam_medis_ruangan` (`kode_rekam_medis_ruangan`),
  KEY `idx_id_rekam_medis` (`id_rekam_medis`),
  KEY `idx_kode_kunjungan` (`kode_kunjungan`),
  KEY `idx_kode_antrian_layanan` (`kode_antrian_layanan`),
  KEY `idx_kode_ruangan` (`kode_ruangan`),
  CONSTRAINT `fk_rmr_rekam_medis` FOREIGN KEY (`id_rekam_medis`) REFERENCES `trx_rekam_medis` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_stok_movement`
--

DROP TABLE IF EXISTS `trx_stok_movement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_stok_movement` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_stok_movement` varchar(20) NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `kode_batch` varchar(30) DEFAULT NULL,
  `jenis_movement` enum('masuk','keluar','penyesuaian') NOT NULL,
  `is_override_movement` tinyint NOT NULL DEFAULT '0',
  `catatan` text,
  `referensi` varchar(50) DEFAULT NULL,
  `qty` int NOT NULL,
  `stok_sebelum` int NOT NULL DEFAULT '0',
  `stok_sesudah` int NOT NULL DEFAULT '0',
  `tanggal` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_stok_movement` (`kode_stok_movement`),
  KEY `fk_stokmovement_produk` (`kode_produk`),
  KEY `trx_stok_movement_kode_cabang_index` (`kode_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trx_transaksi`
--

DROP TABLE IF EXISTS `trx_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trx_transaksi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(20) NOT NULL,
  `kode_shift` varchar(50) DEFAULT NULL,
  `kode_kunjungan` varchar(20) DEFAULT NULL,
  `kode_booking` varchar(50) DEFAULT NULL,
  `kode_rekam_medis` varchar(20) DEFAULT NULL,
  `no_rm` varchar(20) NOT NULL,
  `kode_promo` varchar(255) DEFAULT NULL,
  `nama_promo` varchar(255) DEFAULT NULL,
  `tanggal_transaksi` date NOT NULL,
  `total_harga` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total_diskon` decimal(12,2) NOT NULL DEFAULT '0.00',
  `dp_nominal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `metode_pembayaran_dp` varchar(50) DEFAULT NULL,
  `total_bayar` decimal(12,2) NOT NULL DEFAULT '0.00',
  `sisa_bayar` decimal(12,2) NOT NULL DEFAULT '0.00',
  `metode_bayar` enum('tunai','debit','kredit','qris','transfer') NOT NULL DEFAULT 'tunai',
  `kode_metode_pembayaran` varchar(20) DEFAULT NULL,
  `status` enum('draft','lunas','batal') NOT NULL DEFAULT 'draft',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_product_only` tinyint(1) DEFAULT '0',
  `kode_cabang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  KEY `fk_transaksi_kunjungan` (`kode_kunjungan`),
  KEY `fk_transaksi_pasien` (`no_rm`),
  KEY `fk_transaksi_promo` (`kode_promo`),
  KEY `trx_transaksi_kode_cabang_index` (`kode_cabang`),
  KEY `trx_transaksi_kode_booking_index` (`kode_booking`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_credential`
--

DROP TABLE IF EXISTS `user_credential`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_credential` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_code` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fullname` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_rm` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC',
  `created_at` datetime DEFAULT NULL,
  `created_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `kode_cabang` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_credential_kode_cabang_index` (`kode_cabang`),
  KEY `user_credential_no_rm_index` (`no_rm`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_navigation`
--

DROP TABLE IF EXISTS `user_navigation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_navigation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `menu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uq_user_navigation_uniqueid` (`user_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_user` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('admin','dokter','kasir','apoteker','owner') NOT NULL DEFAULT 'admin',
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `tz` varchar(50) NOT NULL DEFAULT 'UTC',
  `created_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_user` (`kode_user`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'db_klinik_kecantikan'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-23 10:03:14
