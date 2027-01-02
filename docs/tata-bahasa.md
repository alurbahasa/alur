# Tata bahasa

Sumber tunggal sintaksis. Parser (`sumber/depan`) mengikuti berkas ini: satu fungsi per produksi; tingkat operator biner digabung dalam `urai_biner`.

Notasi EBNF Wirth: `=` definisi, `.` akhir produksi, `|` pilihan, `( )` kelompok, `[ ]` opsional, `{ }` nol atau lebih, `"..."` terminal.

Hal yang bergantung pada konteks tidak dimodelkan (tahap nama dan tipe): rekaman atau panggilan untuk `nama(a: 1)`, ukuran larik minimal 1, rentang bilangan.

```ebnf
(* ---- Leksikal ---- *)
NL         = "\n" .
spasi      = " " | "\t" | "\r" .                 (* dibuang *)
komentar   = "#" { karakter-bukan-NL } .          (* disimpan terpisah *)
huruf      = "a" .. "z" | "A" .. "Z" | "_" | huruf-unicode .
digit      = "0" .. "9" .
pengenal   = huruf { huruf | digit } .            (* bukan kata kunci *)
bulat      = deret10 | "0x" deret16 | "0b" deret2 .
                                                  (* "_" hanya di antara dua digit *)
angka      = digit { digit } ( "." { digit } [ eksponen ] | eksponen ) .
eksponen   = ( "e" | "E" ) [ "+" | "-" ] digit { digit } .
teks       = '"' { karakter-teks | escape } '"' .
karakter   = "'" ( karakter-satu | escape ) "'" .
escape     = "\\" ( "n" | "r" | "t" | "0" | '"' | "'" | "\\" | "x" heks heks ) .
kata-kunci = "var" | "jika" | "maka" | "lainnya" | "selama" | "lakukan"
           | "fungsi" | "rekaman" | "galat" | "kembalikan" | "selesai"
           | "benar" | "salah" | "kosong" | "dan" | "atau" | "tidak"
           | "tidak_aman" | "tunda" | "coba" | "tegas" | "pastikan" | "impor"
           | "ekspor" | "luar" | "hentikan" | "lanjut" | "untuk" | "dalam"
           | "jenis" | "cocokkan" | "kasus" | "tetap" | "ada"
           | "bit_dan" | "bit_atau" | "bit_xor" | "bit_tak"
           | "geser_kiri" | "geser_kanan" | "sebaris" | "jangan_sebaris" | "ekspor_sistem" | "uji" .

(* ---- Program dan blok ---- *)
program    = { NL } { impor pemisah } ( impor | isiAtas ) EOF .
isiAtas    = [ pernyataanAtas { pemisah pernyataanAtas } [ pemisah ] ] .
badan      = { NL } [ pernyataan { pemisah pernyataan } [ pemisah ] ] .
pemisah    = NL { NL } .                          (* satu pernyataan per baris *)

(* ---- Pernyataan ---- *)
pernyataanAtas = pernyataan | deklTetap | ekspor | deklLuar | deklUji .
                                  (* selain deklarasi di tingkat atas = N0009 *)
pernyataan = deklVar | penugasan | jika | selama | untuk | tidakAman | tunda
           | deklFungsi | deklRekaman | deklJenis | deklGalat | kembalikan | pastikan | hentikan | lanjut
           | cocokkan | penugasanSasaran | ekspresi .

impor      = "impor" pengenal { "." pengenal } [ "sebagai" pengenal ] [ "ambil" pengenal { "," pengenal } ] .  (* hanya di awal berkas; `sebagai`, `ambil` kontekstual *)
ekspor     = "ekspor" ( deklFungsi | [ "buram" ] deklRekaman | deklJenis | deklGalat | deklTetap ) .  (* `buram` kontekstual *)

deklVar    = "var" pengenal [ ":" tipe ] "=" ekspresi .             (* hanya di dalam fungsi; tingkat atas = S0008 *)
deklTetap  = "tetap" pengenal "=" ekspresi .      (* global baca-saja; hanya tingkat atas (S0007); ekspresi konstan skalar, atau larik berelemen skalar yang tidak diekspor (T0016) *)
deklUji    = "uji" teks { pernyataan } "selesai" . (* hanya tingkat atas (S0007); `alur uji` menjadikannya fungsi; tahap lain membuangnya sebelum Nama (isi hanya diperiksa sintaksis) *)
penugasan  = pengenal "=" ekspresi .
penugasanSasaran = sasaran "=" ekspresi .
sasaran    = primary ( "." ( "*" | pengenal ) | "[" ekspresi "]" )
           | "(" sasaran ")" .

jika       = jikaInti "selesai" .
jikaInti   = "jika" ( ekspresi "maka" badan [ "lainnya" sisaJika ]
                    | "ada" pengenal "=" ekspresi "maka" badan [ "lainnya" sisaJika ]
                    | ekspresi "galat" pengenal "maka" badan "lainnya" [ pengenal ] sisaJika ) .
sisaJika   = jikaInti | badan .                   (* `lainnya jika` sebaris: satu `selesai` menutup rantai *)
selama     = "selama" ekspresi "lakukan" badan "selesai" .
untuk      = "untuk" pengenal "dalam" ekspresi [ ".." ekspresi ] "lakukan" badan "selesai" .
                                                  (* dengan `..`: rentang setengah terbuka bulat; tanpa: irisan `[]T` *)
tidakAman  = "tidak_aman" badan "selesai" .
tunda      = "tunda" pernyataan .
kembalikan = "kembalikan" [ ekspresi ] .
pastikan   = "pastikan" "(" ekspresi "," teks [ "," ] ")" .  (* kondisi bool; pesan literal <= 120 byte; panik bila salah *)
hentikan   = "hentikan" .                         (* hanya di dalam `selama` atau `untuk`; galat N0010 *)
lanjut     = "lanjut" .                           (* hanya di dalam `selama` atau `untuk`; galat N0010 *)

deklFungsi = { atributFungsi } kepalaFungsi badan "selesai" .
atributFungsi = "sebaris" | "jangan_sebaris" | "ekspor_sistem" .  (* bersamaan = T0023; `sebaris` memanggil diri sendiri = T0024 *)
kepalaFungsi = "fungsi" pengenal [ paramTipe ] "(" [ parameter { "," parameter } [ "," ] ] ")" [ ":" tipe ] .
parameter  = pengenal [ ":" tipe ] .

deklRekaman = { atributRekaman } "rekaman" pengenal [ paramTipe ] { NL } medan { pemisah medan } { NL } "selesai" .
medan      = pengenal ":" tipe .
atributRekaman = "tata_c" | "kemas" .  (* kata kontekstual tepat di depan `rekaman`; bersamaan = T0025 *)
deklGalat  = "galat" pengenal { NL } pengenal { pemisah pengenal } { NL } "selesai" .

deklJenis  = "jenis" pengenal ( "=" tipe
           | [ paramTipe ] { NL } varian { pemisah varian } { NL } "selesai" ) .
varian     = pengenal [ "(" tipe ")" ] [ "=" ( bulat | karakter ) ] .  (* satu muatan per varian; dirujuk `Jenis.Varian` *)
cocokkan   = "cocokkan" ekspresi { NL } kasus { { NL } kasus } { NL } "selesai" .
kasus      = "kasus" ekspresi "maka" badan .      (* pola = ekspresi: `_`, bulat, `Jenis.Varian[(pengikat)]`; arti di tahap Nama *)
deklLuar   = "luar" ( deklFungsiTanpaAtribut
           | teks pemisah kepalaLuar { pemisah kepalaLuar } { NL } "selesai" ) .
deklFungsiTanpaAtribut = kepalaFungsi badan "selesai" .   (* definisi berABI C *)
kepalaLuar = "fungsi" pengenal "(" [ paramLuar { "," paramLuar } [ "," ] ] ")" [ ":" tipe ] .
paramLuar  = pengenal ":" tipe .

(* ---- Tipe ---- *)
tipe       = "!" namaGalat | tipeTunggal [ "!" namaGalat ] .
tipeTunggal = tipeFungsi
            | "luar" tipeFungsi                   (* penunjuk fungsi berkonvensi OS; nilai dari `fungsi_dari_penunjuk<F>(p)`; dipanggil di `tidak_aman` *)
            | "?" ( tipeFungsi | "*" tipe | "^" tipe )
            | "*" [ "baca" ] tipe                 (* `baca` kontekstual, hanya bila disusul awal tipe *)
            | "^" tipe
            | "[" "*" "]" tipe
            | "[" "^" "]" tipe
            | "[" "]" tipe
            | "[" bulat "]" tipe
            | pengenal [ "." pengenal ] [ argTipe ] .
paramTipe  = "<" pengenal { "," pengenal } ">" .         (* parameter tipe di fungsi, rekaman, jenis; bukan di fungsi `luar` *)
argTipe    = "<" tipe { "," tipe } ">" .
tipeFungsi = "fungsi" "(" [ tipe { "," tipe } [ "," ] ] ")" [ ":" tipe ] .
namaGalat  = pengenal [ "." pengenal ] .

(* ---- Ekspresi (rendah ke tinggi) ---- *)
ekspresi   = atau .
atau       = dan { "atau" dan } .
dan        = kesetaraan { "dan" kesetaraan } .
kesetaraan = perbandingan { ( "==" | "!=" ) perbandingan } .
perbandingan = aditif { ( "<" | ">" | "<=" | ">=" ) aditif } .
aditif     = perkalian { ( "+" | "-" | "bit_atau" | "bit_xor" ) perkalian } .
perkalian  = uner { ( "*" | "/" | "%" | "bit_dan" | "geser_kiri" | "geser_kanan" ) uner } .
uner      = ( "-" | "tidak" | "bit_tak" | "coba" | "tegas" ) uner
           | "&" primary
           | "^" pembuatan
           | primary .

primary    = dasar ekor | pembuatan ekor | instansi ekorPanggil | panggilan ekorPanggil .
ekor       = [ ( "." "*" | irisan ) ekor
             | ( "." pengenal | "[" ekspresi "]" ) ekorPanggil ] .
ekorPanggil = [ ( "." "*" | irisan ) ekor
             | ( "." pengenal | "[" ekspresi "]" | "(" [ daftarArg ] ")" ) ekorPanggil ] .
irisan     = "[" [ ekspresi ] ":" [ ekspresi ] "]" .

dasar      = bulat | angka | teks | karakter | "benar" | "salah" | "kosong" | pengenal
           | "[" ekspresi { "," ekspresi } [ "," ] "]"
           | "(" ekspresi ")" .
panggilan  = pengenal "(" [ daftarArg ] ")" .
pembuatan  = pengenal [ "." pengenal ] [ argTipe ] "(" [ argBernama ] ")" .
instansi   = pengenal [ "." pengenal ] argTipe .          (* ekspresi; hanya bila argTipe berpasangan dan sesudah `>` ada `(` atau `.` *)
daftarArg  = ekspresi { "," ekspresi } [ "," ] .
argBernama = pengenal ":" ekspresi { "," pengenal ":" ekspresi } [ "," ] .
```

## Batas

- Kedalaman bersarang maksimal 100 (galat sintaksis bila lewat).
- Satu pernyataan per baris; `;` tidak ada.
- Menambah fitur: produksi baru di berkas ini, perbarui daftar periksa (sintaks, tipe, turun, IR, uji, dokumen).
