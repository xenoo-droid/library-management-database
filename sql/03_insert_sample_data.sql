-- =====================================================
-- 03_insert_sample_data.sql
-- Mengisi data contoh untuk semua tabel
-- Jalankan setelah 02_create_tables.sql
-- Catatan: data member dibuat dummy agar aman untuk GitHub
-- =====================================================

USE perpustakaan;

INSERT INTO kategori_buku (nama_kategori) VALUES
('Sains & Teknologi'),
('Fiksi & Sastra'),
('Sejarah & Budaya'),
('Komik & Novel');

INSERT INTO buku (judul, pengarang, penerbit, tahun_terbit, id_kategori_buku) VALUES
('Pengenalan Python dan Data Science', 'Prof. Dr. Supardi', 'TechPress', 2023, 1),
('Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 2),
('Laut Bercerita', 'Leila S. Chudori', 'Kepustakaan Populer Gramedia', 2017, 2),
('Sejarah Nusantara yang Disembunyikan', 'Ahmad Mansur', 'Pustaka Utama', 2019, 3);

INSERT INTO cabang (nama_cabang, alamat) VALUES
('Perpustakaan Pusat', 'Jl. Contoh Pusat No. 10, Surabaya'),
('Perpustakaan Cabang Selatan', 'Jl. Contoh Selatan No. 2, Surabaya'),
('Perpustakaan Cabang Timur', 'Jl. Contoh Timur No. 4, Surabaya'),
('Perpustakaan Cabang Barat', 'Jl. Contoh Barat No. 13, Surabaya');

INSERT INTO eksemplar (id_buku, status) VALUES
(1, 'Tersedia'),
(1, 'Dipinjam'),
(2, 'Tersedia'),
(3, 'Dipinjam');

INSERT INTO cabang_buku (id_cabang, id_eksemplar, id_buku) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 2),
(3, 4, 3);

INSERT INTO rak (kode_rak, nomor_rak, lokasi_rak) VALUES
('R-TEK-01', '01', 'Lantai 1 - Sayap Kanan'),
('R-FIK-02', '02', 'Lantai 2 - Sayap Kiri'),
('R-KOM-01', '03', 'Lantai 2 - Sayap Kanan'),
('R-SEJ-03', '04', 'Lantai 1 - Ruang Tengah');

INSERT INTO rak_penempatan_buku (kode_rak, id_eksemplar) VALUES
('R-TEK-01', 1),
('R-TEK-01', 2),
('R-FIK-02', 3),
('R-FIK-02', 4);

INSERT INTO member (nama, no_hp, email, status_akun, total_buku_dipinjam, alamat) VALUES
('Member 001', '080000000001', 'member001@example.com', 'Aktif', 1, 'Alamat Dummy 001'),
('Member 002', '080000000002', 'member002@example.com', 'Aktif', 1, 'Alamat Dummy 002'),
('Member 003', '080000000003', 'member003@example.com', 'Aktif', 0, 'Alamat Dummy 003'),
('Member 004', '080000000004', 'member004@example.com', 'Ditangguhkan', 0, 'Alamat Dummy 004');

INSERT INTO petugas (nama) VALUES
('Petugas 001'),
('Petugas 002'),
('Petugas 003'),
('Petugas 004');

INSERT INTO peminjaman (id_member, id_petugas, tanggal_pinjam, jatuh_tempo, tanggal_kembali, status, id_eksemplar) VALUES
(1, 1, '2026-06-10', '2026-06-17', NULL, 'Dipinjam', 2),
(2, 2, '2026-06-12', '2026-06-19', NULL, 'Dipinjam', 4),
(3, 4, '2026-05-20', '2026-05-27', '2026-05-31', 'Kembali', 1),
(4, 2, '2026-05-01', '2026-05-08', '2026-05-13', 'Kembali', 3);

INSERT INTO denda (id_pinjam, jenis_pelanggaran, jumlah_denda, status_denda) VALUES
(1, 'Keterlambatan 2 Hari', 10000.00, 'Belum Dibayar'),
(3, 'Keterlambatan 4 Hari', 20000.00, 'Sudah Dibayar'),
(4, 'Keterlambatan 5 Hari', 25000.00, 'Belum Dibayar'),
(4, 'Kerusakan Ringan', 10000.00, 'Belum Dibayar');
