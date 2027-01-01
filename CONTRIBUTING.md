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
- Tolok ukur: `make tolok` (perlu `gcc`); acuan di `uji/tolok/acuan.tsv`. Tiap PR fitur atau perbaikan kode: bandingkan hasilnya dengan acuan, lalu perbarui acuan di PR yang sama (mesin dan OS yang sama dengan acuan). Metrik mundur lebih dari 10% setelah diukur ulang: jelaskan di PR. Bila metrik `gcc` berubah lebih dari 10% terhadap acuan atau antar dua pengukuran, mesin dianggap derau: bandingkan `main` dan cabang di Linux terisolasi dalam satu sesi, catat hasilnya di PR, acuan tidak diubah.
- Semua uji dan format: `make uji periksa-format` (Windows: `mingw32-make`).
- Satu berkas: `bangun/alur uji --pustaka-standar pustaka uji/pustaka/<berkas>`.
- `alur` membangun untuk sistem tempat ia berjalan; uji Linux dijalankan di Linux x86-64.

## Versi dan rilis

- [Semantic Versioning](https://semver.org/lang/id/): minor mengikuti roadmap; patch untuk perbaikan, keamanan, atau perubahan pemakaian.
- Catat perubahan yang berdampak ke pengguna di [CHANGELOG.md](CHANGELOG.md).

## Keamanan

- Jangan memasukkan kata sandi, token, atau data pribadi ke repo.
