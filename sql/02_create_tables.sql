-- =====================================================
-- 02_create_tables.sql
-- Membuat struktur tabel database perpustakaan
-- Jalankan setelah 01_create_database.sql
-- =====================================================

USE perpustakaan;

CREATE TABLE kategori_buku (
    id_kategori_buku INT AUTO_INCREMENT,
    nama_kategori VARCHAR(100),
    PRIMARY KEY (id_kategori_buku)
);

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

CREATE TABLE cabang (
    id_cabang INT AUTO_INCREMENT,
    nama_cabang VARCHAR(100),
    alamat VARCHAR(255),
    PRIMARY KEY (id_cabang)
);

CREATE TABLE eksemplar (
    id_eksemplar INT AUTO_INCREMENT,
    id_buku INT,
    status VARCHAR(50),
    PRIMARY KEY (id_eksemplar),
    FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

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

CREATE TABLE rak (
    kode_rak VARCHAR(20),
    nomor_rak VARCHAR(20),
    lokasi_rak VARCHAR(100),
    PRIMARY KEY (kode_rak)
);

CREATE TABLE rak_penempatan_buku (
    kode_rak VARCHAR(20),
    id_eksemplar INT,
    PRIMARY KEY (kode_rak, id_eksemplar),
    FOREIGN KEY (kode_rak) REFERENCES rak(kode_rak),
    FOREIGN KEY (id_eksemplar) REFERENCES eksemplar(id_eksemplar)
);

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

CREATE TABLE petugas (
    id_petugas INT AUTO_INCREMENT,
    nama VARCHAR(100),
    PRIMARY KEY (id_petugas)
);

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

CREATE TABLE denda (
    id_denda INT AUTO_INCREMENT,
    id_pinjam INT,
    jenis_pelanggaran VARCHAR(100),
    jumlah_denda DECIMAL(10,2),
    status_denda VARCHAR(50),
    PRIMARY KEY (id_denda),
    FOREIGN KEY (id_pinjam) REFERENCES peminjaman(id_pinjam)
);
