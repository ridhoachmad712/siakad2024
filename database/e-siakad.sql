-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 22 Feb 2022 pada 06.01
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

--
-- Dumping data untuk tabel `dosen`
--

INSERT INTO `dosen` (`nip`, `nama_dosen`, `id_jk`, `id_agama`, `alamat`, `foto_dosen`, `tmp_lhr_dosen`, `tgl_lhr_dosen`) VALUES
('098754', 'Dr. La Ode Saidi, M.Kom', 1, 1, 'HBM', '', 'Buton', '2022-02-09'),
('280199', 'Arwan Prianto, S.Kom', 1, 1, 'skdihsuigdsd', '280199_user2.jpg', 'Wonggeduku', '1976-01-20');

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

--
-- Dumping data untuk tabel `fakultas_has_jurusan`
--

INSERT INTO `fakultas_has_jurusan` (`id`, `kode_fakultas`, `kode_prodi`) VALUES
(8, 'FMIPA', 'ILKOM'),
(9, 'FMIPA', 'stat');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_input_nilai`
--

CREATE TABLE `jadwal_input_nilai` (
  `id` int(11) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `dari_tgl` date NOT NULL,
  `sampai_tgl` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `jadwal_input_nilai`
--

INSERT INTO `jadwal_input_nilai` (`id`, `id_thn_akademik`, `dari_tgl`, `sampai_tgl`) VALUES
(1, 17, '0000-00-00', '0000-00-00'),
(2, 19, '2022-02-20', '2022-02-22');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_mengajar`
--

