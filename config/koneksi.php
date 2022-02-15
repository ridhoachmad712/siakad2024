<?php 
$koneksi=mysqli_connect("localhost","root","","e-siakad");
if (mysqli_connect_error()) {
	echo "koneksi ke database Gagal !!!".mysqli_connect_error();
}
?>