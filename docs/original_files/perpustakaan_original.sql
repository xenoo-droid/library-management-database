CREATE DATABASE perpustakan;
USE perpustakan;

CREATE TABLE kategori_buku (
    id_kategori_buku INT AUTO_INCREMENT,
    nama_kategori VARCHAR(100),
    PRIMARY KEY (id_kategori_buku)
);

INSERT INTO kategori_buku(nama_kategori)
	VALUES 
('Sains & Tegnologi'),
('Fiksi & Sastra'),
('Sejarah & Budaya'),
('Komik & Novel');


CREATE TABLE buku (
    id_buku INT AUTO_INCREMENT,
    judul VARCHAR(200),
    pengarang VARCHAR(100),
    penerbit VARCHAR(100),
    tahun_terbit INT,
    id_kategori_buku INT,
    PRIMARY KEY (id_buku),
    FOREIGN KEY (id_kategori_buku) REFERENCES kategori_buku(id_kategori_buku)
);

INSERT INTO buku(judul, pengarang, penerbit, tahun_terbit, id_kategori_buku)
	VALUES
('Pengenalan Python dan Data Science', 'Prof. Dr. Supardi', 'TechPress', 2023, 1),
('Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 2),
('Laut Bercerita', 'Leila S', 'Leila S', 2020, 4),
('Sejarah Nusantara yang Disembunyikan', 'Ahmad Mansur', 'Pustaka Utama', 2019, 3);


CREATE TABLE cabang (
    id_cabang INT AUTO_INCREMENT,
    nama_cabang VARCHAR(100),
    alamat VARCHAR(255),
    PRIMARY KEY (id_cabang)
);

INSERT INTO cabang(nama_cabang, alamat)
	VALUES
('Perpustakaan Telkom Pusat', 'Jl. in aja dulu No. 10, Surabaya'),
('Perpustakaan Cabang Telkom Surabaya', 'Jl. Ketintang. No. 2, Surabaya'),
('Perpustakaan Oplib', 'Jl. Wonokromo No. 4, Surabaya'),
('Perpustakaan Ketintang', 'Jl. Ketintang Baru No. 13, Surabaya');


CREATE TABLE eksemplar (
    id_eksemplar INT AUTO_INCREMENT,
    id_buku INT,
    status VARCHAR(50),
    PRIMARY KEY (id_eksemplar),
    FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

INSERT INTO eksemplar (id_buku, status) 
	VALUES 
(1, 'Tersedia'), 
(1, 'Dipinjam'), 
(2, 'Tersedia'),
(3, 'Dipinjam');


CREATE TABLE cabang_buku (
    id_cabang_buku INT AUTO_INCREMENT,
    id_cabang INT,
    id_eksemplar INT,
    id_buku INT,
    PRIMARY KEY (id_cabang_buku),
    FOREIGN KEY (id_cabang) REFERENCES cabang(id_cabang),
    FOREIGN KEY (id_eksemplar) REFERENCES eksemplar(id_eksemplar),
    FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

INSERT INTO cabang_buku (id_cabang, id_eksemplar, id_buku) 
	VALUES 
(1, 1, 1),
(1, 2, 1), 
(2, 3, 2), 
(3, 4, 3);


CREATE TABLE rak (
    kode_rak VARCHAR(20),
    nomor_rak VARCHAR(20),
    lokasi_rak VARCHAR(100),
    PRIMARY KEY (kode_rak)
);

INSERT INTO rak(kode_rak, nomor_rak, lokasi_rak)
	VALUES
('R-TEK-01', '01', 'Lantai 1 - Sayap Kanan'),
('R-FIK-02', '02', 'Lantai 2 - Sayap Kiri'),
('R-BIL-01', '03', 'Lantai 2 - Sayap Kanan'),
('R-SEJ-03', '03', 'Lantai 1 - Ruang Tengah');


CREATE TABLE rak_penempatan_buku (
    kode_rak VARCHAR(20),
    id_eksemplar INT,
    PRIMARY KEY (kode_rak, id_eksemplar),
    FOREIGN KEY (kode_rak) REFERENCES rak(kode_rak),
    FOREIGN KEY (id_eksemplar) REFERENCES eksemplar(id_eksemplar)
);

INSERT INTO rak_penempatan_buku (kode_rak, id_eksemplar)
	VALUES
('R-TEK-01', 1),
('R-TEK-01', 2),
('R-FIK-02', 3),
('R-FIK-02', 4);

SELECT 
    rpb.kode_rak,
    r.nomor_rak,
    r.lokasi_rak,
    e.id_eksemplar,
    b.judul
FROM rak_penempatan_buku rpb
JOIN rak r ON rpb.kode_rak = r.kode_rak
JOIN eksemplar e ON rpb.id_eksemplar = e.id_eksemplar
JOIN buku b ON e.id_buku = b.id_buku;

CREATE TABLE member (
    id_member INT AUTO_INCREMENT,
    nama VARCHAR(100),
    no_hp VARCHAR(20),
    email VARCHAR(100),
    status_akun VARCHAR(50),
    total_buku_dipinjam INT,
    alamat VARCHAR(255),
    PRIMARY KEY (id_member)
);

INSERT INTO member (nama, no_hp, email, status_akun, total_buku_dipinjam, alamat) 
	VALUES 
('Filzah Ghaniyyah', '081234567890', 'filzahcakep@mail.com', 'Aktif', 0, 'Jl. Ketintang Baru No. 12, Surabaya'),
('Nabila Airlangga', '087890123456', 'Bilalucu@mail.com', 'Aktif', 0, 'Jl. Klampis No. 45, Surabaya'),
('Jung Jaeyhun', '08367890289', 'Jaegans@mail.com', 'Aktif', 2, 'Jl. Klampis No. 40, Surabaya'),
('Doni Setiawan', '085678901234', 'doni@mail.com', 'Ditangguhkan', 1, 'Jl. Sukajadi No. 88, Surabaya');


CREATE TABLE petugas (
    id_petugas INT AUTO_INCREMENT,
    nama VARCHAR(100),
    PRIMARY KEY (id_petugas)
);

INSERT INTO petugas (nama) 
	VALUES 
('Budi Santoso'),
('Siti Aminah'),
('Seno Raihan'),
('Rian Hidayat');


CREATE TABLE peminjaman (
    id_pinjam INT AUTO_INCREMENT,
    id_member INT,
    id_petugas INT,
    tanggal_pinjam DATE,
    jatuh_tempo DATE,
    tanggal_kembali DATE,
    status VARCHAR(50),
    id_eksemplar INT,
    PRIMARY KEY (id_pinjam),
    FOREIGN KEY (id_member) REFERENCES member(id_member),
    FOREIGN KEY (id_petugas) REFERENCES petugas(id_petugas),
    FOREIGN KEY (id_eksemplar) REFERENCES eksemplar(id_eksemplar)
);

INSERT INTO peminjaman (id_member, id_petugas, tanggal_pinjam, jatuh_tempo, tanggal_kembali, status, id_eksemplar) 
	VALUES 
(1, 1, '2026-06-10', '2026-06-17', NULL, 'Dipinjam', 2),
(1, 2, '2026-06-09', '2026-06-18', NULL, 'Dipinjam', 3),
(3, 4, '2026-06-05', '2026-05-31', '2026-05-30', 'Kembali', 1),
(3, 2, '2026-05-01', '2026-05-08', '2026-05-12', 'Kembali', 4);


CREATE TABLE denda (
    id_denda INT AUTO_INCREMENT,
    id_pinjam INT,
    jenis_pelanggaran VARCHAR(100),
    jumlah_denda DECIMAL(10,2),
    status_denda VARCHAR(50),
    PRIMARY KEY (id_denda),
    FOREIGN KEY (id_pinjam) REFERENCES peminjaman(id_pinjam)
);

INSERT INTO denda (id_pinjam, jenis_pelanggaran, jumlah_denda, status_denda) 
	VALUES 
(2, 'Keterlambatan 4 Hari', 20000.00, 'Belum Dibayar'),
(3, 'Keterlambatan 5 Hari', 25000.00, 'Belum Dibayar'),
(2, 'Keterlambatan 4 Hari', 20000.00, 'Sudah Dibayar'),
(1, 'Keterlambatan 9 Hari', 45000.00, 'Belum Dibayar');


-- Studi Kasus 1
-- Buku yang sedang dipinjam
SELECT 
	peminjaman.id_pinjam,
    member.nama AS nama_member,
    buku.judul AS judul_buku,
    eksemplar.id_eksemplar,
    peminjaman.tanggal_pinjam,
    peminjaman.jatuh_tempo,
    peminjaman.status
FROM peminjaman
INNER JOIN member
	ON peminjaman.id_member = member.id_member
INNER JOIN eksemplar
	ON peminjaman.id_eksemplar = eksemplar.id_eksemplar
INNER JOIN buku
	 ON eksemplar.id_buku = buku.id_buku
WHERE peminjaman.status = 'Dipinjam';

-- Studi Kasus 2
-- Member dengan denda terbanyak
SELECT 
	member.id_member,
    member.nama AS nama_member,
    COUNT(denda.id_denda) AS jumlah_denda,
    SUM(denda.jumlah_denda) AS total_denda
FROM member
INNER JOIN peminjaman
	ON member.id_member = peminjaman.id_member
INNER JOIN denda
	ON peminjaman.id_pinjam = denda.id_pinjam
GROUP BY member.id_member, member.nama
ORDER BY total_denda DESC
	LIMIT 1;
    