CREATE TABLE `jadwal_mengajar` (
  `id_jadwal` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `nip` varchar(20) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `kode_mk` varchar(20) NOT NULL,
  `kode_ruangan` int(11) NOT NULL,
  `id_hari` int(11) NOT NULL,
  `mulai_jam` time NOT NULL,
  `sampai_jam` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `jadwal_mengajar`
--

INSERT INTO `jadwal_mengajar` (`id_jadwal`, `kode_prodi`, `nip`, `id_thn_akademik`, `kode_mk`, `kode_ruangan`, `id_hari`, `mulai_jam`, `sampai_jam`) VALUES
(45, 'ILKOM', '098754', 19, 'ILK2314', 1, 1, '08:00:00', '09:00:00'),
(53, 'ILKOM', '280199', 19, 'ILK345', 2, 1, '08:00:00', '09:00:00'),
(59, 'ILKOM', '280199', 19, 'MTK098', 1, 3, '08:00:00', '10:00:00'),
(61, 'ILKOM', '280199', 19, 'ILK78', 7, 1, '10:00:00', '11:45:00');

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
(8, 17, '2021-08-10', '2021-09-10'),
(10, 19, '2022-02-10', '2022-02-21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `khs_mhs`
--

CREATE TABLE `khs_mhs` (
  `kode_prodi` varchar(20) NOT NULL,
  `nim_npm` varchar(20) NOT NULL,
  `id_jadwal` int(11) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `nilai_tgs` varchar(10) NOT NULL,
  `nilai_uts` varchar(10) NOT NULL,
  `nilai_uas` varchar(10) NOT NULL,
  `nilai_akhir` varchar(10) NOT NULL,
  `bobot` varchar(10) NOT NULL,
  `grade` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `khs_mhs`
--

INSERT INTO `khs_mhs` (`kode_prodi`, `nim_npm`, `id_jadwal`, `id_thn_akademik`, `nilai_tgs`, `nilai_uts`, `nilai_uas`, `nilai_akhir`, `bobot`, `grade`) VALUES
('ILKOM', 'F1A316026', 53, 19, '30', '56', '64', '58', '2.00', 'C'),
('ILKOM', 'F1A316026', 45, 19, '85', '71', '75', '78.1', '3.00', 'B'),
('ILKOM', 'F1A316006', 61, 19, '0', '0', '0', '-', '-', '-'),
('ILKOM', 'F1A316006', 45, 19, '0', '0', '0', '-', '-', '-'),
('ILKOM', 'F1A316006', 59, 19, '0', '0', '0', '10', '0', 'E'),
('ILKOM', 'F1A316006', 53, 19, '60', '78', '89', '80.45', '3.70', 'A-'),
('ILKOM', 'F1A316026', 59, 19, '70', '80', '85', '81.75', '3.70', 'A-');

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs_mhs`
--

CREATE TABLE `krs_mhs` (
  `id_krs` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `id_jadwal` int(11) NOT NULL,
  `nim_npm` varchar(20) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `krs_mhs`
--

INSERT INTO `krs_mhs` (`id_krs`, `kode_prodi`, `id_jadwal`, `nim_npm`, `id_thn_akademik`) VALUES
(38, 'ILKOM', 53, 'F1A316026', 19),
(44, 'ILKOM', 45, 'F1A316026', 19),
(47, 'ILKOM', 61, 'F1A316006', 19),
(48, 'ILKOM', 45, 'F1A316006', 19),
(49, 'ILKOM', 59, 'F1A316006', 19),
(50, 'ILKOM', 53, 'F1A316006', 19),
(51, 'ILKOM', 59, 'F1A316026', 19);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim_npm` varchar(20) NOT NULL,
  `thn_masuk` int(11) NOT NULL,
  `lulusan_jalur` varchar(20) NOT NULL,
  `sekolah_asal` varchar(50) NOT NULL,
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

INSERT INTO `mahasiswa` (`nim_npm`, `thn_masuk`, `lulusan_jalur`, `sekolah_asal`, `nama_mhs`, `id_jk`, `tempat_lhr`, `tgl_lhr_mhs`, `id_agama`, `email`, `alamat_mhs`, `no_telp_mhs`, `foto_mhs`, `status_mhs`) VALUES
('F1A316006', 2016, '', '', 'Arwan Prianto Mangidi', 1, 'Wonggeduku', '1999-07-06', 1, 'areone@gmail.com', 'Perdos Block X', '081342567899', 'F1A316006_user_pegawai.png', 'Lulus'),
('F1A316026', 2016, 'SMMPTN', 'SMKN 02 BOMBANA', 'Jevi Alvenosa', 1, 'Raha', '1999-01-28', 2, 'jevi.alvenosa99@gmail.com', 'Anduonohu, jl. sepakat, lrg sahabat', '085281618966', 'F1A316026_JEVI ALVENOSA-PENGELOLA APLIKASI.jpg', 'Lulus'),
('F1G118016', 2018, '', '', 'Ratna Puji Lestari', 2, 'sendang mulya sari', '2000-03-22', 1, 'ratnapuji90@gmail.com', 'Purirano', '085261567899', '', 'Aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `kode_matkul` varchar(20) NOT NULL,
  `nama_matkul` varchar(50) NOT NULL,
  `sks` int(11) NOT NULL,
  `semester` int(11) NOT NULL,
  `id_jenis_mk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`kode_matkul`, `nama_matkul`, `sks`, `semester`, `id_jenis_mk`) VALUES
('ILK2314', 'Algoritma dan pemrograman', 3, 3, 1),
('ILK345', 'Jaringan Komputer', 3, 3, 1),
('ILK78', 'Pencarian Aplikasi Perkantoran', 3, 1, 3),
('MTK093', 'Aljabar Linear', 3, 3, 2),
('MTK098', 'Kalkulus 1', 3, 3, 1),
('UMK01', 'Pancasila', 2, 1, 2),
('UMK02', 'B. Indonesia', 3, 1, 2);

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

--
-- Dumping data untuk tabel `mhs_has_pa`
--

INSERT INTO `mhs_has_pa` (`nip`, `nim_npm`) VALUES
('280199', 'F1A316026'),
('098754', 'F1A316006'),
('098754', 'F1G118016');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mhs_has_pembayaran_ukt`
--

CREATE TABLE `mhs_has_pembayaran_ukt` (
  `nim_npm` varchar(20) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `bukti_pembayaran` text NOT NULL,
  `tgl_upload` date NOT NULL,
  `waktu` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id_pengaturan` int(11) NOT NULL,
  `nama_aplikasi` text NOT NULL,
  `nama_kampus` text NOT NULL,
  `logo_aplikasi` text NOT NULL,
  `copyright` text NOT NULL,
  `alamat` text NOT NULL,
  `email` varchar(80) NOT NULL,
  `no_telp` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `pengaturan`
--

INSERT INTO `pengaturan` (`id_pengaturan`, `nama_aplikasi`, `nama_kampus`, `logo_aplikasi`, `copyright`, `alamat`, `email`, `no_telp`) VALUES
(1, 'SIAKAD (Sistem Informasi Akademik)', 'Universitas Okmin Papua', 'logoui.png', 'Jevi Alvenosa', 'Jl. lwur, Oksibil, Kabupaten Pegunungan Bintang, Papua, Indonesia', 'rektor@uop.ac.id', '081236091777 / 08222744884');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaturan_sks_mhs`
--

CREATE TABLE `pengaturan_sks_mhs` (
  `id` int(11) NOT NULL,
  `id_thn_akademik` int(11) NOT NULL,
  `nim_npm` varchar(20) NOT NULL,
  `sks` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `pengaturan_sks_mhs`
--

INSERT INTO `pengaturan_sks_mhs` (`id`, `id_thn_akademik`, `nim_npm`, `sks`) VALUES
(15, 17, 'F1A316006', 22),
(16, 17, 'F1A316026', 21),
(17, 19, 'F1G118016', 24),
(18, 19, 'F1A316006', 24),
(19, 19, 'F1A316026', 24);

-- --------------------------------------------------------

--
-- Struktur dari tabel `prodi`
--

CREATE TABLE `prodi` (
  `kode_prodi` varchar(20) NOT NULL,
  `nama_prodi` varchar(100) NOT NULL,
  `ketua_prodi` varchar(20) NOT NULL,
  `jenis` varchar(20) NOT NULL,
  `jenjang` varchar(10) NOT NULL,
  `akreditasi` varchar(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `prodi`
--

INSERT INTO `prodi` (`kode_prodi`, `nama_prodi`, `ketua_prodi`, `jenis`, `jenjang`, `akreditasi`) VALUES
('ILKOM', 'ILMU KOMPUTER', '280199', 'Prodi', 'S1', 'C'),
('stat', 'Statistika', '098754', 'Prodi', 'S1', 'B');

-- --------------------------------------------------------

--
-- Struktur dari tabel `prodi_has_dosen`
--

CREATE TABLE `prodi_has_dosen` (
  `id` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `nip` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `prodi_has_dosen`
--

INSERT INTO `prodi_has_dosen` (`id`, `kode_prodi`, `nip`) VALUES
(4, 'ILKOM', '280199'),
(7, 'stat', '280199'),
(8, 'stat', '098754'),
(9, 'ILKOM', '098754');

-- --------------------------------------------------------

--
-- Struktur dari tabel `prodi_has_matkul`
--

CREATE TABLE `prodi_has_matkul` (
  `id` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `kode_matkul` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `prodi_has_matkul`
--

INSERT INTO `prodi_has_matkul` (`id`, `kode_prodi`, `kode_matkul`) VALUES
(7, 'ILKOM', 'ILK2314'),
(8, 'ILKOM', 'MTK093'),
(9, 'ILKOM', 'ILK345'),
(10, 'ILKOM', 'MTK098'),
(11, 'ILKOM', 'ILK78'),
(12, 'ILKOM', 'UMK02'),
(13, 'ILKOM', 'UMK01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `prodi_has_mhs`
--

CREATE TABLE `prodi_has_mhs` (
  `id` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `nim_npm` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `prodi_has_mhs`
--

INSERT INTO `prodi_has_mhs` (`id`, `kode_prodi`, `nim_npm`) VALUES
(2, 'ILKOM', 'F1A316026'),
(5, 'ILKOM', 'F1A316006'),
(8, 'ILKOM', 'F1G118016');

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
('FMIPA', 'Fakultas Matematika dan Ilmu Pengetahuan Alam'),
('FP', 'Fakultas Perternakan'),
('TNK', 'Teknik');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_grade`
--

CREATE TABLE `tbl_grade` (
  `id_grade` int(11) NOT NULL,
  `grade` varchar(5) NOT NULL,
  `bobot` varchar(5) NOT NULL,
  `nilai_awal` varchar(10) NOT NULL,
  `nilai_akhir` varchar(10) NOT NULL,
  `ket` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_grade`
--

INSERT INTO `tbl_grade` (`id_grade`, `grade`, `bobot`, `nilai_awal`, `nilai_akhir`, `ket`) VALUES
(1, 'A', '4.00', '85', '100', 'LULUS'),
(2, 'A-', '3.70', '80', '84', 'LULUS'),
(3, 'B+', '3.30', '75', '79', 'LULUS'),
(4, 'B', '3.00', '70', '74', 'LULUS'),
(5, 'B-', '2.70', '65', '69', 'LULUS'),
(6, 'C+', '2.30', '60', '64', 'LULUS'),
(7, 'C', '2.00', '55', '59', 'LULUS'),
(8, 'C-', '1.70', '50', '54', 'LULUS'),
(9, 'D', '1.00', '40', '50', 'LULUS'),
(12, 'E', '0', '0', '40', 'TIDAK LULUS');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_hari`
--

CREATE TABLE `tbl_hari` (
  `id_hari` int(11) NOT NULL,
  `nama_hari` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_hari`
--

INSERT INTO `tbl_hari` (`id_hari`, `nama_hari`) VALUES
(1, 'Senin'),
(2, 'Selasa'),
(3, 'Rabu'),
(4, 'Kamis'),
(5, 'Jumat'),
(6, 'Sabtu');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_jenis_mk`
--

CREATE TABLE `tbl_jenis_mk` (
  `id_jenis_mk` int(11) NOT NULL,
  `jenis_mk` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_jenis_mk`
--

INSERT INTO `tbl_jenis_mk` (`id_jenis_mk`, `jenis_mk`) VALUES
(1, 'Wajib'),
(2, 'Umum'),
(3, 'Pilihan');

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
  `nim_npm` varchar(20) NOT NULL,
  `no_kk` varchar(20) NOT NULL,
  `nama_ayah` varchar(50) NOT NULL,
  `tmp_lhr_ayah` varchar(30) NOT NULL,
  `tgl_lhr_ayah` date NOT NULL,
  `pekerjaan_ayah` varchar(50) NOT NULL,
  `penghasilan_ayah` varchar(20) NOT NULL,
  `pend_ayah` varchar(50) NOT NULL,
  `nama_ibu` varchar(50) NOT NULL,
  `tmp_lhr_ibu` varchar(30) NOT NULL,
  `tgl_lhr_ibu` date NOT NULL,
  `pekerjaan_ibu` varchar(50) NOT NULL,
  `penghasilan_ibu` varchar(20) NOT NULL,
  `pend_ibu` varchar(50) NOT NULL,
  `alamat_org_tua` text NOT NULL,
  `no_telp_orgtua` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_org_tua`
--

INSERT INTO `tbl_org_tua` (`nim_npm`, `no_kk`, `nama_ayah`, `tmp_lhr_ayah`, `tgl_lhr_ayah`, `pekerjaan_ayah`, `penghasilan_ayah`, `pend_ayah`, `nama_ibu`, `tmp_lhr_ibu`, `tgl_lhr_ibu`, `pekerjaan_ibu`, `penghasilan_ibu`, `pend_ibu`, `alamat_org_tua`, `no_telp_orgtua`) VALUES
('F1A316026', '7406042704080046', 'Viktor, ST.', 'Kasipute', '1966-07-13', 'PNS', '4500000', 'S1', 'Jeni emile Manu', 'Raha', '1970-06-15', 'Ibu rumah tangga', '0', 'SMA', 'LINGK III Kasipute', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pekerjaan`
--

CREATE TABLE `tbl_pekerjaan` (
  `id` int(11) NOT NULL,
  `pekerjaan` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_pekerjaan`
--

INSERT INTO `tbl_pekerjaan` (`id`, `pekerjaan`) VALUES
(90, '--Pilih--'),
(91, 'BELUM/TIDAK BEKERJA'),
(92, 'MENGURUS RUMAH TANGGA'),
(93, 'PELAJAR/MAHASISWA'),
(94, 'PENSIUNAN'),
(95, 'PEGAWAI NEGERI SIPIL'),
(96, 'TENTARA NASIONAL INDONESIA'),
(97, 'KEPOLISIAN RI'),
(98, 'PERDAGANGAN'),
(99, 'PETANI/PEKEBUN'),
(100, 'PETERNAK'),
(101, 'NELAYAN/PERIKANAN'),
(102, 'INDUSTRI'),
(103, 'KONSTRUKSI'),
(104, 'TRANSPORTASI'),
(105, 'KARYAWAN SWASTA'),
(106, 'KARYAWAN BUMN'),
(107, 'KARYAWAN BUMD'),
(108, 'KARYAWAN HONORER'),
(109, 'BURUH HARIAN LEPAS'),
(110, 'BURUH TANI/PERKEBUNAN'),
(111, 'BURUH NELAYAN/PERIKANAN'),
(112, 'BURUH PETERNAKAN'),
(113, 'PEMBANTU RUMAH TANGGA'),
(114, 'TUKANG CUKUR'),
(115, 'TUKANG LISTRIK'),
(116, 'TUKANG BATU'),
(117, 'TUKANG KAYU'),
(118, 'TUKANG SOL SEPATU'),
(119, 'TUKANG LAS/PANDAI BESI'),
(120, 'TUKANG JAHIT'),
(121, 'TUKANG GIGI'),
(122, 'PENATA RIAS'),
(123, 'PENATA BUSANA'),
(124, 'PENATA RAMBUT'),
(125, 'MEKANIK'),
(126, 'SENIMAN'),
(127, 'TABIB'),
(128, 'PARAJI'),
(129, 'PERANCANG BUSANA'),
(130, 'PENTERJEMAH'),
(131, 'IMAM MESJID'),
(132, 'PENDETA'),
(133, 'PASTOR'),
(134, 'WARTAWAN'),
(135, 'USTADZ/MUBALIGH'),
(136, 'JURU MASAK'),
(137, 'PROMOTOR ACARA'),
(138, 'ANGGOTA DPR-RI'),
(139, 'ANGGOTA DPD'),
(140, 'ANGGOTA BPK'),
(141, 'PRESIDEN'),
(142, 'WAKIL PRESIDEN'),
(143, 'ANGGOTA MAHKAMAH KONSTITUSI'),
(144, 'ANGGOTA KABINET/KEMENTERIAN'),
(145, 'DUTA BESAR'),
(146, 'GUBERNUR'),
(147, 'WAKIL GUBERNUR'),
(148, 'BUPATI'),
(149, 'WAKIL BUPATI'),
(150, 'WALIKOTA'),
(151, 'WAKIL WALIKOTA'),
(152, 'ANGGOTA DPRD PROVINSI'),
(153, 'ANGGOTA DPRD KABUPATEN/KOTA'),
(154, 'DOSEN'),
(155, 'GURU'),
(156, 'PILOT'),
(157, 'PENGACARA'),
(158, 'NOTARIS'),
(159, 'ARSITEK'),
(160, 'AKUNTAN'),
(161, 'KONSULTAN'),
(162, 'DOKTER'),
(163, 'BIDAN'),
(164, 'PERAWAT'),
(165, 'APOTEKER'),
(166, 'PSIKIATER/PSIKOLOG'),
(167, 'PENYIAR TELEVISI'),
(168, 'PENYIAR RADIO'),
(169, 'PELAUT'),
(170, 'PENELITI'),
(171, 'SOPIR'),
(172, 'PIALANG'),
(173, 'PARANORMAL'),
(174, 'PEDAGANG'),
(175, 'PERANGKAT DESA'),
(176, 'KEPALA DESA'),
(177, 'BIARAWATI'),
(178, 'WIRASWASTA'),
(179, 'LAINNYA');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_ruangan`
--

CREATE TABLE `tbl_ruangan` (
  `kode_ruangan` int(11) NOT NULL,
  `kode_fakultas` varchar(10) NOT NULL,
  `nama_ruangan` varchar(80) NOT NULL,
  `lantai` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_ruangan`
--

INSERT INTO `tbl_ruangan` (`kode_ruangan`, `kode_fakultas`, `nama_ruangan`, `lantai`) VALUES
(1, 'FMIPA', 'F1-B1-3', 1),
(2, 'FMIPA', 'F1 B1 2', 1),
(5, 'FMIPA', 'F1-B1-1', 1),
(6, 'FMIPA', 'F1-B1-4', 1),
(7, 'FMIPA', 'F1-B2-1', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `thn_akademik`
--

CREATE TABLE `thn_akademik` (
  `id_thn_akademik` int(11) NOT NULL,
  `ket` varchar(10) NOT NULL,
  `thn_akademik` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `thn_akademik`
--

INSERT INTO `thn_akademik` (`id_thn_akademik`, `ket`, `thn_akademik`) VALUES
(17, 'Ganjil', 20211),
(19, 'Genap', 20212);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(80) NOT NULL,
  `password` text NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `level` varchar(20) NOT NULL,
  `ip` varchar(20) NOT NULL,
  `os` varchar(50) NOT NULL,
  `browser` varchar(50) NOT NULL,
  `tgl` date NOT NULL,
  `waktu` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `kode_prodi`, `level`, `ip`, `os`, `browser`, `tgl`, `waktu`) VALUES
(1, 'admin', '8542516f8870173d7d1daba1daaaf0a1', '', 'admin', '::1', 'Windows 10', 'Chrome', '2022-02-22', '11:37:40'),
(2, 'F1A316006', '8542516f8870173d7d1daba1daaaf0a1', 'ILKOM', 'mhs', '', '', '', '0000-00-00', '00:00:00'),
(6, 'ilkom', '8542516f8870173d7d1daba1daaaf0a1', 'ILKOM', 'Jurusan/Prodi', '::1', 'Windows 10', 'Chrome', '2022-02-22', '12:00:31'),
(9, 'F1A316026', '8542516f8870173d7d1daba1daaaf0a1', 'ILKOM', 'mhs', '::1', 'Windows 10', 'Chrome', '2022-02-22', '10:55:19'),
(10, 'stat', '8542516f8870173d7d1daba1daaaf0a1', 'stat', 'Jurusan/Prodi', '', '', '', '0000-00-00', '00:00:00'),
(19, '280199', '8542516f8870173d7d1daba1daaaf0a1', '', 'dosen', '', '', '', '0000-00-00', '00:00:00'),
(21, '098754', '0e17d0a02d511f0c82bf55bd766a559a', 'ILKOM', 'dosen', '', '', '', '0000-00-00', '00:00:00'),
(24, 'F1G118016', 'c1294c5e44459c023f8f5d52006c5571', '', 'mhs', '', '', '', '0000-00-00', '00:00:00');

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
-- Indeks untuk tabel `jadwal_input_nilai`
--
ALTER TABLE `jadwal_input_nilai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`);

--
-- Indeks untuk tabel `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD KEY `id_hari` (`id_hari`),
  ADD KEY `kode_mk` (`kode_mk`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`),
  ADD KEY `kode_prodi` (`kode_prodi`),
  ADD KEY `kode_ruangan` (`kode_ruangan`),
  ADD KEY `nip` (`nip`);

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
  ADD KEY `nim_npm` (`nim_npm`),
  ADD KEY `id_jadwal` (`id_jadwal`),
  ADD KEY `kode_prodi` (`kode_prodi`);

--
-- Indeks untuk tabel `krs_mhs`
--
ALTER TABLE `krs_mhs`
  ADD PRIMARY KEY (`id_krs`),
  ADD KEY `nim_npm` (`nim_npm`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`),
  ADD KEY `id_jadwal` (`id_jadwal`),
  ADD KEY `kode_prodi` (`kode_prodi`);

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
  ADD PRIMARY KEY (`kode_matkul`),
  ADD KEY `id_jenis_mk` (`id_jenis_mk`);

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
-- Indeks untuk tabel `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id_pengaturan`);

--
-- Indeks untuk tabel `pengaturan_sks_mhs`
--
ALTER TABLE `pengaturan_sks_mhs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_thn_akademik` (`id_thn_akademik`),
  ADD KEY `nim_npm` (`nim_npm`);

--
-- Indeks untuk tabel `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`kode_prodi`),
  ADD KEY `ketua_prodi` (`ketua_prodi`);

--
-- Indeks untuk tabel `prodi_has_dosen`
--
ALTER TABLE `prodi_has_dosen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kode_prodi` (`kode_prodi`),
  ADD KEY `nip` (`nip`);

--
-- Indeks untuk tabel `prodi_has_matkul`
--
ALTER TABLE `prodi_has_matkul`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kode_matkul` (`kode_matkul`),
  ADD KEY `kode_prodi` (`kode_prodi`);

--
-- Indeks untuk tabel `prodi_has_mhs`
--
ALTER TABLE `prodi_has_mhs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kode_prodi` (`kode_prodi`),
  ADD KEY `nim_npm` (`nim_npm`);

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
-- Indeks untuk tabel `tbl_grade`
--
ALTER TABLE `tbl_grade`
  ADD PRIMARY KEY (`id_grade`);

--
-- Indeks untuk tabel `tbl_hari`
--
ALTER TABLE `tbl_hari`
  ADD PRIMARY KEY (`id_hari`);

--
-- Indeks untuk tabel `tbl_jenis_mk`
--
ALTER TABLE `tbl_jenis_mk`
  ADD PRIMARY KEY (`id_jenis_mk`);

--
-- Indeks untuk tabel `tbl_jk`
--
ALTER TABLE `tbl_jk`
  ADD PRIMARY KEY (`id_jk`);

--
-- Indeks untuk tabel `tbl_org_tua`
--
ALTER TABLE `tbl_org_tua`
  ADD KEY `nim_npm` (`nim_npm`);

--
-- Indeks untuk tabel `tbl_pekerjaan`
--
ALTER TABLE `tbl_pekerjaan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_ruangan`
--
ALTER TABLE `tbl_ruangan`
  ADD PRIMARY KEY (`kode_ruangan`),
  ADD KEY `kode_fakultas` (`kode_fakultas`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `fakultas_has_jurusan`
--
ALTER TABLE `fakultas_has_jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `jadwal_input_nilai`
--
ALTER TABLE `jadwal_input_nilai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT untuk tabel `jadwal_penawaran`
--
ALTER TABLE `jadwal_penawaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `krs_mhs`
--
ALTER TABLE `krs_mhs`
  MODIFY `id_krs` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT untuk tabel `mhs_has_orgtua`
--
ALTER TABLE `mhs_has_orgtua`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id_pengaturan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `pengaturan_sks_mhs`
--
ALTER TABLE `pengaturan_sks_mhs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `prodi_has_dosen`
--
ALTER TABLE `prodi_has_dosen`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `prodi_has_matkul`
--
ALTER TABLE `prodi_has_matkul`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `prodi_has_mhs`
--
ALTER TABLE `prodi_has_mhs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `tbl_agama`
--
ALTER TABLE `tbl_agama`
  MODIFY `id_agama` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_grade`
--
ALTER TABLE `tbl_grade`
  MODIFY `id_grade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `tbl_hari`
--
ALTER TABLE `tbl_hari`
  MODIFY `id_hari` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_jenis_mk`
--
ALTER TABLE `tbl_jenis_mk`
  MODIFY `id_jenis_mk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tbl_jk`
--
ALTER TABLE `tbl_jk`
  MODIFY `id_jk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tbl_pekerjaan`
--
ALTER TABLE `tbl_pekerjaan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=180;

--
-- AUTO_INCREMENT untuk tabel `tbl_ruangan`
--
ALTER TABLE `tbl_ruangan`
  MODIFY `kode_ruangan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `thn_akademik`
--
ALTER TABLE `thn_akademik`
  MODIFY `id_thn_akademik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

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
  ADD CONSTRAINT `dosen_has_matkul_ibfk_1` FOREIGN KEY (`id_jadwal`) REFERENCES `jadwal_mengajar` (`id_jadwal`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `dosen_has_matkul_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `fakultas_has_jurusan`
--
ALTER TABLE `fakultas_has_jurusan`
  ADD CONSTRAINT `fakultas_has_jurusan_ibfk_1` FOREIGN KEY (`kode_fakultas`) REFERENCES `tbl_fakultas` (`kode_fakultas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fakultas_has_jurusan_ibfk_2` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jadwal_input_nilai`
--
ALTER TABLE `jadwal_input_nilai`
  ADD CONSTRAINT `jadwal_input_nilai_ibfk_1` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  ADD CONSTRAINT `jadwal_mengajar_ibfk_1` FOREIGN KEY (`id_hari`) REFERENCES `tbl_hari` (`id_hari`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_mengajar_ibfk_2` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_matkul`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_mengajar_ibfk_4` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_mengajar_ibfk_5` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_mengajar_ibfk_6` FOREIGN KEY (`kode_ruangan`) REFERENCES `tbl_ruangan` (`kode_ruangan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_mengajar_ibfk_7` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE;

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
  ADD CONSTRAINT `khs_mhs_ibfk_3` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `khs_mhs_ibfk_4` FOREIGN KEY (`id_jadwal`) REFERENCES `jadwal_mengajar` (`id_jadwal`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `khs_mhs_ibfk_5` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `krs_mhs`
--
ALTER TABLE `krs_mhs`
  ADD CONSTRAINT `krs_mhs_ibfk_2` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `krs_mhs_ibfk_3` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `krs_mhs_ibfk_4` FOREIGN KEY (`id_jadwal`) REFERENCES `jadwal_mengajar` (`id_jadwal`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `krs_mhs_ibfk_5` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_agama`) REFERENCES `tbl_agama` (`id_agama`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mahasiswa_ibfk_2` FOREIGN KEY (`id_jk`) REFERENCES `tbl_jk` (`id_jk`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `mata_kuliah_ibfk_1` FOREIGN KEY (`id_jenis_mk`) REFERENCES `tbl_jenis_mk` (`id_jenis_mk`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mhs_has_pa`
--
ALTER TABLE `mhs_has_pa`
  ADD CONSTRAINT `mhs_has_pa_ibfk_1` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mhs_has_pa_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mhs_has_pembayaran_ukt`
--
ALTER TABLE `mhs_has_pembayaran_ukt`
  ADD CONSTRAINT `mhs_has_pembayaran_ukt_ibfk_1` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mhs_has_pembayaran_ukt_ibfk_2` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengaturan_sks_mhs`
--
ALTER TABLE `pengaturan_sks_mhs`
  ADD CONSTRAINT `pengaturan_sks_mhs_ibfk_1` FOREIGN KEY (`id_thn_akademik`) REFERENCES `thn_akademik` (`id_thn_akademik`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pengaturan_sks_mhs_ibfk_2` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `prodi`
--
ALTER TABLE `prodi`
  ADD CONSTRAINT `prodi_ibfk_1` FOREIGN KEY (`ketua_prodi`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `prodi_has_dosen`
--
ALTER TABLE `prodi_has_dosen`
  ADD CONSTRAINT `prodi_has_dosen_ibfk_1` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prodi_has_dosen_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `prodi_has_matkul`
--
ALTER TABLE `prodi_has_matkul`
  ADD CONSTRAINT `prodi_has_matkul_ibfk_1` FOREIGN KEY (`kode_matkul`) REFERENCES `mata_kuliah` (`kode_matkul`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prodi_has_matkul_ibfk_2` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `prodi_has_mhs`
--
ALTER TABLE `prodi_has_mhs`
  ADD CONSTRAINT `prodi_has_mhs_ibfk_1` FOREIGN KEY (`kode_prodi`) REFERENCES `prodi` (`kode_prodi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prodi_has_mhs_ibfk_2` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tbl_org_tua`
--
ALTER TABLE `tbl_org_tua`
  ADD CONSTRAINT `tbl_org_tua_ibfk_3` FOREIGN KEY (`nim_npm`) REFERENCES `mahasiswa` (`nim_npm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tbl_ruangan`
--
ALTER TABLE `tbl_ruangan`
  ADD CONSTRAINT `tbl_ruangan_ibfk_1` FOREIGN KEY (`kode_fakultas`) REFERENCES `tbl_fakultas` (`kode_fakultas`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
