-- =====================================================
-- 04_case_study_queries.sql
-- Query studi kasus tugas besar
-- Jalankan setelah 03_insert_sample_data.sql
-- =====================================================

USE perpustakaan;

-- Studi Kasus 1
-- Menampilkan buku yang sedang dipinjam
SELECT
    p.id_pinjam,
    m.nama AS nama_member,
    b.judul AS judul_buku,
    e.id_eksemplar,
    p.tanggal_pinjam,
    p.jatuh_tempo,
    p.status
FROM peminjaman p
INNER JOIN member m
    ON p.id_member = m.id_member
INNER JOIN eksemplar e
    ON p.id_eksemplar = e.id_eksemplar
INNER JOIN buku b
    ON e.id_buku = b.id_buku
WHERE p.status = 'Dipinjam'
  AND e.status = 'Dipinjam';

-- Studi Kasus 2
-- Menampilkan member dengan total nominal denda terbesar
SELECT
    m.id_member,
    m.nama AS nama_member,
    COUNT(d.id_denda) AS jumlah_denda,
    SUM(d.jumlah_denda) AS total_denda
FROM member m
INNER JOIN peminjaman p
    ON m.id_member = p.id_member
INNER JOIN denda d
    ON p.id_pinjam = d.id_pinjam
GROUP BY m.id_member, m.nama
ORDER BY total_denda DESC, jumlah_denda DESC
LIMIT 1;
