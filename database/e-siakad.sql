-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 24 Des 2021 pada 02.38
-- Versi server: 10.4.11-MariaDB
-- Versi PHP: 7.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `e-siakad`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `dosen`
--

CREATE TABLE `dosen` (
  `nip` varchar(20) NOT NULL,
  `nama_dosen` varchar(80) NOT NULL,
  `id_jk` int(11) NOT NULL,
  `id_agama` int(11) NOT NULL,
  `alamat` text NOT NULL,
  `foto_dosen` text NOT NULL,
  `tmp_lhr_dosen` varchar(30) NOT NULL,
  `tgl_lhr_dosen` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `dosen_has_matkul`
--

CREATE TABLE `dosen_has_matkul` (
  `id` int(11) NOT NULL,
  `id_jadwal` int(11) NOT NULL,
  `nip` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `fakultas_has_jurusan`
--

CREATE TABLE `fakultas_has_jurusan` (
  `id` int(11) NOT NULL,
  `kode_fakultas` varchar(10) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_mengajar`
--

CREATE TABLE `jadwal_mengajar` (
  `id_jadwal` int(11) NOT NULL,
  `kode_mk` varchar(20) NOT NULL,
  `id_hari` int(11) NOT NULL,
  `mulai_jam` time NOT NULL,
  `sampai_jam` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_penawaran`
--

CREATE TABLE `jadwal_penawaran` (
  `id` int(11) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `dari_tgl` date NOT NULL,
  `sampai_tgl` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `jadwal_penawaran`
--

INSERT INTO `jadwal_penawaran` (`id`, `id_thn_akademik`, `dari_tgl`, `sampai_tgl`) VALUES
(4, 13, '2021-11-17', '2021-12-17'),
(5, 14, '2022-02-07', '2022-03-07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `khs_mhs`
--

CREATE TABLE `khs_mhs` (
  `nim_npm` varchar(20) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `kode_mk` varchar(20) NOT NULL,
  `nilai_tgs` varchar(10) NOT NULL,
  `nilai_uts` varchar(10) NOT NULL,
  `nilai_uas` varchar(10) NOT NULL,
  `nilai_akhir` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs_mhs`
--

CREATE TABLE `krs_mhs` (
  `id_krs` int(11) NOT NULL,
  `nim_npm` varchar(20) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `kode_mk` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim_npm` varchar(20) NOT NULL,
  `thn_masuk` int(11) NOT NULL,
  `nama_mhs` varchar(80) NOT NULL,
  `id_jk` int(11) NOT NULL,
  `tempat_lhr` varchar(50) NOT NULL,
  `tgl_lhr_mhs` date NOT NULL,
  `id_agama` int(11) NOT NULL,
  `email` text NOT NULL,
  `alamat_mhs` text NOT NULL,
  `no_telp_mhs` varchar(12) NOT NULL,
  `foto_mhs` text NOT NULL,
  `status_mhs` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim_npm`, `thn_masuk`, `nama_mhs`, `id_jk`, `tempat_lhr`, `tgl_lhr_mhs`, `id_agama`, `email`, `alamat_mhs`, `no_telp_mhs`, `foto_mhs`, `status_mhs`) VALUES
('F1A316006', 2016, 'Arwan Prianto Mangidi', 1, 'Wonggeduku', '1999-07-06', 1, 'areone@gmail.com', 'Perdos Block X', '081342567899', '', 'Lulus'),
('F1A316026', 2016, 'Jevi Alvenosa', 1, 'Raha', '1999-01-28', 2, 'jevi.alvenosa99@gmail.com', 'Anduonohu, jl. sepakat, lrg sahabat', '085281618966', '', 'Lulus'),
('F1G118016', 2018, 'Ratna Puji Lestari', 2, 'sendang mulya sari', '2000-03-22', 1, 'ratnapuji90@gmail.com', 'Purirano', '085261567899', '', 'Aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `kode_matkul` varchar(20) NOT NULL,
  `nama_matkul` varchar(50) NOT NULL,
  `sks` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`kode_matkul`, `nama_matkul`, `sks`) VALUES
('ILK016', 'Algoritma dan Pemrograman', 3),
('ILK21', 'Pencarian Informasi & aplikasi Perkantoran', 3),
('MAT13', 'Kalkulus 1', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mhs_has_orgtua`
--

CREATE TABLE `mhs_has_orgtua` (
  `id` int(11) NOT NULL,
  `nim_npm` varchar(20) NOT NULL,
  `no_kk` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mhs_has_pa`
--

CREATE TABLE `mhs_has_pa` (
  `nip` varchar(20) NOT NULL,
  `nim_npm` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mhs_has_pembayaran_ukt`
--

CREATE TABLE `mhs_has_pembayaran_ukt` (
  `nim_npm` varchar(20) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `bukti_pembayaran` text NOT NULL,
  `tgl_upload` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mhs_has_prodi`
--

CREATE TABLE `mhs_has_prodi` (
  `id_mhs_has_prodi` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `nim_npm` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id_pengaturan` int(11) NOT NULL,
  `nama_aplikasi` text NOT NULL,
  `logo_aplikasi` text NOT NULL,
  `copyright` text NOT NULL,
  `alamat` text NOT NULL,
  `email` varchar(80) NOT NULL,
  `no_telp` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `pengaturan`
--

INSERT INTO `pengaturan` (`id_pengaturan`, `nama_aplikasi`, `logo_aplikasi`, `copyright`, `alamat`, `email`, `no_telp`) VALUES
(1, 'SIAKAD (Sistem Informasi Akademik)', 'logo siakad.png', 'Jevi Alvenosa', 'Jl. HEA. MOKODOMPIT', '', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `prodi`
--

CREATE TABLE `prodi` (
  `kode_prodi` varchar(20) NOT NULL,
  `nama_prodi` varchar(100) NOT NULL,
  `ketua_prodi` varchar(20) NOT NULL,
  `jenis` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_agama`
--

CREATE TABLE `tbl_agama` (
  `id_agama` int(11) NOT NULL,
  `agama` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_agama`
--

INSERT INTO `tbl_agama` (`id_agama`, `agama`) VALUES
(1, 'Islam'),
(2, 'Kristen Protestan'),
(3, 'Kristen Katolik'),
(4, 'Hindu'),
(5, 'Buddha'),
(6, 'Konghucu');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_fakultas`
--

CREATE TABLE `tbl_fakultas` (
  `kode_fakultas` varchar(10) NOT NULL,
  `nama_fakultas` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_fakultas`
--

INSERT INTO `tbl_fakultas` (`kode_fakultas`, `nama_fakultas`) VALUES
('FAPERTA', 'PERTANIAN'),
('FEB', 'Fakultas Ekonomi & Bisnis'),
('FF', 'Fakultas Farmasi'),
('FH', 'HUKUM'),
('FIB', 'Fakultas Ilmu Budaya'),
('FIK', 'Fakultas Ilmu Kelautan'),
('FISIP', 'Fakultas Ilmu Sosial & Ilmu Politik'),
('FITK', 'Fakultas Ilmu Teknologi Kebumian'),
('FKD', 'Fakultas Kedokteran'),
('FKIP', 'Fakultas Keguruan dan Ilmu Pendidikan'),
('FKM', 'Fakultas Kesehatan Masyarakat'),
('FP', 'Fakultas Perternakan'),
('TNK', 'Teknik');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_hari`
--

CREATE TABLE `tbl_hari` (
  `id_hari` int(11) NOT NULL,
  `nama_hari` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_jk`
--

CREATE TABLE `tbl_jk` (
  `id_jk` int(11) NOT NULL,
  `jenis_kelamin` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_jk`
--

INSERT INTO `tbl_jk` (`id_jk`, `jenis_kelamin`) VALUES
(1, 'Laki-laki'),
(2, 'Perempuan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_org_tua`
--

CREATE TABLE `tbl_org_tua` (
  `no_kk` varchar(20) NOT NULL,
  `nama_ayah` varchar(50) NOT NULL,
  `tmp_lhr_ayah` varchar(30) NOT NULL,
  `tgl_lhr_ayah` date NOT NULL,
  `id_pekerjaan_ayah` int(11) NOT NULL,
  `penghasilan_ayah` varchar(20) NOT NULL,
  `pend_ayah` varchar(50) NOT NULL,
  `nama_ibu` varchar(50) NOT NULL,
  `tmp_lhr_ibu` varchar(30) NOT NULL,
  `tgl_lhr_ibu` date NOT NULL,
  `id_pekerjaan_ibu` int(11) NOT NULL,
  `penghasilan_ibu` varchar(20) NOT NULL,
  `pend_ibu` varchar(50) NOT NULL,
  `alamat_org_tua` text NOT NULL,
  `no_telp_orgtua` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `thn_akademik`
--

CREATE TABLE `thn_akademik` (
  `id_thn_akademik` int(11) NOT NULL,
  `thn_akademik` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `thn_akademik`
--

INSERT INTO `thn_akademik` (`id_thn_akademik`, `thn_akademik`) VALUES
(13, 20212),
(14, 20221);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(80) NOT NULL,
  `password` text NOT NULL,
  `level` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `level`) VALUES
(1, 'admin', '8542516f8870173d7d1daba1daaaf0a1', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`nip`),
  ADD KEY `id_jk` (`id_jk`),
  ADD KEY `id_agama` (`id_agama`);

--
-- Indeks untuk tabel `dosen_has_matkul`
--
ALTER TABLE `dosen_has_matkul`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_jadwal` (`id_jadwal`),
  ADD KEY `nip` (`nip`);

--
-- Indeks untuk tabel `fakultas_has_jurusan`
--
ALTER TABLE `fakultas_has_jurusan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kode_fakultas` (`kode_fakultas`),
  ADD KEY `kode_prodi` (`kode_prodi`);

--
-- Indeks untuk tabel `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD KEY `id_hari` (`id_hari`),
  ADD KEY `kode_mk` (`kode_mk`);

--
-- Indeks untuk tabel `jadwal_penawaran`
--
ALTER TABLE `jadwal_penawaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`);

--
-- Indeks untuk tabel `khs_mhs`
--
ALTER TABLE `khs_mhs`
  ADD KEY `id_thn_akademik` (`id_thn_akademik`),
  ADD KEY `kode_mk` (`kode_mk`),
  ADD KEY `nim_npm` (`nim_npm`);

--
-- Indeks untuk tabel `krs_mhs`
--
ALTER TABLE `krs_mhs`
  ADD PRIMARY KEY (`id_krs`),
  ADD KEY `kode_mk` (`kode_mk`),
  ADD KEY `nim_npm` (`nim_npm`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim_npm`),
  ADD KEY `id_agama` (`id_agama`),
  ADD KEY `id_jk` (`id_jk`);

--
-- Indeks untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`kode_matkul`);

--
-- Indeks untuk tabel `mhs_has_orgtua`
--
ALTER TABLE `mhs_has_orgtua`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nim_npm` (`nim_npm`),
  ADD KEY `no_kk` (`no_kk`);

--
-- Indeks untuk tabel `mhs_has_pa`
--
ALTER TABLE `mhs_has_pa`
  ADD KEY `nim_npm` (`nim_npm`),
  ADD KEY `nip` (`nip`);

--
-- Indeks untuk tabel `mhs_has_pembayaran_ukt`
--
ALTER TABLE `mhs_has_pembayaran_ukt`
  ADD KEY `nim_npm` (`nim_npm`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`);

--
-- Indeks untuk tabel `mhs_has_prodi`
--
ALTER TABLE `mhs_has_prodi`
  ADD PRIMARY KEY (`id_mhs_has_prodi`),
  ADD KEY `kode_prodi` (`kode_prodi`),
  ADD KEY `nim_npm` (`nim_npm`);

--
-- Indeks untuk tabel `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id_pengaturan`);

--
-- Indeks untuk tabel `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`kode_prodi`),
  ADD KEY `ketua_prodi` (`ketua_prodi`);

--
-- Indeks untuk tabel `tbl_agama`
--
ALTER TABLE `tbl_agama`
  ADD PRIMARY KEY (`id_agama`);

--
-- Indeks untuk tabel `tbl_fakultas`
--
ALTER TABLE `tbl_fakultas`
  ADD PRIMARY KEY (`kode_fakultas`);

--
-- Indeks untuk tabel `tbl_hari`
--
ALTER TABLE `tbl_hari`
  ADD PRIMARY KEY (`id_hari`);

--
-- Indeks untuk tabel `tbl_jk`
--
ALTER TABLE `tbl_jk`
  ADD PRIMARY KEY (`id_jk`);

--
-- Indeks untuk tabel `tbl_org_tua`
--
ALTER TABLE `tbl_org_tua`
  ADD PRIMARY KEY (`no_kk`);

--
-- Indeks untuk tabel `thn_akademik`
--
ALTER TABLE `thn_akademik`
  ADD PRIMARY KEY (`id_thn_akademik`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `dosen_has_matkul`
--
ALTER TABLE `dosen_has_matkul`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `fakultas_has_jurusan`
--
ALTER TABLE `fakultas_has_jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jadwal_penawaran`
--
ALTER TABLE `jadwal_penawaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `krs_mhs`
--
ALTER TABLE `krs_mhs`
  MODIFY `id_krs` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `mhs_has_orgtua`
--
ALTER TABLE `mhs_has_orgtua`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `mhs_has_prodi`
--
ALTER TABLE `mhs_has_prodi`
  MODIFY `id_mhs_has_prodi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id_pengaturan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tbl_agama`
--
ALTER TABLE `tbl_agama`
  MODIFY `id_agama` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_hari`
--
ALTER TABLE `tbl_hari`
  MODIFY `id_hari` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tbl_jk`
--
ALTER TABLE `tbl_jk`
  MODIFY `id_jk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `thn_akademik`
--
ALTER TABLE `thn_akademik`
  MODIFY `id_thn_akademik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `dosen_ibfk_1` FOREIGN KEY (`id_jk`) REFERENCES `tbl_jk` (`id_jk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `dosen_ibfk_2` FOREIGN KEY (`id_agama`) REFERENCES `tbl_agama` (`id_agama`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `dosen_has_matkul`
--
ALTER TABLE `dosen_has_matkul`
  ADD CONSTRAINT `dosen_has_matkul_ibfk_1` FOREIGN KEY (`id_jadwal`) REFERENCES `jadwal_mengajar` (`id_jadwal`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `fakultas_has_jurusan`
--
ALTER TABLE `fakultas_has_jurusan`
  ADD CONSTRAINT `fakultas_has_jurusan_ibfk_1` FOREIGN KEY (`kode_fakultas`) REFERENCES `tbl_fakultas` (`kode_fakultas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fakultas_has_jurusan_ibfk_2` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  ADD CONSTRAINT `jadwal_mengajar_ibfk_1` FOREIGN KEY (`id_hari`) REFERENCES `tbl_hari` (`id_hari`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_mengajar_ibfk_2` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_matkul`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jadwal_penawaran`
--
ALTER TABLE `jadwal_penawaran`
  ADD CONSTRAINT `jadwal_penawaran_ibfk_1` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `khs_mhs`
--
ALTER TABLE `khs_mhs`
  ADD CONSTRAINT `khs_mhs_ibfk_1` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `khs_mhs_ibfk_2` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_matkul`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `khs_mhs_ibfk_3` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `krs_mhs`
--
ALTER TABLE `krs_mhs`
  ADD CONSTRAINT `krs_mhs_ibfk_1` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_matkul`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `krs_mhs_ibfk_2` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `krs_mhs_ibfk_3` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_agama`) REFERENCES `tbl_agama` (`id_agama`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mahasiswa_ibfk_2` FOREIGN KEY (`id_jk`) REFERENCES `tbl_jk` (`id_jk`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mhs_has_orgtua`
--
ALTER TABLE `mhs_has_orgtua`
  ADD CONSTRAINT `mhs_has_orgtua_ibfk_1` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mhs_has_orgtua_ibfk_2` FOREIGN KEY (`no_kk`) REFERENCES `tbl_org_tua` (`no_kk`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mhs_has_pa`
--
ALTER TABLE `mhs_has_pa`
  ADD CONSTRAINT `mhs_has_pa_ibfk_1` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mhs_has_pembayaran_ukt`
--
ALTER TABLE `mhs_has_pembayaran_ukt`
  ADD CONSTRAINT `mhs_has_pembayaran_ukt_ibfk_1` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mhs_has_pembayaran_ukt_ibfk_2` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mhs_has_prodi`
--
ALTER TABLE `mhs_has_prodi`
  ADD CONSTRAINT `mhs_has_prodi_ibfk_1` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`),
  ADD CONSTRAINT `mhs_has_prodi_ibfk_2` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `prodi`
--
ALTER TABLE `prodi`
  ADD CONSTRAINT `prodi_ibfk_1` FOREIGN KEY (`ketua_prodi`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
