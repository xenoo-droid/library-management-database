# Library Management Database System

Project ini merupakan implementasi ERD ke dalam basis data MySQL untuk studi kasus sistem perpustakaan.

Project ini dibuat sebagai bagian dari tugas besar mata kuliah **Perancangan dan Implementasi Basis Data**. Versi di repository ini sudah dirapikan agar layak ditampilkan sebagai portofolio GitHub.

## Studi Kasus

Sistem database ini digunakan untuk mengelola:

- Data kategori buku
- Data buku
- Data eksemplar buku
- Data cabang perpustakaan
- Data rak dan penempatan buku
- Data member
- Data petugas
- Data peminjaman
- Data denda

## ERD

Preview ERD tersedia dalam format PNG:

![ERD Perpustakaan](docs/erd/perpustakaan_erd.png)

File ERD asli dari MySQL Workbench juga disimpan di:

```text
/docs/erd/perpustakaan_erd.mwb
```

## Struktur Repository

```text
library-management-database/
├── README.md
├── .gitignore
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   └── 04_case_study_queries.sql
└── docs/
    ├── erd/
    │   ├── perpustakaan_erd.mwb
    │   ├── perpustakaan_erd.png
    │   └── perpustakaan_erd.dot
    ├── original_files/
    │   └── perpustakaan_original.sql
    └── query_output_screenshots/
```

## Teknologi

- MySQL
- MySQL Workbench
- SQL DDL
- SQL DML
- ERD

## Cara Menjalankan

1. Buka MySQL Workbench.
2. Jalankan file berikut secara berurutan:

```text
sql/01_create_database.sql
sql/02_create_tables.sql
sql/03_insert_sample_data.sql
sql/04_case_study_queries.sql
```

3. Pastikan database yang digunakan adalah:

```sql
USE perpustakaan;
```

## Query Studi Kasus

### 1. Buku yang sedang dipinjam

Query ini menampilkan data peminjaman yang masih aktif, termasuk nama member, judul buku, eksemplar, tanggal pinjam, dan jatuh tempo.

### 2. Member dengan denda terbanyak

Query ini menampilkan member dengan total nominal denda terbesar berdasarkan data pada tabel `denda` dan `peminjaman`.

## Catatan Data

Data member di file `03_insert_sample_data.sql` menggunakan data dummy agar aman untuk repository publik.

## Author Note

Project ini berasal dari tugas besar berkelompok. Repository ini difokuskan pada dokumentasi implementasi database, struktur SQL, ERD, dan query studi kasus.
