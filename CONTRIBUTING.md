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
- Seed = rilis `alur` terbaru, termasuk prarilis (versi dan SHA-256 di `Makefile`). Perilaku ditentukan desain dan uji.
- Biner kompilator: `make bangun` (hasil di `bangun/`).
- Swakompilasi: `make swakompilasi` (kompilator membangun dirinya; dua hasil akhir wajib sama).
- Tolok ukur: `make tolok` (perlu `gcc`; `valgrind` untuk metrik `instruksi`). Tiap PR fitur atau perbaikan kode: jalankan di Linux terisolasi; waktu dan memori dibandingkan `main` lawan cabang dalam satu sesi, `ukuran` dan `instruksi` dibandingkan `uji/tolok/acuan.tsv`, lalu acuan diperbarui di PR yang sama. Metrik mundur lebih dari 10% setelah diukur ulang: jelaskan di PR. Windows diukur hanya bila perubahan khusus Windows.
- Semua uji dan format: `make uji periksa-format` (Windows: `mingw32-make`).
- Satu berkas: `bangun/alur uji --pustaka-standar pustaka uji/pustaka/<berkas>`.
- `alur` membangun untuk sistem tempat ia berjalan; uji Linux dijalankan di Linux x86-64.

## Versi dan rilis

- [Semantic Versioning](https://semver.org/lang/id/): minor mengikuti roadmap; patch untuk perbaikan, keamanan, atau perubahan pemakaian.
- Catat perubahan yang berdampak ke pengguna di [CHANGELOG.md](CHANGELOG.md).

## Keamanan

- Jangan memasukkan kata sandi, token, atau data pribadi ke repo.
