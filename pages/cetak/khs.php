<?php 
session_start();
include"../../config/koneksi.php";
$username=$_SESSION['username'];
$password=$_SESSION['password'];
$level=$_SESSION['level'];
$kode_prodi=$_SESSION['kode_prodi'];
// 
if ($level=="Jurusan/Prodi") {
  $username=$_GET['nim_npm'];
}
// 
$prodi=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM prodi WHERE kode_prodi='$kode_prodi'"));

$fakultas=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM fakultas_has_jurusan 
  INNER JOIN tbl_fakultas ON fakultas_has_jurusan.kode_fakultas=tbl_fakultas.kode_fakultas WHERE kode_prodi='$kode_prodi'"));
$kode_fakultas=$fakultas['kode_fakultas'];

// if (!isset($_SESSION["login"]) ) {
//   header("location: login");
// }else{
//   $cek_user=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM user WHERE username='$username' AND password='$password' AND level='$level'"));
//   if ($cek_user !== 1) {
//     header("location: login");
//   }
// }
// --------------------------------------------------
// pengaturan aplikasi 
$pengaturan=mysqli_query($koneksi,"SELECT * FROM pengaturan WHERE id_pengaturan='1'");
$r_pengaturan=mysqli_fetch_array($pengaturan);
// MAHASISWA

