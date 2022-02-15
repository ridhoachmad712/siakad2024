<!doctype html>
<!--
* Tabler - Premium and Open Source dashboard template with responsive and high quality UI.
* @version 1.0.0-beta4
* @link https://tabler.io
* Copyright 2018-2021 The Tabler Authors
* Copyright 2018-2021 codecalm.net Paweł Kuna
* Licensed under MIT (https://github.com/tabler/tabler/blob/master/LICENSE)
-->
<?php 
session_start();
include"../config/koneksi.php";
$username=$_SESSION['username'];
$password=$_SESSION['password'];
$level=$_SESSION['level'];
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
// tambah data fakultas
if (isset($_POST['tambah'])) {
  $username=mysqli_real_escape_string($koneksi, $_POST['username']);
  $password=md5($_POST['password']);
  $kode_prodi=mysqli_real_escape_string($koneksi, $_POST['kode_prodi']);
  $cekdata=mysqli_num_rows(mysqli_query($koneksi,"SELECT * FROM user WHERE kode_prodi='$kode_prodi'"));
  if ($cekdata==1) {
    echo "<script>window.alert('Maaf data user sudah ada !!!')
    window.location='akun_jurusan'</script>";
  }else{
    $input=mysqli_query($koneksi,"INSERT INTO user VALUES(NULL,'$username','$password','$kode_prodi','Jurusan/Prodi')");
    if ($input == 1) {
      echo "<script>window.alert('User Berhasil di Tambah')
      window.location='akun_jurusan'</script>";
    }else{
      echo "<script>window.alert('Tambah user gagal !!!')
      window.location='akun_jurusan'</script>";
    }
  }
}
// Edit data fakultas
if (isset($_POST['update'])) {
  $kode_matkul=mysqli_real_escape_string($koneksi, $_POST['kode_matkul']);
  $nama_matkul=mysqli_real_escape_string($koneksi, $_POST['nama_matkul']);
  $sks=mysqli_real_escape_string($koneksi, $_POST['sks']);
  $update=mysqli_query($koneksi,"UPDATE mata_kuliah SET nama_matkul='$nama_matkul', sks='$sks' WHERE kode_matkul='$kode_matkul'");
  if ($update == 1) {
    echo "<script>window.alert('Berhasil diupdate menjadi $nama_matkul !!!')
    window.location='mata_kuliah'</script>";
  }
}
// Hapus data
if (isset($_GET['aksi'])=='hapus') {
  $id=mysqli_real_escape_string($koneksi, $_GET['id_user']);
  $hapus=mysqli_query($koneksi,"DELETE FROM user WHERE id_user='$id'");
  if ($hapus==1) {
    echo "<script>window.alert('Akun Berhasil dihapus !!!')
    window.location='akun_jurusan'</script>";
  }
}
?>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover"/>
  <meta http-equiv="X-UA-Compatible" content="ie=edge"/>
  <title><?= $r_pengaturan['nama_aplikasi']; ?></title>
  <!-- CSS files -->
  <link href="./dist/css/tabler.min.css" rel="stylesheet"/>
  <link href="./dist/css/tabler-flags.min.css" rel="stylesheet"/>
  <link href="./dist/css/tabler-payments.min.css" rel="stylesheet"/>
  <link href="./dist/css/tabler-vendors.min.css" rel="stylesheet"/>
  <link href="./dist/css/demo.min.css" rel="stylesheet"/>
</head>
<body class="antialiased">
  <div class="wrapper">
    <?php 
    require_once"../template/header.php";
    ?>
    <div class="navbar-expand-md">
      <div class="collapse navbar-collapse" id="navbar-menu">
        <div class="navbar navbar-light">
          <div class="container-xl">
            <?php 
            require_once"../template/menu.php";
            ?>
          </div>
        </div>
      </div>
    </div>
    <div class="page-wrapper">
      <div class="container-xl">
        <!-- Page title -->
        <div class="page-header d-print-none">
          <div class="row align-items-center">
            <div class="col">
              <h2 class="page-title">
                Data Akun Jurusan / Prodi
              </h2>
            </div>
          </div>
        </div>
      </div>
      <div class="page-body">
        <div class="container-xl">
          <div class="row row-cards">

            <div class="page-body">
              <div class="container-xl">

                <div class="card">
                  <div class="card-body">
                    <a class="btn" data-bs-toggle="offcanvas" href="#offcanvasStart" role="button" aria-controls="offcanvasStart">
                      Tambah Data
                    </a>
                  </div>
                </div>

                <div class="offcanvas offcanvas-start" tabindex="-1" id="offcanvasStart" aria-labelledby="offcanvasStartLabel">
                  <form action="" method="post">
                    <div class="offcanvas-header">
                      <h2 class="offcanvas-title" id="offcanvasStartLabel">Tambah Akun Jurusan/Prodi</h2>
                      <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
                    </div>
                    <div class="offcanvas-body">
                     <div>
                      <div class="mb-3">
                        <label>Username</label> 
                        <input type="text" name="username" placeholder="Username" class="form-control" required="require">
                      </div>
                      <div class="mb-3">
                        <label>Password</label> 
                        <input type="text" name="password" placeholder="Password" class="form-control" required="require">
                      </div>
                      <div class="mb-3">
                        <label>Jurusan / Prodi</label> 
                        <input type="text" name="kode_prodi" class="form-control" list="prodi" autocomplete="off">
                        <datalist id="prodi">
                          <?php 
                          $data_prodi=mysqli_query($koneksi,"SELECT * FROM prodi");
                          while ($t_prodi=mysqli_fetch_array($data_prodi)) {
                           ?>
                           <option value="<?= $t_prodi['kode_prodi']; ?>"><?= $t_prodi['nama_prodi']; ?></option>
                         <?php } ?>
                       </datalist>
                     </div>
                   </div>
                   <div class="mt-3">
                    <button class="btn" type="submit" name="tambah">
                      Simpan
                    </button>
                    <button class="btn" type="button" data-bs-dismiss="offcanvas">
                      Tutup
                    </button>
                  </div>
                </div>
              </form>
            </div>

          </div>
        </div>

        <div class="col-12">
          <div class="card">
            <div class="table-responsive">
              <!-- tampil data -->
              <table class="table table-vcenter card-table">
                <thead>
                  <th>NO</th>
                  <th>Username</th>
                  <th>Password (Enkripsi)</th> 
                  <th>Jurusan / Prodi</th>
                  <th>Opsi</th>
                </thead>
                <tbody>
                  <?php 
                  $no=1;
                  $user=mysqli_query($koneksi,"SELECT * FROM user
                    INNER JOIN prodi ON user.kode_prodi=prodi.kode_prodi WHERE level='Jurusan/Prodi'");
                  while ($t_user=mysqli_fetch_array($user)) {
                    ?>
                    <tr>
                      <td><?= $no++ ?>.</td>
                      <td><?= $t_user['username']; ?></td>
                      <td><?= $t_user['password']; ?></td>
                      <td>
                        <?= $t_user['nama_prodi']; ?>
                      </td>
                      <td>
                        <a onclick="return confirm('Hapus data user ini ?')" href="akun_jurusan?aksi=hapus&id_user=<?= $t_user['id_user']; ?>" class="btn btn-danger">Hapus</a>
                      </td>
                    </tr>
                  <?php } ?>
                </tbody>
              </table>
              <!-- ------------ -->
            </div>
          </div>
        </div>


      </div>
    </div>
  </div>
  <?php 
  require_once"../template/footer.php";
  ?>
</div>
</div>
<!-- Libs JS -->
<!-- Tabler Core -->
<script src="../dist/js/jquery.js"></script>
<script src="./dist/js/tabler.min.js"></script>
<!-- javascript search data fakultas -->

</body>
</html>