<?php
include"../config/koneksi.php";
if(isset($_POST["query"]))
{
	$search = mysqli_real_escape_string($koneksi, $_POST["query"]);
	$data_dosen = "SELECT * FROM dosen INNER JOIN tbl_jk ON dosen.id_jk=tbl_jk.id_jk
	INNER JOIN tbl_agama ON dosen.id_agama=tbl_agama.id_agama
	WHERE nip LIKE '%".$search."%' OR nama_dosen LIKE '%".$search."%' ";
}else{
	$data_dosen = "SELECT * FROM dosen INNER JOIN tbl_jk ON dosen.id_jk=tbl_jk.id_jk
	INNER JOIN tbl_agama ON dosen.id_agama=tbl_agama.id_agama ORDER BY nama_dosen ASC";
}
function tgl_indo($tanggal){
	$bulan = array (
		1 => 'Januari',
		'Februari',
		'Maret',
		'April',
		'Mei',
		'Juni',
		'Juli',
		'Agustus',
		'September',
		'Oktober',
		'November',
		'Desember'
	);
	$pecahkan = explode('-', $tanggal);
	return $pecahkan[2] . ' ' . $bulan[ (int)$pecahkan[1] ] . ' ' . $pecahkan[0];
}
?>
<!DOCTYPE html>
<html>
<head>
	<title></title>
