# Glosarium

Istilah baku untuk nama berkas, folder, tipe, fungsi, dan variabel. Tambahkan istilah baru sebelum dipakai di kode.

## Folder dan berkas

| Istilah | Arti | Menggantikan |
| --- | --- | --- |
| `pustaka` | Kode untuk dipakai ulang, bukan program; folder `pustaka/` berisi pustaka standar | library |
| `paket` | Unit distribusi: folder dengan manifes, punya nama dan versi; pustaka atau aplikasi | package |
| `alur.paket` | Manifes paket | manifest |
| `manifes_windows` | Manifes aplikasi Windows yang tertanam di PE | application manifest |
| `alur.kunci` | Berkas hash paket tervendor | lock file |
| `leksikal`, `Token` | Tahap pemecah sumber menjadi satuan kata; satu satuan | lexer, token |
| `modul` | Unit bahasa: satu berkas `.alur`, yang diimpor | module |
| `uji` | Pengujian | test |
| `sumber` | Kode program | source |
| `alat`, `keluar`, `tulis` | Modul bersama alat: kode keluar dan pesan `D`; tulis berkas atomik | tools |
| `pemformat`, `setara` | Penulis ulang gaya sumber; verifikasi token dan komentar tetap sama | formatter |
| `sudut` | Tanda `<` dan `>` argumen atau parameter tipe | angle bracket |

## Modul

| Istilah | Arti | Menggantikan |
| --- | --- | --- |
| `inti` | Konstanta batas bilangan, dipakai semua modul | core |
| `memori`, `arena` | Operasi byte; penampung memori yang dibebaskan sekaligus | memory, arena |
| `opsi` | Nilai yang boleh tidak ada | option |
| `daftar` | Larik yang tumbuh | vector |
| `peta`, `set` | Tabel hash kunci-nilai; himpunan | map, set |
| `teks`, `pembangun` | Teks UTF-8; perakit teks | string, builder |
| `bilangan`, `angka` | Bilangan bulat; bilangan pecahan | integer, float |
| `aman` | Aritmetika dengan cek luapan | checked |
| `biner` | Baca tulis bilangan berurutan byte `le` atau `be` | binary |
| `jalur` | Lokasi berkas | path |
| `urut` | Pengurutan dan pencarian biner | sort |
| `berkas`, `proses`, `konsol` | Berkas, proses anak, masukan dan keluaran baku | file, process, console |
| `utas` | Jalur eksekusi serentak | thread |
| `waktu`, `acak`, `matematika` | Waktu, bilangan acak, fungsi matematika | time, random, math |
| `panggilan` | Fungsi beserta konteksnya | callback |
| `galat_jalan` | Kode dan pesan galat waktu jalan | runtime error |
| `panik` | Penghentian program karena galat waktu jalan | panic |
| `galat_os` | Kesalahan dari sistem operasi | OS error |
| `os_windows`, `os_linux` | Lapisan sistem operasi per target | platform layer |

## Tipe

| Istilah | Arti | Menggantikan |
| --- | --- | --- |
| `Galat...` | Jenis kesalahan per modul | error |
| `Pegangan` | Rujukan ke sumber daya sistem operasi | handle |
| `Aliran` | Masukan, keluaran, atau keluaran galat | stream |
| `Anak` | Proses anak | child process |
| `Kunci` | Pengunci antar-utas; pada `Peta`, `kunci` berarti kunci data | mutex, key |
| `Antrean` | Antrean pekerjaan untuk pekerja | queue |
| `Entri` | Satu pasangan kunci-nilai | entry |
| `Spek` | Aturan tampilan nilai | format spec |
| `Durasi`, `Waktu`, `Kalender` | Lama; titik waktu; tanggal dan jam | duration, instant, calendar |
| `TeksMilik` | Teks yang memiliki memorinya | owned string |

## Kata dalam nama fungsi

