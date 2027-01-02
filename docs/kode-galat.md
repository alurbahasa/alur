# Kode galat

Daftar semua kode diagnostik kompilator. Uji `uji/driver/uji_kode_galat.alur` menolak daftar yang selisih dengan `sumber`.

Kode tidak dipakai ulang. Pesan lengkap milik berkas di kolom Pemilik (dalam `sumber`).

## Leksikal

| Kode | Arti | Pemilik |
| --- | --- | --- |
| L0001 | karakter tidak dikenal | `depan/pesan` |
| L0002 | teks tidak ditutup | `depan/pesan` |
| L0003 | escape tidak sah | `depan/pesan` |
| L0004 | literal bulat melebihi 64 bit | `depan/pesan` |
| L0005 | literal angka di luar jangkauan | `depan/pesan` |
| L0006 | bentuk literal salah | `depan/pesan` |
| L0007 | literal karakter salah | `depan/pesan` |
| L0008 | karakter arah teks dilarang | `depan/pesan` |

## Sintaksis

| Kode | Arti | Pemilik |
| --- | --- | --- |
| S0001 | token atau blok tidak sesuai | `depan/pesan` |
| S0002 | bersarang terlalu dalam | `depan/pesan` |
| S0003 | `impor` bukan di awal berkas | `depan/pesan` |
| S0004 | sasaran penugasan tidak sah | `depan/pesan` |
| S0005 | pernyataan tidak diakhiri baris baru | `depan/pesan` |
| S0006 | blok tidak ditutup | `depan/pesan` |
| S0007 | hanya sah di tingkat atas | `depan/pesan` |
| S0008 | `var` di tingkat atas | `depan/pesan` |

## Modul dan paket

| Kode | Arti | Pemilik |
| --- | --- | --- |
| M0001 | modul tidak ditemukan | `depan/pesan` |
| M0002 | modul ambigu | `depan/pesan` |
| M0003 | siklus modul | `depan/pesan` |
| M0004 | nama modul tidak sah | `depan/pesan` |
| M0005 | modul diimpor ganda | `depan/pesan` |
| M0006 | jumlah modul melebihi batas | `depan/pesan` |
| M0007 | modul tidak terbaca | `depan/pesan` |
| M0009 | modul internal | `depan/pesan` |
| M0010 | sintaks manifes salah | `paket/manifes` |
| M0011 | kunci, tabel, atau modul ganda di manifes | `paket/manifes` |
| M0012 | isi wajib manifes tidak ada | `paket/manifes` |
| M0013 | nilai manifes tidak sah | `paket/manifes` |
| M0014 | kunci manifes tidak dikenal | `paket/manifes` |
| M0015 | varian tanpa modul untuk target | `depan/pesan` |
| M0016 | alias varian bentrok dengan modul | `depan/pesan` |
| M0017 | dependensi tidak dapat dimuat | `depan/pesan` |
| M0018 | siklus antarpaket | `depan/pesan` |
| M0019 | hash paket berbeda | `depan/pesan` |
| M0020 | `alur.kunci` tidak sah | `depan/pesan` |
| M0021 | entri `alur.kunci` usang | `depan/pesan` |
| M0022 | pohon paket ditolak | `depan/pesan` |
| M0023 | vendor ditolak | `depan/pesan` |
| M0029 | berkas `.alp` ditolak | `depan/pesan` |
| M0030 | graf modul `.alp` ditolak | `depan/pesan` |

## Nama

| Kode | Arti | Pemilik |
| --- | --- | --- |
| N0001 | nama tidak terdefinisi | `depan/pesan` |
| N0002 | nama ganda di satu lingkup | `depan/pesan` |
| N0003 | nama bentrok dengan modul yang diimpor | `depan/pesan` |
| N0004 | anggota tidak ada | `depan/pesan` |
| N0005 | `ekspor` di modul utama | `depan/pesan` |
| N0006 | tipe tidak diekspor dipakai antarmuka `ekspor` | `depan/pesan` |
| N0007 | jenis nama salah | `depan/pesan` |
| N0008 | nama bukan nilai | `depan/pesan` |
| N0009 | hanya sah di dalam fungsi | `depan/pesan` |
| N0010 | hanya sah di dalam perulangan | `depan/pesan` |
| N0011 | pemakaian generik salah | `depan/pesan` |

## Tipe

