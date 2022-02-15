<?php
include"../config/koneksi.php";
if(isset($_POST["query"]))
{
	$search = mysqli_real_escape_string($koneksi, $_POST["query"]);
	$jurusan = "SELECT * FROM prodi INNER JOIN dosen ON prodi.ketua_prodi=dosen.nip
	WHERE kode_prodi LIKE '%".$search."%' OR nama_prodi LIKE '%".$search."%' OR jenjang LIKE '%".$search."%' ";
}else{
	$jurusan = "SELECT * FROM prodi INNER JOIN dosen ON prodi.ketua_prodi=dosen.nip ORDER BY nama_prodi ASC";
}
?>
<!DOCTYPE html>
<html>
<head>
	<title></title>
</head>
<body>
	<?php
	$result = mysqli_query($koneksi, $jurusan);
	if(mysqli_num_rows($result) > 0)
	{
		?>
		<table class="table table-vcenter card-table">
			<thead>
				<tr>
					<th>NO</th>
					<th>KODE JURUSAN/PRODI</th>
					<th>NAMA JURUSAN/PRODI</th>
					<th>KOORDINATOR JURUSAN/PRODI</th>
					<th>JENJANG</th>
					<th>AKREDITASI</th>
					<th>OPSI</th>
				</tr>
			</thead>
			<tbody>
				<?php
				$no=1;
				while($t_jurusan = mysqli_fetch_array($result))
				{
					$kode_jurusan=$t_jurusan['kode_prodi'];
					?>
					<tr>
						<td><?= $no++; ?>.</td>
						<td><?= $t_jurusan['kode_prodi']; ?></td>
						<td style="text-transform: capitalize;"><?= $t_jurusan['nama_prodi']; ?></td>
						<td>
							<?= $t_jurusan['nama_dosen']; ?>
						</td>
						<td>
							<?= $t_jurusan['jenjang']; ?>
						</td>
						<td>
							<?= $t_jurusan['akreditasi']; ?>
						</td>
						<td>  
							<a href="#" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#modal-danger<?= $t_jurusan['kode_prodi']; ?>">Hapus</a>
							<!-- hapus data -->
							<div class="modal modal-blur fade" id="modal-danger<?= $t_jurusan['kode_prodi']; ?>" tabindex="-1" role="dialog" aria-hidden="true">
								<div class="modal-dialog modal-sm modal-dialog-centered" role="document">
									<div class="modal-content">
										<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
										<div class="modal-status bg-danger"></div>
										<div class="modal-body text-center py-4">
											<!-- Download SVG icon from http://tabler-icons.io/i/alert-triangle -->
											<svg xmlns="http://www.w3.org/2000/svg" class="icon mb-2 text-danger icon-lg" width="24" height="24" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" fill="none" stroke-linecap="round" stroke-linejoin="round"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M12 9v2m0 4v.01" /><path d="M5 19h14a2 2 0 0 0 1.84 -2.75l-7.1 -12.25a2 2 0 0 0 -3.5 0l-7.1 12.25a2 2 0 0 0 1.75 2.75" /></svg>
											<h3>Ingin hapus data <?= $t_jurusan['jenis']; ?> ?</h3>
											<div class="text-muted"><?= $t_jurusan['nama_prodi']; ?></div>
										</div>
										<div class="modal-footer">
											<div class="w-100">
												<div class="row">
													<div class="col"><a href="#" class="btn btn-white w-100" data-bs-dismiss="modal">
														Tidak
													</a></div>
													<div class="col"><a href="jurusan?aksi=hapus&kode_prodi=<?= $t_jurusan['kode_prodi']; ?>" class="btn btn-danger w-100">
														Hapus
													</a></div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
							<!-- edit data -->
							<a class="btn btn-warning" data-bs-toggle="offcanvas" href="#offcanvasEnd<?= $t_jurusan['kode_prodi']; ?>" role="button" aria-controls="offcanvasEnd">
								Edit
							</a>
							<div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasEnd<?= $t_jurusan['kode_prodi']; ?>" aria-labelledby="offcanvasEndLabel">
								<form action="" method="post">
									<div class="offcanvas-header">
										<h2 class="offcanvas-title" id="offcanvasEndLabel">Edit data Jurusan/Prodi</h2>
										<button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
									</div>
									<div class="offcanvas-body">
										<div>
											<div class="mb-3">
												<label>Kode Jurusan/Prodi</label> 
												<input type="hidden" name="kode_prodi" value="<?= $t_jurusan['kode_prodi']; ?>">
												<input type="text" name="kode_prodi" readonly="readonly" value="<?= $t_jurusan['kode_prodi']; ?>" class="form-control" required="require">
											</div>
											<div class="mb-3">
												<label>Nama Jurusan/Prodi</label> 
												<textarea class="form-control" name="nama_prodi" required="required"><?= $t_jurusan['nama_prodi']; ?></textarea>
											</div>
											<div class="mb-3">
												<label>KOORDINATOR JURUSAN/PRODI</label>
												<select name="ketua_prodi" class="form-control">
													<?php
													$query_dosen="SELECT * FROM dosen";
													$sql_dosen=mysqli_query($koneksi, $query_dosen);
													while ($data_dosen=mysqli_fetch_array($sql_dosen)) {
														?>
														<option value="<?= $data_dosen['nip'] ?>" <?= ($data_dosen['nama_dosen'] == $t_jurusan['nama_dosen'])? "selected": "" ?>> 
															<?= $data_dosen['nama_dosen']?>
														</option>
														<?php											
													}
													?>      
												</select>
											</div>
											<div class="mb-3">
												<label>JENJANG</label>
												<select name="jenjang" class="form-control">
													<option value="D3" <?= ('D3' == $t_jurusan['jenjang'])? "selected": "" ?>> 
														<?= 'D3' ?>
													</option>   
													<option value="S1" <?= ('S1' == $t_jurusan['jenjang'])? "selected": "" ?>> 
														<?= 'S1' ?>
													</option>  
													<option value="S2" <?= ('S2' == $t_jurusan['jenjang'])? "selected": "" ?>> 
														<?= 'S2' ?>
													</option> 
													<option value="S3" <?= ('S3' == $t_jurusan['jenjang'])? "selected": "" ?>> 
														<?= 'S3' ?>
													</option>  
												</select>
											</div>
											<div class="mb-3">
												<label>AKREDITASI</label>
												<select name="akreditasi" class="form-control">
													<option value="A" <?= ('A' == $t_jurusan['akreditasi'])? "selected": "" ?>> 
														<?= 'A' ?>
													</option>   
													<option value="B" <?= ('B' == $t_jurusan['akreditasi'])? "selected": "" ?>> 
														<?= 'B' ?>
													</option>  
													<option value="C" <?= ('C' == $t_jurusan['akreditasi'])? "selected": "" ?>> 
														<?= 'C' ?>
													</option>
												</select>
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
						<center><br><br><p>Data belum ada !!!</p></center>
					</td>
				</tr>
			<?php } ?>
		</tbody>
	</table>
</body>
</html>