| Istilah | Arti | Menggantikan |
| --- | --- | --- |
| `baru`, `..._buat` | Membuat nilai atau sumber daya | new, create |
| `lepas` | Membebaskan memori atau kunci | free, unlock |
| `tutup` | Menutup pegangan sistem operasi | close |
| `tambah`, `sisip`, `taruh` | Menambah di akhir; di posisi; pada kunci | push, insert, put |
| `hapus` | Membuang elemen atau berkas | remove, delete |
| `ambil` | Mengambil elemen; pada `Kunci`, mengunci | get, lock |
| `cari`, `memuat` | Mencari posisi atau nilai; memeriksa keberadaan | find, contains |
| `adalah_...`, `sah_...` | Pemeriksaan yang menghasilkan `boolan` | is, valid |
| `ke_...`, `dari_...` | Konversi ke; konversi dari | to, from |
| `..._maks` | Berbatas ukuran maksimum | limit |
| `os_...` | Fungsi lapisan sistem operasi | platform |

## Variabel dan medan

| Istilah | Arti | Menggantikan |
| --- | --- | --- |
| `panjang` | Jumlah elemen terisi | length |
| `kapasitas` | Jumlah elemen yang muat tanpa alokasi ulang | capacity |
| `nilai` | Isi data | value |
| `benih` | Nilai awal acak | seed |
| `status` | Keadaan slot tabel | state |

## Istilah kompilator

| Istilah | Arti | Menggantikan |
| --- | --- | --- |
| `diagnostik` | Laporan galat atau peringatan kompilator | diagnostic |
| `posisi` | Baris dan kolom dalam sumber | position |
| `rentang` | Bagian sumber dari awal sampai akhir | span |
| `label`, `catatan`, `saran` | Keterangan tambahan pada diagnostik | label, note, suggestion |
| `keyakinan` | Tingkat kepastian saran | applicability |
| `tabel` | Kumpulan data berindeks | table |
| `galat_internal` | Galat akibat cacat kompilator | internal compiler error |
| `subsistem`, `konsol`, `jendela` | Jenis antarmuka program Windows di header PE | subsystem, console, GUI |
| `target` | Sasaran biner: ISA, ABI, format, dan sistem operasi | target |
| `indentasi` | Spasi di awal baris keluaran | indentation |
| `serial` | Pengubahan data menjadi deretan byte dan sebaliknya | serialization |
| `penulis`, `pembaca` | Penampung tulis; tampilan baca berbatas | writer, reader |
| `host` | Mesin tempat kompilator berjalan | host |
| `uner` | Operator dengan satu operan (lawan `biner`) | unary |
| `katalog` | Daftar folder dan modul yang tersedia bagi satu bangun | catalog |
| `graf modul` | Modul dan hubungan impor antarmodul | module graph |
| `sederhanakan` | Tahap yang menurunkan fitur permukaan ke inti kecil | desugaring, lowering |
| `pohon inti` | Pohon keluaran tahap `sederhanakan` | core tree |
| `IR` | Bentuk antara antara pohon bertipe dan kode mesin | intermediate representation |
| `parameter blok` | Nilai masuk blok dasar, pengganti `phi` | block parameter |
| `penutup` | Instruksi terakhir blok yang memindah kendali | terminator |
| `segel` | Menyatakan semua pendahulu blok sudah diketahui | seal |
| `dominator` | Blok yang dilewati semua jalur dari blok masuk ke suatu blok | dominator |
| `pemeriksa IR` | Pemeriksa aturan bentuk, tipe, dan dominasi pada IR | IR verifier |
| `pass` | Pengubah IR ke IR | pass |
| `lipat` | Menghitung nilai konstan saat kompilasi | fold |
| `bahan bakar` | Batas jumlah pass yang dijalankan, untuk melacak salah optimasi | fuel |
| `penyandi` | Pengubah instruksi menjadi byte mesin | encoder |
| `mir` | Instruksi tingkat mesin sebelum alokasi register | machine IR |
| `pancar` | Penulisan instruksi menjadi byte kode mesin | code emission |
| `salinan paralel` | Salinan serentak yang diurutkan tanpa kehilangan nilai | parallel copy |
| `blok tepi` | Blok tambahan pada tepi cabang untuk salinan argumen | edge block |
| `pilih` | Pemilihan instruksi mesin dari IR | instruction selection |
| `hidup` | Analisis selang hidup register | liveness |
| `alokasi` | Pemberian register fisik ke register maya | register allocation |
| `ModelObjek` | Seksi, simbol, dan relokasi sebelum ditulis ke PE atau ELF | object model |
| `relokasi` | Tambalan alamat yang diisi saat penulisan biner | relocation |
| `tata` | Penempatan seksi: RVA, ofset berkas, alamat simbol | layout |
