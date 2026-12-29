# Kontribusi

## Alur kerja

- Satu cabang untuk satu pekerjaan; `main` hanya menerima perubahan yang sudah lulus uji.
- Pesan commit mengikuti [Conventional Commits](https://www.conventionalcommits.org/id/).
- Kode ditulis setelah desainnya disetujui.

## Gaya kode

- Kode kompilator dan pustaka 100% `.alur`.
- Nama berkas, folder, dan kode berbahasa Indonesia sesuai [GLOSARIUM.md](GLOSARIUM.md).
- Prioritas: struktur, lalu optimasi, lalu fitur.

## Uji

- Uji modul pustaka ada di `uji/pustaka/`.
- Kasus kode galat tahap Tipe: satu berkas `uji/depan/data/tipe/<kode>_<ket>.alur` (`sah` = tanpa galat).
- Alur tidak wajib sama dengan `alurc`; `alurc` hanya seed awal. Perilaku ditentukan desain dan uji Alur.
- Biner kompilator: `make bangun` (hasil di `bangun/`).
- Swakompilasi: `make swakompilasi` (kompilator membangun dirinya; dua hasil akhir wajib sama).
- Tolok ukur: `make tolok` (perlu `gcc`); acuan di `uji/tolok/acuan.tsv`.
- Semua uji dan format: `make uji periksa-format` (Windows: `mingw32-make`).
- Satu berkas: `alurc uji --pustaka-standar pustaka uji/pustaka/<berkas>`.
- `alurc` membangun untuk sistem tempat ia berjalan; uji Linux dijalankan di Linux x86-64.

## Versi dan rilis

- [Semantic Versioning](https://semver.org/lang/id/): minor mengikuti roadmap; patch untuk perbaikan, keamanan, atau perubahan pemakaian.
- Catat perubahan yang berdampak ke pengguna di [CHANGELOG.md](CHANGELOG.md).

## Keamanan

- Jangan memasukkan kata sandi, token, atau data pribadi ke repo.
