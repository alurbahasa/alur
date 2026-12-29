# Changelog

Semua perubahan penting pada proyek ini dicatat di sini.

Format mengikuti [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
dan proyek ini menggunakan [Semantic Versioning](https://semver.org/lang/id/).

Isi tiap versi diringkas; heading semua versi tetap ada karena dipakai workflow rilis.
## [Unreleased]

### Added
- Kompilator: `atomik_muat`, `atomik_simpan`, `atomik_tukar`, `atomik_banding_tukar`, dan `atomik_tambah` dapat dibangun.
- Kompilator: `ukuran<T>()` dan `selaras<T>()` dapat dibangun.
- Kompilator: `alamat_sistem(f)` diturunkan; di Windows lewat pembungkus Win64.
- Kompilator: `tetap` berisi larik skalar (data baca-saja; belum dapat diekspor).
- Kompilator: program dapat memakai fungsi generik dari modul `.alp` dependensi.
- Kompilator: `alur paket` menerima fungsi `sebaris`.
- Kompilator: perintah `alur vendor <folder> <berkas>` (`M0023`).
- Kompilator: `alur.kunci` diverifikasi saat `periksa`, `cetak`, `bangun`, dan `paket` (`M0019` sampai `M0021`); opsi `--beku`.

### Fixed

- Kompilator: `alur paket` tidak lagi panik saat mengekstrak modul generik (`indeks di luar batas`).
- Kompilator: `.alp` pustaka standar tidak lagi ditolak saat ditaut.
- Kompilator: folder `--pustaka-standar` berisi `.alp` kini dapat dipakai membangun program.

- Kompilator: `alur paket` tidak lagi menolak fungsi milik modul pustaka standar maupun panggilan `luar`-nya (`M0030`).
- Kompilator: memeriksa atau memaketkan folder pustaka standar tidak lagi memberi `M0002`.
- Kompilator: `kembalikan f()` bertipe `T!G` yang sama dengan hasil fungsi diterima.
- Kompilator: `tambah_limpah`, `kurang_limpah`, dan `kali_limpah` dapat dibangun, sehingga `bilangan.aman` bisa dipakai.

### Changed
- Pustaka: `peta.ukuran` dan `set.ukuran` menjadi `panjang`; `arena.ulang` menjadi `kosongkan`.
- Kompilator: operan konstan disandikan langsung di instruksi.
- Profil rilis: perkalian dengan 1 dihapus.
- Kompilator: `ANTARMUKA` `.alp` versi 3 (parameter tipe, `terjangkau`, instansi generik); berkas versi lama wajib dibuat ulang.
- Pustaka: `teks.pembangun.tambah` menyalin sekali jalan; `daftar.perpanjang` baru.
- Rilis: pustaka standar dibagikan sebagai `.alp`, tanpa teks sumber.

### Added
- Workflow rilis dan `make kemas`: arsip `windows-x86_64` beserta `.sha256`.

- Kompilator: perbandingan bulat yang hanya dicabangkan menjadi satu cmp dan lompat.
- Kompilator: aritmetika bercek limpah dihitung sekali, tidak lagi diulang di jalur aman.
- Kompilator: profil `rilis` melipat perbandingan dan cabang konstan serta membuang kode mati; fungsi kecil satu blok disisipkan.
- Kompilator: `tambah_bungkus`, `kurang_bungkus`, dan `kali_bungkus` dapat dibangun.
- Tolok ukur `make tolok`: waktu kompilasi, waktu jalan, dan ukuran biner terhadap `gcc -O2`.
- Program `alur`: semua perintah dapat dijalankan dari satu biner (`make bangun`).
- Kompilator: `alur paket` menulis `.alp` per modul beserta `alur.paket` (`-o`, bawaan `bangun/paket`).
- Kompilator: program yang memakai modul `.alp` dependensi dapat ditaut dan dibangun.
- Kompilator: modul `.alp` di dependensi dimuat dan divalidasi (`M0029`, `M0030`).
- Kompilator: antarmuka modul `.alp` diinjeksi pada tahap Nama dan Tipe.
- Kompilator: graf modul mengenal modul `.alp` beserta impornya.
- Kompilator: pemuat berkas `.alp` beserta validasinya dan pemeriksaan identitas impor.
- Kompilator: penaut potongan `IR`; pelepas dan instansi generik menjadi milik potongan.
- Kompilator: pengode bagian `IR` `.alp` (potongan per modul) beserta pembacanya yang tervalidasi.
- Kompilator: representasi antara mencatat modul asal tiap fungsi, persiapan penautan paket `.alp`.
- Kompilator: pengode antarmuka modul `.alp`, ekstraksinya dari tahap Tipe, dan pemuatannya kembali.
- Kompilator: pengode isi `.alp` (kepala, tabel teks, dependensi).
- Kompilator: perintah `jelaskan` menguraikan satu kode galat.
- Kompilator: bantuan per perintah, termasuk `alur <perintah> --bantuan`, `-h`, `--help`.
- Kompilator: perintah `kunci` menulis `alur.kunci` untuk paket di `vendor/`.
- Kompilator: `utama(argumen: []teks)` menerima argumen baris perintah; elemen pertama nama program.
- Kompilator: opsi `--pustaka-standar`; versi pustaka standar diperiksa terhadap kompilator (`D0006`).

### Fixed

- Kompilator: `alur paket` tidak lagi menolak fungsi milik modul pustaka standar (`M0030`).

- `cetak` menerima `--profil`, sehingga IR profil rilis dapat diperiksa.
- Kompilator: nama modul pengguna tidak lagi bentrok dengan modul dalam pustaka standar (`M0002`).

### Added

- Kompilator: aritmetika bercek limpah dihitung sekali, tidak lagi diulang di jalur aman.
- Kompilator: profil `rilis` melipat perbandingan dan cabang konstan serta membuang kode mati; fungsi kecil satu blok disisipkan.
- Dokumen: indeks kode galat `docs/kode-galat.md`, diuji terhadap sumber.
- Kompilator: perintah `bangun` menulis biner `windows-x86_64` secara atomik (`D0003`, `D0004`).
- Kompilator: tahap `kodegen` dan `format` menghasilkan biner `windows-x86_64` di memori.
- Kompilator: `panik` dan `memori_jalan` selalu dimuat dari pustaka standar.
- Pustaka: rutin alokasi dan pelepasan waktu jalan (`memori_jalan`).
- Kompilator: kode mesin `alokasi` dan `lepas` memanggil rutin runtime.
- Kompilator: bawaan `alokasi` dan `bebaskan` diturunkan ke IR dengan pemeriksaan jumlah.
- Kompilator: bawaan `penunjuk_geser`, `teks_dari`, dan konversi penunjuk dengan bulat diturunkan.
- Kompilator: bawaan `irisan` dan `data_irisan` diturunkan.
- Kompilator: tipe `cacah` diturunkan, konversi di luar selang panik.
- Kompilator: `tetap` menerima `angka_bit` dan `bit_angka`.
- Kompilator: pemeriksaan `utama` dan penyusunan titik masuk program.
- Kompilator: pembantu tumpukan dan pengikatan simbol runtime.
- Pustaka: rutin panik waktu jalan dan tabel kode galat waktu jalan.

- Kompilator: urutan tahap untuk `periksa` dan `cetak` beserta kode keluar.
- Kompilator: pencarian modul dan dependensi proyek; tautan dalam paket ditolak.
- Kompilator: pengurai perintah `alur` dan teks bantuan.
- Kompilator: program berisi banyak modul diturunkan ke IR sekaligus.
- Kompilator: berkas PE32+ memuat data pelepasan tumpukan (`.pdata`, `.xdata`).
- Kompilator: berkas PE32+ memanggil fungsi `kernel32` lewat tabel impor.
- Kompilator: penulis berkas PE32+ tanpa impor; hasilnya dapat dijalankan di Windows.
- Kompilator: tata seksi PE dan penerapan relokasi `REL32`/`DIR64` (awal penulis format).
- Kompilator: fungsi aritmetika bulat satu blok menjadi kode x86-64.
- Kompilator: deklarasi fungsi `luar` berparameter skalar diturunkan ke IR.
- Kompilator: panggilan `luar` konvensi System V dan Windows x64 menjadi kode dengan simbol dan pustakanya.
- Kompilator: alokasi register linear scan dengan pemeriksa alokasi (satu blok).
- Kompilator: penyandi x86-64 dan model objek (awal pembangkit kode).
- Kompilator: kerangka pass optimasi (urutan sebagai data, pemeriksaan IR tiap pass, batas jumlah pass).
- Kompilator: indeks `p[i]` atas penunjuk `*T` berelemen skalar.
- Kompilator: `&` atas variabel dan parameter skalar.
- Kompilator: penunjuk `*T`, `.*`, medan lewat penunjuk, dan `&` atas tempat berslot.
- Kompilator: menimpa rekaman, `jenis`, medan, atau elemen milik melepas nilai lama.
- Kompilator: `tetap` skalar dan `teks` dari modul lain.
- Kompilator: `tetap` bertipe `teks`.
- Kompilator: konversi dari `angka` di dalam `tetap`; di luar rentang `I0002`.
- Kompilator: operator biner atas `angka` di dalam `tetap`.
- Kompilator: konversi `T(x)` atas bulat di dalam `tetap`.
- Kompilator: `tetap` yang merujuk maju ditolak `T0016`.
- Kompilator: konversi `angka` ke bulat; `NaN` atau di luar rentang panik 6.
- Kompilator: konversi bulat ke `angka` (instruksi IR `ke_angka`).
- Kompilator: `tetap` bertipe `angka` (literal, negasi, rujukan).
- Kompilator: `angka` diturunkan ke `f64` (literal, aritmetika, negasi, banding).
- Kompilator: `tetap` skalar dihitung saat kompilasi (`T0016`, `I0002`).
- Kompilator: `geser_kiri` dan `geser_kanan` diturunkan; jumlah geser >= lebar tipe atau negatif panik 9.
- Kompilator: `bit_dan`, `bit_atau`, `bit_xor`, `bit_tak` diturunkan (instruksi IR `dan`, `atau`, `xor`).
- Kompilator: konversi bulat `T(x)` diturunkan (instruksi IR `potong`).
- Kompilator: literal karakter diturunkan, termasuk sebagai pola `cocokkan`.
- Kompilator: `untuk` atas `teks` (per `byte`).
- Kompilator: instruksi IR `lepas`.
- Kompilator: `^T` tanpa isi milik dilepas di akhir lingkup dan `kembalikan`.
- Kompilator: `coba` (termasuk dengan `tunda`) dan `jika ... galat` diturunkan.
- Kompilator: hasil `T!G` bermuatan skalar, `kembalikan`, dan `tegas` diturunkan.
- Kompilator: `==` dan `!=` atas `teks`, serta `untuk` atas elemen agregat, diturunkan.
- Kompilator: `T!G` dengan `T` atau `G` berisi milik diturunkan dan dilepas menurut tag.
- Kompilator: `jenis` bermuatan dan pengikat `cocokkan` diturunkan.
- Kompilator: `jenis` tanpa muatan dan `cocokkan` diturunkan.
- Kompilator: irisan diturunkan (potong, indeks, `panjang`, parameter dan hasil).
- Kompilator: larik dan rekaman sebagai parameter dan hasil fungsi diturunkan.
- Kompilator: rekaman dan larik bersarang diturunkan.
- Kompilator: salin dan penugasan ulang larik dan rekaman lokal diturunkan.
- Kompilator: rekaman lokal bermedan bilangan bulat dan boolean diturunkan (buat, baca, tulis).
- Kompilator: larik lokal (bilangan bulat dan boolean) diturunkan, dengan panik bila indeks di luar batas.
- Kompilator: `/` dan `%` diturunkan; limpah, bagi nol, dan negasi limpah menjadi panik di IR.
- Kompilator: penurunan ke IR untuk bilangan bulat, boolean, `jika`, `selama`, dan panggilan; fitur lain ditolak `I0001`.
- Kompilator: IR mendukung panggilan dan perbandingan berkondisi (bertanda dan tak bertanda).
- Kompilator: dominasi blok (Lengauer-Tarjan) dan pemeriksa IR beserta uji.
- Kompilator: pemeriksa pinjaman (`K0008`, `K0009`, `K0010`) beserta kasus uji.
- Kompilator: titik `lepas` otomatis dan pencetaknya, sama dengan `alurc cetak milik`.
- Kompilator: pemeriksa pindah untuk cabang dan perulangan (`K0002`, `K0003`).
- Kompilator: dasar paket `inti` (identitas, posisi, sumber, diagnostik, galat internal, primitif serial biner, diagnostik JSON, posisi pada galat internal) beserta uji.
- Kompilator: paket `target` (windows-x86_64, linux-x86_64) beserta uji.
- Kompilator: pengurai manifes `alur.paket` beserta uji.
- Kompilator: hash isi paket dan berkas `alur.kunci` beserta uji.
- Kompilator: wadah berkas `.alp` beserta uji.
- Kompilator: tahap leksikal (token, pemindai, pencetak token) beserta uji.

- Dokumen tata bahasa (`docs/tata-bahasa.md`), sumber tunggal sintaksis.
- Kompilator: pohon sintaksis dan pencetaknya beserta uji.
- Kompilator: pengurai tipe dan ekspresi (`urai`, galat `S0001`, `S0002`) beserta uji.
- Kompilator: pengurai deklarasi dan pernyataan (`sintaksis`, galat `S0001`..`S0008`) beserta uji.
- Kompilator: tahap Modul (katalog, graf modul, galat `M0001`..`M0007`, `M0009`, `M0015`) beserta uji.
- Kompilator: tahap Nama bagian 1 (nama bawaan, simbol, lingkup, galat `N0002`, `N0003`) beserta uji.
- Kompilator: tahap Nama bagian 2 (angkat deklarasi, `impor ... ambil`, alias, galat `N0004`, `N0005`) beserta uji.
- Kompilator: tahap Nama bagian 3 (pengikatan badan, tipe, antarmuka `ekspor`, pencetak ikatan, galat `N0001`, `N0006`..`N0011`) beserta uji.
- Kompilator: tahap Sederhanakan bagian 1 (pohon inti, pembuangan kelompok, pencetak) beserta uji.
- Kompilator: tahap Sederhanakan bagian 2 (`tunda`, `kembalikan`, `hentikan`, `lanjut`, `coba`) beserta uji.
- Kompilator: tahap Sederhanakan bagian 3 (`untuk` rentang dan irisan menjadi `selama`) beserta uji.
- Kompilator: tahap Tipe bagian 1 (tabel tipe, deklarasi, tag varian, rekaman rekursif, pencetak) beserta uji.
- Kompilator: tahap Tipe bagian 2 (literal, operator, `var`, larik, indeks, irisan, alamat, deref, medan, sementara `untuk`) beserta uji.
- Kompilator: tahap Tipe bagian 2 (literal dan rentangnya, operator, `var`, `tetap`) beserta uji.
- Kompilator: tahap Tipe bagian 4 (hasil `T!G`: `coba`, `tegas`, `jika ... galat`; `T0010`..`T0012`, `T0030`) beserta kasus uji.
- Kompilator: pemeriksa pindah untuk kode lurus (`K0001`, `K0004`, `K0005`, `K0006`).
- Kompilator: fungsi generik, argumen tipe eksplisit atau disimpulkan (`T0019`, `T0021`), beserta kasus uji.
- Kompilator: inferensi argumen tipe pada pembuatan rekaman dan varian generik (`T0019`).
- Kompilator: instansi rekaman dan jenis generik dari anotasi tipe (`T0020`) beserta kasus uji.
- Kompilator: tahap Tipe `jika ada` (`?T`, `T0018`) beserta kasus uji.
- Kompilator: tahap Tipe bagian 3 awal (kondisi `jika` dan `selama` wajib `boolan`; penugasan `T0002`, `T0009`, `T0017`; `kembalikan` dan semua jalur `T0002`, `T0007`, `T0012`; panggilan fungsi dan nilai fungsi `T0002`, `T0004`; pembuatan rekaman tak generik; `luar` dan bawaan dasar) beserta kasus uji.
- Pustaka standar: modul `inti`, `memori`, `memori.arena`, `opsi`, `daftar`, `teks`, `teks.pembangun`, `bilangan`, `biner`, `sha256`, `jalur`, `urut`, `hash`, `peta`, `set`, `galat_os`, `konsol`, `os_windows` (bagian konsol, berkas, dan proses), `berkas`, `proses`, `acak`, `bilangan.aman`, `waktu`, `matematika`, `format`, `bilangan.angka`, `panggilan`, `utas`, `os_windows` bagian utas, `os_linux` (Linux x86-64), beserta uji.

### Changed

- Build: kompilator seed `alurc` 0.1.0-rc.6.

## [0.0.0] - 2026-10-07

- Bismillah.

