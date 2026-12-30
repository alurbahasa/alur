# Changelog

Semua perubahan penting pada proyek ini dicatat di sini.

Format mengikuti [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
dan proyek ini menggunakan [Semantic Versioning](https://semver.org/lang/id/).

Isi tiap versi diringkas; heading semua versi tetap ada karena dipakai workflow rilis.
## [Unreleased]

### Fixed

- Pustaka jalur mengenali akar drive dan jalur jaringan di Windows.

### Changed

- Program profil `rilis` tidak lagi memeriksa batas indeks yang pasti aman dari nilainya.
- Program profil `rilis` tidak lagi mengulang pemeriksaan limpah dan batas yang sudah lolos.
- Alokasi memori di Linux lebih cepat karena memori dipakai ulang.
- Sebagian perulangan pada program profil `rilis` lebih cepat karena urutan blok kode diperbaiki.
- Program profil `rilis` sedikit lebih cepat karena blok kode digabung.
- Peta dan set lebih cepat.
- Program profil `rilis` tidak lagi menyalin data yang hanya dibaca pada sebagian fungsi.
- Program profil `rilis` lebih cepat karena salinan antar-register berkurang.
- Program profil `rilis` yang besar sedikit lebih kecil karena salinan register yang tidak berguna dibuang.
- Geser dengan jumlah tetap tidak lagi memakai register tambahan.
- Program hasil kompilasi lebih kecil karena akses data berjarak tetap dihitung dalam satu instruksi.
- Program profil `rilis` tidak lagi menambah atau mengurangi dengan nol.
- Program profil `rilis` memanggil lebih sedikit fungsi kecil karena lebih banyak yang disisipkan.
- Fungsi kecil yang bercabang kini juga disisipkan di profil `rilis`.
- Pembagian dan sisa bagi dengan bilangan tetap lebih cepat.
- Perkalian dengan bilangan tetap tidak lagi memakai register tambahan.
- Pembesaran daftar dan penulisan teks lebih cepat karena disalin per blok.
- `data_irisan` menerima irisan `[]T` apa pun; bawaan baru `salin_memori`.

### Fixed

- Kompilator tidak lagi panik di profil `rilis` pada perulangan `selama benar` dengan `hentikan`.

## [0.1.0-rc.2] - 2026-12-30

### Removed

- Bawaan `tulis`; keluaran memakai pustaka `konsol`.

## [0.1.0-rc.1] - 2026-12-30

### Added

- Perintah `alur`: `periksa`, `cetak`, `bangun`, `paket`, `kunci`, `vendor`, `uji`, `format`, dan `jelaskan`, dengan bantuan per perintah.
- Kompilator: biner `windows-x86_64` (PE32+) dan `linux-x86_64` (ELF statik) berprofil debug dan `rilis`, dengan opsi `--pustaka-standar` dan `--beku`.
- Bahasa: rekaman, `jenis` dan `cocokkan`, generik, pemeriksaan milik dan pinjaman, `T!G`, `angka`, `tetap`, panggilan `luar`, operasi atomik.
- Paket: modul `.alp`, `alur.paket`, `alur.kunci`, dan pustaka standar tanpa teks sumber.
- Pustaka standar untuk Windows dan Linux x86-64.
- Manifes paket menerima versi pra-rilis SemVer (`x.y.z-pra`).
- Dokumen `docs/tata-bahasa.md` dan `docs/kode-galat.md`.
- `make tolok` dan arsip rilis `windows-x86_64` serta `linux-x86_64` beserta `.sha256`.

### Fixed

- `jenis` dari modul lain dapat dipakai lewat `modul.Jenis.Varian`, termasuk di `cocokkan`.
- Literal `taktanda64` di atas batas `bulat` dapat dibangun.
- `panjang` dan indeks dapat dipakai langsung atas hasil panggilan bertipe irisan atau `teks`.
- Medan dapat dibaca langsung atas rekaman hasil panggilan yang tidak memuat milik.
- Pembangunan program besar jauh lebih cepat: pemilihan instruksi bekerja per fungsi.
- `pastikan` berpesan yang gagal mencetak pesannya, tidak lagi crash.

## [0.0.0] - 2026-10-07

- Bismillah.