| Kode | Arti | Pemilik |
| --- | --- | --- |
| T0002 | tipe tidak cocok | `depan/pesan` |
| T0003 | operasi, medan, atau varian tidak berlaku | `depan/pesan` |
| T0004 | jumlah atau susunan argumen salah | `depan/pesan` |
| T0005 | literal di luar rentang tipe | `depan/pesan` |
| T0006 | tipe tidak dapat disimpulkan | `depan/pesan` |
| T0007 | `kembalikan` kurang atau berlebih | `depan/pesan` |
| T0008 | tipe memuat dirinya menurut nilai | `depan/pesan` |
| T0009 | sasaran penugasan tidak sah | `depan/pesan` |
| T0010 | bukan nilai `T!G` | `depan/pesan` |
| T0011 | `coba` tidak sesuai hasil fungsi | `depan/pesan` |
| T0012 | dilarang di dalam `tunda` | `depan/pesan` |
| T0013 | kasus kurang | `depan/pesan` |
| T0014 | kasus tidak terjangkau | `depan/pesan` |
| T0015 | varian lebih dari 256 | `depan/pesan` |
| T0016 | bukan ekspresi konstan | `depan/konstan` |
| T0017 | menugasi `tetap` | `depan/pesan` |
| T0018 | bukan nilai opsional | `depan/pesan` |
| T0019 | argumen tipe tidak tersimpul | `depan/pesan` |
| T0020 | instansi generik terlalu dalam | `depan/pesan` |
| T0021 | fungsi generik dipakai sebagai nilai | `depan/pesan` |
| T0027 | alamat medan kemas | `depan/pesan` |
| T0028 | dasar tipe baru tidak sah | `depan/pesan` |
| T0029 | bawaan khusus pustaka standar | `depan/pesan` |
| T0030 | `lainnya` tanpa muatan | `depan/pesan` |
| T0033 | nilai varian tidak sah | `depan/pesan` |
| T0034 | nilai varian pada `jenis` bermuatan | `depan/pesan` |
| T0035 | konversi `jenis` tidak sah | `depan/pesan` |
| T0036 | bawaan khusus modul `os` pustaka standar | `depan/pesan` |
| T0037 | tipe tidak dapat melintasi `luar` | `depan/pesan` |
| T0038 | `luar` atau bawaan penunjuk di luar `tidak_aman` | `depan/pesan` |
| T0039 | tipe batas `ekspor_sistem` tidak sah | `depan/pesan` |
| T0040 | letak `ekspor_sistem` tidak sah | `depan/pesan` |
| T0041 | medan rekaman buram di luar modul pemilik | `depan/pesan` |

## Kepemilikan

| Kode | Arti | Pemilik |
| --- | --- | --- |
| K0001 | dipakai setelah dipindah | `depan/pesan` |
| K0002 | cabang tidak sepakat soal pemindahan | `depan/pesan` |
| K0003 | dipindah di dalam perulangan | `depan/pesan` |
| K0004 | pemindahan sebagian | `depan/pesan` |
| K0005 | memindah pinjaman atau nilai tingkat atas | `depan/pesan` |
| K0006 | nilai tanpa pemilik | `depan/pesan` |
| K0008 | akses bertentangan dengan pinjaman | `depan/pesan` |
| K0009 | pinjaman ganda | `depan/pesan` |
| K0010 | pinjaman keluar dari lingkup | `depan/pesan` |

## Turun, format, driver

| Kode | Arti | Pemilik |
| --- | --- | --- |
| I0001 | fitur belum diturunkan | `turun/turun`, `depan/konstan` |
| I0002 | galat hitung konstan | `depan/konstan` |
| F0001 | simbol tanpa definisi | `format/tata` |
| F0002 | simbol masuk tidak ada | `format/pe` |
| F0003 | perpindahan relokasi di luar jangkauan | `format/relok` |
| F0005 | prolog terlalu panjang | `format/pe_lepas` |
| D0001 | perintah atau argumen tidak sah | `driver/keluar` |
| D0002 | berkas sumber tidak terbaca | `driver/keluar` |
| D0003 | keluaran gagal ditulis | `driver/keluar` |
| D0004 | keluaran sama dengan sumber | `driver/keluar` |
| D0005 | target tidak dikenal | `driver/keluar` |
| D0006 | versi pustaka standar berbeda dari kompilator | `driver/keluar` |
| D0009 | modul utama tanpa `utama` | `driver/keluar` |
| D0010 | tanda tangan `utama` salah | `driver/keluar` |
| D0011 | `luar` tidak didukung pada target ini | `driver/keluar` |
| D0012 | `dll` tanpa fungsi `ekspor_sistem` | `driver` |

Kode galat waktu jalan: `pustaka/galat_jalan.alur`.