</head>
<body>
	<?php
	$result = mysqli_query($koneksi, $data_dosen);
	if(mysqli_num_rows($result) > 0)
	{
		?>
		<table class="table table-vcenter card-table">
			<thead>
				<tr>
					<th>NO</th>
					<th>NIP</th>
					<th>NAMA DOSEN</th>
					<th>JK</th>
					<TH>AGAMA</TH>
					<TH>ALAMAT</TH>
					<th>TTL</th>
					<TH>FOTO</TH>
					<th>OPSI</th>
				</tr>
			</thead>
			<tbody>
				<?php
				$no=1;
				while($t_dosen = mysqli_fetch_array($result))
				{
					$nip=$t_dosen['nip'];
					$foto_dosen=$t_dosen['foto_dosen'];
					?>
					<tr>
						<td><?= $no++; ?>.</td>
						<td><?= $t_dosen['nip']; ?></td>
						<td style="text-transform: capitalize;"><?= $t_dosen['nama_dosen']; ?></td>
						<td>
							<?= $t_dosen['jenis_kelamin']; ?>
						</td>
						<td><?= $t_dosen['agama']; ?></td>
						<td><?= $t_dosen['alamat']; ?></td>
						<td><?= $t_dosen['tmp_lhr_dosen']; ?>, <?= tgl_indo($t_dosen['tgl_lhr_dosen']); ?></td>
						<td>
							<?php 
							if ($foto_dosen=='') {
								?>
								<img style="width: 60pt;" src="foto_dosen/avatar-blank.png"></td>
							<?php }else{ ?>
								<img style="width: 60pt;" src="foto_dosen/<?= $t_dosen['foto_dosen']; ?>"></td>
							<?php } ?>
						</td>
						<td>  
							<a href="#" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#modal-danger<?= $t_dosen['nip']; ?>">Hapus</a>
							<!-- hapus data -->
							<div class="modal modal-blur fade" id="modal-danger<?= $t_dosen['nip']; ?>" tabindex="-1" role="dialog" aria-hidden="true">
								<div class="modal-dialog modal-sm modal-dialog-centered" role="document">
									<div class="modal-content">
										<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
										<div class="modal-status bg-danger"></div>
										<div class="modal-body text-center py-4">
											<!-- Download SVG icon from http://tabler-icons.io/i/alert-triangle -->
											<svg xmlns="http://www.w3.org/2000/svg" class="icon mb-2 text-danger icon-lg" width="24" height="24" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" fill="none" stroke-linecap="round" stroke-linejoin="round"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M12 9v2m0 4v.01" /><path d="M5 19h14a2 2 0 0 0 1.84 -2.75l-7.1 -12.25a2 2 0 0 0 -3.5 0l-7.1 12.25a2 2 0 0 0 1.75 2.75" /></svg>
											<h3>Ingin hapus dosen <?= $t_dosen['nama_dosen']; ?> ?</h3>
										</div>
										<div class="modal-footer">
											<div class="w-100">
												<div class="row">
													<div class="col"><a href="#" class="btn btn-white w-100" data-bs-dismiss="modal">
														Tidak
													</a></div>
													<div class="col"><a href="dosen?aksi=hapus&nip=<?= $t_dosen['nip']; ?>" class="btn btn-danger w-100">
														Hapus
													</a></div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
							<!-- edit data -->
							<a class="btn btn-warning" data-bs-toggle="offcanvas" href="#offcanvasEnd<?= $t_dosen['nip']; ?>" role="button" aria-controls="offcanvasEnd">
								Edit
							</a>
							<div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasEnd<?= $t_dosen['nip']; ?>" aria-labelledby="offcanvasEndLabel">
								<form action="" method="post">
									<div class="offcanvas-header">
										<h2 class="offcanvas-title" id="offcanvasEndLabel">Edit data Dosen</h2>
										<button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
									</div>
									<div class="offcanvas-body">
										<div>
											<div class="form-group">
												<label>NIP</label> 
												<input type="hidden" name="nip" value="<?= $t_dosen['nip']; ?>">
												<input type="text" name="nip" readonly="readonly" value="<?= $t_dosen['nip']; ?>" class="form-control" required="require">
											</div>
											<div class="form-group">
												<label>Nama Dosen</label>
												<input type="text" name="nama_dosen" class="form-control" value="<?= $t_dosen['nama_dosen']; ?>">
											</div>
											<div class="form-group">
												<label>Jenis Kelamin</label>
												<select name="id_jk" class="form-control">
													<?php
													$query_jk="SELECT * FROM tbl_jk";
													$sql_jk=mysqli_query($koneksi, $query_jk);
													while ($data_jk=mysqli_fetch_array($sql_jk)) {
														?>
														<option value="<?= $data_jk['id_jk'] ?>" <?= ($data_jk['jenis_kelamin'] == $t_dosen['jenis_kelamin'])? "selected": "" ?>> 
															<?= $data_jk['jenis_kelamin']?>
														</option>
														<?php											
													}
													?>      
												</select>
											</div>
											<div class="form-group">
												<label>Agama</label>
												<select name="id_agama" class="form-control">
													<?php
													$query_agama="SELECT * FROM tbl_agama";
													$sql_agama=mysqli_query($koneksi, $query_agama);
													while ($data_agama=mysqli_fetch_array($sql_agama)) {
														?>
														<option value="<?= $data_agama['id_agama'] ?>" <?= ($data_agama['agama'] == $t_dosen['agama'])? "selected": "" ?>> 
															<?= $data_agama['agama']?>
														</option>
														<?php											
													}
													?>      
												</select>
											</div>
											<div class="form-group">
												<label>Alamat</label>
												<textarea class="form-control" name="alamat"><?= $t_dosen['alamat']; ?></textarea>
											</div>
											<div class="form-group">
												<label>Tempat Lahir</label>
												<input type="text" name="tmp_lhr_dosen" class="form-control" value="<?= $t_dosen['tmp_lhr_dosen']; ?>">
											</div>
											<div class="form-group">
												<label>Tanggal Lahir</label>
												<input type="date" name="tgl_lhr_dosen" class="form-control" value="<?= $t_dosen['tgl_lhr_dosen']; ?>">
											</div>
										</div>
										<div class="mt-3">
											<button class="btn" type="submit" name="update">
												Update
											</button>
											<button class="btn" type="button" data-bs-dismiss="offcanvas">
												Tutup
											</button>
										</div>
									</div>
								</form>
							</div>
						</td>
					</tr>
					<?php
				}
			}else{
				?>
				<tr>
					<td style="padding: 10pt;" colspan="4">
						<center><br><br><p>Data Tidak ada !!!</p></center>
					</td>
				</tr>
			<?php } ?>
		</tbody>
	</table>
</body>
</html>