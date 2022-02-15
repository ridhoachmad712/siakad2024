<?php 
session_start();
include"../../config/koneksi.php";
?>
<!DOCTYPE html>
<html>
<head>
	<title>Mata Kuliah</title>
	<style type="text/css">
		@page{
			size: A4;
		}
		body{
			width: 21cm;
			height: 29.7cm;
			margin: auto;
			font-family: Times New Rowman;
		}
		table,tr,td{
			border-collapse: collapse;
			border: 1px solid black;
			padding: 5pt;
		}
	</style>
</head>
<body>
	<center>
		<p style="font-size: 14pt;">Data Mata Kuliah</p>
	</center>

	<table style="width: 100%;">
		<tr>
			<td>
				<b>No.</b>
			</td>
			<td>
				<b>Kode Mata Kuliah</b>
			</td>
			<td>
				<b>Nama Mata Kuliah</b>
			</td>
			<td style="text-align: center;">
				<b>Sks</b>
			</td>
		</tr>
		<?php 
		$no=1;
		$matkul=mysqli_query($koneksi,"SELECT * FROM mata_kuliah ORDER BY nama_matkul ASC");
		while ($r_matkul=mysqli_fetch_array($matkul)) {
			?>
			<tr>
				<td><?= $no++; ?>.</td>
				<td><?= $r_matkul['kode_matkul']; ?></td>
				<td><?= $r_matkul['nama_matkul']; ?></td>
				<td style="text-align: center;"><?= $r_matkul['sks']; ?></td>
			</tr>
		<?php } ?>
	</table>

	<script type="text/javascript">
		window.print();
	</script>
</body>
</html>