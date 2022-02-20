<?php 
session_start();
include"../../config/koneksi.php";
$username=$_SESSION['username'];
$password=$_SESSION['password'];
$level=$_SESSION['level'];
$kode_prodi=$_SESSION['kode_prodi'];
// 
$prodi=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM prodi WHERE kode_prodi='$kode_prodi'"));

$fakultas=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM fakultas_has_jurusan 
  INNER JOIN tbl_fakultas ON fakultas_has_jurusan.kode_fakultas=tbl_fakultas.kode_fakultas WHERE kode_prodi='$kode_prodi'"));
$kode_fakultas=$fakultas['kode_fakultas'];

if (!isset($_SESSION["login"]) ) {
  header("location: login");
}else{
  $cek_user=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM user WHERE username='$username' AND password='$password' AND level='$level'"));
  if ($cek_user !== 1) {
    header("location: login");
  }
}
// --------------------------------------------------
// pengaturan aplikasi 
$pengaturan=mysqli_query($koneksi,"SELECT * FROM pengaturan WHERE id_pengaturan='1'");
$r_pengaturan=mysqli_fetch_array($pengaturan);
// MAHASISWA
if ($level=='mhs') {
  $mhs=mysqli_query($koneksi,"SELECT * FROM mahasiswa
    INNER JOIN tbl_jk ON mahasiswa.id_jk=tbl_jk.id_jk
    INNER JOIN tbl_agama ON mahasiswa.id_agama=tbl_agama.id_agama WHERE nim_npm='$username'");
  $tampil_mhs=mysqli_fetch_array($mhs);
}

if (isset($_GET['aksi'])=='hapus') {
  $id_krs=$_GET['id_krs'];
  $id_thn_akademik=$_GET['id_thn_akademik'];
  $hapus=mysqli_query($koneksi,"DELETE FROM krs_mhs WHERE id_krs='$id_krs'");
  echo "<script>window.location='krs?qwe=$id_thn_akademik'</script>";
}

?>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cetak KRS</title>
  <link rel="shortcut icon" href="../../img/<?= $r_pengaturan['logo_aplikasi']; ?>" />
  <style type="text/css">
    html,body{
      margin: auto;
      font-family: calibri;
      font-size: 12pt;
    }
    @page {
      size: A4;
      margin: 0px 0px 0px 0px;
      size: landscape;
    }
    .container{
      padding: 10px 10px 10px 10px;
      background-color: white;
      margin: auto;
      width: 29.7cm;
    }
   /* table,tr,th,td{
      padding: 5px;
      border-collapse: collapse;
      border: 1px solid black;
      width: 100%;
      }*/
    </style>
    <link href="../dist/css/tabler.min.css" rel="stylesheet"/>
    <link href="../dist/css/tabler-flags.min.css" rel="stylesheet"/>
    <link href="../dist/css/tabler-payments.min.css" rel="stylesheet"/>
    <link href="../dist/css/tabler-vendors.min.css" rel="stylesheet"/>
    <link href="../dist/css/demo.min.css" rel="stylesheet"/>
  </head>
  <body>
    <div class="container">
      <center>
        <p style="text-transform: uppercase; font-family: Times new roman;"><b><?= $r_pengaturan['nama_kampus']; ?></b></p>
        <p style="text-transform: uppercase; font-family:  Times new roman; line-height: 0.5rem;"><b><?= $fakultas['nama_fakultas']; ?></b></p>
        <p style="line-height: 0.5rem;"><?= $r_pengaturan['alamat']; ?></p>
        <p style="line-height: 0.5rem;">Email: <?= $r_pengaturan['email']; ?> Telp <?= $r_pengaturan['no_telp']; ?></p>
        <hr>
        <p style="text-transform: uppercase;"><b>kartu rencana Studi</b></p>
      </center>

      <!-- batas header -->

      <table>
        <thead>
          <tr>
            <td><b>Tahun/Angkatan</b></td>
            <td style="width: 25px;"></td>
            <td>: <?= $tampil_mhs['thn_masuk']; ?></td>
          </tr>
          <tr>
            <td><b>NIM</b></td>
            <td style="width: 25px;"></td>
            <td>: <?= $tampil_mhs['nim_npm']; ?></td>
          </tr>
          <tr>
            <td><b>Nama</b></td>
            <td style="width: 25px;"></td>
            <td>: <?= $tampil_mhs['nama_mhs']; ?></td>
          </tr>
          <tr>
            <td><b>Jurusan/Program Studi</b></td>
            <td style="width: 25px;"></td>
            <td>: <?= $prodi['jenjang']; ?> - <?= $prodi['nama_prodi']; ?></td>
          </tr>
          <tr>
            <td><b>Penasehat Akademik</b></td>
            <td style="width: 25px;"></td>
            <td>:  
              <?php 
              $pa=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM mhs_has_pa INNER JOIN dosen ON mhs_has_pa.nip=dosen.nip WHERE nim_npm='$username'"));
              ?>
              <?= $pa['nama_dosen']; ?></td>
            </tr>
            <tr>
              <td><b>Tahun Akademik</b></td>
              <td style="width: 25px;"></td>
              <td>:


                <?php 
                if (isset($_GET['qwe'])) {
                  $id_thn_akademik=mysqli_real_escape_string($koneksi, $_GET['qwe']);
                  $thn_akademik=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM thn_akademik WHERE id_thn_akademik='$id_thn_akademik'"));
                }
                ?>
                <?= $thn_akademik['thn_akademik']; ?> - Semester <?= $thn_akademik['ket']; ?>
              </td>
            </tr>
          </thead>
        </table>


        <br>


        <table
        class="table table-vcenter card-table">
        <thead>
          <tr>
            <th>No</th>
            <th>Kode Mtk</th>
            <th>Nama Mata Kuliah</th>
            <th>sks</th>
            <th>Ruang</th>
            <th>Semester</th>
            <th>Jam Kuliah</th>
            <th>Dosen</th>
          </tr>
        </thead>
        <tbody>
          <?php
          if (isset($_POST['filter'])) {
            $no=1;
            $id_thn_akademik=$_POST['id_thn_akademik'];
            $krs=mysqli_query($koneksi,"SELECT * FROM krs_mhs
              INNER JOIN jadwal_mengajar ON krs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
              LEFT JOIN  mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul
              LEFT JOIN tbl_ruangan ON jadwal_mengajar.kode_ruangan=tbl_ruangan.kode_ruangan
              LEFT JOIN tbl_hari ON jadwal_mengajar.id_hari=tbl_hari.id_hari
              LEFT JOIN dosen ON jadwal_mengajar.nip=dosen.nip WHERE krs_mhs.nim_npm='$username' AND krs_mhs.id_thn_akademik='$id_thn_akademik' AND krs_mhs.kode_prodi='$kode_prodi' ORDER BY jadwal_mengajar.id_hari ASC");
            while ($t_krs=mysqli_fetch_array($krs)) { 
              $id_krs=$t_krs['id_krs'];
              ?>
              <tr>

                <td><?= $no++; ?>.</td>
                <td><?= $t_krs['kode_mk']; ?></td>
                <td><?= $t_krs['nama_matkul']; ?></td>
                <td><?= $t_krs['sks']; ?></td>
                <td><?= $t_krs['nama_ruangan']; ?> - Lantai <?= $t_krs['lantai']; ?></td>
                <td><?= $t_krs['semester']; ?></td>
                <td><?= $t_krs['nama_hari']; ?> - <?= $t_krs['mulai_jam']; ?> - <?= $t_krs['sampai_jam']; ?></td>
                <td><?= $t_krs['nama_dosen']; ?></td>
              </tr> 
            <?php }}elseif (isset($_GET['qwe'])) {
              $no=1;
              $id_thn_akademik=$_GET['qwe'];
              $krs=mysqli_query($koneksi,"SELECT * FROM krs_mhs
                INNER JOIN jadwal_mengajar ON krs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
                LEFT JOIN  mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul
                LEFT JOIN tbl_ruangan ON jadwal_mengajar.kode_ruangan=tbl_ruangan.kode_ruangan
                LEFT JOIN tbl_hari ON jadwal_mengajar.id_hari=tbl_hari.id_hari
                LEFT JOIN dosen ON jadwal_mengajar.nip=dosen.nip WHERE krs_mhs.nim_npm='$username' AND krs_mhs.id_thn_akademik='$id_thn_akademik' AND krs_mhs.kode_prodi='$kode_prodi' ORDER BY jadwal_mengajar.id_hari ASC");
              while ($t_krs=mysqli_fetch_array($krs)) { 
                $id_krs=$t_krs['id_krs'];
                ?>
                <tr>

                  <td><?= $no++; ?>.</td>
                  <td><?= $t_krs['kode_mk']; ?></td>
                  <td><?= $t_krs['nama_matkul']; ?></td>
                  <td><?= $t_krs['sks']; ?></td>
                  <td><?= $t_krs['nama_ruangan']; ?> - Lantai <?= $t_krs['lantai']; ?></td>
                  <td><?= $t_krs['semester']; ?></td>
                  <td><?= $t_krs['nama_hari']; ?> - <?= $t_krs['mulai_jam']; ?> - <?= $t_krs['sampai_jam']; ?></td>
                  <td><?= $t_krs['nama_dosen']; ?></td>
                </tr> 
              <?php }} ?>
            </tbody>
          </table>



          <div class="card-body">
           <?php 
           if (isset($_POST['filter']) OR (isset($_GET['qwe']))) {
            ?>
            <table>
              <tr>
                <td>Total SKS yang diambil</td>
                <th>: 
                  <?php 
                  $cek_data=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM krs_mhs WHERE nim_npm='$username' AND kode_prodi='$kode_prodi' AND id_thn_akademik='$id_thn_akademik'"));
                  if ($cek_data > 0) {
                   ?>
                   <?php 
                   $t_sks = mysqli_query($koneksi,"SELECT * FROM krs_mhs INNER JOIN 
                    jadwal_mengajar ON krs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
                    LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul WHERE nim_npm='$username' AND krs_mhs.kode_prodi='$kode_prodi' AND krs_mhs.id_thn_akademik='$id_thn_akademik'");
                   while ($pilihan=mysqli_fetch_array($t_sks)) {
                    $jum_sks [] = $pilihan['sks'];
                  }
                  $hasil_sks = array_sum($jum_sks);
                  echo $hasil_sks;
                  ?>
                <?php } ?>
              </th>
            </tr>
          </table>
        <?php } ?>

        <br><br><br>
        <table style="width: 100%;">
          <tr>
            <td style="text-align: center;">
              <p>Menyetujui <br>
                Penasehat Akademik <br><br><br><br>
              (..................................................)</p>
            </td>
            <td></td>
            <td style="text-align: center;">
              <p>Mahasiswa Bersangkutan <br><br><br><br><br>

              (..................................................)</p>
            </td>
          </tr>
        </table>

      </div>
<!--   <script type="text/javascript">
    window.print();
  </script> -->
</body>
</html>