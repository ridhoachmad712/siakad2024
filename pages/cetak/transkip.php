  <?php 
  session_start();
  include"../../config/koneksi.php";
  $username=$_SESSION['username'];
  $password=$_SESSION['password'];
  $level=$_SESSION['level'];
  $kode_prodi=$_SESSION['kode_prodi'];
  $prodi=mysqli_fetch_array(mysqli_query($koneksi,"SELECT * FROM prodi WHERE kode_prodi='$kode_prodi'"));

  if ($level=="Jurusan/Prodi") {
    $username=$_GET['nim_npm'];
  }

  // if (!isset($_SESSION["login"]) ) {
  //   header("location: ../login");
  // }else{
  //   $cek_user=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM user WHERE username='$username' AND password='$password' AND level='$level'"));
  //   if ($cek_user !== 1) {
  //     header("location: ../login");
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
  

  ?>
  <?php 
  error_reporting(0);
  include "printer.css"; ?>
  <title>Transkip Nilai <?= $tampil_mhs['nama_mhs']; ?></title>  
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
          <h2>Transkip Nilai</h2></td>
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
            </table>
            <table class="table_2">
              <tr>
               <th><center>No</center></th>
               <th><center>Kode <br>Mk</center></th>
               <th><center>Nama Mata kuliah</center></th>
               <th><center>Semester</center></th>
               <th><center>Sks</center></th>
               <th><center> Nilai Angka </center></th>
               <th><center> Grade </center></th>
             </tr>
             <?php 
             $no=1;
             $transkip=mysqli_query($koneksi,"SELECT * FROM khs_mhs INNER JOIN jadwal_mengajar ON khs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
              LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul WHERE nim_npm='$username' AND khs_mhs.grade!='-' ORDER BY mata_kuliah.semester ASC");
             while ($t_transkip=mysqli_fetch_array($transkip)) {
              ?>
              <tr valign="top">
                <td>
                  <?php echo $no++; ?>.
                </td>
                <td>
                  <?php echo $t_transkip['kode_mk']; ?>
                </td>
                <td>
                  <?php echo $t_transkip['nama_matkul']; ?>
                </td>
                <td align=center>
                 <?php echo $t_transkip['semester']; ?>
               </td>
               <td align=center>
                 <?php echo $t_transkip['sks']; ?>
               </td>
               <td align=center>
                <?php echo $t_transkip['nilai_akhir']; ?>
              </td>
              <td align=center>
               <?php echo $t_transkip['grade']; ?>
             </td>
           </tr>
         <?php } ?>

       </table>
       <table class="table_1">

        <tr>
          <td valign="top">Total SKS</td>
          <td valign="top">
           <?php 
           $cek_data=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM khs_mhs WHERE nim_npm='$username' AND kode_prodi='$kode_prodi' AND grade!='-'"));
           if ($cek_data > 0) {
             ?>
             <?php 
             $t_sks = mysqli_query($koneksi,"SELECT * FROM khs_mhs INNER JOIN 
              jadwal_mengajar ON khs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
              LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul WHERE nim_npm='$username' AND khs_mhs.kode_prodi='$kode_prodi' AND khs_mhs.grade!='-'");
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
        <td valign="top">Indeks Prestasi Kumulatif</td>
        <td valign="top">
         <?php 
         $cek_data=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM khs_mhs WHERE nim_npm='$username' AND kode_prodi='$kode_prodi' AND grade!='-'"));
         if ($cek_data > 0) {
          $ipk=mysqli_query($koneksi,"SELECT * FROM khs_mhs INNER JOIN jadwal_mengajar ON khs_mhs.id_jadwal=jadwal_mengajar.id_jadwal
            LEFT JOIN mata_kuliah ON jadwal_mengajar.kode_mk=mata_kuliah.kode_matkul WHERE nim_npm='$username' AND khs_mhs.kode_prodi='$kode_prodi' AND khs_mhs.grade!='-'");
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
          ( ................................................ )<br />
          Koordinator Jurusan/Program Studi<br /><br /></td>
          <td>&nbsp;</td>
          <td align="center" valign="top">Mahasiswa Bersangkutan<br /><br /><br /><br /><br>
          ( ....................................... )</td>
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
