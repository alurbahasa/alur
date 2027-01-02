# Changelog

Semua perubahan penting pada proyek ini dicatat di sini.

Format mengikuti [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
dan proyek ini menggunakan [Semantic Versioning](https://semver.org/lang/id/).

Isi tiap versi diringkas; heading semua versi tetap ada karena dipakai workflow rilis.
## [Unreleased]

### Added

- `alur-lsp`: server bahasa (stdio) dengan diagnostik saat berkas dibuka, diubah (isi belum disimpan), dan disimpan.
- `ekspor buram rekaman`: medan dan konstruksi hanya untuk modul pemilik (`T0041`).
- `konsol.baca_tepat`: membaca tepat `n` byte (paling banyak 16 MiB).
- `alur-format` tanpa berkas atau `-`: stdin ke stdout; `--` mengakhiri opsi.
- `alur format` tanpa berkas: semua berkas paket terdekat.

### Changed

- `.alp` versi antarmuka 5; `.alp` lama wajib dibuat ulang.
- Pemformat menjadi biner `alur-format` di sebelah `alur`, dengan `--bantuan` dan `--versi`; `alur format` menjalankannya.
- Argumen wajib kurang: diagnostik diikuti baris pemakaian dan saran `--bantuan`.
- Bantuan `alur` tanpa baris versi; gunakan `--versi`.

### Fixed

- `alur uji` menanam `[aplikasi] manifes_windows` dan `ikon` ke program uji, sama seperti `alur bangun` (#440).
- `utas` mengekspor tipe `Utas`, sehingga pegangan utas dapat disimpan di rekaman (#436).

## [0.1.0-rc.6] - 2027-01-02

### Added

- DLL Windows: `alur bangun --jenis dll` dan atribut `ekspor_sistem`.
- `--format-galat json`: diagnostik satu objek JSON per baris.
- `--format-galat sarif`: satu log SARIF 2.1.0.
- `proses.jalankan_tangkap_gabung`: stdout dan stderr anak ditangkap bersama (#422).
- `alamat_sistem` menerima `luar fungsi` dengan jumlah parameter bebas, termasuk pecahan.
- Tipe `luar fungsi` dan `fungsi_dari_penunjuk<F>`: memanggil penunjuk fungsi berkonvensi OS, misalnya metode COM (#413).
- Paket pengguna boleh memakai bawaan penunjuk di blok `tidak_aman` (#387).
- Galat `T0038`: fungsi `luar` di paket pengguna wajib dipakai di blok `tidak_aman`.
- `alur bangun --subsistem jendela`: program Windows tanpa jendela konsol (#388).
- `alur.paket` `[aplikasi] manifes_windows`: manifes aplikasi tertanam di PE (#400).
- `alur.paket` `[aplikasi] ikon`: ikon `.ico` tertanam di PE (#424).
- Paket pengguna boleh mendaftarkan `luar fungsi` sebagai callback lewat `alamat_sistem` di blok
  `tidak_aman` (#386).

### Removed

- Deklarasi `handle`; pakai tipe baru (`jenis Nama = bulat`).

### Fixed

- Perkalian pecahan dengan konstanta (misalnya `x * 2.0`) tidak lagi menggagalkan build `rilis` (#416).
- Escape tak dikenal dalam teks dan karakter ditolak (`L0003`); `\r` ditambahkan (#405).
- Konversi `modul.T(x)` ke tipe baru modul lain tidak lagi ditolak `T0003` (#408).
- `alur vendor` ikut menyalin dependensi pustaka; bila gagal memeriksa, tidak ada salinan setengah jadi.
- Pernyataan di tingkat modul kini galat `N0009`, tidak lagi diabaikan diam-diam (#391).
- Isi blok `tidak_aman` kini ikut diturunkan ke kode.

## [0.1.0-rc.5] - 2026-12-31

### Changed

- Atribut `sebaris` dan `jangan_sebaris` kini memengaruhi inline pada profil `rilis`.

### Added

- Fungsi `luar` di Windows menerima dan mengembalikan `tata_c rekaman`.
- Galat `T0037` untuk tipe yang tidak dapat melintasi `luar`.

### Fixed

- Penunjuk yang sama tidak lagi boleh diteruskan dua kali dalam satu panggilan bila salah satunya ditulisi (`K0009`).
- Medan penunjuk yang sama (`dua(w.p, w.p)`) juga ditolak bila ditulisi (`K0009`).
- Salinan medan penunjuk (`var q = r.p`) diperiksa setara tempat sumbernya (`K0009`).

## [0.1.0-rc.4] - 2026-12-31

### Changed

- Program profil `rilis` lebih cepat: cek, perhitungan, dan pemuatan memori berulang dibuang.

### Added

- Pustaka `jalur`: fungsi `baku`.

### Fixed

- Windows: jalur ber-`\` pada argumen kini diterima (sebelumnya `M0001`).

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