$mhs=mysqli_query($koneksi,"SELECT * FROM mahasiswa
  INNER JOIN tbl_jk ON mahasiswa.id_jk=tbl_jk.id_jk
  INNER JOIN tbl_agama ON mahasiswa.id_agama=tbl_agama.id_agama WHERE nim_npm='$username'");
$tampil_mhs=mysqli_fetch_array($mhs);


if (isset($_GET['aksi'])=='hapus') {
  $id_krs=$_GET['id_krs'];
  $id_thn_akademik=$_GET['id_thn_akademik'];
  $hapus=mysqli_query($koneksi,"DELETE FROM krs_mhs WHERE id_krs='$id_krs'");
  echo "<script>window.location='krs?qwe=$id_thn_akademik'</script>";
}

?>
<?php 
error_reporting(0);
include "printer.css"; ?>
<title>Kartu Hasil Studi <?= $tampil_mhs['nama_mhs']; ?></title>  
<BODY onLoad="javascript:window.print()">
  <style type="text/css">
    .style4 {font-size: 12; }
    .style7 { font-size: 12;
      color: #265180;
      font-family: Georgia, "Times New Roman", Times, serif;
    }
  </style>
  <table class="basic"  border="0" align="center" cellpadding="0" cellspacing="0">
    <tr>
      <td width="65" rowspan="6"><img style="width: 70px;" src="../../img/<?= $r_pengaturan['logo_aplikasi']; ?>"></td>
      <td width="550" align="center">&nbsp;</td>
    </tr>

    <tr>
      <td align="center" class=fs><strong style="text-transform: uppercase;"><?= $r_pengaturan['nama_kampus']; ?></strong></td>
    </tr>
    <tr>
      <td align="center"><p><?= $r_pengaturan['alamat']; ?> <br />Email: <?= $r_pengaturan['email']; ?>, Tlp./Wa: <?= $r_pengaturan['no_telp']; ?></p></td>
    </tr>
  </table>
  <hr>
  <table class="basic" width="750" border="0" align="center" cellpadding="0" cellspacing="0">
    <tr>
      <td align="center">
        <h2>Kartu Hasil Studi</h2></td>
      </tr>
    </table>
    <table class="table_1">

      <tr>
        <td><strong>Tahun/ Angkatan</strong></td>
        <td><strong>: <?= $tampil_mhs['thn_masuk']; ?></td>
        </tr>
        <tr>
          <td><strong>NIM</strong></td>
          <td><strong>: <?= $tampil_mhs['nim_npm']; ?></td>
          </tr>
          <tr>
            <td><strong>NAMA</strong></td>
            <td><strong>: <?= $tampil_mhs['nama_mhs']; ?></td>
            </tr>
            <tr>
              <td><strong>Jurusan/Program Studi</strong></td>
              <td><strong>: <?= $prodi['jenjang']; ?> - <?= $prodi['nama_prodi']; ?></strong></td>
            </tr>
            <tr>
              <td><strong>Penasehat Akademik</strong></td>
              <td><strong>: 
               <?php 
               $pa=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM mhs_has_pa INNER JOIN dosen ON mhs_has_pa.nip=dosen.nip WHERE nim_npm='$username'"));
               ?>
               <?= $pa['nama_dosen']; ?>
             </strong></td>
           </tr>
           <tr>
            <td><strong>Tahun Akademik</strong></td>
            <td>
              <strong>: 
               <?php 
               if (isset($_GET['qwe'])) {
                $id_thn_akademik=mysqli_real_escape_string($koneksi, $_GET['qwe']);
                $thn_akademik=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM thn_akademik WHERE id_thn_akademik='$id_thn_akademik'"));
              }
              ?>
              <?= $thn_akademik['thn_akademik']; ?> - Semester <?= $thn_akademik['ket']; ?>
            </strong>
          </td>
        </tr>
      </table>
      <table class="table_2">
        <tr>
         <th>No</th>
         <th>Kode Mk</th>
         <th>Nama Mata Kuliah</th>
         <th>sks</th>
         <th>Ruang</th>
         <th>Semester</th>
         <th>Jam Kuliah</th>
         <th>Dosen</th>
         <th>Nilai</th>
         <th>Grade</th>
         <th>Bobot</th>
       </tr>

       <?php 
       if (isset($_GET['qwe'])) {
        $no=1;
        $id_thn_akademik=$_GET['qwe'];
        $khs=mysqli_query($koneksi,"SELECT * FROM khs_mhs
          INNER JOIN jadwal_mengajar ON khs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
          LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul
          LEFT JOIN tbl_ruangan ON jadwal_mengajar.kode_ruangan=tbl_ruangan.kode_ruangan
          LEFT JOIN tbl_hari ON jadwal_mengajar.id_hari=tbl_hari.id_hari
          LEFT JOIN dosen ON jadwal_mengajar.nip=dosen.nip WHERE khs_mhs.kode_prodi='$kode_prodi' AND khs_mhs.id_thn_akademik='$id_thn_akademik' AND khs_mhs.nim_npm='$username' ORDER BY jadwal_mengajar.id_hari ASC");
        while ($t_khs=mysqli_fetch_array($khs)) {
          ?>
          <tr>
            <td><?= $no++; ?>.</td>
            <td><?= $t_khs['kode_mk']; ?></td>
            <td><?= $t_khs['nama_matkul']; ?></td>
            <td><?= $t_khs['sks']; ?></td>
            <td><?= $t_khs['nama_ruangan']; ?> - Lantai <?= $t_khs['lantai']; ?></td>
            <td align="center"><?= $t_khs['semester']; ?></td>
            <td><?= $t_khs['nama_hari']; ?> - <?= $t_khs['mulai_jam']; ?> - <?= $t_khs['sampai_jam']; ?></td>
            <td><?= $t_khs['nama_dosen']; ?></td>
            <td><?= $t_khs['nilai_akhir']; ?></td>
            <td align="center"><?= $t_khs['grade']; ?></td>
            <td><?= $t_khs['bobot']; ?></td>
          </tr> 
        <?php }} ?>
      </table>
      <table class="table_1">

        <tr>
          <td valign="top">Total SKS yang diambil</td>
          <td valign="top">
           <?php 
           $cek_data=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM khs_mhs WHERE nim_npm='$username' AND kode_prodi='$kode_prodi' AND id_thn_akademik='$id_thn_akademik'"));
           if ($cek_data > 0) {
             ?>
             <?php 
             $t_sks = mysqli_query($koneksi,"SELECT * FROM khs_mhs INNER JOIN 
              jadwal_mengajar ON khs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
              LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul WHERE nim_npm='$username' AND khs_mhs.kode_prodi='$kode_prodi' AND khs_mhs.id_thn_akademik='$id_thn_akademik'");
             while ($pilihan=mysqli_fetch_array($t_sks)) {
              $jum_sks [] = $pilihan['sks'];
            }
            $hasil_sks = array_sum($jum_sks);
            echo $hasil_sks;
            ?>
          <?php } ?>
        </td>
      </tr>
      <tr>
        <td valign="top">Indeks Prestasi Semester</td>
        <td valign="top">
          <?php 
          $cek_data=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM khs_mhs WHERE nim_npm='$username' AND kode_prodi='$kode_prodi' AND id_thn_akademik='$id_thn_akademik'"));
          if ($cek_data > 0) {

            $ipk=mysqli_query($koneksi,"SELECT * FROM khs_mhs INNER JOIN jadwal_mengajar ON khs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
              LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul WHERE nim_npm='$username' AND khs_mhs.kode_prodi='$kode_prodi' AND khs_mhs.id_thn_akademik='$id_thn_akademik'");
            while ($row_ipk=mysqli_fetch_array($ipk)) {
              ?>
              <?php 
              $sks=$row_ipk['sks'];
              $bobot=$row_ipk['bobot'];
              if ($bobot=="-") {
                $bobot=0;
              }
              ?>
              <?php 
              $mutu [] =$sks*$bobot;
              $tsks [] =$sks;
              ?>
            <?php } ?>
            <?php 
            $hasil_sks=array_sum($tsks);
            $hasil_mutu=array_sum($mutu);
            $ip=$hasil_mutu/$hasil_sks;
            echo number_format($ip,2,',','.');
            ?>
          <?php } ?>
        </td>
      </tr>
    </tr>

    <table class=hk>
      <tr>
        <td colspan="2"></td>
        <td width="286"></td>
      </tr>
      <tr>
        <td width="430" align="center">Menyetujui &amp; Mengetahui</td>
        <td width="530"></td>
        <td align="center">Oksibil, <?= date("d-M-Y"); ?></td>
      </tr>
      <tr>
        <td width="530" align="center">Kebenarannya<br /><br /><br /><br /><br />
          (  <?php 
           $pa=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM mhs_has_pa INNER JOIN dosen ON mhs_has_pa.nip=dosen.nip WHERE nim_npm='$username'"));
           ?>
           <?= $pa['nama_dosen']; ?> )<br />
           Penasehat Akademik<br /><br /></td>
           <td>&nbsp;</td>
           <td align="center" valign="top">Mahasiswa Bersangkutan<br /><br /><br /><br /><br>
             ( <?= $tampil_mhs['nama_mhs']; ?> )</td>
           </tr>
           <tr>
            <td colspan="2">&nbsp;</td>
            <td>&nbsp;</td>
          </tr>
        </table> 
        <dl><dd><div align="center"></div>
        </dd>
      </dl>
    </form>
  </body>
  </html>
