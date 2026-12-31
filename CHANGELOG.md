# Changelog

Semua perubahan penting pada proyek ini dicatat di sini.

Format mengikuti [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
dan proyek ini menggunakan [Semantic Versioning](https://semver.org/lang/id/).

Isi tiap versi diringkas; heading semua versi tetap ada karena dipakai workflow rilis.
## [Unreleased]

### Changed

- Profil `rilis` membuang cek limpah `a + 1` dan `b - 1` yang terbukti aman dari `a < b`.
- Profil `rilis` memakai nilai medan lokal langsung, tanpa lewat memori.
- Profil `rilis` tidak menghitung ulang operasi yang hasilnya sudah ada.
- Profil `rilis` menghitung operasi tetap di luar loop.
- Profil `rilis` mengganti perkalian dengan pangkat dua menjadi geser.
- Profil `rilis` tidak memuat ulang nilai memori yang belum berubah, juga lintas cabang dan loop.

### Added

- Pustaka `jalur`: fungsi `baku`.

### Fixed

- Windows: jalur ber-`\` pada argumen diterima (sebelumnya `M0001`).

## [0.1.0-rc.3] - 2026-12-31

### Changed

- Program profil `rilis` lebih cepat dan lebih kecil.
- Peta, set, daftar, teks, dan alokasi memori di Linux lebih cepat.
- `data_irisan` menerima irisan `[]T` apa pun; bawaan baru `salin_memori`.

### Fixed

- Kompilator tidak lagi panik di profil `rilis` pada `selama benar` dengan `hentikan`.
- Pustaka `jalur` mengenali akar drive dan jalur jaringan di Windows.

## [0.1.0-rc.2] - 2026-12-30

### Removed

- Bawaan `tulis`; keluaran memakai pustaka `konsol`.

## [0.1.0-rc.1] - 2026-12-30

### Added

- Perintah `alur`, kompilator Windows dan Linux x86-64, sistem paket `.alp`, dan pustaka standar.

## [0.0.0] - 2026-10-07

- Bismillah.

