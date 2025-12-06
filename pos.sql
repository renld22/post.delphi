-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Des 2025 pada 08.03
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pos`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbarang`
--

CREATE TABLE `tbarang` (
  `id` int(11) NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `deskripsi` varchar(250) NOT NULL,
  `satuan` varchar(10) NOT NULL,
  `stok_awal` float NOT NULL,
  `stok_min` float NOT NULL,
  `harga_jual` float NOT NULL,
  `flg_aktif` smallint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbarang`
--

INSERT INTO `tbarang` (`id`, `kode_barang`, `nama_barang`, `deskripsi`, `satuan`, `stok_awal`, `stok_min`, `harga_jual`, `flg_aktif`) VALUES
(4, 'BR0001', 'BAJU', 'baju anak', 'PCS', 100, 50, 20000, 0),
(5, 'BR0002', 'tas', 'tas sekolah', 'PCS', 123, 100, 100000, 1),
(6, 'BR0003', 'celana', 'celana pendek', 'PCS', 30, 10, 200000, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tpelanggan`
--

CREATE TABLE `tpelanggan` (
  `id` int(11) NOT NULL,
  `kode_pelanggan` varchar(20) NOT NULL,
  `nama_pelanggan` varchar(60) NOT NULL,
  `alamat` text NOT NULL,
  `no_telp` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tpelanggan`
--

INSERT INTO `tpelanggan` (`id`, `kode_pelanggan`, `nama_pelanggan`, `alamat`, `no_telp`) VALUES
(1, 'PL0001', 'budi', 'kedondong', '0878654462');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tpembelian_detail`
--

CREATE TABLE `tpembelian_detail` (
  `id` int(11) NOT NULL,
  `kode_pembelian` varchar(20) NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `qty` float NOT NULL,
  `harga_beli` float NOT NULL,
  `sub_total` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tpembelian_detail`
--

INSERT INTO `tpembelian_detail` (`id`, `kode_pembelian`, `kode_barang`, `qty`, `harga_beli`, `sub_total`) VALUES
(3, 'PO0003', 'BR0001', 2, 20000, 40000),
(7, 'PO0001', 'BR0001', 2, 200000, 400000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tpembelian_master`
--

CREATE TABLE `tpembelian_master` (
  `id` int(11) NOT NULL,
  `kode_pembelian` varchar(11) NOT NULL,
  `tgl_pembelian` date NOT NULL,
  `no_bukti` varchar(25) NOT NULL,
  `kode_supplier` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tpembelian_master`
--

INSERT INTO `tpembelian_master` (`id`, `kode_pembelian`, `tgl_pembelian`, `no_bukti`, `kode_supplier`) VALUES
(5, 'PO0001', '2024-07-20', 'T199', 'SP0001'),
(8, 'PO0003', '2024-07-25', 'T200', 'SP0002');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tpenjualan_detail`
--

CREATE TABLE `tpenjualan_detail` (
  `id` int(11) NOT NULL,
  `kode_penjualan` varchar(20) NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `qty` int(11) NOT NULL,
  `harga_jual` varchar(25) NOT NULL,
  `sub_total` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tpenjualan_detail`
--

INSERT INTO `tpenjualan_detail` (`id`, `kode_penjualan`, `kode_barang`, `qty`, `harga_jual`, `sub_total`) VALUES
(12, 'PJ0001', 'BR0001', 2, '20000', '40000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tpenjualan_master`
--

CREATE TABLE `tpenjualan_master` (
  `id` int(11) NOT NULL,
  `kode_penjualan` varchar(20) NOT NULL,
  `tgl_penjualan` date NOT NULL,
  `kode_pelanggan` varchar(20) NOT NULL,
  `no_bukti` varchar(20) NOT NULL,
  `total` float NOT NULL,
  `bayar` float NOT NULL,
  `kembali` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tpenjualan_master`
--

INSERT INTO `tpenjualan_master` (`id`, `kode_penjualan`, `tgl_penjualan`, `kode_pelanggan`, `no_bukti`, `total`, `bayar`, `kembali`) VALUES
(10, 'PJ0001', '2024-07-17', 'PL0001', 'K321', 40000, 50000, 10000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tstok`
--

CREATE TABLE `tstok` (
  `id` int(11) NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `stok_awal` float NOT NULL,
  `stok_masuk` float NOT NULL,
  `stok_keluar` float NOT NULL,
  `stok_akhir` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tsupplier`
--

CREATE TABLE `tsupplier` (
  `id` int(11) NOT NULL,
  `kode_supplier` varchar(20) NOT NULL,
  `nama_supplier` varchar(60) NOT NULL,
  `alamat` text NOT NULL,
  `no_telp` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tsupplier`
--

INSERT INTO `tsupplier` (`id`, `kode_supplier`, `nama_supplier`, `alamat`, `no_telp`) VALUES
(3, 'SP0001', 'Budi', 'tigaraksa', '087837287'),
(4, 'SP0002', 'Rudi', 'curug', '098978656'),
(5, 'SP0003', 'Tuti', 'tigaraksa', '086342326');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tuser`
--

CREATE TABLE `tuser` (
  `id` int(11) NOT NULL,
  `user` varchar(20) NOT NULL,
  `password` varchar(200) NOT NULL,
  `hak_akses` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tuser`
--

INSERT INTO `tuser` (`id`, `user`, `password`, `hak_akses`) VALUES
(1, 'admin', '81dc9bdb52d04dc20036dbd8313ed055', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbarang`
--
ALTER TABLE `tbarang`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tpelanggan`
--
ALTER TABLE `tpelanggan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tpembelian_detail`
--
ALTER TABLE `tpembelian_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tpembelian_master`
--
ALTER TABLE `tpembelian_master`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tpenjualan_detail`
--
ALTER TABLE `tpenjualan_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tpenjualan_master`
--
ALTER TABLE `tpenjualan_master`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tstok`
--
ALTER TABLE `tstok`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tsupplier`
--
ALTER TABLE `tsupplier`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tuser`
--
ALTER TABLE `tuser`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbarang`
--
ALTER TABLE `tbarang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tpelanggan`
--
ALTER TABLE `tpelanggan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tpembelian_detail`
--
ALTER TABLE `tpembelian_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `tpembelian_master`
--
ALTER TABLE `tpembelian_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `tpenjualan_detail`
--
ALTER TABLE `tpenjualan_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `tpenjualan_master`
--
ALTER TABLE `tpenjualan_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `tstok`
--
ALTER TABLE `tstok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tsupplier`
--
ALTER TABLE `tsupplier`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `tuser`
--
ALTER TABLE `tuser`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
